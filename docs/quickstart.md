# Quickstart

Three ways to use the models, from no install at all to changing them yourself.

## 1. Print one: nothing to install

1. Open the [online configurators](https://tamaygz.github.io/tg_3d_modelling/) and pick a project (the
   [main README](../README.md#projects) shows them all with pictures).
2. Open the sections on the left and change the settings. Each section shows a summary of its values while it is
   closed.
3. Pick a **part** (one printable piece), or keep `part = all` and tick the parts you want under **Show parts**.
4. Render, then download the STL and slice it as usual. The project's README has the print notes (orientation,
   material, supports).

No internet at hand? Every project folder has `<name>_configurator.html`: download it and open it in a browser.
Ready-made files for the default settings are in each project's `<name>_print/` folder.

**Print `projects/attachments` first** if you want to hang or stand a model: its test coupon checks that the
snap-in plates fit on your printer.

## 2. Change settings in desktop OpenSCAD

```bash
git clone https://github.com/tamaygz/tg_3d_modelling.git
```

Open `projects/<name>/<name>.scad` in [OpenSCAD](https://openscad.org) (2021.01 or a recent snapshot), show the
Customizer (Window → Customizer), change the settings, then Render (F6) and Export as STL. Keep the folder
structure: the models load their library parts from `lib/`. For MakerWorld's online customizer, the text-free
projects also have a one-file `<name>_makerworld.scad`.

## 3. Change a model

```bash
bash setup_env.sh                          # Linux; macOS / Windows: see docs/building.md
python3 tools/build.py custombox --test    # rebuild outputs and check every test variant
python3 tools/make_screenshots.py custombox  # after a visible change: README pictures
```

Edit the `.scad`, run the build for that project, commit what it writes. Library changes affect every project:
run `python3 tools/build.py all --test`. Details: [building.md](building.md). Starting a new model:
[projects.md](projects.md).
