#!/usr/bin/env python3
"""Build and test projects: the one command to run after changing a model or the library.

    python3 tools/build.py <project> [<project> ...] | all   [--test] [--no-outputs] [--fast] [--jobs N]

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

Speed (the outputs and every test variant run side by side; nothing is skipped):
  --jobs N    how many builds run at once (default: the number of CPUs). Each one renders its parts in parallel too.
  cache       every test variant keeps its own parts folder (projects/<name>/_test_<hash>_parts/, git-ignored)
              between runs, so asm.py re-renders only the parts whose geometry changed; folders of variants that
              left tests.txt are removed. Delete them to force a full render.
  --fast      the Manifold engine (WebAssembly build, many times faster than CGAL) for projects without text;
              projects with text stay on native OpenSCAD 2021, which finds the fonts. The default (no --fast) is
              native OpenSCAD 2021 / CGAL for everything: it is what desktop users of 2021 get, and it catches the
              CGAL-only slivers. Use --fast while iterating, the default before committing outputs.

Needs the OpenSCAD skill's scripts (asm.py). They are found under ~/.claude/skills, or set OSCAD_SCRIPTS.
Exit code 0 = everything passed.
"""
import glob, hashlib, os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import bundle_with_lib, make_configurator, flatten_scad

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


FAST = "--fast" in sys.argv
TEXT = re.compile(r"\btext\s*\(|fonts\.scad|arc_text")


def engine_for(scad: Path):
    """native OpenSCAD 2021 (finds the bundled fonts, CGAL) unless --fast and the project uses no text"""
    return "wasm" if FAST and not TEXT.search(scad.read_text()) else "native"


def run_asm(scad: Path, *flags, engine="native"):
    env = dict(os.environ, OSCAD_ENGINE=engine)
    r = subprocess.run([sys.executable, str(asm_py()), scad.name, *flags], cwd=scad.parent, env=env, capture_output=True, text=True, check=False)
    out = r.stdout + r.stderr
    expected = {1: r"(?m)^\S+: (?:EMPTY or failed|NOT WATERTIGHT|NON-MANIFOLD)",
                2: r"(?m)^(?:OVERLAP |\S+: PIECES |CHECK (?:FAIL|\?)|print: )"}
    if r.returncode and (r.stderr.strip() or not re.search(expected.get(r.returncode, r"(?!)"), r.stdout)):
        return f"ERROR: asm.py exited with status {r.returncode}\n{out}"
    return out


def problems(out, allow_empty=()):
    """lines of asm.py output that mean a real problem"""
    bad = []
    lines = out.splitlines()
    for i, l in enumerate(lines):
        if BAD.search(l):
            if "EMPTY or failed" in l and (allow_empty is True or l.split(":")[0].strip() in allow_empty):
                continue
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
MAKERWORLD = {"custombox", "earbuds", "sunglasses", "attachments", "planter"}


def build_outputs(name):
    proj = ROOT / "projects" / name
    scad = proj / f"{name}.scad"
    out = run_asm(scad, "--bundle", "--check", "--brief", engine=engine_for(scad))
    bad = problems(out, allow_empty=True)               # optional parts may be empty in the default build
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
        assigns = [tuple(s.strip() for s in a.split("=", 1)) for a in head.split(";") if a.strip()]
        out.append((head or "(defaults)", assigns, ignore, inside))
    return out


def variant_file(proj: Path, label):
    """the variant's model file; its parts folder (asm.py's cache) has the same stem and stays between runs"""
    return proj / f"_test_{hashlib.sha1(label.encode()).hexdigest()[:10]}.scad"


def run_variant(name, variant):
    label, assigns, ignore, inside = variant
    proj = ROOT / "projects" / name
    src = (proj / f"{name}.scad").read_text()
    tmp = variant_file(proj, label)
    try:
        tmp.write_text(set_params(src, assigns))
        bad = problems(run_asm(tmp, "--check", "--clash", "--brief", engine=engine_for(proj / f"{name}.scad")), allow_empty=True)
        bad = [b for b in bad if not any(w in b for w in ignore.split())]
        for rule in inside:
            bad += containment_problems(proj / f"{tmp.stem}_parts", rule)
    except SystemExit as e:                             # a parameter missing from the model
        bad = [str(e)]
    finally:
        tmp.unlink(missing_ok=True)
    return bad


def tidy_tests(name, variants):
    """remove the cache folders of variants no longer in tests.txt, and leftovers of older build.py versions"""
    proj = ROOT / "projects" / name
    keep = {variant_file(proj, v[0]).stem + "_parts" for v in variants}
    for p in proj.glob("_test*"):
        if p.name not in keep:
            subprocess.run(["rm", "-rf", str(p)])


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    jobs = os.cpu_count() or 2
    if "--jobs" in sys.argv:
        i = sys.argv.index("--jobs")
        jobs = int(sys.argv[i + 1]); args.remove(sys.argv[i + 1])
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
        for label, fut in tests:
            bad = fut.result()
            print(f"  {'FAIL' if bad else 'ok  '} {label}", flush=True)
            for b in bad:
                print(f"       {b}")
            ok &= not bad
    pool.shutdown()
    print("ALL OK" if ok else "PROBLEMS FOUND")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
