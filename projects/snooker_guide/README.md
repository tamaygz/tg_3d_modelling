# Snooker Setup Guide

<table><tr><td align="center"><img src="images/snooker_guide.png" width="250" alt="default"><br><sub>default</sub></td><td align="center"><img src="images/snooker_guide_table.png" width="250" alt="table only, no surround plate"><br><sub>table only, no surround plate</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/snooker_guide)** · or open `snooker_guide_configurator.html` from this folder · [model](snooker_guide.scad) · [print files](snooker_guide_print) · [design log](snooker_guide_log.md)

A wall plaque for next to the snooker table: the table in relief with every ball on its spot and its points,
so beginners can see the setup at a glance. Each colour is its own part, in one multi-colour 3MF.
Open `snooker_guide_configurator.html` to change the settings and download the parts.

The layout follows the official (WPBSA) table: playing area 3569 × 1778 mm, baulk line 737 mm from the baulk
cushion, D radius 292 mm, yellow / brown / green on the baulk line (yellow on the right seen from the baulk end),
blue on the centre spot, pink midway between centre spot and top cushion, black 324 mm from the top cushion,
15 reds packed behind the pink. Balls are drawn 1.6× true size by default so they read from a distance.

| Group | Settings |
|---|---|
| Size | `table_len` (playing-area length on the print, default 200 mm), `ball_scale`, `baulk_side` (left / right) |
| Points | `show_points`, `points_size`, `points_color` (white, black, gold, ball colour), `points_pos` (right, left, above, below), `points_style` (raised / inlay), `points_reds`, `points_cue`, `show_legend` (row of all balls with points), `title` |
| Balls | `show_cue`, `ball_style` (dome, hemisphere, flat), `ball_h` |
| Table depth | `table_base_t`, `rail_h`, `cushion_h`, `cloth_t`, rail and cushion widths, `table_edge` (top profile), `table_bottom` (underside finish: flat, roundover, chamfer, cove, ogee), pockets and rims, line width |
| Surround plate | `show_plate`, `plate_shape` (rect, rounded, chamfered, notched, arched, wave, scalloped), thickness, margin, edge profile, groove |
| Attachment | `attach_type` (none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe), `attach_size`, `attach_count`, `attach_joint` (none, ball, angle) + `attach_angle` / `attach_angle_axis`, and per type: `screw_d`, `screw_head_d`, `magnet`, `hook_gap`, `stand_angle`, `stand_depth`, `roof_gap`, `roof_angle`, `roof_depth`, `slide_axis`, `track_len`, `ball_d`, `clamp_gap` / `clamp_reach` / `clamp_screw`, `pipe_d` / `pipe_axis` |

Notes
- Default size is 242 × 174 × 11.4 mm, which fits a 250 mm bed. Without the plate the table alone is 222 × 123 mm;
  the legend and title need the plate.
- Colours: plate, rails, cloth, cushions, pockets, rims, markings, 8 ball colours, numbers, title (up to 17 bodies);
  the 3MF export prints them with 8 filaments, see [Printing](#printing).
- The pink's number moves above the ball when it would otherwise land on the reds.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Surround plate | `plate` | PETG |
| Table rails | `wood` | PETG |
| Cloth | `cloth` | PETG |
| Cushions | `cushions` | PETG |
| Pockets | `pockets` | PETG |
| Pocket rims | `rims` | PETG |
| Baulk line and D | `markings` | PETG |
| red balls | `ball_red` | PETG |
| yellow ball | `ball_yellow` | PETG |
| green ball | `ball_green` | PETG |
| brown ball | `ball_brown` | PETG |
| blue ball | `ball_blue` | PETG |
| pink ball | `ball_pink` | PETG |
| black ball | `ball_black` | PETG |
| white ball | `ball_white` | PETG |
| Point numbers | `labels` | PETG |
| Title | `title` | PETG |
| Attachment plate | `attach` | PETG |
| Slide track / fin | `attach_track` | PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

## Printing

The configurators' **Export .3MF** holds these settings; they are calculated starting values, nothing is printed yet
(background: [`docs/printing.md`](../../docs/printing.md)).

- **Material:** PETG, 3 walls, 15% infill in the plate and rails, solid round the sockets. Printed flat, back down.
- **8 filaments, two AMS units:** brown (plate, rails, brown ball, attachment parts), green (cloth, cushions, green ball), black
  (pockets, black ball), yellow (rims, title, yellow ball), white (lines, numbers, cue ball), red, blue, pink. The preview shows more shades. The green ball
  on the cloth and the brown one in the legend stand out by their relief and number only. `points_color = "ball colour"`
  needs 10 filaments: there the cloth and the plate keep their own shade, or the green 3 and brown 4 would vanish.
- **One AMS (4 slots):** untick the yellow, blue, pink and black balls under **Show parts** and export. In Bambu Studio set the
  pockets to brown, the rims and title to white, and delete the unused filaments: brown, green, white and red stay, about 50 changes.
  Then export the four other balls **one colour at a time** (each a two-piece print with one filament) and glue them on: one on
  its spot, one in the legend. Ticked together they would keep their different heights and hang in the air.
- **Filament changes:** about 120 by default. The plate up to 6 mm is one filament; the layers of the legend balls and of the table balls
  hold up to 8 each. `ball_h = 0.8` or `show_legend = false` brings it down to about 75. Keep heights multiples of the 0.2 mm layer.
- **Supports:** only under the ceilings of the attachment sockets; pull them out of the back before the plates snap in.
- **Plates:** the guide (about 8 h and 220 g sliced, default size) and the attachment plates (0.4 h, 12 g). The guide nearly fills the
  P1S bed beside the prime tower.

Files: `snooker_guide.scad`, `snooker_guide_print/` (guide.3mf + attachment plate), `snooker_guide_parts/`,
`snooker_guide_configurator.html`, `snooker_guide_<rev>.zip` (bundle with lib).

Rebuild and check with `python3 tools/build.py snooker_guide --test` (variants in `tests.txt`).
