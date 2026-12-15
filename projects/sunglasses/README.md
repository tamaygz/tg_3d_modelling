# Sunglasses holder

<table><tr><td align="center"><img src="images/sunglasses.png" width="250" alt="default"><br><sub>default</sub></td><td align="center"><img src="images/sunglasses_mount.png" width="250" alt="two wall plates, each in its own solid zone"><br><sub>two wall plates, each in its own solid zone</sub></td><td align="center"><img src="images/sunglasses_nose.png" width="250" alt="the nose ridge: sloped and domed"><br><sub>the nose ridge: sloped and domed</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/sunglasses)** · or open `sunglasses_configurator.html` from this folder · [model](sunglasses.scad) · [print files](sunglasses_print) · [design log](sunglasses_log.md)

A tray for folded glasses with a nose support, a cut-out at the front to take them out, patterned walls and the
snap-in attachment plates for the wall, a pegboard or a shelf edge. Sister project of [earbuds](../earbuds):
same construction, without the cable opening. Open `sunglasses_configurator.html` to set it up.

| Group | Settings |
|---|---|
| Glasses | `preset` (standard / small / aviator / oversized / sport wrap / custom), `custom_size`, `clearance`, `hold` |
| Nose support | `nose`, `nose_w`, `nose_foot`, `nose_h`, `nose_len`, `nose_setback`, `nose_run_front`, `nose_run_back`, `nose_crown` |
| Walls | `wall_t`, `corners`, `corner_r`, `wall_pattern`, `wall_mode`, `wall_cell`, `wall_strut`, `wall_angle`, `wall_seed`, `wall_relief`, `rim_band`, `base_band`, `corner_fill`, `rise_back` |
| Front grip | `grip`, `grip_width`, `grip_depth` |
| Floor | `floor_t`, `floor_pattern`, `floor_mode` |
| Mounting | `mount_face` (auto / back / floor), `mount_margin`, `attach_type` (none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, fin, clamp, pipe), `attach_size`, `attach_count`, `attach_joint` (none, ball, angle) + `attach_angle` / `attach_angle_axis`, and per type: `screw_d`, `screw_head_d`, `magnet`, `hook_gap`, `roof_gap`, `roof_angle`, `roof_depth`, `slide_axis`, `track_len`, `fin_len` / `fin_w` / `fin_t`, `ball_d`, `clamp_gap` / `clamp_reach` / `clamp_screw`, `pipe_d` / `pipe_axis` |

| Preset | Width × folded depth × lens height (mm) |
|---|---|
| standard | 148 × 48 × 50 |
| small | 130 × 42 × 42 |
| aviator | 142 × 46 × 56 |
| oversized | 156 × 54 × 62 |
| sport wrap | 152 × 64 × 48 |

These are typical values, not a standard: measure your glasses folded (widest point, front to back, lens height).

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material | In the default build |
|---|---|---|---|
| Sunglasses holder | `holder` | PLA / PETG | yes |
| Attachment plate | `attach` | PLA | yes |
| Slide track / fin | `attach_track` | PLA / PETG | with some settings |
| Clamp screw | `attach_screw` | PETG | with some settings |
| Ball plate | `attach_ball` | PETG | with some settings |
| Ball joint adapter | `attach_joint` | PETG | with some settings |
| Ball joint lock ring | `attach_ring` | PETG | with some settings |
| Angle adapter | `attach_angle` | PETG | with some settings |
<!-- /parts -->

## Notes

- **Nose support:** a rounded ridge behind the front wall. The glasses sit with the lenses to the front and the
  bridge over the ridge. Set `nose_h` to the height of the bridge above the lower lens edge to carry the glasses
  (lenses clear of the floor), or lower to just keep them centred. `nose_w` is the top width (the gap between the
  nose pads is usually 14–20 mm), `nose_foot` the width on the floor. `nose_run_front` / `nose_run_back` slope the
  front and back faces (how far the top is set in from the foot) and `nose_crown` domes the top along its length,
  so the glasses slide up and off the ridge instead of hooking behind it. The ridge only rises from the floor and
  stays inside the walls, however wide or low you make it.
- **Grip:** the front rim dips by `grip_depth` over `grip_width`; the rim band follows it.
- **Mounting:** the back wall gets a solid zone with the sockets, cut in from behind (the pattern joins its sides).
  The zone is flush with the inside (the glasses keep all their room); what the 5.2 mm socket needs beyond the
  wall stands out behind it as a pad with 45° edges, and the plate sits flush with that pad. `attach_type = "fin"` puts the sockets under a thicker, flat floor instead and
  adds a blade to push between cushions; the back wall must be at least 41 mm high for an S plate
  (`rise_back` raises it). If the plates you ask for do not fit, fewer or smaller ones are used, or none; the render
  log and the report say so.
- The largest presets are close to 165 mm wide: fine for a 250 mm bed.

Files: `sunglasses.scad` (model), `sunglasses_print/` (print files), `sunglasses_configurator.html`, `tests.txt`, `sunglasses_log.md`.
