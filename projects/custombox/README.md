# Custom box

<table><tr><td align="center"><img src="images/custombox.png" width="250" alt="default: honeycomb, pattern runs round the corners"><br><sub>default: honeycomb, pattern runs round the corners</sub></td><td align="center"><img src="images/custombox_sloped.png" width="250" alt="sloped rim, triangular lattice"><br><sub>sloped rim, triangular lattice</sub></td><td align="center"><img src="images/custombox_organic.png" width="250" alt="flowing outline, Voronoi, wavy rim"><br><sub>flowing outline, Voronoi, wavy rim</sub></td></tr><tr><td align="center"><img src="images/custombox_lid.png" width="250" alt="square, solid corners, inset lid with knob"><br><sub>square, solid corners, inset lid with knob</sub></td><td align="center"><img src="images/custombox_woven.png" width="250" alt="woven walls with solid corners"><br><sub>woven walls with solid corners</sub></td><td align="center"><img src="images/custombox_asanoha.png" width="250" alt="asanoha walls"><br><sub>asanoha (hemp leaf) walls</sub></td><td align="center"><img src="images/custombox_fluted.png" width="250" alt="reeded vase"><br><sub>fluted pattern, reeded style: a ribbed vase</sub></td><td align="center"><img src="images/custombox_fin.png" width="250" alt="fin under the floor (sofa caddy)"><br><sub>fin under the floor (sofa caddy)</sub></td></tr><tr><td align="center"><img src="images/custombox_mount.png" width="250" alt="two wall plates in solid zones of the back wall; wave pattern with ties"><br><sub>two wall plates, flush in solid zones of the back wall; wave pattern with ties</sub></td><td align="center"><img src="images/custombox_mount_inside.png" width="250" alt="inside: the pad that carries the socket depth"><br><sub>inside: the sloped pad that carries the socket depth</sub></td><td align="center"><img src="images/custombox_mount_curved.png" width="250" alt="oval box with a pad on its curved back"><br><sub>oval box: a pad brings the curved back out to a flat face</sub></td></tr><tr><td align="center"><img src="images/custombox_compartments.png" width="250" alt="compartments 3 + 2 + 1"><br><sub>compartments: "33,33,33 / 50,50 / 100"</sub></td><td align="center"><img src="images/custombox_organizer.png" width="250" alt="organizer with notches"><br><sub>2 × 3 organizer: sloped, wavy rim, finger notches</sub></td><td align="center"><img src="images/custombox_open_front.png" width="250" alt="open front, drawer-like"><br><sub>open front: a drawer-like bin with compartments</sub></td><td align="center"><img src="images/custombox_label.png" width="250" alt="slide-in label plates with icons"><br><sub>slide-in label plates, one per compartment, with icons</sub></td><td align="center"><img src="images/custombox_scoop.png" width="250" alt="scoop bin: open front, concave slope"><br><sub>scoop bin: open front, side walls curving down to it</sub></td></tr><tr><td align="center"><img src="images/custombox_stack.png" width="250" alt="three boxes stacked on their stepped feet"><br><sub>stacking foot: three labelled bins on each other</sub></td><td align="center"><img src="images/custombox_stack_collar.png" width="250" alt="oval boxes stacked in a rim collar"><br><sub>stacking collar: flat bottoms sit in the rim</sub></td><td align="center"><img src="images/custombox_stack_pegs.png" width="250" alt="pegs on corner posts"><br><sub>stacking pegs on corner posts, sockets underneath</sub></td></tr><tr><td align="center"><img src="images/custombox_floor_mount.png" width="250" alt="mount under the floor"><br><sub>sockets under the floor, zone grown to the honeycomb</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/custombox)** · or open `custombox_configurator.html` from this folder · [one-file model for MakerWorld](custombox_makerworld.scad) · [model](custombox.scad) · [print files](custombox_print) · [design log](custombox_log.md)

One model for any container: square and modern, round and flowing, or anything between. Outline, corners, rim,
walls, floor and lid are all settings, and every surface takes any of the 16 patterns from
[`lib/patterns.scad`](../../lib/README.md#patterns). Open `custombox_configurator.html` to design a box and download it.

| Group | Settings | What you get |
|---|---|---|
| Size | `size_from`, `width`, `depth`, `height`, `compart_w`, `compart_d`, `bed_size` | outer size up to 1000 mm, or `size_from = "compartments"`: each compartment's inside size × the grid (walls and dividers added); a box larger than `bed_size` gets a warning |
| Outline | `shape` (box / ellipse / squircle), `corners` (round / chamfer / square), `corner_r`, `squareness`, `side_wave`, `side_wave_count` | the footprint; `side_wave` swings the walls in and out for a flowing outline |
| Rim | `rise_front`, `rise_back`, `rise_left`, `rise_right`, `rim_wave_x_amp` / `rim_wave_x_count`, `rim_wave_y_amp` / `rim_wave_y_count`, `rim_wave_phase` | a sloped rim: raise or lower each wall; waves along it (`_amp` = how far the rim rises and falls, `_count` = how many waves) |
| Rim notches | `notch_front`, `notch_back`, `notch_left`, `notch_right` (depth), each with `_w` (width at half depth) | a dip in that wall's rim: a grip or a pouring lip |
| Compartments | `compart_rows`, `compart_cols`, `compart_layout`, `compart_sizes`, `compart_order`, `divider_t`, `divider_drop`, `divider_notch`, `divider_notch_w`, `divider_pattern`, `divider_mode` | divider walls: a plain grid, or your own layout in % per row; dividers match the walls they run along |
| Walls | `front_wall`, `back_wall`, `left_wall`, `right_wall` (on / off), `open_drop`, `open_slope_len`, `open_slope_style` (straight / concave / convex / s_curve), `wall_t`, `wall_pattern`, `wall_mode`, `wall_cell`, `wall_strut`, `wall_angle`, `wall_seed`, `wall_relief`, `rim_band`, `base_band`, `corner_fill`, `post_w`, `fit_cells`, `front_pattern/_mode`, `back_pattern/_mode` | switch any side off for an open, drawer-like box (box shape only) and let the rim slope down to the open side; pattern and how it is applied: solid, through-cut, open lattice, raised, recessed, overlay |
| Floor | `floor_t`, `floor_pattern`, `floor_mode`, `floor_cell`, `floor_strut`, `floor_angle`, `floor_relief`, `floor_margin` | thickness (strength) and its own pattern |
| Label | `label_wall` (none / front / back / left / right), `label_pos` (bottom / center / top), `label_offset`, `label_shift`, `label_text` (`;` between the texts of several labels), `label_pt`, `label_width`, `label_count`, `label_font`, `label_icon_side` (none / left / right), `label_icon` (115 icons: tools, diy, electronics, arduino, 3dprint, screws, general, household), `label_t`, `label_relief`, `label_clearance` | a holder on the wall and a flat plate with raised text that slides in from the top; the icon is its own object (second colour) |
| Stacking | `stack` (none / foot / collar / pegs), `stack_h`, `stack_clearance`, `collar_t`, `peg_d`, `peg_h`, `stack_pegs` (2 / 4), `stack_show` | boxes of the same size stand on each other and cannot slide: a stepped-in foot that drops into the box below, a collar round the rim, or pegs on corner posts; `stack_show` draws more boxes on top in the preview |
| Lid | `lid` (none / inset), `lid_t`, `lid_pattern`, `lid_mode`, `lid_grip` (hole / knob / none), `lid_drop`, `lid_clearance` | a lid that drops onto a ledge inside the box |
| Mounting | `mount_face` (auto / back / floor), `mount_margin`, `attach_type` (none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, fin, clamp, pipe), `attach_size`, `attach_count`, `attach_joint` (none, ball, angle) + `attach_angle` / `attach_angle_axis`, and per type: `screw_d`, `screw_head_d`, `magnet`, `hook_gap`, `roof_gap`, `roof_angle`, `roof_depth`, `slide_axis`, `track_len`, `fin_len` / `fin_w` / `fin_t`, `ball_d`, `clamp_gap` / `clamp_reach` / `clamp_screw`, `pipe_d` / `pipe_axis` | snap-in, swappable plates (wall screws, keyhole, Skådis, hook, magnet, glue, ceiling, slide track, clamp, pipe claw) in a rounded solid zone of the back wall (a pad on a curved back) or under the floor; a fin under the floor; ball or fixed angle joint |
| Pattern details | strand style, Voronoi rounding, sandy pits and grain (`sandy_*`), honeycomb orientation, wave size, ripple spokes, `min_strut`, `min_opening`, `facet` | fine tuning and printability limits |

## Recipes

| Look | Settings |
|---|---|
| Honeycomb basket (default) | – |
| Sloped bin | `rise_back = 35; wall_pattern = "triangular_lattice"` |
| Wavy rim | `rim_wave_x_amp = 10; rim_wave_x_count = 1.5; height = 45` |
| Flowing organic bowl | `shape = "ellipse"; side_wave = 2.5; side_wave_count = 10; wall_pattern = "voronoi"; rim_wave_x_amp = 6; rim_wave_y_amp = 6; rim_wave_x_count = 2; rim_wave_y_count = 2` |
| Square modern box with lid | `corners = "square"; corner_fill = "solid"; wall_pattern = "square_grid"; front_pattern = "girih_star_cross"; lid = "inset"; lid_grip = "knob"` |
| Woven basket | `corner_fill = "solid"; wall_pattern = "basket_weave"; wall_mode = "open_lattice"; corner_r = 10` |
| Japanese hemp-leaf screen | `wall_pattern = "asanoha"; wall_cell = 10; wall_strut = 1` |
| Kumiko cubes | `wall_pattern = "cube_rosette"` (`cube_density = "all"` for tumbling blocks) |
| Reeded vase | `wall_pattern = "fluted"; wall_mode = "raised"; wall_relief = 1.5; rim_band = 0; base_band = 0` |
| Round can with a lining | `width = 80; depth = 80; corner_r = 40; wall_mode = "overlay"; wall_pattern = "girih_star_cross"` |
| Pegboard bin | `attach_type = "skadis"; corner_fill = "solid"; back_pattern = "hex_honeycomb"` |
| Sofa caddy for snacks and drinks | `attach_type = "fin"; fin_len = 150; fin_w = 100` (the blade goes down between two cushions) |
| Box on a rail | `attach_type = "slide"; attach_count = 2` |
| Tiltable box | `attach_type = "wall"; attach_joint = "ball"` |
| Bin angled towards you on a pegboard | `attach_type = "skadis"; attach_joint = "angle"; attach_angle = 20; height = 80` |
| Magnet box under a shelf | `attach_type = "magnet"; mount_face = "floor"` |
| Oval pen pot on a pegboard | `shape = "ellipse"; attach_type = "skadis"; attach_size = "M"; width = 140; depth = 110; height = 100` |
| 8 compartments of 60 × 60 mm | `size_from = "compartments"; compart_rows = 2; compart_cols = 4; compart_w = 60; compart_d = 60` (box 252 × 127 mm) |
| Open-front drawer bin | `front_wall = false; corners = "square"` (square corners: the opening is the full width) |
| Scoop / parts bin | `front_wall = false; open_drop = 35; open_slope_style = "concave"; depth = 120; height = 70` |
| Open-ended tray / sleeve | `left_wall = false; right_wall = false` |
| Screw bins with labels | `corners = "square"; compart_cols = 3; label_wall = "front"; label_count = 3; label_text = "M3 ; M4 ; M5"; label_icon_side = "left"; label_icon = "screws/screw-flat-top"` |
| Stackable bins (outer size unchanged) | `stack = "foot"` (the bottom 5 mm step in and sit in the box below) |
| Stackable boxes with flat bottoms | `stack = "collar"` (a 5 mm collar round the rim; the box is 1.9 mm wider per side at the top) |
| Stack with a lid on the top box | `stack = "foot"; lid = "inset"` (the lid sits low enough for the foot of the box above) |
| Stack on pegs | `stack = "pegs"; stack_pegs = 2` |
| Organizer tray (3 + 2 + 1) | `compart_layout = "33,33,33 / 50,50 / 100"; height = 50` |
| Desk organizer with finger notches | `compart_rows = 2; compart_cols = 3; rise_back = 20; divider_notch = 14; notch_front = 14` |
| Narrow front row, deep back row | `compart_rows = 2; compart_cols = 4; compart_sizes = "30, 70"` |
| Columns of drawers' trays | `compart_order = "columns"; compart_layout = "50,50 / 25,25,25,25 / 100"` |

## How it works

- **Stacking** (`lib/stack.scad`). `stack = "foot"`: the lowest `stack_h` mm step in by the wall thickness plus
  `stack_clearance` with a 45° slope, the wall runs on round the step (no solid block), and the rim's inner edge is
  chamfered into a seat for it, so the box above drops about `stack_h` − 0.4 mm in and centres itself (as
  Gridfinity's stacking lip does). Dividers and the inset lid move down out of its way, labels stay above the
  step. `"collar"`: a collar round the outside of the rim, flaring out at 45°, holds the flat bottom of the box
  above (floor patterns and plates under the floor keep working); on a box hung from its back wall the collar
  leaves the back out. `"pegs"`: posts in the top corners carry pegs, posts in the bottom corners have sockets; an
  inset lid gets notches round them. All three need a flat rim (no slopes, waves or notches) and are left out
  with a WARNING otherwise; they print without support. Open walls work: the foot's wall and the collar follow
  the walls that stand, posts at open corners are left out. A stacked pair was checked to touch without overlap,
  to clash 0.25 mm lower and when moved sideways by more than the clearance.
- **Label plates.** `label_wall` puts a holder on a straight wall: two rails with lips over the plate's edges and a
  bottom stop at each corner (at most 12 mm each) with a 45° underside, so it prints upright without support; the gap
  between them lets you push the plate up and out. The wall behind it is solid, and that solid area grows along the
  pattern's ribs to the nearest openings (like the mounting zone), so no sharp rib stubs are left. The plate's height follows from `label_pt` (one line of text in points
  plus the lips and a margin), its width from the text and icon (`label_width = 0`). `label_count` sets several plates
  side by side, over equal compartments when the corners are square. What does not fit is reduced (smaller text,
  narrower plate, offset limited) or left out (round shapes, an open wall, a mounting zone in the way), with a WARNING.
  Print the plate flat, text up; text (`label_text`) and icon (`label_icon`) are separate objects registered on it
  (same `plate=label` 3MF), so a multi-colour printer gives them their own colour. Icons come from `lib/icons.scad` (Pictogrammers MDI, Apache 2.0).

- **Open walls.** `front_wall`, `back_wall`, `left_wall`, `right_wall` switch each side of the box shape off. The
  remaining walls end in a plain post (`post_w`) at their free ends; a round or chamfered corner stays while one of
  its two walls stands, so with round corners the side walls curve in a little at the opening (use
  `corners = "square"` for a full-width opening). Notches of a missing wall are dropped, there is no lid (it would
  have nothing to rest on), dividers simply end at the open edge, and a mount on a missing back wall moves under the
  floor (all reported as warnings). The round shapes always keep their wall. `open_drop` lowers the rim towards
  each open side (`shell_rim_slope()`): straight, concave (a scooped bin), convex (a rounded shoulder) or s_curve,
  over `open_slope_len` mm from the open edge (0 = from the opposite wall). It adds to the raises, waves and notches,
  dividers follow it, and it is limited so every wall keeps its bands.

- **Corners.** With `corner_fill = "pattern"` one pattern runs all the way round, through the corners; `fit_cells`
  nudges the cell size so a whole number of cells fits and there is no seam (the report shows the cell used).
  With `"solid"` the corners are plain and every wall is its own panel with the pattern centred on it; the front
  and back can then have their own pattern and mode.
- **Rim.** The top edge follows a height field over the floor plan (`shell_rim()` in lib/shell.scad): `height`,
  plus each wall's `rise_…` (it lifts that wall's rim and slopes back to 0 at the opposite wall; the four add up,
  so back 20 + right 10 makes the back right corner 30 mm higher), plus cosine waves across the width and the
  depth: `rim_wave_x_amp` is how far the rim rises and falls (mm), `rim_wave_x_count` how many waves fit across
  the width (the same for y). Notches dip one wall's rim in its middle with soft shoulders; a notch too deep for
  the floor and bands is made shallower (WARNING + report). The plain `rim_band` follows the rim with a constant
  height, and the pattern is clipped under it.
- **Compartments.** `compart_rows` × `compart_cols` gives a plain grid. For your own layout write one group per
  row in `compart_layout`, the compartments' sizes in % separated by commas and the rows by "/":
  `"33,33,33 / 50,50 / 100"` = three equal compartments in the front row, two in the middle row, one long one at
  the back. `compart_sizes` sets the rows' own depths (`"50, 25, 25"`, front to back). With
  `compart_order = "columns"` the groups are columns (left to right), each split from front to back. Sizes are
  shares: they do not have to add up to 100 (they are scaled), and the divider thickness is taken off first, so
  the compartments really have those proportions. Dividers along x look like the front / back walls, dividers along
  y like the sides (`divider_pattern`, `divider_mode` = "match"), or take a pattern of their own or none. They follow
  the rim (slopes, waves, notches), `divider_drop` lowers them, they stay under a lid, and `divider_notch` cuts a
  finger notch into each. Where they meet the walls or each other the pattern leaves a solid joint, and a solid
  strip in the floor runs under them. Compartments narrower than 8 mm are left out (WARNING + report).
- **Patterns that would fall apart** when cut through (Truchet arcs, ripples without spokes) are raised instead;
  the report line "wall pattern cut as asked" shows 0 when that happened.
- **Lid.** Only for a flat rim (no slope, no waves). It rests on a ledge that grows out of the wall at 45°, so the
  box still prints without supports. The report says whether the lid was fitted.
- **Mounting.** The back wall itself gets a solid zone for the sockets: the pattern stops at it and joins its
  sides, and the sockets are cut in from behind. The zone is flush with the inside face (nothing takes room from the
  box's content); what the 5.2 mm socket needs beyond the wall stands out behind it as a pad with 45° edges, and
  the plates sit flush with that pad. The zone runs into the rim or base band when they are close. On a curved back (ellipse,
  squircle, `side_wave`, or corners rounder than the plates are wide) the plates sit on a pad instead: a flat face
  just behind the wall's highest point with a 45° skirt down to the curve, the wall under it solid (see
  [curved walls](../attachments/README.md#curved-walls)); an M plate needs a back curved no tighter than about 75 mm
  radius. The back wall must be as high as the plate. If the plates you ask for do not fit, fewer
  or smaller ones are used, or none: the render log shows a WARNING and the report says what was fitted.
- **Fin.** `attach_type = "fin"` puts the socket under the floor (any outline): the floor gets a solid zone, thickened
  upwards inside the box, and the slide plate under it rides on a track with a blade `fin_len` long. Slide the box
  onto the fin, push the blade between two sofa cushions. Print the fin lying on its long edge (as exported), so its layers run along the blade.
- **Slide track.** `attach_type = "slide"`: screw the track to the wall and slide the box on (horizontal), or drop it
  onto short vertical tracks.
- **Ball joint.** `attach_joint = "ball"` puts a lockable ball joint between the box and any plate type (about 37°
  tilt each way, 30 mm stand-off). Light loads only.
- **Line patterns** (flowing waves, ripples) get ties between their lines when they are cut through, so they
  print and stay stiff.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Box | `box` | PLA / PETG |
| Lid | `lid` | PLA / PETG |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
| Label plate | `label` | PLA / PETG |
| Label text | `label_text` | PLA / PETG, 2nd colour |
| Label icon | `label_icon` | PLA / PETG, 2nd colour |
<!-- /parts -->

## Printing

The configurators' 3MF export (Bambu Studio, P1S, 0.4 mm nozzle) already holds all of this; the values are calculated,
starting values until a print confirms them.

- **Material:** PETG for every part. Box, lid and attachment parts share one filament and, where they fit, one plate;
  the label is a small two-colour plate of its own, printed flat with the text up (one filament change).
- Print the box upright as modelled, the lid flat. 3 walls make box walls up to about 2.6 mm solid; the mounting zone gets 6.
- **Supports:** none for a free-standing box: feet, collars, ledges and pads are 45° faces, and the pattern openings
  bridge up to about 20 mm. Two exceptions, set by the export: the ceilings of the mounting sockets (30–60 mm long, with
  the snap lip on them; the support pulls out of the open socket), and the openings of cut-through walls with very
  large cells (`wall_cell` above about 25 mm).
- **Brim:** 5 mm on slim tall boxes and on square-cornered ones longer than 150 mm, as long as the bed has room for it.
- A box larger than the bed is exported whole with a note: it does not come in pieces.
- Raised wall patterns have flat undersides: keep `wall_relief` near 1 mm, or use `fluted` for deeper relief.
- A wavy or sloped rim prints fine; the rim band keeps the top edge closed.
- Weaves on the walls are real over-under strands. Use `corner_fill = "solid"` with them: wrapped round the
  corners they work, but take several minutes to build in desktop OpenSCAD 2021.
- Curved outlines (ellipse, squircle, `side_wave`) are built from flat facets `facet` mm long.

Files: `custombox.scad` (model), `custombox_print/` (print files), `custombox_configurator.html`,
`tests.txt` (checked variants), `custombox_log.md`.
