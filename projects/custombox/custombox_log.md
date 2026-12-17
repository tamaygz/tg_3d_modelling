# Custom box – design log

## v1 (2026-11-16)
- One model for boxes, baskets, bins and bowls, following the MakerWorld Paramacraft examples the user sent
  (rounded boxes with lattice and woven walls, sloped and wavy rims, plain rim and base bands, inset lid).
- New library `lib/shell.scad`: outlines (box runs with round / chamfer / square corners, ellipse, squircle, wavy),
  a rim height field, the unrolled wall strip, and `shell_wrap()` which bends a flat panel round the outline.
- `lib/patterns.scad` extended generically: `$pat_window` builds any pattern / panel / lining piece by piece
  (checked: two halves add up to the whole for all modes), every generator takes a `center`, and `border` may be
  [sides, bottom, top] so a wavy top edge keeps a band of constant height.
- Decisions:
  - Walls are flat facets, one per outline edge, each a windowed `pattern_panel()`; a straight side is a single
    facet, so a rounded box is about 30 solids and builds in seconds. No 3D booleans except for weaves.
  - The rim is a height field over the plan (not a function of the distance round the box), so it is continuous
    on any outline and front / back / sides stay consistent.
  - Corners: "pattern" wraps one pattern round (cells fitted to the perimeter), "solid" gives each wall its own
    panel and allows different front / back patterns.
  - Inset lid on a 45° ledge instead of a lip: both lid faces stay flat, any pattern mode prints face up.
  - Mounting through a boss on the back wall, because walls are thinner than the 4.5 mm attachment socket.
- Fixes during design (found by the watertight / one-piece checks):
  - the two ends of a wrapped wall met face to face at the seam: strips now reach 0.3 mm past their ends;
  - identical cut-outs of neighbouring facets nearly coincided at the joints (non-manifold slivers): every other
    facet is pulled in and set back by 0.04 mm (`SHELL_SHRINK`); first attempt cancelled itself for cut-outs
    (hole and material both moved), fixed with a clip-only helper for negative shapes;
  - the floor edge lay exactly in the wall's outer faces: floor outline 0.05 mm inside;
  - the lid ledge poked 0.01 mm into the lid.
- Checks: every variant in tests.txt gives one watertight box (and lid); lid and plates clear the box.

## v1.1 (2026-11-16) – mounting built into the wall, ties
- User feedback: the boss behind the patterned back wall printed twice (wall, then plate). Now the back wall has
  a solid zone with the sockets (`container_mount()`): pattern joins its sides, thickened to 6 mm only there, 45°
  underside when it floats, merges with rim / base band within 10 mm. Seam moves to the back left corner when mounted.
- Flowing waves and ripples get ties automatically when cut through (lib/patterns.scad `pattern_tied()`).

## v1.2 (2026-11-16) – fin, slide track, ball joint
- `attach_type = "fin"`: socket under the floor in a solid floor zone (thickened upwards), slide plate + fin with a
  blade for anchoring between sofa cushions (user's snack and drinks box). `slide` track and `attach_joint = "ball"` too.

## v1.3 (2026-11-16) – no seam where the wall closes
- User report: with Voronoi the pattern did not match where the wall's two ends meet. Cause: random patterns do
  not repeat (and earbuds / sunglasses never fitted any pattern to the perimeter). Now every wall that runs all
  round uses `pattern_wrapped()`: cells scaled to fit, wavelength fitted, Voronoi / Truchet repeat after one round.
  Measured: mismatch at the seam 140-340 mm2 before, none after, for all patterns.

## v1.4 (2026-11-17) – flush mounting zone, chamfers, fin everywhere, all parts in the configurator
- User feedback (4 points): (1) the mounting zone still stood out behind the wall: it is now flush outside, the
  sockets are cut in from behind and the extra thickness is a pad with 45° edges on the INSIDE; the inside face
  stays closed. (2) Sharp edges on parts that stand out: slide carriage, ball-joint adapter and fin base are
  chamfered. (3) Fin option now in every container project. (4) The fin was missing in the configurators because
  they read the parts list at default settings: the tools now read every possible part (`$all_parts`).

## v1.5 (2026-11-22) – mounting zone flush inside, grows outward; shallower socket
- Mounting zone reversed (user request): flush with the INSIDE face of the back wall, using the wall's own
  thickness; only what the socket still needs grows outward behind the wall as a pad with 45° edges (flat at the
  bottom on the floor). The inside is the same as without a mount, so the extra depth that used to make room for
  an inside pad is gone. Socket 4.0 mm + 1.2 mm closed back = 5.2 mm (was 4.5 + 1.5 = 6.0); plates unchanged in
  how they swap, every type keeps the same socket. Magnet default 8 × 2 mm.

## v1.6 (2026-11-22) – compartments, rim per wall, clearer settings
- Compartments (user request): `compart_rows` x `compart_cols`, or a layout in % per row ("33,33,33 / 50,50 / 100"),
  row sizes (`compart_sizes`), rows-first or columns-first. Dividers match the walls they run along (front/back
  for dividers along x, sides for dividers along y) or take their own pattern / none, follow the rim (slopes,
  waves, notches), can be thinner (`divider_t`) and lower (`divider_drop`), stay under a lid, and get a finger
  notch (`divider_notch`). Solid joints in the outer walls and a solid floor strip under each divider. Ends stop
  mid-wall on any outline (round corners, ellipse, wavy sides). Built from lib/container.scad
  (`container_layout`, `container_grid`, `container_dividers`), text read by the new lib/strings.scad.
- Rim per wall: `rise_front/back/left/right` (they add up) and a notch per wall (`notch_*`, `notch_*_w`), from
  the new `shell_rim()`; a notch too deep is made shallower (WARNING + report).
- Wave settings renamed `rim_wave_x_amp` / `rim_wave_y_amp` (amplitude, mm) next to `_count`; every setting now
  has its own description line (paired settings had shared one, so the configurator showed none for the second).
- Fit, do not fail: compartments under 8 mm are left out, a divider drop that would cut into the bands is
  limited, sizes that do not add up to 100 are scaled.

## v1.7 (2026-11-28) – no 250 mm cap, size from compartments
- Bug (user): in the web configurator a width above 250 changed nothing. Cause: the page's OpenSCAD clamps every
  value to its Customizer range, and width / depth were `[30:1:250]` (desktop OpenSCAD does not clamp, so the tests
  never saw it). Ranges widened (sizes 1000 mm, height 500, rise / notch / drop to match); a box larger than
  `bed_size` (256) now gets a WARNING and a report line instead of a hidden cap.
- `size_from = "compartments"`: give one compartment's inside size (`compart_w` x `compart_d`) and the grid; the
  box size follows (8 x 60 x 60 in 2 x 4 = 252 x 127.2 mm).

## v1.8 (2026-11-29) – mounting on the back or under the floor, rounded zone that meets the pattern
- `mount_face` (auto / back / floor): any plate type can go in the back wall or under the floor (the fin always
  goes under the floor). `mount_margin`: the solid wall around the sockets (default 4 mm); the zone's corners and
  the pad behind it are rounded by it.
- The zone now grows to every pattern opening it touches, so its edge runs along the ribs and no opening is cut
  short next to it (user: "touches the surrounding wall pattern and not air"). Built in 2D: the pattern is laid
  over the whole wall / floor and the zone cut out of it, so the bands' frame no longer follows the zone's edge.
- Web configurator: "Show parts" checkboxes (with part = all) to show and export any set of parts.

## v1.9 (2026-11-30) – mounting on a curved back
- Any outline can carry plates on its back now: when the back has no straight edge long enough (ellipse, squircle,
  `side_wave`, large corner radius), `container_mount()` builds a pad (`attach_pad()`) whose flat face holds the
  sockets; the wall under it stays solid, the pattern stops round the pad's footprint, nothing enters the box.
  Straight backs build exactly as before. A mounted ellipse / squircle starts its outline at the front, so the
  seam is away from the pad.

## Prints and feedback
- (none yet)

## Open questions
- Lid clearance 0.3 mm and ledge width 1.6 mm: confirm on a print.
- Thin lattice walls printed upright: check stringing and the bridges of wide cells.
- Wanted next? Two-colour export (frame and pattern as separate parts), tapered (leaning) walls, dividers, handles.

## v2.0 (2026-11-30) – open walls
- `front_wall`, `back_wall`, `left_wall`, `right_wall`: each side of the box shape can be left out for open,
  drawer-like bins and open-ended trays. The outline is rotated to start at a missing side, so the walls that stand
  form stretches that never wrap the seam; each stretch is one panel with plain posts (`post_w`) at its free ends
  (solid corners: every side its own panel as before). A corner stays while one of its walls does.
- Skipped on a missing wall: its rim notch, the lid (nothing to rest on), and a back mount, which moves under the
  floor. Round shapes keep their wall (WARNING). Report line `open walls`. The width range was already 30–1000.

## v2.1 (2026-11-30) – slide-in label plates
- New `lib/label.scad` (holder + plate + raised text + icon) and `lib/icons.scad` (115 icons from Pictogrammers MDI,
  Apache 2.0, converted by `tools/make_icons.py`; no brand logos, so "arduino" holds boards and ports).
- Custombox `/* [Label] */`: wall, bottom / center / top + offset, shift along the wall, text size in pt (sets the
  plate height), width (0 = auto), count side by side, font, icon left / right. The holder gets a plain zone in the
  wall (solid behind it). Plate + text = part `label`; the icon = part `label_icon` (same `plate=label`, own colour).
- Fit, not fail: smaller text / narrower plate / limited offset, or left out on round shapes, open walls and where
  the back wall's mounting zone sits. 10 test variants.
- Tools: build.py's tests and make_screenshots.py no longer split a line at a `;` inside a quoted value.

## v2.2 (2026-11-30) – rim slope towards the open side
- `open_drop`, `open_slope_len`, `open_slope_style`: the rim falls towards each open side (`shell_rim_slope()` in
  lib/shell.scad: straight, concave, convex, s_curve), added to raises, waves and notches. Limited so every wall keeps
  floor + bands (WARNING); notches get what is left. 6 test variants.
- Two opposite open sides each slope over half the box (full-length slopes from both ends added up to a flat rim).
- Marketing: page `10_bins.png` (open bins, labels, icon sampler), a labelled scoop bin on the cover, plate 3 of
  showcase.3mf (bin + label + icon registered on it as a second colour; make_showcase_3mf.py orientation "+").

## v2.3 (2026-11-30) – label holder blends into the pattern
- `container_wall` plain areas take `snap = true` (6th field): they grow to the pattern openings they touch, with the
  same code as the mounting zone (now shared), so the label holder's solid area ends on ribs, without sharp stubs.
- The label text is its own part (`label_text`, COL_INK like the icon): readable in the configurator, own colour.
- The bottom stop is two corner pieces (at most 12 mm each) instead of a full-width bar.

## v2.4 (2026-11-30) – stacking
- Asked for on r/openscad ("any way to stack the boxes?"); the three ideas from that thread (recess, post-and-socket,
  lip) are the three styles of the new `lib/stack.scad`, set with `stack` (none / foot / collar / pegs), `stack_h`,
  `stack_clearance` (0.3 mm per side; Gridfinity uses 0.25), `collar_t`, `peg_d`, `peg_h`, `stack_pegs`.
- foot: the lowest `stack_h` step in at 45° (hollow, the wall runs round the step), the rim's inner edge is chamfered
  into a seat for it. collar: 45° flare + collar round the outside of the rim. pegs: corner posts, pegs up, sockets
  below. 45° faces in 0.2 mm slices (robust on any outline); the seat is one step deeper so the steps never overlap.
- Checked with an intersection of two copies: touching at `stack_pitch()`, a clash 0.25 mm lower and 0.6 mm sideways.
- Dividers and the inset lid go below the foot of the box above; labels keep off the foot and the collar; open walls:
  foot wall and collar follow the standing walls, posts at open corners are left out; a collar leaves the back out
  when the box hangs on back plates; a foot is left out (WARNING) when a mounting zone reaches the floor, and every
  style when the rim is not flat or the box is too low. `stack_show` draws boxes stacked on top in the preview.
- 19 test variants; pictures custombox_stack*.png, lib/examples/stack_styles.png, marketing/images/12_stacking.png.

## v2.5 (2026-12-17) – tilted rows for a door
- Tamay wants tools on the inside of a cupboard door at little depth, in top-open trays stacked in rows, each
  row angled, every lower row recessed into the room the upper row's tilt leaves. Answers to the questions asked:
  rows lean out (top away from the door), one angle for all rows, slots per row like the compartments, one piece,
  the attachment system, the box's own settings for walls and rim; first use: his measuring tools (photo).
- New `lib/rack.scad`: `rack_spec()` puts the rows' back bottom edges on a plate and steps each row down by the
  smaller of two placements that work: the upper floor parallel over the lower tools (height + headroom along the
  tilt), or the whole upper tray in the wedge behind the lower row (possible once depth / sin(angle) is less than the
  tools' height). The plate is a ladder (rails, a band per row, socket pads; 5.2 mm so a socket fits anywhere),
  cheeks and a wedge strip tie each tray to it. No solid plate (print time).
- custombox: `rack = true` builds the rows from the box's wall, rim, floor and divider code per row
  (`rack_slots` in mm, top row first, narrower rows stretched), sockets in the top and bottom rows, `hw_items` draws
  the tools and the tests check they clear the rack. Lid, stacking, label, open walls and other shapes are not used
  (warning). Prints lying on its side (`print=y90`): no overhangs in the side view, dividers bridge.
- Preset `measuring_tools`: sizes from the Bosch manuals (PLR 15 100 × 36 × 23, PLR 25 104 × 58 × 36, PLL 1 P
  154 × 30 × 24), the rest (caliper, folding ruler, tapes) estimated. Not measured, not printed.
