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
