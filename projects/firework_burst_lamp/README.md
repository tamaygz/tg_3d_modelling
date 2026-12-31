# Firework burst lamp

<table><tr><td align="center"><img src="images/firework_burst_lamp.png" width="250" alt="the default lamp on a wall: 7 arms"><br><sub>the default: on a wall, 7 arms</sub></td><td align="center"><img src="images/firework_stand.png" width="250" alt="mounting = stand: free-standing"><br><sub><code>mounting = stand</code>: free-standing, the stem in the middle of the box</sub></td></tr><tr><td align="center"><img src="images/firework_wall_side.png" width="250" alt="on the wall from the side: screws, spacers, box flush with the wall"><br><sub>from the side: spacers, wall screws, box flush with the wall</sub></td><td align="center"><img src="images/firework_exploded.png" width="250" alt="exploded view"><br><sub>exploded view</sub></td></tr><tr><td align="center"><img src="images/firework_compact.png" width="250" alt="compact: 5 short, even arms"><br><sub>compact: 5 short, even arms</sub></td><td align="center"><img src="images/firework_large.png" width="250" alt="large: 9 arms, mixed lengths"><br><sub>large: 9 arms, mixed lengths</sub></td></tr><tr><td align="center"><img src="images/firework_organic.png" width="250" alt="organic: 11 irregular arms"><br><sub>organic: 11 irregular arms</sub></td><td align="center"><img src="images/firework_sparkle.png" width="250" alt="a sparkle: the pit in its front, the clip behind"><br><sub>a sparkle: the pit in its front, the clip behind</sub></td></tr><tr><td align="center"><img src="images/firework_connectors.png" width="250" alt="connectors, cut open: tube, stop, clamp screw"><br><sub>connectors, cut open: tube, stop, clamp screw</sub></td><td align="center"><img src="images/firework_cables.png" width="250" alt="cable route from the box to the arms"><br><sub>cable route from the box to the arms</sub></td></tr><tr><td align="center"><img src="images/firework_joint.png" width="250" alt="radial joint from the front, cover off: two wall screw holes"><br><sub>radial joint from the front, cover off: two wall screw holes</sub></td><td align="center"><img src="images/firework_box.png" width="250" alt="electronics box for the wall: stem and two screw holes at the back"><br><sub>electronics box for the wall: stem and two screw holes at the back</sub></td></tr><tr><td align="center"><img src="images/firework_lid.png" width="250" alt="box lid from below: four clips"><br><sub>box lid from below: four clips</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/firework_burst_lamp)** · or open `firework_burst_lamp_configurator.html` from this folder · [model](firework_burst_lamp.scad) · [print files](firework_burst_lamp_print) · [design log](firework_burst_lamp_log.md)

A lamp that looks like an exploding firework: a lit stem rises from an electronics box to a radial joint, and
lit arms fan out from it in one plane. The tubes are bought rectangular cable tubes with LED strips; everything that
joins them is printed. The model is a generator: arm count, angles, lengths and tube sizes are settings, and the
joint, sockets, cable space and box follow. It hangs on a wall with the box on the floor below it, or stands by itself (`mounting`). Clear sparkles clip onto the tubes wherever you like and spread the light
of the LEDs below them.

Contents: [Wall or stand](#wall-or-stand) · [Example designs](#example-designs) · [Make your own](#make-your-own-firework) · [Settings](#settings) ·
[Tube fit](#fitting-your-tubes) · [Sparkles](#sparkles) · [Wiring](#wiring) · [Assembly](#assembly) ·
[Export](#exporting-single-stl-files) · [Architecture](#architecture) · [Limits](#assumptions-and-limits)

## Wall or stand

| | `mounting = "wall"` (default) | `mounting = "stand"` |
|---|---|---|
| Held by | screws through the tubes, the joint and the box | its own weight: about 1.4 kg of steel in the box |
| Stem | at the back edge of the box, against the wall | in the middle of the box, with a steel rod inside |
| Joint | two countersunk holes through its back; cover and clamp screws at the front, so the wiring can be reached while it hangs | cover and clamp screws at the back |
| Box | stands on the floor, its back flat on the wall with two screw holes; power cable and vents at the sides; the lid pulls straight off | weight chamber; power cable and vents at the back; the lid slides up the stem |
| Tubes | screwed on through holes you drill | no holes |

On the wall, the render log has a `DRILL LIST` with the place of every hole in every tube (a stem in several
pieces: one line per piece). Each hole goes through both
sides: `wall_screw_d` + 0.5 mm in the back, and `wall_screw_head_d` + 1 mm in the front so the screw head and the
screwdriver pass. The holes in the stem sit a little off the middle, beside the wires. `tube_screw_spacing` sets the longest
distance between them. A printed **wall spacer** sits on each screw between tube and wall and leaves room for the clips
and caps. Use screws and plugs that suit your wall.

**Skirting board:** the box stands on the floor, so its back meets the board, not the wall. Set `skirting_t` to the board's
thickness: the whole lamp then stands off the wall by that much, on longer spacers (also behind the joint). The two
screws of the box go into the board, or into the wall above it if the board is lower than about 40 mm.

## Example designs

| `burst_preset` | Arms | Lengths (mm) | Stem | Height x width | Joint | LEDs at 60/m (wall / stand) | Wall screws | As a stand: tips over at |
|---|---|---|---|---|---|---|---|---|
| `custom` (defaults) | 7, even | 220 to 340 | 800 | 1166 x 656 | Ø 108 | 151 / 166 | 15 | 15° |
| `compact` | 5, even | 200 | 600 | 874 x 455 | Ø 107 | 83 / 96 | 10 | 23° |
| `large` | 9, even, symmetrical | 270 to 460 | 1000 | 1554 x 915 | Ø 127 | 227 / 245 | 21 | 11° |
| `organic` | 11, hand-set 2° to 172° | 190 to 460 | 800 | 1387 x 799 | Ø 165 | 236 / 258 | 23 | 11° |

Tilt angles, weights and stiffness are calculated, not measured, and assume the weight chamber is filled with steel. The wall
screws are those of the tubes, the joint (2) and the box (2).

## Make your own firework

Designs are small files in [`configs/`](configs); the geometry code stays untouched.

1. Copy [`configs/my_firework.scad`](configs/my_firework.scad) to a new name in the same folder.
2. Change the numbers. Any setting of the model can be added; what you leave out keeps its default.
3. Open the file in OpenSCAD. The render log lists the length to cut each tube to (`CUT LIST`) and says what was
   changed because it did not fit (`WARNING`).

`compact.scad`, `large.scad` and `organic.scad` in that folder pick the presets. To add a preset to the drop-down, add
a row to `PRESETS` in the model and its name to the list behind `burst_preset`. Or set everything in the
[online configurator](https://tamaygz.github.io/tg_3d_modelling/firework_burst_lamp).

- **Even arms:** leave `radial_arm_angles` empty; `radial_arm_count` arms are spread over `radial_burst_angle`.
- **Your own angles:** list them in `radial_arm_angles` (0 = right, 90 = up, 180 = left). The list sets the count.
- **Lengths:** `radial_arm_lengths` goes from right to left; a shorter list repeats, so `"400, 250"` alternates.
- Arms too close for the joint to fit your printer bed are left out with a WARNING (12 mm tubes on a 250 mm bed: 13
  even arms over 180°).

## Settings

Lengths in mm. The configurator shows a description above every setting.

| Group | Settings |
|---|---|
| Design | `burst_preset` (custom, compact, large, organic), `mounting` (wall, stand), `view` (assembly, exploded, connectors, cables, kit) |
| Burst | `radial_arm_count`, `radial_burst_angle` (180), `radial_arm_spacing` (1 = even), `radial_arm_lengths`, `radial_arm_angles`, `vertical_stem_length`, `stem_pieces` (joined by straight connectors) |
| Tubes | `tube_width`, `tube_height` (12 x 12, independent), `tube_wall_thickness`, `tube_clearance` (play per side, 0.2), `tube_material` (for the estimates), `stem_tube_width` / `stem_tube_height` (0 = like the arms), `stem_rod_d`, `stem_rod_material` |
| Wall screws | `tube_screw_spacing`, `wall_screw_d`, `wall_screw_head_d`, `skirting_t` (`mounting = wall`) |
| Joint | `joint_diameter` (0 = as compact as possible), `joint_wall_thickness`, `insertion_depth` (arms), `stem_insertion_depth`, `joint_style` (solid, star), `joint_space` (radius of the wiring space), `joint_tie`, `bed_size` |
| Screws | `tube_retention` (clamp screw, through screw, none; the `SCREW LIST` has the lengths, longer ones can reach the wires), `screw_d`, `screw_head_d`, `mounting_hole_diameter` (cover screws) |
| LEDs and cables | `strip_type` (or `strip_custom_w`, `strip_custom_t`), `strip_side` (inside, outside), `leds_per_m`, `cable_route` (inside, channel), `main_wires`, `wire_d`, `arm_cable_d`, `splice_length` / `splice_width` / `splice_height` (connector block), `cable_guide_width` / `cable_guide_depth` / `cable_guide_pitch` |
| Electronics box | `enclosure_length` / `enclosure_width` / `enclosure_height` (inside), `enclosure_wall`, `enclosure_corner_r`, `lid_fixing` (clip = four snap tabs, screw = four M3 x 10 in the corners), `base_insertion_depth`, `tower_wall`, `board_hole_dx` / `board_hole_dy` / `board_standoff`, `cable_entry_count`, `cable_entry_d`, `power_cable_d`, `vent_slots`, `ballast` (none, sand, steel), `foot_d` |
| Sparkles | `sparkle_layout`, `stem_sparkle_layout`, first kind: `sparkle_style`, `sparkle_d`, `sparkle_points`, `sparkle_rise`; second kind: `sparkle_b_style`, `sparkle_b_d`, `sparkle_b_points`, `sparkle_b_rise`; both: `sparkle_waist`, `sparkle_t`, `sparkle_clip_len` |
| Caps and covers | `end_cap_style` (none, flat, point), `diffuser`, `diffuser_gap`, `diffuser_len` |
| Wall support | `mounting = stand` only: `attach_type` and the usual [attachment plate](../../lib/README.md#attachment-plates) settings: a plate on the back of the joint for a lamp that leans on a wall. `none` = no plate |

## Fitting your tubes

A "12 mm" tube is rarely 12.0 mm, so do this before printing the joint:

1. Measure width, height and wall with a caliper in a few places; enter `tube_width`, `tube_height`,
   `tube_wall_thickness`.
2. Print the **tube fit test** (`part = fit_test`): four short sockets marked with dots. Two dots = your
   `tube_clearance`; one dot = 0.1 mm less, three = 0.1 mm more, four = 0.2 mm more play per side.
3. The tube should slide in by hand without wobbling. Set `tube_clearance` to that socket's play.

Printed parts cool a little small, so PETG on a Bambu P1S may need more or less than the default 0.2 mm. A clamp screw
takes up the rest of the play.

## Sparkles

A sparkle has no electronics. It clips over the tube, and the LEDs below it shine into its flat back. A 45° pit in its
front turns that light sideways into the rays; bevels on the back of the rays turn it forwards again, brightest at the
tips. Print it in clear or lightly translucent PETG at 100 % infill, front face down. Layer lines blur the mirrors, so
expect a glowing star with brighter tips, not a crisp lens.

- Shapes: `star`, `burst` (long and short rays), `glint`, `petal`, `crackle` (irregular rays).
- `sparkle_layout` places them in % of each arm from the joint to the tip: `"97, 55b / 97"` = first arm: one at the tip
  and one of the second kind in the middle, second arm: only the tip, then repeating. Empty = none.
- They can be moved or left off at any time. One that would touch another sparkle or arm is left out of the drawing
  with a WARNING. A higher `sparkle_rise` lifts it off the tube on a light guide.
- Put an LED straight below the pit: slide the sparkle until it is brightest.

## Wiring

The connectors and the controller are not fixed; the space for them is a setting. One way that works with WLED:

- **Route:** wires leave the box through the tower, run up the stem behind the strip (`cable_route = inside`) or in
  clips behind it (`channel`, stand only), pass a zip-tie anchor in the joint and meet the connector block. From there one bundle
  goes into each arm. All of it is reached by taking off the joint's cover (up to 4 screws, at the front on a wall, at the back on a stand).
- **Data:** join the arms in series (data comes back out of each arm on a thin wire), or feed arms in parallel so that
  they show the same thing. An ESP32 can also drive several outputs; [WLED names 4 as the sweet
  spot](https://kno.wled.ge/features/multi-strip/). Each output needs its own wire up the stem (`main_wires`).
- **Data level:** an ESP32 sends 3.3 V; a [level shifter](https://wled-faq.github.io/en.html) makes a 5 V strip reliable
  over the length of the stem.
- **Power:** feed plus and minus to every arm at the joint instead of only at the bottom of the stem. Choose wires and a
  fuse for the strip's current and set WLED's current limit to your power supply. Keep mains voltage outside the lamp:
  use a plug-in supply and lead only its low-voltage cable into the box.

## Assembly

You need the tubes, the LED strip, M3 x 10 countersunk screws for the joint's cover, screws for the tubes
(the render log's `SCREW LIST` has number and length: M3 x 5 and M3 x 6 grub screws for the default lamp), four
stick-on feet and the electronics. For the wall: countersunk screws with plugs (`SCREW LIST` again: 3.5 x 35 mm by
default, longer with a skirting board; 25 mm of it in the wall is an assumption), one printed spacer per tube hole. For
the stand: the stem rod and about 1.4 kg of steel shot, nuts or washers in a bag.

**Both**

1. Print the fit test, set `tube_clearance`, then print the parts. The joint needs solid walls (4 perimeters or more).
2. Cut the tubes to the `CUT LIST` and deburr them.
3. Box: stick on the feet, screw the controller to its posts, lead the power cable through the grommet and tie it to
   the anchor inside.

**On a wall**

4. Drill the tubes to the `DRILL LIST` and deburr the holes, so they do not cut the strip or the wires.
5. Put the tubes into the joint and the box without wires, stand it all against the wall and mark the holes of joint,
   box and tubes. Check for pipes and cables in the wall, then drill and set the plugs.
6. Screw the box to the wall. Push the stem into its tower and the joint onto the stem, then screw the joint to the
   wall through the two holes in its wiring space.
7. Push in the arms and screw every tube to the wall, a spacer behind each screw. Tighten gently: the head presses on the
   thin back wall of the tube.
8. Push the wires up the stem on the side away from the screw heads, then slide the strips into the tubes from
   the arms' open ends; the stem's strip goes in through the joint. The strips end before the sockets of joint and box:
   the clamp screws reach in there from the front. Now tighten those screws gently. Tie the wires to the anchor and connect them at the block.
9. Test the light, then screw on the joint's cover and press the lid on until its four clips click. Add caps and sparkles.

**As a stand**

4. Stick the strips into (or onto) the tubes and solder their wires; leave about 100 mm at the joint's end. Cut the rod.
   Put the bagged weight in its chamber.
5. Lead the main wires through the stem, push the stem into the tower down to the stop and tighten its screws. Lower
   the rod in from the top, beside the wires. Slide the lid down the stem and press it on until its
   four clips click.
6. Push the joint onto the stem, tighten its screws, tie the wires to the anchor.
7. Lead each arm's wires into the joint, push the arm in down to the stop and tighten its screw. Tighten gently: the
   screw only has to stop the tube from sliding.
8. Connect the wires at the block, test the light, then screw on the joint's cover. Add caps and sparkles.

To open the box, put a flat screwdriver into the notch at the front of its rim and lever the lid up. To take the lamp
apart, go backwards; no part is glued.

## Exporting single STL files

- Ready files for the default lamp are in [`firework_burst_lamp_print/`](firework_burst_lamp_print), already turned for
  printing.
- One part of your own design: `openscad configs/my_firework.scad -D 'part="joint"' -o joint.stl`. The names are in the
  table below. The part comes out as it stands in the lamp: turn it onto its flat side in the slicer.
- All parts, turned for printing: set your values in `firework_burst_lamp.scad` and run
  `python3 tools/build.py firework_burst_lamp`, or use the configurator's export.

**Printing** (the configurators' 3MF export sets all of this; calculated starting values, nothing printed yet). `hw_` parts are bought or drawn for the preview only.

- **Material:** PETG. Sparkles, caps, diffusers and strip clips in clear or translucent PETG, on plates of their own. The grommet
  in TPU: it has to open at its slit (about 5 % strain); PETG only works if you thread the cable through it lengthwise.
- **Sparkles:** 100 % aligned rectilinear infill, 2 walls, slow walls (50 mm/s). For clearer ones slow the infill down as well, lower the
  fan, dry the filament and use a smooth plate; the textured plate frosts the front.
- **Walls:** joint, connectors, spacers and fit test 4; more in the box's tower, round the wall screws and at the joint's stem socket.
- **Supports:** none for tubes up to 20 mm wide. Wider sockets get some that pull out of their open ends, so does the wide stem's
  wire opening in the box. With `attach_type` the joint cover gets support under the plate sockets.
- **Plates (default):** fit test first, then box with spacers, joint, lid with joint cover, clear parts, grommet: about 12.5 h and 360 g
  sliced. Parts these settings do not need are left out of the 3MF.
- **Box size:** keep the outside of the box about 10 mm under the bed size: 245 x 245 mm does not fit a 256 mm Bambu bed.

## Architecture

| Where | What |
|---|---|
| [`firework_burst_lamp.scad`](firework_burst_lamp.scad) | settings, presets, derived sizes and checks, the joint, box and assembly, preview views |
| [`configs/`](configs) | designs: a few settings on top of the model |
| [`lib/tube.scad`](../../lib/tube.scad) | sockets, retaining screws, straight connector, end caps, snap-on clips, stiffness of tubes |
| [`lib/spark.scad`](../../lib/spark.scad) | the sparkles |
| `lib/cable.scad`, `led.scad`, `pins.scad`, `attach.scad`, `shapes.scad`, `strings.scad` | grommet, zip-tie anchors and drawn wires; strip sizes; screw holes; wall plates; chamfers; lists typed as text |

The joint is computed from the arms: the narrowest gap between two sockets sets how far out they start, so each keeps
its wall, and `joint_space` sets the least room for wires. Settings that do not fit are reduced or left out and
reported, they do not stop the render.

## Assumptions and limits

- **Not printed yet.** Fits, clip force and the sparkles' brightness need a test print.
- With the strip inside, the tube must let light through (clear or opal acrylic or polycarbonate). Ordinary white PVC
  trunking hides most of it: use it open or with `strip_side = outside`, plus `diffuser = true` if you like.
- On a wall: the screws' hold depends on your wall and plugs; it was not calculated. A 7 mm screw head needs a tube at
  least 7.4 mm wide inside (the stem more, beside its wires); if it does not fit, the holes are left out with a WARNING.
- As a stand: a 12 x 12 x 1 mm PVC stem is too soft by itself: on the `large` lamp it carries only about 1.1 times the weight on it
  before it buckles. The 6 mm steel rod inside raises that to 6. Keep the rod, or use an aluminium or bigger stem.
- The tilt angles assume steel ballast. On soft carpet, or with children or pets around, use a wider box or a wall
  plate (`attach_type`).
- The box has vents but its temperature was not calculated; leave a hot power supply outside.
- The connector block and controller sizes are placeholders: set yours.

- The lid's clips bend 1.3 % on the way in (calculated, limit 2 %); their grip needs a test print. A box too small for
  four clips gets a screwed lid and a WARNING.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Electronics box | `enclosure` | PETG |
| Box lid | `enclosure_lid` | PETG |
| Radial joint | `joint` | PETG, closed face down; solid walls (4 perimeters) |
| Joint cover | `joint_cover` | PETG |
| Sparkle, first kind | `sparkle_a` | clear or translucent PETG, 100 % infill, front face down |
| Sparkle, second kind | `sparkle_b` | clear or translucent PETG, 100 % infill, front face down |
| Arm end cap | `end_cap` | translucent PETG |
| Straight tube connector | `connector` | PETG |
| Cable channel clip | `cable_guide` | PETG, standing on its end |
| LED strip clip | `strip_clip` | translucent PETG |
| Diffuser cover | `diffuser_cover` | translucent PETG, front face down |
| Power cable grommet | `grommet` | TPU (soft: it opens at its slit to let the cable in) |
| Wall spacer | `wall_spacer` | PETG |
| Wall spacer for a stem of another size | `wall_spacer_stem` | PETG |
| Tube fit test | `fit_test` | PETG: print this first |
| Attachment plate | `attach` | PETG |
| Slide track / fin | `attach_track` | PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
| Wall spacer behind the joint (skirting board) | `wall_spacer_joint` | PETG |
<!-- /parts -->

Files: `firework_burst_lamp.scad` (model), `configs/` (designs), `firework_burst_lamp_print/` (print files),
`firework_burst_lamp_configurator.html`, `tests.txt` (checked variants), `shots.txt` + `images/` (README pictures:
`python3 tools/make_screenshots.py firework_burst_lamp`), `firework_burst_lamp_log.md`.
