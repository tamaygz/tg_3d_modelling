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
