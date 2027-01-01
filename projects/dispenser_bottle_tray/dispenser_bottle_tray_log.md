# Folding bottle tray: design log

## v1 (2026-12-16)
- Request: a flat folding tray that clips onto the dispenser's drip tray and the lip below it (LG GSXE90EVDD, same
  fridge as the dispenser lock), so a bottle can stand diagonally under the spout. Lip from a photo: 40 mm front face,
  then a 12 mm step. Four fold ideas and three clips were sketched; Tamay chose the parallelogram cradle (folds flat
  onto the plate), the snap hook, and the thumb-screw clamp as an option. Every size is a setting; the defaults are
  assumptions (no dispenser drawing found).
- Geometry: the bottle leans on the plate's front edge with its back bottom edge on the floor; the lean is solved so
  its mouth is under the spout; with `drop` = 0 the drop is solved so its top ends `spout_gap` below the spout.
- Stop: the open lower links rest on the plate's front edge (pivot position solved for `deploy_angle`). No latch:
  gravity holds it open, the floor resting on the plate holds it folded.
- A parallelogram that folds back flat and opens forward-down turns more than 180°, so it always passes a dead point
  (links collinear with the pivots). The two links of a pair therefore run in planes side by side, and the pin
  spacing keeps the crossing screw clear of the other link when open: s >= (r + pin/2 + 0.6) / cos(deploy_angle).
- Checked: every test variant, and the swing every 15° from open to folded (no part pair intersects).
- Not printed yet.

## v1.1 (2026-12-16, review fixes)
- Thumb-screw knob limited so it stays 0.5 mm in front of the step's back wall (it reached 12 mm behind the face).
- Lean solver: takes the first 1° step where the bottle reaches the spout (the curve can turn back up, so the old
  check at 70° missed answers such as bottle 400 mm with drop 150).
- Wedge under the bottle ends at the floor front (a near-upright bottle made it very long).
- WARNING when the plate (printed on its side) is taller than a 250 mm printer.
- Snap probe (`probe = 1`: plate pushed down until the hook is level with the face edge): the arm bends 7.5 mm by
  default = 1.83 %, and 8.2 mm = 2.00 % with a 12 mm step (hook depth capped).

## v1.2 (2026-12-16)
- Tamay's redline: tilt the cradle floor and give it a front lip, both settings. `tray_angle` (-1 = the bottle's lean,
  0 = level) and `tray_lip` (15 mm). The floor line runs through the bottle's back bottom edge; link length and pivot
  height are solved for that (the pivot height is a fixed point: folded, the floor's low back end clears the plate).
- The links keep the tilt when folded: default folded height 54 mm (was 28); `tray_angle = 0` folds flat as before.
- Swing re-checked every 10-30° from open to folded: no part pair intersects.

## v1.3 (2026-12-16)
- Tamay: the tray must fold flat. A parallelogram keeps the cradle's angle, and an unequal four-bar flips the cradle
  round at the dead point (checked numerically), so the cradle is now a level frame plus a tray hinged at its front.
  Open, the tray hangs back by gravity onto a cross bar at `tray_angle`; folded, the plate pushes it flat (23.8 mm).
- The tray's drop shortens the links, so the folded cradle overshot the plate by 49 mm at 55°: `deploy_angle = 0`
  now solves the angle so the folded front ends 1 mm behind the plate edge (31.7° by default).

## v1.4 (2026-12-16)
- Tamay: no hinges sticking out; fold everything into the base like an under-desk drawer cup holder. A slide-out
  drawer can't reach: the tray must sit ~100 mm in front of a 100 mm deep base. Tamay chose the flush pocket (A).
- The plate is now a slab as high as the folded cradle (24.5 mm by default) with a pocket between the cheeks; the
  old plate is the pocket floor, so the kinematics and the stop (front edge of that floor) are unchanged. The pivot
  screws are reached through one bore per side from the slab's side faces (two round bores touched along an edge).
- Swing re-checked from open to folded: no part pair intersects. All 20 test variants pass.

## v1.5 (2026-12-16)
- Renamed to dispenser_bottle_tray (Tamay).
- Studio page animation like key_holder (PR 47): `pose` became `fold` (0 open .. 1 folded), the links carry `turn=`
  tags and the cradle and tray a new `orbit=` tag (a point swings round the pivot, the part moves without turning:
  a parallelogram's coupler) in tools/configurator_template.html. The tray's flattening is shown evenly over the fold.
  Checked headless in Chromium at fold 0, 0.5 and 1. This branch carries PR 47's configurator tool changes.

## v1.6 (2026-12-16)
- Tamay: no hard or sharp corners anywhere. New `round_r` (2 mm; 0 = sharp): every edge of the base, links, cradle
  frame and tray is rounded, thin walls by at most half their thickness. New library helpers in lib/shapes.scad:
  `round_2d()` and `rounded_extrude()` (profile corners rounded, roundover on both faces). The printed thumb screws
  keep their knurled knob. Swing re-checked, 22 test variants pass (new: round_r 0 and 6 with 2 mm walls).

## v1.6.1 (2026-12-16) review fixes
- The rounded corners let the links and the tray turn ~6° past their stops (measured by overlap volume past the
  stop): the pivot and the cross bar are now placed from the rounded corners' centres + radius; the bar rounds only
  so far that the lip lands on its flat back face. Now both touch within 1.5° of the solved angle (round_r 2 and 6).
- Tray ends round by rt (1.45) only: the hinge screws tap in there (wall round the hole was 0.6 mm).
- Fold tests at 0.25 and 0.75 (the scratch swing script had silently rendered nothing after the rename).

## v1.7 (2026-12-16)
- Tamay: an emblem on the front face, text + icon (as custombox labels) or a custom STL, or none, centred. Uses
  lib/label.scad's fitting and layout on a virtual plate the size of the face; the window's top stays below the
  leaning bottle. STL: the page's file button (centred, raised along +Z), scaled to the window height. Test STL in
  test/. Note: a block that used hook_t before its definition rendered no emblem and build.py --test still passed
  (it doesn't fail on "unknown variable" warnings).

## v1.8 (2026-12-16)
- Tamay: accept SVGs for the emblem. `emblem = "svg"` + `emblem_svg`: import(center=true) then resize() to the window
  height (CLAUDE.md's "never import an SVG" is about exact artwork sizes; resize makes the size engine-independent).
  The studio page's file button takes SVGs unchanged (`["upload", param, "svg", "", ""]` in tools/configurator_template.html).
- Test files are referenced as ../dispenser_bottle_tray/test/... : the tests run from projects/_test_<name>/, and the
  earlier STL test had silently drawn nothing (missing file is only a warning).

## v1.9
- Tamay: hook not visible with lip_h 11, step 51 x 27. Cause: the snap arm is only lip_h + plate (14 mm) long, so the
  2 % bend rule cuts the hook to 0.9 mm whatever the step allows. New `clip = "bolts"`: two printed thumb screws through
  pads on the arm, horizontally into the step under the lip (reach step_d - 0.5), for any lip height. Snap now warns to
  use bolts when its hook ends under 2 mm. A rigid tilt-in hook was ruled out: a rigid C round the lip block cannot be
  rotated on (the plate's front edge digs into the lip corner unless lip_h * tan(angle/2) >= hook depth).
- Tamay's settings (lip 50, step 40 x 28.5, recess 80, bottle 86): snap hook cut to 12.5 mm (53 mm arm, 2 %), so the
  snap warning now always points to clip = bolts (full step depth). The tray for an 86 mm bottle is 106 mm long and cannot
  fold into an 80 mm recess: the automatic deploy angle now puts its back 1 mm in front of the back wall (it used to
  aim the front at the plate edge and push the back 25 mm into the wall) and the warning says how far it sticks out and why.
- Tamay: no screw heads on the front. Bolts now go in from the back: a tunnel block (14 mm, blind thread, 1.3 mm front
  skin) behind the arm, the screw's knob is the hook under the lip and screws out up to the step depth. The block is rigid,
  so it clears the lip's underside by sqrt(tl^2 + lip_h^2) - lip_h + 0.5 (tilt-on), and the head grows to reach 0.5 mm
  below the lip. The arm grows down to cover the heads.
- Tamay: cut the tray at the recess depth instead of letting it stick out. u0 = max(full, what fits) (at least 30 mm of
  floor); the bottle's back edge then overhangs the cut end, it still leans on the plate edge. Tamay's settings: tray cut
  26 mm, folded front 2 mm behind the plate edge, no overhang.
- Tamay: 150 mm is the max plate width. The plate kept 10 mm outside each cheek; now only pin_d + 1.5 (room for the pivot
  screw head). 86 mm bottle: needs 148 mm, so 150 holds.
- Tamay: pegs instead of screws as an alternative (screws stay the default). `pivots = "printed pegs"`: 5 mm pegs
  (p6 shaft, H7 holes from lib/fits.scad) pressed through the links and 9.5 mm into the tray, turning in 5.3 mm holes;
  heads where the screw heads were (countersunk for the tray hinge). New `pegs` part (10, printed on their heads).
  5 mm pegs add 2 mm of plate per side (86 mm bottle: 152 mm; link_t = 4 brings it back to 148).
  The test build did not catch a missing `use <fits.scad>` (unknown function = warning only).
- Review fixes: countersunk hinge pegs were 2.25 mm too long (head counted twice); links grow to pin + 4 mm (warning);
  build.py --test now fails on unknown names (it found n_run used before its definition in attachment_slide_rail).
- PR review (4 comments): bolt axis now placed from the head too (M8 / M10 heads reached into the lip); pegs need only
  1.6 + 1 mm outside the cheeks (150 mm holds); pivot screw lengths rounded down to stay inside the link (warning under
  3 mm of thread); bought screws drawn in place as hw_screws1..5 so the BOM lists them. Drawing them showed the
  cradle-side screw heads hitting the tray ends (1.5 mm, level tray): those pivots are countersunk now (screws and pegs).

## v1.9.1 (2026-12-17): library parts
- The links come from `lib/linkage.scad` (angle, far pin, length, pin spacing past the dead point, link outline,
  animation tags) and the pivots from `lib/pins.scad` (tapped screw holes, turning holes, printed pegs, countersinks).
  Parts and the studio animation tags unchanged (volumes, triangle counts and the parts table compared).

## 2026-12-31: print settings
- `print_settings` table for the 3MF export; the base prints on its front face with `clip = "bolts"` when that face is flat: no emblem, no pivot
  bosses in front of the arm (no supports), on its
  side otherwise (snap strain 1.8% runs along the layers; supports only under the side over the pocket). Moving parts and emblem are
  one-colour prints. Sliced, not printed: default 9.2 h, 255 g on 2 plates.
