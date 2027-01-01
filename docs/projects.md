# Project layout and adding a project

## What a project folder holds

Every project in `projects/<name>/` holds the same things:

| File | What it is |
|---|---|
| `<name>.scad` | the model; all settings at the top, in OpenSCAD Customizer format |
| `README.md` | what it is, its settings, recipes and print notes, starting with its pictures and the link to its online configurator |
| `<name>_configurator.html` | the configurator as a single file: open it in a browser, no install |
| `<name>_makerworld.scad` | (text-free projects) the model and its library in one file, for MakerWorld's customizer |
| `<name>_print/` | print-ready files, oriented for the bed (STL, multi-colour 3MF) |
| `<name>.html` | 3D viewer of the default build |
| `<name>_log.md` | design log: decisions, fixes, print feedback, open questions |
| `tests.txt` | parameter variants that are built and checked automatically |
| `shots.txt`, `images/` | the pictures in the README and how to render them again |
| `<name>_parts/`, `<name>_<rev>.zip` | parts as modelled and a bundle with the library: built locally, not committed |

## The model file

A model follows the order of [`projects/_template/`](../projects/_template):

1. `include <../../lib/core.scad>` and `use` lines for the other library files (no comment after them).
2. `part` (which part to show), then the Customizer sections `/* [Section] */`. Every setting gets its own line
   with a `// description` above it and a trailing `// [a, b, c]` or `// [min:step:max]`. Style choices are string
   options, with a `style_preset` where there are many.
3. `/* [Hidden] */`, derived values, and the `parts` / `checks` / `report` / `print_settings` tables. Colours come from the `COL_*`
   palette in `lib/core.scad`. A part that only exists with some settings is still listed when `$all_parts` is
   set (`if (has_label || all)`), so the configurators offer it; `build.py --test` warns when one is missing.
   `print_settings` says how each part is printed (walls, supports, material): see [printing.md](printing.md).
4. 2D shapes, then solids, then the assembly through `pick()`.

Hanging or standing projects expose the shared mounting options (`attach_type`, `attach_size`, `attach_count`,
`attach_joint`, `slide_axis` and the per-type settings) and draw every attachment part with one `attach_all()` line;
see [Attachment plates](../lib/README.md#attachment-plates).

## Adding a project

1. Copy `projects/_template/` to `projects/<name>/` and rename its files to `<name>.*`.
2. Replace the model. Keep the layout above.
3. Use the library first ([`lib/README.md`](../lib/README.md)); move anything reusable you write into it.
4. List the parameter combinations worth checking in `tests.txt` (add `| inside CONTAINER: parts` where something
   must stay on a plate) and the pictures for the README in `shots.txt`.
5. Review how every part is printed and write the `print_settings` table ([printing.md](printing.md#choosing-the-settings)); check it
   with `python3 tools/check_3mf.py <name>` (and `--slice` where Bambu Studio is installed).
6. Run `python3 tools/build.py <name> --test` and `python3 tools/make_screenshots.py <name>`, fill in the README
   (keep the parts markers from the template: build.py writes the parts table between them) and the log, and add the project to the table in the main [README](../README.md) and to `CLAUDE.md`. The web
   workflow picks it up by itself. To give it a one-file MakerWorld model, add it to `MAKERWORLD` in `tools/build.py`.
