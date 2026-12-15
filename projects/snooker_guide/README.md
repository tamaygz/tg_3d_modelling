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
- Colours: plate, rails, cloth, cushions, pockets, rims, markings, 8 ball colours, numbers, title (up to 17 bodies).
  Without a multi-colour printer, print the parts separately (each is in `snooker_guide_parts/`) and glue them in,
  or print in one colour and paint.
- The pink's number moves above the ball when it would otherwise land on the reds.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Surround plate | `plate` | PLA |
| Table rails | `wood` | PLA |
| Cloth | `cloth` | PLA |
| Cushions | `cushions` | PLA |
| Pockets | `pockets` | PLA |
| Pocket rims | `rims` | PLA |
| Baulk line and D | `markings` | PLA |
| red balls | `ball_red` | PLA |
| yellow ball | `ball_yellow` | PLA |
| green ball | `ball_green` | PLA |
| brown ball | `ball_brown` | PLA |
| blue ball | `ball_blue` | PLA |
| pink ball | `ball_pink` | PLA |
| black ball | `ball_black` | PLA |
| white ball | `ball_white` | PLA |
| Point numbers | `labels` | PLA |
| Title | `title` | PLA |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

Files: `snooker_guide.scad`, `snooker_guide_print/` (guide.3mf + attachment plate), `snooker_guide_parts/`,
`snooker_guide_configurator.html`, `snooker_guide_<rev>.zip` (bundle with lib).

Rebuild and check with `python3 tools/build.py snooker_guide --test` (variants in `tests.txt`).
