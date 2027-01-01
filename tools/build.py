#!/usr/bin/env python3
"""Build and test projects: the one command to run after changing a model or the library.

    python3 tools/build.py <project> [<project> ...] | all   [--test] [--no-outputs] [--engine E] [--jobs N]

For each project (a folder under projects/ with <name>/<name>.scad):
  1. outputs  per-part STLs, print files, viewer and bundle zip (the OpenSCAD skill's asm.py --bundle --check),
              old bundle zips removed, the lib files added to the new zip, the browser configurator rebuilt, and
              for the projects in MAKERWORLD a one-file <name>_makerworld.scad (tools/flatten_scad.py).
  2. --test   every parameter variant in projects/<name>/tests.txt is built and checked: no errors, no failed
              checks, no parts in unexpected pieces, no open meshes, no overlaps deeper than 0.05 mm.
              tests.txt: one variant per line, `name = value; name = value` (# comments allowed). A line may end
              with `| ignore WORD ...` to accept problem lines containing WORD (e.g. `| ignore PIECES` for free
              artwork whose piece count changes with the text), and/or `| inside CONTAINER: part part ...` to
              require that those parts' XY extents lie within the container part's (a title must stay on its
              plate). A line with no assignments tests the default build.
              Then every part a variant makes should be in the configurators' part list (the table read with
              $all_parts = true): a WARNING names each one the "part" dropdown and "Show parts" checkboxes miss.

Speed (nothing is skipped; only how the same work is done):
  engine      --engine manifold (default when installed): the pinned OpenSCAD snapshot with the Manifold engine,
              many times faster than CGAL; install it once with `python3 tools/setup_openscad.py` (Linux, macOS,
              Windows; setup_env.sh / setup_env.ps1 do it). --engine cgal: the installed OpenSCAD (2021.01 = CGAL),
              what desktop users of 2021 get; run it before a release to catch CGAL-only slivers. --engine wasm:
              the skill's WebAssembly build (Manifold, no fonts: projects with text stay on the installed OpenSCAD).
              Without the snapshot, build.py uses cgal as before.
  --jobs N    how many builds run at once (default: the number of CPUs); the outputs of each project and every
              test variant are separate jobs, and each renders its parts in parallel too. Heavy walls take 1-3 GB each:
              fewer jobs when renders die for lack of memory ("the render died").
  cache       every test variant keeps its own parts folder (projects/_test_<name>/<hash>_parts/, git-ignored)
              between runs, so asm.py re-renders only the parts whose geometry changed; folders of variants that
              left tests.txt are removed. Delete them to force a full render.

Needs the OpenSCAD skill's scripts (asm.py). They are found under ~/.claude/skills, or set OSCAD_SCRIPTS.
Exit code 0 = everything passed.
"""
import glob, hashlib, json, os, re, shutil, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import bundle_with_lib, make_configurator, flatten_scad, setup_openscad

ROOT = Path(__file__).resolve().parent.parent
BAD = re.compile(r"ERROR|CHECK FAIL|CHECK \?|PIECES|NOT WATERTIGHT|NON-MANIFOLD|EMPTY or failed|print: .* (?:resting on nothing|collide when each)")
MAX_OVERLAP = 0.05      # mm; press fits and touching faces show up as ~0.00-0.01


def asm_py():
    d = os.environ.get("OSCAD_SCRIPTS")
    hits = [Path(d) / "asm.py"] if d else [Path(p) for p in glob.glob(str(Path.home() / ".claude/skills/**/openscad/scripts/asm.py"), recursive=True)]
    hits = [h for h in hits if h.exists()]
    if not hits:
        sys.exit("asm.py not found: set OSCAD_SCRIPTS to the OpenSCAD skill's scripts folder")
    return hits[0]


TEXT = re.compile(r"\btext\s*\(|fonts\.scad|arc_text")


def pick_engine():
    if "--engine" in sys.argv:
        e = sys.argv[sys.argv.index("--engine") + 1]
        if e not in ("manifold", "cgal", "wasm"):
            sys.exit(f"--engine {e}: use manifold, cgal or wasm")
        if e == "manifold" and not setup_openscad.installed():
            sys.exit("--engine manifold: run `python3 tools/setup_openscad.py` first")
        return e
    return "manifold" if setup_openscad.installed() else "cgal"


ENGINE = pick_engine()


def engine_for(scad: Path):
    """the OSCAD_ENGINE for asm.py: wasm only for projects without text (it finds no fonts)"""
    return "wasm" if ENGINE == "wasm" and not TEXT.search(scad.read_text()) else "native"


def run_asm(scad: Path, *flags, engine="native"):
    env = dict(os.environ, OSCAD_ENGINE=engine)          # native OpenSCAD finds the bundled fonts
    if ENGINE == "manifold":                             # the pinned snapshot first on PATH: oscad.sh (and the
        env["PATH"] = str(setup_openscad.bin_dir()) + os.pathsep + env.get("PATH", "")   # Windows patch) use it
    r = subprocess.run([sys.executable, str(asm_py()), scad.name, *flags], cwd=scad.parent, env=env, capture_output=True, text=True, check=False)
    out = r.stdout + r.stderr
    expected = {1: r"(?m)^\S+: (?:EMPTY or failed|NOT WATERTIGHT|NON-MANIFOLD)",
                2: r"(?m)^(?:OVERLAP |\S+: PIECES |CHECK (?:FAIL|\?)|print: )"}
    if r.returncode and (r.stderr.strip() or not re.search(expected.get(r.returncode, r"(?!)"), r.stdout)):
        return f"ERROR: asm.py exited with status {r.returncode}\n{out}"
    return out


THIN = 1e-3    # mm: faces thinner than this are mesh noise, not geometry


def _stl_mesh(stl: Path):
    """welded (vertices, faces) of a binary STL without faces thinner than THIN and without zero-thickness sheets
    (pairs of faces back to back on the same points), or None"""
    try:
        import numpy as np, struct
        b = stl.read_bytes()
        n = struct.unpack("<I", b[80:84])[0]
        if len(b) != 84 + 50*n:
            return None                                 # not binary STL
        t = np.frombuffer(b[84:], dtype=np.dtype([("n", "<3f4"), ("v", "<9f4"), ("a", "<u2")]), count=n)["v"].reshape(-1, 3, 3).astype(float)
    except Exception:
        return None
    v, f = np.unique(np.round(t.reshape(-1, 3), 4), axis=0, return_inverse=True)
    f = f.reshape(-1, 3)
    f = f[(f[:, 0] != f[:, 1]) & (f[:, 1] != f[:, 2]) & (f[:, 0] != f[:, 2])]
    key = np.sort(f, axis=1)                            # faces lying back to back on the same three points: a
    _, inv, cnt = np.unique(key, axis=0, return_inverse=True, return_counts=True)   # sheet of no thickness
    f = f[cnt[inv.ravel()] == 1]
    p = v[f]
    longest = np.max(np.stack([np.linalg.norm(p[:, i] - p[:, (i + 1) % 3], axis=1) for i in range(3)]), axis=0)
    height = np.linalg.norm(np.cross(p[:, 1] - p[:, 0], p[:, 2] - p[:, 0]), axis=1)/np.maximum(longest, 1e-12)
    return v, f[height >= THIN]


def solid_pieces(stl: Path, min_vol=1e-3):
    """separate pieces with at least min_vol mm3: flat sheets and specks of no volume that the Manifold engine can
    leave are not pieces anyone could print. None if the file cannot be read."""
    m = _stl_mesh(stl)
    if m is None:
        return None
    import numpy as np
    v, f = m
    par = list(range(len(v)))

    def find(x):
        while par[x] != x:
            par[x] = par[par[x]]; x = par[x]
        return x
    for a, b, c in f.tolist():
        ra = find(a); par[find(b)] = ra; par[find(c)] = ra
    root = np.array([find(a) for a in f[:, 0].tolist()])
    p = v[f]
    vol = np.einsum("ij,ij->i", p[:, 0], np.cross(p[:, 1], p[:, 2]))/6
    return sum(1 for r in np.unique(root) if abs(vol[root == r].sum()) >= min_vol)


def edges_on_more_than_two_faces(stl: Path):
    """edges shared by more than two faces, ignoring faces thinner than THIN. The Manifold engine can leave
    zero-area triangles (three points on a line) and folds a few nanometres thick in its mesh: consistent by vertex
    index, but in an STL only positions remain, so asm.py counts such a triangle as a third face on an edge.
    Slicers drop them. Returns None if the file cannot be read."""
    m = _stl_mesh(stl)
    if m is None:
        return None
    import numpy as np
    v, f = m
    e = np.sort(np.concatenate([f[:, [0, 1]], f[:, [1, 2]], f[:, [2, 0]]]), axis=1)
    _, cnt = np.unique(e, axis=0, return_counts=True)
    return int((cnt > 2).sum())


EMPTY = re.compile(r"EMPTY or failed \((?:no geometry|Current top level object is empty)")   # a part with nothing in it


def problems(out, allow_empty=(), parts_dir=None):
    """lines of asm.py output that mean a real problem"""
    bad = []
    lines = out.splitlines()
    for i, l in enumerate(lines):
        if BAD.search(l):
            if "EMPTY or failed" in l:
                if not EMPTY.search(l):                 # never excused: a crashed render also leaves "part or group not found"
                    bad.append(l.strip() + " - the render died; out of memory? try --jobs 1")
                    continue
                if allow_empty is True or l.split(":")[0].strip() in allow_empty:
                    continue
            m = re.match(r"(\S+): NON-MANIFOLD", l)
            if m and parts_dir is not None and edges_on_more_than_two_faces(Path(parts_dir) / f"{m.group(1)}.stl") == 0:
                continue                                # only mesh noise thinner than THIN (see above)
            m = re.match(r"(\S+): PIECES \d+ separate pieces(?:, but pieces=(\d+))?", l)
            if m and parts_dir is not None and solid_pieces(Path(parts_dir) / f"{m.group(1)}.stl") == int(m.group(2) or 1):
                continue                                # the extra pieces have no volume (see solid_pieces)
            bad.append(l.strip())
        m = re.match(r"OVERLAP (\S+) x (\S+):", l)
        if m:
            depths = [float(d) for d in re.findall(r"depth ~([\d.]+) mm", l)]
            j = i + 1
            while j < len(lines) and lines[j].startswith("   "):
                depths += [float(d) for d in re.findall(r"depth ~([\d.]+) mm", lines[j])]; j += 1
            if depths and max(depths) > MAX_OVERLAP:
                bad.append(f"OVERLAP {m.group(1)} x {m.group(2)}: {max(depths):.2f} mm deep")
    return bad


# projects that also get <name>_makerworld.scad (the model with its library in one file, tools/flatten_scad.py):
# the ones without text, because MakerWorld's customizer cannot load our fonts
MAKERWORLD = {"custombox", "earbuds", "sunglasses", "attachments", "attachment_slide_rail", "planter", "ashtray", "tool_hanger", "tape_mount", "firework_burst_lamp"}


def build_outputs(name):
    proj = ROOT / "projects" / name
    scad = proj / f"{name}.scad"
    out = run_asm(scad, "--bundle", "--check", "--brief", engine=engine_for(scad))
    bad = problems(out, allow_empty=True, parts_dir=proj / f"{name}_parts")   # optional parts may be empty
    zips = sorted(proj.glob(f"{name}_*.zip"), key=lambda p: p.stat().st_mtime)
    for old in zips[:-1]:
        old.unlink()
    if zips:
        bundle_with_lib.add_lib(zips[-1])
    else:
        bad.append("no bundle zip written")
    make_configurator.build(scad)
    if name in MAKERWORLD:                              # one-file copy for MakerWorld's customizer
        flatten_scad.flatten(scad, proj / f"{name}_makerworld.scad")
    lines = ["  " + l for l in out.splitlines() if l.startswith(("checks:", "report:"))]
    return bad, lines


def set_params(text, assigns):
    for k, v in assigns:
        text, n = re.subn(rf"^{re.escape(k)}\s*=\s*[^;]*;", f"{k} = {v};", text, count=1, flags=re.M)
        if n != 1:
            raise SystemExit(f"tests.txt: parameter {k!r} not found")
    return text


def stl_bbox(path: Path):
    """(xmin, ymin, xmax, ymax) of an ASCII or binary STL, pure python"""
    import struct
    b = path.read_bytes()
    xs, ys = [], []
    if b[:5] == b"solid" and b"facet" in b[:400]:
        for m in re.finditer(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", b):
            xs.append(float(m.group(1))); ys.append(float(m.group(2)))
    else:
        n = struct.unpack("<I", b[80:84])[0]
        for i in range(n):
            v = struct.unpack("<12fH", b[84 + 50*i: 134 + 50*i])
            for k in range(3):
                xs.append(v[3 + 3*k]); ys.append(v[4 + 3*k])
    return (min(xs), min(ys), max(xs), max(ys)) if xs else None


def containment_problems(parts_dir: Path, rule: str, tol=0.05):
    """rule 'CONTAINER: a b c' -> problems for parts whose XY extent leaves the container's"""
    cont, _, rest = rule.partition(":")
    cont = cont.strip()
    box = stl_bbox(parts_dir / f"{cont}.stl") if (parts_dir / f"{cont}.stl").exists() else None
    if box is None:
        return [f"inside: container part {cont!r} has no geometry"]
    bad = []
    for part in rest.split():
        f = parts_dir / f"{part}.stl"
        if not f.exists():
            continue                                    # an optional part that is switched off
        b = stl_bbox(f)
        if b and (b[0] < box[0] - tol or b[1] < box[1] - tol or b[2] > box[2] + tol or b[3] > box[3] + tol):
            over = max(box[0] - b[0], box[1] - b[1], b[2] - box[2], b[3] - box[3])
            bad.append(f"{part} sticks out of {cont} by {over:.1f} mm")
    return bad


def test_variants(name):
    """[(label, assignments, ignore words, inside rules)] from tests.txt"""
    tests = ROOT / "projects" / name / "tests.txt"
    out = []
    for line in (tests.read_text().splitlines() if tests.exists() else []):
        line = line.split("#")[0].strip()
        if not line:
            continue
        head, *directives = [d.strip() for d in line.split("|")]
        ignore = " ".join(d[len("ignore"):] for d in directives if d.startswith("ignore"))
        inside = [d[len("inside"):] for d in directives if d.startswith("inside")]
        assigns = [tuple(s.strip() for s in a.split("=", 1)) for a in re.split(r';(?=(?:[^"]*"[^"]*")*[^"]*$)', head) if a.strip()]   # not at ";" inside quotes
        out.append((head or "(defaults)", assigns, ignore, inside))
    return out


def test_dir(name):
    """projects/_test_<name>/: test variants live beside the project, at the same depth (so `../../lib` includes
    work), but outside its folder, so bundling the outputs at the same time never sees them (git-ignored)"""
    return ROOT / "projects" / f"_test_{name}"


def variant_file(name, label):
    """the variant's model file; its parts folder (asm.py's cache) has the same stem and stays between runs"""
    return test_dir(name) / f"{hashlib.sha1(label.encode()).hexdigest()[:10]}.scad"


_UNKNOWN_SKIPPED = False
UNKNOWN = re.compile(r"WARNING: (?:Ignoring unknown (?:variable|function|module)|undefined operation)")


def unknown_names(scad: Path):
    """OpenSCAD only warns about an unknown name (a missing `use`, a typo, a line swallowed by a comment) and goes on
    with undef: the part comes out wrong while asm.py's checks pass. One quick evaluation (echo export) finds them."""
    exe = str(setup_openscad.exe()) if ENGINE == "manifold" else "openscad"
    echo = scad.with_suffix(".echo")
    try:
        r = subprocess.run([exe, "-o", echo.name, scad.name], cwd=scad.parent, capture_output=True, text=True, check=False)
        out = r.stdout + r.stderr + (echo.read_text(errors="replace") if echo.exists() else "")   # warnings land in the .echo
    except OSError:                                     # no OpenSCAD on PATH: say once that the check was skipped
        global _UNKNOWN_SKIPPED
        if not _UNKNOWN_SKIPPED:
            _UNKNOWN_SKIPPED = True
            print(f"  NOTE: {exe} not found: the unknown-name check is skipped", flush=True)
        return []
    finally:
        echo.unlink(missing_ok=True)
    seen = []
    for l in out.splitlines():
        if UNKNOWN.search(l) and l.strip() not in seen:
            seen.append(l.strip())
    return [f"UNKNOWN NAME {l}" for l in seen[:3]]


def run_variant(name, variant):
    label, assigns, ignore, inside = variant
    proj = ROOT / "projects" / name
    src = (proj / f"{name}.scad").read_text()
    tmp = variant_file(name, label)
    try:
        tmp.parent.mkdir(exist_ok=True)
        tmp.write_text(set_params(src, assigns))
        bad = problems(run_asm(tmp, "--check", "--clash", "--brief", engine=engine_for(proj / f"{name}.scad")), allow_empty=True,
                       parts_dir=tmp.parent / f"{tmp.stem}_parts")
        bad += unknown_names(tmp)
        bad = [b for b in bad if not any(w in b for w in ignore.split())]
        for rule in inside:
            bad += containment_problems(tmp.parent / f"{tmp.stem}_parts", rule)
    except SystemExit as e:                             # a parameter missing from the model
        bad = [str(e)]
    finally:
        tmp.unlink(missing_ok=True)
    return bad, made_parts(tmp.parent / f"{tmp.stem}_parts")


def made_parts(parts_dir):
    """ids in the parts table asm.py evaluated for a variant (its cache, .tables.json)"""
    try:
        rows = json.loads((parts_dir / ".tables.json").read_text())["t"]["parts"]
        return {r[0] for r in rows if r and isinstance(r[0], str)}
    except (OSError, ValueError, KeyError, TypeError):
        return set()


def unoffered_parts(name, made):
    """parts a test variant makes that the configurators would not offer: their rows must also be listed when the
    tools set $all_parts (the "part" dropdown and the "Show parts" checkboxes come from that table)"""
    offered = make_configurator.eval_parts(ROOT / "projects" / name / f"{name}.scad")
    if offered is None:
        return ["could not read the parts table with $all_parts = true"]
    ids = {p["id"] for p in offered}
    return [f"part `{i}` (made by: {made[i][:80]}) is missing from the configurators: list its row when $all_parts is set"
            for i in sorted(made) if i not in ids and not i.startswith("hw_")]


def tidy_tests(name, variants):
    """remove the cache folders of variants no longer in tests.txt, and leftovers of older build.py versions"""
    proj = ROOT / "projects" / name
    for p in proj.glob("_test*"):                       # where older build.py versions put them
        shutil.rmtree(p, ignore_errors=True) if p.is_dir() else p.unlink(missing_ok=True)
    keep = {variant_file(name, v[0]).stem + "_parts" for v in variants}
    for p in (test_dir(name).iterdir() if test_dir(name).exists() else []):
        if p.name not in keep:
            shutil.rmtree(p, ignore_errors=True) if p.is_dir() else p.unlink(missing_ok=True)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    jobs = os.cpu_count() or 2
    for opt in ("--jobs", "--engine"):
        if opt in sys.argv:
            v = sys.argv[sys.argv.index(opt) + 1]
            args.remove(v)
            if opt == "--jobs":
                jobs = int(v)
    if not args:
        sys.exit(__doc__)
    names = sorted(p.name for p in (ROOT / "projects").iterdir() if (p / f"{p.name}.scad").exists() and not p.name.startswith("_")) if args == ["all"] else args
    # every job (the outputs of each project, each test variant) goes into one pool; results print in order
    pool = ThreadPoolExecutor(max_workers=max(1, jobs))
    plan = []
    for name in names:
        outputs = pool.submit(build_outputs, name) if "--no-outputs" not in sys.argv else None
        variants = test_variants(name) if "--test" in sys.argv else []
        if "--test" in sys.argv:
            tidy_tests(name, variants)
        plan.append((name, outputs, [(v[0], pool.submit(run_variant, name, v)) for v in variants]))
    print(f"engine: {ENGINE}" + ("" if ENGINE != "cgal" or setup_openscad.installed() else
          " (faster: python3 tools/setup_openscad.py)") + f", {jobs} jobs", flush=True)
    ok = True
    for name, outputs, tests in plan:
        print(f"== {name}", flush=True)
        if outputs:
            bad, lines = outputs.result()
            for l in lines:
                print(l)
            for b in bad:
                print("  PROBLEM " + b)
            ok &= not bad
        if "--test" in sys.argv and not tests:
            print("  (no tests.txt)")
        made = {}
        for label, fut in tests:
            bad, ids = fut.result()
            for i in ids:
                made.setdefault(i, label)
            print(f"  {'FAIL' if bad else 'ok  '} {label}", flush=True)
            for b in bad:
                print(f"       {b}")
            ok &= not bad
        if tests:
            bad = unoffered_parts(name, made)
            print(f"  {'WARN' if bad else 'ok  '} configurator part list")   # a warning: the build still passes
            for b in bad:
                print(f"       WARNING: {b}")
    pool.shutdown()
    print("ALL OK" if ok else "PROBLEMS FOUND")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
