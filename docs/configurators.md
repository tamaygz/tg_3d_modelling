# Configurators and releases

Every project has two configurators. Both run the real OpenSCAD in the browser, with the model, every library
file it includes and the fonts embedded: change the settings, look at the result in 3D, download one STL,
all STLs as a zip, or a ready-arranged 3MF.

- **Online:** [tamaygz.github.io/tg_3d_modelling](https://tamaygz.github.io/tg_3d_modelling/), one page per project.
- **Offline:** `projects/<name>/<name>_configurator.html`, a single file that build.py rebuilds; open it in a browser.

## Using them

- Every Customizer section starts collapsed and shows a summary of its values next to its name.
- Pick a **part** to show and export one printable piece. With `part = all`, the **Show parts** checkboxes pick
  any set of parts to show and export together. Both list every part the model can have, also the ones that
  only appear with some settings (a label plate needs a label, a ball joint needs `attach_joint = ball`): picking
  such a part shows nothing until its setting is on. Each project README lists the same parts.
- **All STLs (.zip)** and **Export .3MF** render every part with the current settings (with Show parts ticks: the ticked
  ones), turned for printing. The 3MF is a Bambu Studio project for a P1S in PETG: parts grouped by filament on plates,
  with walls, infill, supports and blockers per part. It takes as long as rendering every part once.
  See [printing.md](printing.md).
- The web OpenSCAD clamps every number to its Customizer range (`// [min:step:max]`). If a value seems stuck, the
  range is too small: the models give sizes generous ranges and warn about the printer bed instead.

## How the exports work

`tools/print_export.js` does everything after rendering (orientation, plates, 3MF, zip) and is inlined in both page kinds:
`make_configurator.py` puts it in the offline page, `make_pages.py` together with `tools/web_export.js` (buttons and
rendering in background workers) in the online pages. The pages ask the model for its `parts` and `print_settings` tables
with the current settings. `python3 tools/check_3mf.py <project>` runs the same code without a browser.

## Animation, wall view and uploads (offline page)

The single-file configurator reads two optional things from the model, evaluated like the `parts` table:

- **Motion tags** on part rows: `move=dx,dy,dz` (a straight move at full travel) and `turn=ax,ay,az,px,py,pz,deg`
  (a turn about axis `a` through point `p`), `orbit=ax,ay,az,px,py,pz,deg,cx,cy,cz` (the point `c` swings round that
  axis and the part moves with it without turning, like the cradle on dispenser_bottle_tray's parallelogram links). The page then shows an animation slider and a Play button that move the
  parts without rendering again; the tags are re-read after each Generate, so they follow the settings.
- A **`configurator` table** of rows: `["animate", "pull"]` (the parameter the slider stands for, 0–1; parts move
  from the value they were rendered at), `["view", "wall"]` (camera with +Y up and +Z out of the wall, for wall-hung models),
  `["upload", "pot_stl", ax, ay, az]` (a file picker for a string parameter: the page moves the STL so that its bounding box's
  `ax ay az` point (`min`, `mid` or `max` per axis) sits at the origin, writes it to `uploads/<param>.stl` and sets the parameter).

The online pages (web-openscad-editor) can do neither, so the workflow also publishes the single-file page of every
model with a `configurator` table as `studio/<name>.html`, and its online page links there. See
`projects/key_holder` for an example.

## Publishing the site

The manual workflow **Web configurators and release** (`.github/workflows/configurators.yml`; Actions → Run
workflow) builds one page per project with [web-openscad-editor](https://github.com/yawkat/web-openscad-editor)
(pinned commit), publishes them on GitHub Pages and creates a
[release](https://github.com/tamaygz/tg_3d_modelling/releases) whose notes link every configurator and its sources,
with an offline copy of the site attached. The live site only changes when the workflow runs, so run it again after
model changes. One-time setup: Settings → Pages → Source = **GitHub Actions**.

The page generator only bundles files reached through bare `include <...>` / `use <...>` lines: no trailing
comment on those lines (`make_pages.py` refuses them). It adds a `show_<part id>` variable per part, so no model
variable may have such a name (build.py checks).

## Trying the site locally

```bash
python3 tools/make_pages.py
# in a web-openscad-editor checkout:
uv run python src/generate.py --config <repo>/build/pages-src/editor.toml --clean-urls --output site
python3 -m http.server -d site
```
