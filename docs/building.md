# Building and tools

Everything here runs from the repository root. You only need it to change a model or the library; to print, the
[online configurators](https://tamaygz.github.io/tg_3d_modelling/) and the committed print files are enough
(see the [quickstart](quickstart.md)).

## Setup

| System | Command |
|---|---|
| Linux (Debian / Ubuntu) | `bash setup_env.sh`: OpenSCAD 2021, xvfb, fonts, the OpenSCAD skill's helper v2.4.0, an isolated Python environment and the fast OpenSCAD snapshot. Uses `apt-get`, so it needs permission to install packages. Run builds with `~/.local/share/tg_3d_modelling/build-venv/bin/python` afterwards. |
| macOS | install OpenSCAD and Python, then `python3 tools/setup_openscad.py` once (no setup script). |
| Windows | install Git, Python and OpenSCAD first, then run `./setup_env.ps1` (see below). |
| Claude Code on the web | the cloud environment's setup script runs `python3 tools/setup_openscad.py`. |

`build.py` uses the OpenSCAD skill's `asm.py` (found under `~/.claude/skills`, or set `OSCAD_SCRIPTS`).

On Windows:

```powershell
./setup_env.ps1
$env:PATH = 'C:\Program Files\OpenSCAD;C:\Program Files\Git\usr\bin;' + $env:PATH
$env:OSCAD_SCRIPTS = "$HOME\.claude\skills\openscad-skill\openscad\scripts"
& "$env:LOCALAPPDATA\tg_3d_modelling\build-venv\Scripts\python.exe" tools/build.py scoreboard --test
```

Adjust the paths if OpenSCAD or Git is installed elsewhere.

## The one command

```bash
python3 tools/build.py <project> [<project> ...] --test     # or: all
```

After any change to a model or the library. It rebuilds the project's parts, print files, 3D viewer, bundle (with
the library files) and configurator, removes old bundles, writes the one-file MakerWorld model where the project has
one, and checks every variant in its `tests.txt`: no errors, no failed checks, every part one watertight piece, no
overlaps deeper than 0.05 mm, and the `inside` layout rules. `python3 tools/build.py --help` lists every option.

A full `all` run takes a long time (up to about two hours): rebuild only the projects whose model changed, and
`all` after a library change.

**Speed.** `build.py` renders with the pinned OpenSCAD snapshot from `tools/setup_openscad.py` (Manifold engine)
when it is installed, and falls back to the installed OpenSCAD 2021 (CGAL, many times slower) otherwise. The outputs
and all test variants run side by side (`--jobs N`, default: the number of CPUs), and each test variant keeps its
rendered parts between runs (`projects/_test_<name>/`, git-ignored), so a re-run only renders what changed.
A line ending in "the render died" means OpenSCAD was stopped, usually for lack of memory: run again with `--jobs 1`.
`--engine cgal` builds with the installed OpenSCAD 2021: worth a run before a release, as that is what desktop
users of 2021 get. The other tools that render (`make_screenshots.py` with `render`, `make_showcase_3mf.py`,
`flatten_scad.py --verify`) use the snapshot too when it is installed.

## All tools

| Command | What it does |
|---|---|
| `python3 tools/build.py <project> --test` | the one command after any change (above) |
| `python3 tools/make_screenshots.py <project> \| lib \| all` | renders the README pictures listed in `shots.txt` (library pictures from `lib/examples/*.scad`) |
| `python3 tools/make_cheatsheet.py <project>` | draws `images/<project>_cheatsheet.png`: views with an arrow per setting (the model's `cheatsheet_views` / `cheatsheet` tables) and every setting's description; the configurator pages link it. Needs `xvfb-run` + OpenSCAD, trimesh, matplotlib, Pillow (Linux / web / CI, like the screenshots) |
| `python3 tools/make_marketing.py [page]` | renders the marketing pictures in `marketing/images/` from the current models (see [`marketing/`](../marketing)) |
| `python3 tools/make_showcase_3mf.py` | `marketing/showcase.3mf`: a Bambu Studio project with five demo plates |
| `python3 tools/flatten_scad.py projects/<name>/<name>.scad [--verify]` | one-file copy of a model with its library inlined (`<name>_makerworld.scad`, for MakerWorld's customizer); build.py does it for the projects in its `MAKERWORLD` set |
| `python3 tools/make_configurator.py projects/<name>/<name>.scad` | only rebuilds the single-file configurator (for example after a change to `tools/configurator_template.html`) |
| `python3 tools/check_3mf.py <project> \| all [name=value ...] [--slice] [--test]` | writes the 3MF and STL zip a configurator page exports to `build/3mf/` and lists parts, overhangs and plates; `--slice` slices them with Bambu Studio ([printing.md](printing.md)). Needs Node 18+ |
| `python3 tools/make_pages.py` | stages every project for the online configurator site ([configurators.md](configurators.md)) |
| `python3 tools/svg_to_scad.py art.svg out.scad --prefix XX` | converts SVG artwork into exact OpenSCAD polygons |
| `python3 tools/artfit.py overlay exported.svg reference.png out.png` | compares a model's 2D output with reference artwork |
| `python3 tools/prepare_font.py SRC.ttf lib/fonts/OUT.ttf --family NAME` | subsets and hints a font for `lib/fonts/` |
| `python3 tools/font_metrics.py` | regenerates the font width tables after adding a font |
| `python3 tools/setup_openscad.py` | installs the pinned OpenSCAD snapshot with the Manifold engine (Linux x86_64, macOS, Windows) |
| `bash setup_env.sh` / `./setup_env.ps1` | installs the build toolchain on Linux / the build helper on Windows |

## What build.py writes

Commit what it writes (print files, viewer, configurator, MakerWorld file). Git ignores the parts folders
(`<name>_parts/`), the bundle zips and the test caches.
