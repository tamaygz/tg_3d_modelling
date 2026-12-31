#!/usr/bin/env python3
"""Prepare the web configurator site (yawkat/web-openscad-editor) for every project.

    python3 tools/make_pages.py --out build/pages-src [--repo-url URL] [--ref SHA] [--only name,name]

Writes a staging copy of the models and the library (same layout as the repo, so `../../lib/...` includes resolve)
plus an `editor.toml` for web-openscad-editor. The generator then bundles each model, every lib file it includes
and the bundled fonts into a static site: one self-contained configurator page per project.

What is prepared for each project (a folder under projects/ with <name>/<name>.scad, names starting with _ skipped):
  * `part = "all";` gets a dropdown of the project's parts, so single parts can be shown and exported, and a
    "Show parts" section with one checkbox per part (shown with part = all) to show / export any set of them;
  * coloured preview (parts are coloured by pick() from the `parts` table);
  * a description with links to the project's source, README and print files;
  * export file names like <name>-<part>.stl;
  * buttons for all parts as a zip of STLs and as a Bambu Studio project (web_export.js, print_export.js).
Also writes `projects.json` (name, title, page, source links) for the release notes.
Needs `openscad` on the PATH to read generated parts tables (falls back to a plain-text parse).
"""
import argparse, json, re, shutil, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import make_configurator

ROOT = Path(__file__).resolve().parent.parent
# pinned OpenSCAD snapshot used by the generator (AppImage for parameter extraction, WASM for the pages)
OPENSCAD_VERSION = "2026.01.19"
# site and release-notes order, the same as the projects list in README.md; other projects follow alphabetically
ORDER = ["pattern_gallery", "attachments", "attachment_slide_rail", "custombox", "earbuds", "sunglasses", "planter",
         "ashtray", "key_holder", "scoreboard", "firework_burst_lamp", "led_kit", "snooker_guide", "bolavuit_logo"]


# Sections start collapsed (tab-metadata `collapsed = true`); this script puts a summary of each section's current
# values next to its name and keeps it up to date. Injected through the generator's [project] head-extra.
HEAD_EXTRA = """<style>
h3.group-header { display: flex; align-items: baseline; white-space: nowrap }
h3.group-header .collapse-indicator { flex: none; align-self: center }
.group-header .cfg-sum { font-size: .55em; font-weight: 400; color: var(--bs-secondary-color); margin-left: .7em;
  flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis }
.group-header:not(.collapsed) .cfg-sum { display: none }
</style>
<script>
""" + (Path(__file__).parent / "section_summary.js").read_text() + """
(function () {
  function value(el) {
    const ins = [...document.querySelectorAll('.customizer[attr-name="' + el.getAttribute("attr-name") + '"]')];
    if (el.type === "checkbox") return el.checked;
    if (el.tagName === "SELECT") return el.options[el.selectedIndex] ? el.options[el.selectedIndex].text : el.value;
    const num = (i) => i.type === "number" && i.value !== "" && isFinite(i.value) ? String(Number(i.value)) : i.value;
    return ins.length > 1 ? ins.map(num).join(" x ") : num(el);
  }
  function update() {
    for (const box of document.querySelectorAll('div.collapse[id^="collapse-"]')) {
      const h = document.querySelector('.group-header[data-bs-target="#' + box.id + '"]');
      if (!h) continue;
      const seen = new Set(), items = [];
      for (const el of box.querySelectorAll(".customizer")) {
        const name = el.getAttribute("attr-name");
        if (seen.has(name)) continue;
        seen.add(name);
        const wrap = el.closest("[data-display-condition]");
        if (wrap && wrap.style.display === "none") continue;
        const g = el.closest(".customizer-group");
        items.push({ name: name, value: value(el), changed: !!(g && g.classList.contains("is-modified")) });
      }
      let sp = h.querySelector(".cfg-sum");
      if (!sp) { sp = document.createElement("span"); sp.className = "cfg-sum"; h.appendChild(sp); }
      const s = sectionSummary(items);
      sp.textContent = s.text; sp.title = s.title;
    }
  }
  let t = 0;
  const later = () => { clearTimeout(t); t = setTimeout(update, 50); };
  document.addEventListener("DOMContentLoaded", () => {
    update();
    document.addEventListener("input", later); document.addEventListener("change", later);
    // values set from the URL, a profile or a reset button change the is-modified classes and display styles
    new MutationObserver(later).observe(document.getElementById("pane-right") || document.body,
      { subtree: true, attributes: true, attributeFilter: ["class", "style"] });
  });
})();
// The editor prints "Other generators:" as loose links that its flex row puts one per line: move them into one
// line under the source links, separated by " · ", the current page in bold
document.addEventListener("DOMContentLoaded", () => {
  const pane = document.getElementById("pane-right"), links = document.querySelector(".cfg-links");
  if (!pane || !links) return;
  const w = document.createTreeWalker(pane, NodeFilter.SHOW_TEXT);
  let label = null;
  while (w.nextNode()) if (w.currentNode.nodeValue.includes("Other generators:")) { label = w.currentNode; break; }
  if (!label) return;
  const items = [];
  for (let n = label.nextSibling; n; ) {
    const next = n.nextSibling;
    if (n.nodeType === 1 && (n.tagName === "A" || n.tagName === "STRONG")) items.push(n);
    else if (!(n.nodeType === 3 && /^[\\s,]*$/.test(n.nodeValue))) break;
    else n.remove();
    n = next;
  }
  label.remove();
  const line = document.createElement("span");
  line.className = "cfg-others";
  line.append(document.createElement("br"), "Other generators: ");
  items.forEach((el, i) => { if (i) line.append(" · "); line.append(el); });
  links.append(line);
});
</script>
<script>
""" + make_configurator.PRINT_JS + "const PRINT_PROFILE = " + make_configurator.PRINT_PROFILE + ";\n" + (Path(__file__).parent / "web_export.js").read_text() + "</script>"


def sections_of(text: str):
    """Customizer tab names in the order OpenSCAD reads them ("Parameters" = settings before the first one)."""
    names = ["Parameters"] + [m.group(1).strip() for m in re.finditer(r"/\*\s*\[([^\]]+)\]\s*\*/", text)]
    return [n for i, n in enumerate(names) if n not in names[:i] and n.lower() != "hidden"]


def toml_str(s: str) -> str:
    return json.dumps(s)            # JSON string escaping is valid for TOML basic strings


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="build/pages-src")
    ap.add_argument("--repo-url", default="https://github.com/tamaygz/tg_3d_modelling")
    ap.add_argument("--ref", default="main", help="commit or branch the source links point to")
    ap.add_argument("--only", default="", help="comma-separated project names (default: all)")
    a = ap.parse_args()
    out = Path(a.out).resolve()
    if out.exists():
        shutil.rmtree(out)
    (out / "projects").mkdir(parents=True)
    shutil.copytree(ROOT / "lib", out / "lib", ignore=shutil.ignore_patterns("README.md", "*.txt", "examples"))

    only = [n for n in a.only.split(",") if n]
    names = sorted((p.name for p in (ROOT / "projects").iterdir()
                    if (p / f"{p.name}.scad").exists() and not p.name.startswith("_") and (not only or p.name in only)),
                   key=lambda n: (ORDER.index(n) if n in ORDER else len(ORDER), n))
    toml = ["# generated by tools/make_pages.py", "[project]",
            'name = "tg_3d_modelling configurators"', f"uri = {toml_str(a.repo_url)}", "",
            f"head-extra = {toml_str(HEAD_EXTRA)}", "",
            "[openscad]", f'version = "{OPENSCAD_VERSION}"', 'font-source = "system"', ""]
    info = []
    for name in names:
        src = ROOT / "projects" / name / f"{name}.scad"
        parts = make_configurator.eval_parts(src) or make_configurator.parse_parts(src.read_text())
        ids = [p["id"] for p in parts if p["id"] != "all"]
        clash = make_configurator.show_clashes(src.read_text(), parts)
        if clash:
            sys.exit(f"{name}: rename {', '.join(clash)}: the page adds a \"Show parts\" variable of that name per part")
        # "Show parts": one checkbox per part (shown while part = all); pick() and attach_all() skip parts switched
        # off through $shown, so the preview and the exported STL hold exactly the ticked parts
        label = {p["id"]: p.get("label") or p["id"] for p in parts}
        show = (["", "/* [Show parts] */"] +
                [l for i in ids for l in (f"// show the {label[i].lower()} (part = all)", f"show_{i} = true;")] +
                ["$shown = [" + ", ".join(f'["{i}", show_{i}]' for i in ids) + "];", ""])
        text, n = re.subn(r'^part\s*=\s*"all";.*$', lambda m: 'part = "all"; // [' + ", ".join(["all"] + ids) + "]\n" + "\n".join(show),
                          src.read_text(), count=1, flags=re.M)
        if n != 1:
            sys.exit(f"{name}: no `part = \"all\";` line")
        bad = [l for l in text.splitlines() if re.match(r"\s*(include|use)\s*<[^>]+>\s*\S", l)]
        if bad:
            sys.exit(f"{name}: include/use lines must not have trailing text (the web export skips them): {bad[0]}")
        problems = make_configurator.check_print(src)
        if problems:
            sys.exit(f"{name}: print_settings: " + "; ".join(problems))
        # the page's zip / 3MF export asks for these tables with part = "__print__" (no geometry: only the echo)
        text += f'\nif (part == "__print__") {make_configurator.PRINT_ECHO}\n'
        dst = out / "projects" / name
        dst.mkdir()
        (dst / f"{name}.scad").write_text(text)
        tree = f"{a.repo_url}/tree/{a.ref}/projects/{name}"
        title = make_configurator.title_of(src)
        desc = (f"<p>{title}</p><p>Pick a <b>part</b> to show and export a single printable piece; "
                f"<i>all</i> shows the assembly. <b>All STLs (.zip)</b> and <b>Export .3MF</b> hold every part ticked under Show parts, "
                f"turned for printing; the .3MF is a Bambu Studio project with plates and print settings (P1S, PETG).</p>"
                f'<p class="cfg-links"><a href="{tree}">Source and README</a> · <a href="{tree}/{name}_print">print files</a> · '
                f'<a href="{a.repo_url}/tree/{a.ref}/lib">shared library</a>'
                + (f' · <a href="{a.repo_url}/blob/{a.ref}/projects/{name}/images/{name}_cheatsheet.png">settings cheatsheet</a>'
                   if (src.parent / "images" / f"{name}_cheatsheet.png").exists() else "") + '</p>')
        if re.search(r"^configurator\s*=", text, flags=re.M):
            # this page cannot animate or take uploads: the workflow publishes the single-file configurator too
            desc += (f'<p><b><a href="studio/{name}.html">Open the studio page</a></b> to play the animation '
                     f'and load your own STL files.</p>')
        toml += ["[[model]]", f'file = "projects/{name}/{name}.scad"', 'preview-style = "colors"',
                 f"description-extra-html = {toml_str(desc)}",
                 "export-file-stem = {js = " + toml_str(f"'{name}-' + part") + "}", "",
                 "[model.param-metadata.part]",
                 'description-html = "Which part to show and export (all = the whole assembly)"', "",
                 '[model.tab-metadata."Show parts"]',
                 "collapsed = true",
                 'description-html = "With part = all: tick the parts to show and to export together."', ""]
        for sec in sections_of(text):
            if sec != "Show parts":
                toml += [f"[model.tab-metadata.{toml_str(sec)}]", "collapsed = true", ""]
        for i in ids:
            toml += [f"[model.param-metadata.show_{i}]", "display-condition = {js = \"part == 'all'\"}", ""]
        info.append({"name": name, "title": title, "page": name, "source": tree, "parts": ids})
        print(f"{name}: {len(ids)} parts")
    (out / "editor.toml").write_text("\n".join(toml))
    (out / "projects.json").write_text(json.dumps(info, indent=1))
    print(f"staged {len(names)} projects in {out}")


if __name__ == "__main__":
    main()
