#!/usr/bin/env python3
"""Write the 3MF and the STL zip a configurator page would export, without a browser, and check them.

    python3 tools/check_3mf.py <project> | all  [name=value ...] [--slice] [--test]

Renders every part with OpenSCAD, runs the pages' own export code (tools/print_export.js) in Node 18+ and writes
build/3mf/<project>.3mf and <project>_stl.zip (git-ignored). Prints the plates and every part's overhang when turned
for printing (area steeper than 45 degrees, in mm2), so a part without support settings that needs them stands out.
Exit code 1 when a loose piece of a part would hang in the air above the plate.
  name=value   a setting of the model for this run, as in tests.txt (strings in quotes: 'style="round"')
  --slice      slice every plate with Bambu Studio's command line (`bambu-studio` on the PATH, or BAMBU_STUDIO) and
               print its time, filament, filament changes and warnings; exit code 1 when a plate cannot be sliced
  --test       every variant in the project's tests.txt instead of the default settings; prints only their problems
"""
import json, os, re, shutil, subprocess, sys, tempfile, zipfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import build, make_configurator, setup_openscad

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "build" / "3mf"
PROFILE = json.loads(make_configurator.PRINT_PROFILE)
SETTINGS = "Metadata/project_settings.config"
NODE = r"""
const X = require(process.argv[2]), fs = require("fs"), j = JSON.parse(fs.readFileSync(process.argv[3], "utf8"));
// loose pieces of an STL that neither stand on the plate nor touch another piece
const floating = (stl) => {
  const n = (stl.length - 84) / 50, d = new DataView(stl.buffer, stl.byteOffset), up = [], box = [], at = new Map();
  const find = i => { while (up[i] !== i) i = up[i] = up[up[i]]; return i };
  for (let t = 0; t < n; t++) {
    const ids = [0, 1, 2].map(k => {
      const p = [0, 1, 2].map(a => Math.round(d.getFloat32(96 + 50 * t + 12 * k + 4 * a, true) * 1e3) / 1e3), key = p.join();
      if (!at.has(key)) { at.set(key, up.length); up.push(up.length); box.push([...p, ...p]) }
      return find(at.get(key));
    });
    up[find(ids[1])] = find(ids[0]); up[find(ids[2])] = find(ids[0]);
  }
  const all = new Map();
  box.forEach((b, i) => { const r = find(i), o = all.get(r); all.set(r, o ? b.map((v, k) => (k < 3 ? Math.min : Math.max)(v, o[k])) : b) });
  const list = [...all.values()], near = (a, b) => [0, 1, 2].every(k => a[k] < b[k + 3] + 0.05 && b[k] < a[k + 3] + 0.05);
  return list.filter(a => a[2] > 0.05 && !list.some(b => b !== a && near(a, b))).length;
};
(async () => {
  const { parts, settings } = X.readEcho(j.echo);
  const have = parts.filter(p => j.stl[p.id]).map(p => ({ ...p, stl: new Uint8Array(fs.readFileSync(j.stl[p.id])) }));
  const arg = { name: j.name, title: j.title, parts: have, settings, profile: j.profile }, r = X.project(arg);
  const save = async (file, files) => fs.writeFileSync(file, Buffer.from(await (await X.zip(files)).arrayBuffer()));
  await save(j.out + ".3mf", r.files);
  const stls = X.stls(have, settings, j.profile), joint = have.filter(p => p.tags.plate).map(p => p.id + ".stl");   // bodies of one object rest on each other
  await save(j.out + "_stl.zip", stls);
  const air = stls.filter(([f, stl]) => !joint.includes(f) && floating(stl)).map(([f]) => f);
  console.log(JSON.stringify({ plates: r.plates, notes: r.notes, parts: r.parts, air }));
})().catch(e => { console.error(e); process.exit(1) });
"""


def scad_run(scad, args):
    return subprocess.run(setup_openscad.cmd() + args + [scad.name], cwd=scad.parent, capture_output=True, text=True)


def export(name, defs):
    scad = ROOT / "projects" / name / f"{name}.scad"
    dargs = [a for d in defs for a in ("-D", d)]
    echo = make_configurator.eval_print(scad, dargs)
    rows, _ = make_configurator.read_print(echo)
    ids = [r[0] for r in rows if r and isinstance(r[0], str) and not r[0].startswith("hw_")]
    OUT.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp:
        def render(i):
            f = Path(tmp) / f"{i}.stl"
            r = scad_run(scad, ["-o", str(f), "--export-format", "binstl", *dargs, "-D", f'part="{i}"'])
            if f.exists() and f.stat().st_size > 84:
                return i, str(f)
            if "top level object is empty" not in r.stderr:
                sys.exit(f"{name}: {i} did not render:\n{r.stderr[-800:]}")
            return i, None                              # a part that these settings do not use
        with ThreadPoolExecutor(os.cpu_count() or 2) as pool:
            stl = {i: f for i, f in pool.map(render, ids) if f}
        job, js = Path(tmp) / "job.json", Path(tmp) / "run.js"
        job.write_text(json.dumps({"name": name, "title": make_configurator.title_of(scad), "echo": echo, "stl": stl, "profile": PROFILE, "out": str(OUT / name)}))
        js.write_text(NODE)
        r = subprocess.run(["node", str(js), str(ROOT / "tools" / "print_export.js"), str(job)], capture_output=True, text=True)
        if r.returncode:
            sys.exit(f"{name}: export failed\n{r.stderr[-2000:]}")
    return OUT / f"{name}.3mf", json.loads(r.stdout)


def with_presets(f: Path, out: Path, profiles: Path):
    """copy of the project with every preset value filled in, as Bambu Studio's window does when it opens the file;
    its command line needs that done already"""
    def load(kind, name):
        j = json.loads((profiles / kind / f"{name}.json").read_text())
        return {**(load(kind, j["inherits"]) if j.get("inherits") else {}), **j}
    with zipfile.ZipFile(f) as z, zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as o:
        proj = json.loads(z.read(SETTINGS))
        full = {**load("machine", PROFILE["printer"]), **load("process", PROFILE["process"])}
        fil = [load("filament", n) for n in proj["filament_settings_id"]]
        for k in {k for x in fil for k in x if isinstance(x[k], list)} - {"compatible_printers", "include"}:
            full[k] = [x[k][0] if k in x else "" for x in fil]
        for n in z.namelist():
            o.writestr(n, z.read(n) if n != SETTINGS else json.dumps({**full, **proj, "inherits": ""}))


def slice_project(f: Path):
    exe = os.environ.get("BAMBU_STUDIO") or shutil.which("bambu-studio")
    if not exe:
        sys.exit("--slice: Bambu Studio not found: put `bambu-studio` on the PATH or set BAMBU_STUDIO")
    profiles = os.environ.get("BAMBU_PROFILES") or next((str(p) for p in Path(exe).resolve().parents[1].glob("**/profiles/BBL")), None)
    if not profiles:
        sys.exit("--slice: set BAMBU_PROFILES to Bambu Studio's resources/profiles/BBL folder")
    ok = True
    with tempfile.TemporaryDirectory() as t:
        tmp = Path(t)
        with_presets(f, tmp / "in.3mf", Path(profiles))
        r = subprocess.run([exe, "--debug", "2", "--slice", "0", "--arrange", "0", "--outputdir", str(tmp), "--export-3mf", "out.3mf", str(tmp / "in.3mf")],
                           capture_output=True, text=True, cwd=tmp)
        if not (tmp / "out.3mf").exists():
            print("   NOT SLICED:", (r.stdout + r.stderr)[-1500:])
            return False
        with zipfile.ZipFile(tmp / "out.3mf") as s:
            info = s.read("Metadata/slice_info.config").decode()
            for k, p in enumerate(re.findall(r"<plate>.*?</plate>", info, re.S), 1):
                val = dict(re.findall(r'key="(\w+)" value="([^"]*)"', p))
                g = s.read(f"Metadata/plate_{k}.gcode").decode(errors="replace") if f"Metadata/plate_{k}.gcode" in s.namelist() else ""
                used = [float(x) for x in re.findall(r'used_g="([\d.]+)"', p)]
                warn = sorted(set(re.findall(r'<warning msg="([^"]*)"', p)))
                ok &= bool(g)
                sup = "; support" if "; FEATURE: Support" in g else ""
                print(f"   sliced plate {k}: {int(val.get('prediction', 0))/3600:.1f} h, {sum(used):.0f} g, {max(0, len(re.findall(r'^M620 S', g, re.M)) - 1)} filament changes{sup}"
                      + (f", warnings: {', '.join(warn)}" if warn else ""))
    return ok


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    defs, names = [a for a in args if "=" in a], [a for a in args if "=" not in a]
    if not names:
        sys.exit(__doc__)
    if names == ["all"]:
        names = sorted(p.name for p in (ROOT / "projects").iterdir() if (p / f"{p.name}.scad").exists() and not p.name.startswith("_"))
    ok = True
    if "--test" in sys.argv:
        for name in names:
            variants, bad = build.test_variants(name), 0
            for label, assigns, _, _ in variants:
                air = export(name, [f"{k}={v}" for k, v in assigns])[1]["air"]
                if air:
                    bad += 1
                    print(f"   IN THE AIR: {label}: {', '.join(air)}", flush=True)
            print(f"== {name}: {len(variants)} variants, {bad} with problems", flush=True)
            ok &= not bad
        sys.exit(0 if ok else 1)
    for name in names:
        f, r = export(name, defs)
        print(f"== {name}: {f.relative_to(ROOT)}, {f.stat().st_size // 1024} kB, {len(r['plates'])} plates", flush=True)
        for p in r["parts"]:
            print(f"   part {p}")
        for k, p in enumerate(r["plates"], 1):
            print(f"   plate {k}: {p['name']}: {len(p['parts'])} objects, {', '.join(p['filaments'])}")
        for n in r["notes"]:
            print("   NOTE:", n)
        for a in r["air"]:
            print("   IN THE AIR:", a)
            ok = False
        if "--slice" in sys.argv:
            ok &= slice_project(f)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
