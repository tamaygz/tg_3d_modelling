# Table ashtray on a jar – design log

## v1 (2026-11-29)
- New project from issue 9 (rim-hanging screw-on jar ashtray). Parts: tray, mounting lip + connector, funnel insert,
  lid, printed screw container; references: jar, can, table, centring pins.
- `lib/thread.scad`: `thread_solid()` gained `profile` (iso, trapezoid, round, buttress), `depth`, `starts` and
  `left`. Defaults are unchanged, so existing threads (clamp screws, planter tank cap) stay the same. The connector's
  thread is the jar's thread grown by `thread_clr`, both placed a whole number of pitches from the jar's rim, so
  they mate in the assembly and the checks measure real play.
- Print orientation drove the split: the tray is a flat-bottomed annulus (all features face up, no support); the
  funnel moved into the mount (fixed) or a separate insert, both printed upside down with walls of 45 degrees or more.
  A first version centred the tray in a 2 mm recess of the lip; printed upside down, the recess floor was a 115 mm
  flat overhang. Replaced by 3 filament pins in blind holes (holes open to the bed in both parts) and a 45 degree
  countersink for the insert's flange.
- Mount: the bore keeps `tube_wall` from the outside along the 45 degree taper to the connector (a straight bore
  cut the connector off the tube when the jar sat far below the table).
- Funnel, chute and printed container: clipped / grown so the funnel clears the jar's mouth, the stop ring and the
  floor (15 mm); every change is reported.
- Not attached with plates (the attachment system is for hanging or standing hosts): the ashtray hangs in the hole.
- Checked: the default build and 25 variants in `tests.txt` (presets, custom threads with every profile, 2 and 4 starts, left-hand,
  gasket, jar inside the hole, deep drop, every bowl / rest profile, lid, snuffer, all funnel modes, long chutes,
  printed container with rings / tabs, cans that do not fit). All parts one watertight piece, no overlaps.
- Not done (issue's "other optional features"): fused tray + lip (it would need support), interchangeable adapter
  rings, decorative patterns on the tray, printed gasket ring part, a lid for the printed container.

## Prints and feedback
- (none yet) Print the mount first and screw it onto your jar to check `thread_d`, `thread_depth` and `thread_clr`.

## Open questions
- Mason preset sizes are from the 70-450 / 86-450 finish names and common 6 TPI; measured jars may need 0.2 to 0.5 mm
  changes to `thread_d` or `thread_clr`.
