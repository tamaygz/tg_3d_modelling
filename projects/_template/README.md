# <Project name>

<table><tr><td align="center"><img src="images/template.png" width="420" alt="the template plaque"><br><sub>the template plaque</sub></td></tr></table>

One or two sentences: what it is and what it is for. Open `<name>_configurator.html` to change the settings and
download the parts.

| Group | Settings |
|---|---|
| Size | … |
| Style | … |
| Attachment | `attach_type` (none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe), `attach_size`, `attach_count`, `attach_joint` (none, ball, angle) + `attach_angle` / `attach_angle_axis`, and per type: `screw_d`, `screw_head_d`, `magnet`, `hook_gap`, `stand_angle`, `stand_depth`, `roof_gap`, `roof_angle`, `roof_depth`, `slide_axis`, `track_len`, `ball_d`, `clamp_gap` / `clamp_reach` / `clamp_screw`, `pipe_d` / `pipe_axis` |

Notes
- Sizes, anything the user must know.
- Printing: material, supports, walls (what the `print_settings` table sets and why, [docs/printing.md](../../docs/printing.md)).

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Plaque | `plaque` | PETG |
| Title | `title` | PETG |
| Attachment plate | `attach` | PETG |
| Slide track / fin | `attach_track` | PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

Files: `<name>.scad` (model), `<name>_print/` (print files), `<name>_configurator.html`, `tests.txt` (checked
variants), `shots.txt` + `images/` (README pictures: `python3 tools/make_screenshots.py <name>`), `<name>_log.md`.

Start the README with the pictures and a link to the online configurator, as the other projects do.
