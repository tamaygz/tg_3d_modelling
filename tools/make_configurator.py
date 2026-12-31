#!/usr/bin/env python3
"""Build a standalone browser configurator for a parametric OpenSCAD model.

    python3 tools/make_configurator.py projects/<name>/<name>.scad

Writes projects/<name>/<name>_configurator.html. The page embeds the model, every file it
includes/uses (shared lib/ files, .ttf fonts) and runs the real OpenSCAD (WebAssembly, loaded from
a CDN) in the browser, so the preview always matches the .scad. Re-run after editing the model or lib/.

What it reads from the .scad (OpenSCAD Customizer conventions, so the built-in Customizer works too):
  * sections: `/* [Section name] */`. Reading stops at `/* [Hidden] */` (or `// derived`, or the
    first module/function/parts table). Older `// ---- Section ----` headings also work.
  * parameters: `name = value;` with the description on the `//` line(s) just above, and an
    optional trailing `// [a, b, c]` (dropdown) or `// [min:step:max]` (number limits).
    A trailing comment without brackets is used as the description. `part` and `$` variables are skipped.
  * parts: the `parts = [ ["id","Label","note",[dx,dy,dz],"#colour", ...], ... ]` table, if present.
    Each part is rendered separately with -D part="id". Without a table the whole model is one part.
    A part row may carry `move=dx,dy,dz` (shift at full motion) and `turn=ax,ay,az,px,py,pz,deg` (turn about an axis
    through a pivot at full motion) and `orbit=ax,ay,az,px,py,pz,deg,cx,cy,cz` (the point c swings round that axis, the part
    shifts with it without turning: a parallelogram's coupler) tags: the page then moves the rendered parts without rendering again.
  * extras: an optional `configurator` table in the model (after its parameters), rows of
      ["animate", "<parameter>"]   a 0..1 parameter whose motion the move= / turn= tags describe: the page gets a
                                   slider and a play button that animate the parts (no re-render)
      ["view", "wall"]             the model is in a wall frame (Y up, Z out of the wall): the camera looks at its front
      ["upload", "<parameter>", "min|mid|max|keep", x3]   a string parameter that names an STL file: the page gets a
                                   file picker; the file is moved so the given side of its bounding box (x, y, z) is
                                   at 0 and handed to OpenSCAD as uploads/<parameter>.stl
      ["upload", "<parameter>", "svg", "", ""]   the same for an SVG file, handed over unchanged as uploads/<parameter>.svg
"""
import base64, json, re, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import setup_openscad

OPENSCAD_JS = "https://cdn.jsdelivr.net/npm/openscad-wasm-prebuilt@1.2.0/dist/openscad.js"
THREE = "https://cdn.jsdelivr.net/npm/three@0.160.0"
TEMPLATE = (Path(__file__).parent / "configurator_template.html").read_text()
PRINT_JS = (Path(__file__).parent / "print_export.js").read_text()        # zip and 3MF exports
PRINT_PROFILE = (Path(__file__).parent / "print_profile.json").read_text()  # printer, filaments, allowed settings
# what the exports need from the model as it is set now; print_export.js reads the line back
PRINT_ECHO = "echo(PRINT_JSON=[parts, is_undef(print_settings) ? [] : print_settings]);"
SUMMARY_JS = (Path(__file__).parent / "section_summary.js").read_text()   # collapsed-section hints


def repo_root(start: Path) -> Path:
    for d in [start, *start.parents]:
        if (d / "lib").is_dir() and (d / "CLAUDE.md").exists():
            return d
    return start


def collect_files(main: Path, root: Path):
    files, todo = {}, [main.resolve()]
    while todo:
        f = todo.pop()
        rel = f.relative_to(root).as_posix()
        if rel in files:
            continue
        if f.suffix.lower() in (".ttf", ".otf", ".stl", ".png"):
            files[rel] = {"b64": base64.b64encode(f.read_bytes()).decode()}
            continue
        text = f.read_text()
        files[rel] = {"text": text}
        refs = [m.group(1) for m in re.finditer(r"^\s*(?:include|use)\s*<([^>]+)>", text, re.M)]
        refs += [m.group(1) for m in re.finditer(r'import\s*\(\s*(?:file\s*=\s*)?"([^"]+)"', text)]   # SVG/DXF/STL artwork
        for ref in refs:
            dep = (f.parent / ref).resolve()
            if root not in dep.parents:
                sys.exit(f"refusing to embed {ref}: outside {root}")
            if not dep.exists():
                sys.exit(f"missing dependency {dep}")
            todo.append(dep)
    return files


def parse_options(spec):
    """'[a, b, c]' -> ('select', [...]); '[0:1:10]' or '[0:10]' -> ('range', [min, step, max])"""
    body = spec.strip()[1:-1]
    if re.fullmatch(r"\s*-?[\d.]+\s*(:\s*-?[\d.]+\s*){1,2}", body):
        n = [float(v) for v in body.split(":")]
        return ("range", [n[0], n[1], n[2]] if len(n) == 3 else [n[0], None, n[1]])
    vals = [v.strip().strip('"') for v in body.split(",") if v.strip()]
    return ("select", [v.split(":")[0] for v in vals])   # Customizer also allows value:label


def parse_params(text):
    params, section, desc = [], "Parameters", []
    for line in text.splitlines():
        s = line.strip()
        if re.match(r"/\*\s*\[\s*Hidden\s*\]\s*\*/", s, re.I) or re.match(r"//\s*derived", s) \
                or re.match(r"(module|function)\s", s) or re.match(r"(parts|checks|travel|report)\s*=", s):
            break
        h = re.match(r"/\*\s*\[\s*(.+?)\s*\]\s*\*/", s) or re.match(r"//\s*-{2,}\s*(.+?)\s*-{2,}\s*$", s)
        if h:
            section = h.group(1)[:1].upper() + h.group(1)[1:]
            desc = []
            continue
        if s.startswith("//"):
            desc.append(s[2:].strip())
            continue
        m = re.match(r"^([A-Za-z_]\w*)\s*=\s*(.+?);\s*(?://\s*(.*))?$", s)
        if not m:
            desc = []
            continue
        name, raw, trail = m.group(1), m.group(2).strip(), (m.group(3) or "").strip()
        comment, opts = " ".join(desc), None
        desc = []
        if name == "part":
            continue
        om = re.match(r"^(\[[^\]]*\])\s*(.*)$", trail)
        if om:
            opts = parse_options(om.group(1))
            comment = comment or om.group(2)
        elif trail:
            comment = comment or trail
        if raw in ("true", "false"):
            kind = "bool"
        elif re.fullmatch(r"-?\d+(\.\d+)?", raw):
            kind = "number"
        elif re.fullmatch(r'"[^"]*"', raw):
            kind = "string"
        else:
            kind = "expr"
        p = {"name": name, "raw": raw, "type": kind, "comment": comment, "section": section}
        if opts and opts[0] == "select":
            p["options"] = opts[1]
        elif opts and opts[0] == "range":
            p["range"] = opts[1]
        params.append(p)
    return params


def eval_parts(scad: Path):
    """Ask OpenSCAD for the evaluated `parts` table (works when the table is built with expressions)."""
    import json as _json, subprocess, tempfile
    tmp = scad.with_name("_parts_probe.scad")
    # $all_parts: the model and the library then list parts that only exist with some settings too (label plate,
    # slide track, fin, ball joint): the configurators offer every part a model can have
    tmp.write_text(f'$all_parts = true;\ninclude <{scad.name}>\necho(PARTS_JSON=parts);\n')
    try:
        out = subprocess.run(setup_openscad.cmd(render=False) + ["-o", str(tmp.with_suffix(".echo")), "-D", 'part="__none__"', str(tmp)],
                             capture_output=True, text=True, timeout=300)
        txt = out.stdout + out.stderr
        echo = tmp.with_suffix(".echo")
        if echo.exists():
            txt += echo.read_text(); echo.unlink()
        m = re.search(r"PARTS_JSON = (\[.*\])\s*$", txt, re.M)
        if not m:
            return None
        rows = _json.loads(m.group(1).replace("undef", "null"))
    except Exception:
        return None
    finally:
        tmp.unlink(missing_ok=True)
    parts, pal = [], ["#9aa4ad", "#c9a13b", "#7a2e1c", "#3f6f8f", "#555555"]
    for r in rows:
        if not r or not isinstance(r[0], str) or r[0].startswith("hw_"):
            continue
        vec = r[3] if len(r) > 3 and isinstance(r[3], list) else [0, 0, 0]
        col = r[4] if len(r) > 4 and isinstance(r[4], str) and r[4].startswith("#") else pal[len(parts) % len(pal)]
        p = {"id": r[0], "label": r[1] if len(r) > 1 and r[1] else r[0], "color": col, "explode": [float(v) for v in vec],
             "note": r[2] if len(r) > 2 and isinstance(r[2], str) else ""}
        for t in r[5:]:                                   # motion tags for the page's animation
            m2 = re.fullmatch(r"(move|turn|orbit)=([-\d.e,\s]+)", t) if isinstance(t, str) else None
            if m2:
                p.setdefault("motion", {})[m2.group(1)] = [float(v) for v in m2.group(2).split(",")]
        parts.append(p)
    return parts


def eval_print(scad: Path, args=(), all_parts=False):
    """OpenSCAD's echo of the evaluated `parts` and `print_settings` tables (args: -D settings of the model)"""
    import subprocess, tempfile
    with tempfile.TemporaryDirectory() as tmp:           # own folder: several checks of one project can run at once
        probe, echo = Path(tmp) / "probe.scad", Path(tmp) / "probe.echo"
        probe.write_text(("$all_parts = true;\n" if all_parts else "") + f"include <{scad.resolve().as_posix()}>\n{PRINT_ECHO}\n")
        r = subprocess.run(setup_openscad.cmd(render=False) + ["-o", str(echo), *args, "-D", 'part="__none__"', str(probe)],
                           capture_output=True, text=True, timeout=300)
        out = r.stderr + (echo.read_text() if echo.exists() else "")
    if "PRINT_JSON = [" not in out:
        raise SystemExit(f"{scad.name}: the parts and print_settings tables could not be read:\n{out[-800:]}")
    return out


def read_print(echo):
    """(parts rows, print_settings rows) from eval_print()'s output"""
    return json.loads(re.search(r"PRINT_JSON = (\[.*\])", echo).group(1).replace("undef", "null"))


def check_print(scad: Path):
    """problems in the model's `print_settings` table: a typo there would silently print with the defaults"""
    P = json.loads(PRINT_PROFILE)
    parts, rows = read_print(eval_print(scad, all_parts=True))
    ids, known, bad = [r[0] for r in parts if r], P["export_keys"] + P["object_keys"] + P["part_keys"], []
    vec = lambda v: isinstance(v, list) and len(v) == 3 and all(isinstance(x, (int, float)) for x in v)
    for r in rows:
        if not (isinstance(r, list) and r and isinstance(r[0], str)):
            bad.append(f"row without part ids: {r}"); continue
        for g in r[0].split():
            if not any(re.fullmatch(re.escape(g).replace(r"\*", ".*"), i) for i in ids):
                bad.append(f"no part is called {g!r}")
        area = len(r) > 2 and isinstance(r[2], list)
        if area and not (r[1] in ("modify", "block", "enforce") and len(r) > 3 and vec(r[2]) and vec(r[3]) and min(r[3]) > 0):
            bad.append(f"{r[0]}: a box is [\"modify\" | \"block\" | \"enforce\", [x, y, z], [w, d, h]], not {r[1:4]}")
        for x in r[4:] if area else r[1:]:
            k, eq, v = x.partition("=") if isinstance(x, str) else ("", "", "")
            if not eq or k not in (P["part_keys"] if area else known):
                bad.append(f"{r[0]}: unknown setting {x!r} (tools/print_profile.json lists them)")
            elif k == "filament" and v not in P["filaments"]:
                bad.append(f"{r[0]}: unknown filament {v!r}")
            elif k == "color" and not re.fullmatch(r"#[0-9a-fA-F]{6}", v):
                bad.append(f"{r[0]}: color must be #rrggbb, not {v!r}")
    return bad


def eval_extras(scad: Path):
    """The model's optional `configurator` table (animation, wall view, STL uploads) as a dict."""
    import json as _json, subprocess
    if not re.search(r"^configurator\s*=", scad.read_text(), re.M):
        return {}
    tmp = scad.with_name("_cfg_probe.scad")
    tmp.write_text(f'include <{scad.name}>\necho(CFG_JSON=configurator);\n')
    try:
        out = subprocess.run(setup_openscad.cmd(render=False) + ["-o", str(tmp.with_suffix(".echo")), "-D", 'part="__none__"', str(tmp)],
                             capture_output=True, text=True, timeout=300)
        txt = out.stdout + out.stderr
        echo = tmp.with_suffix(".echo")
        if echo.exists():
            txt += echo.read_text(); echo.unlink()
        m = re.search(r"CFG_JSON = (\[.*\])\s*$", txt, re.M)
        rows = _json.loads(m.group(1)) if m else []
    except Exception:
        rows = []
    finally:
        tmp.unlink(missing_ok=True)
    cfg = {"uploads": {}}
    for r in rows:
        if r and r[0] in ("animate", "view") and len(r) > 1:
            cfg[r[0]] = r[1]
        elif r and r[0] == "upload" and len(r) > 4:
            cfg["uploads"][r[1]] = r[2:5]
    return cfg


README_START, README_END = "<!-- parts: written by tools/make_configurator.py -->", "<!-- /parts -->"


def readme_parts(scad: Path, parts):
    """Refresh the parts table between the README markers from the evaluated `parts` table, so the README lists the
    same parts as the configurators."""
    readme = scad.with_name("README.md")
    text = readme.read_text() if readme.exists() else ""
    if README_START not in text or README_END not in text:
        return
    rows = [f"| {p['label']} | `{p['id']}` | {p.get('note') or '-'} |" for p in parts if p["id"] != "all"]
    table = "\n".join([README_START, "| Part | id | Material |", "|---|---|---|", *rows, README_END])
    a, rest = text.split(README_START, 1)
    new = a + table + rest.split(README_END, 1)[1]
    if new != text:
        readme.write_text(new)


def parse_parts(text):
    m = re.search(r"^parts\s*=\s*\[(.*?)^\];", text, re.M | re.S)
    if not m:
        return [{"id": "all", "label": "Model", "color": "#9aa4ad", "explode": [0, 0, 0]}]
    parts, pal = [], ["#9aa4ad", "#c9a13b", "#7a2e1c", "#3f6f8f", "#555555"]
    for row in re.finditer(r'\[\s*"([^"]+)"\s*(?:,\s*"([^"]*)")?\s*(?:,\s*"[^"]*")?\s*(?:,\s*\[([^\]]*)\])?\s*(?:,\s*"(#[0-9a-fA-F]{3,8})")?', m.group(1)):
        pid, label, vec, col = row.groups()
        if pid.startswith("hw_"):
            continue
        try:
            ex = [float(v) for v in (vec or "0,0,0").split(",")]
        except ValueError:
            ex = [0, 0, 0]
        parts.append({"id": pid, "label": label or pid, "color": col or pal[len(parts) % len(pal)], "explode": ex})
    return parts


def show_clashes(text, parts):
    """Derived model variables named like the web page's per-part "Show parts" checkboxes (show_<part id>, added
    by make_pages.py): the later assignment hides the checkbox and the web build fails with "Parameter metadata
    'show_...' not found". A Customizer setting of that name is fine (snooker_guide's show_plate): the checkbox
    and the setting become one parameter."""
    params = {p["name"] for p in parse_params(text)}
    return [f"show_{p['id']}" for p in parts if p["id"] != "all" and f"show_{p['id']}" not in params
            and re.search(rf"^\s*show_{re.escape(p['id'])}\s*=", text, re.M)]


def cheat_link(scad):
    """Link to the settings cheatsheet (tools/make_cheatsheet.py) when the project has one."""
    img = scad.parent / "images" / f"{scad.stem}_cheatsheet.png"
    if not img.exists():
        return ""
    url = f"https://github.com/tamaygz/tg_3d_modelling/blob/main/{img.relative_to(repo_root(scad)).as_posix()}"
    return f' <a class="sub" href="{url}" target="_blank" rel="noopener">settings cheatsheet</a>'


def title_of(scad: Path) -> str:
    first = scad.read_text().splitlines()[0]
    return re.sub(r"^//\s*", "", first) if first.startswith("//") else scad.stem


def build(scad):
    scad = Path(scad)
    text = scad.read_text()
    title = title_of(scad)
    root = repo_root(scad.resolve().parent)
    model = {
        "name": scad.stem,
        "main": scad.resolve().relative_to(root).as_posix(),
        "title": title,
        "files": collect_files(scad, root),
        "params": parse_params(text),
        "parts": eval_parts(scad) or parse_parts(text),
        "config": eval_extras(scad),
    }
    html = TEMPLATE.replace("__MODEL_JSON__", json.dumps(model).replace("</", "<\\/")) \
                   .replace("__SUMMARY_JS__", SUMMARY_JS) \
                   .replace("__PRINT_JS__", PRINT_JS).replace("__PRINT_PROFILE__", PRINT_PROFILE).replace("__PRINT_ECHO__", PRINT_ECHO).replace("__OPENSCAD_JS__", OPENSCAD_JS).replace("__THREE__", THREE) \
                   .replace("__PAGE_TITLE__", scad.stem.replace("_", " ").title() + " Configurator") \
                   .replace("__CHEAT_LINK__", cheat_link(scad))
    clash = show_clashes(text, model["parts"])
    if clash:
        raise SystemExit(f"{scad.name}: rename {', '.join(clash)}: the web configurator adds a variable of that name per part")
    bad = check_print(scad)
    if bad:
        raise SystemExit(f"{scad.name}: print_settings: " + "; ".join(bad))
    if not re.search(r"^print_settings\s*=", scad.read_text(), re.M):
        print(f"WARNING: {scad.name} has no print_settings table: its 3MF uses the defaults (docs/printing.md)")
    out = scad.with_name(scad.stem + "_configurator.html")
    out.write_text(html)
    readme_parts(scad, model["parts"])
    print(f"{out}: {len(model['params'])} parameters, {len(model['parts'])} parts, "
          f"{len(model['files'])} embedded files, {out.stat().st_size // 1024} kB")
    return out


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    build(sys.argv[1])


if __name__ == "__main__":
    main()
