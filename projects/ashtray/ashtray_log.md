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

## v1.1 (2026-11-29)
- Tray style: outline `round`, `polygon` (flat side at the front) or `wavy`, and any of the 15 `lib/patterns.scad`
  patterns on the tray's side wall, raised or recessed, with plain bands top and bottom (same `pattern_sized()` /
  `container_walls()` path as custombox). The bowl and the rim follow the outline's smallest radius, so every outline
  stays one piece (a triangle once fell apart when the bowl was wider than the outline).
- Lug / twist-off jars (user's jar): `lib/thread.scad` `thread_solid(segment=)` draws each start as a piece covering
  that share of a turn, with 12 degree run-outs. The connector keeps the continuous multi-start groove, which takes
  the pieces. `thread_starts` up to 8.
- Checked: 35 variants in `tests.txt` (+2 lug jars, +8 tray styles).

## v1.2 (2026-11-30)
- `tray_lip = "one_piece"` (user request): tray, tube and connector in one part, printed upside down (rim on the bed).
  Upright was ruled out: the tray's underside would be a flat overhang all round the tube, and the fixed funnel's
  lower end would start in the air. Upside down the only surfaces facing the bed are the bowl and the rim's inner
  wall, so the bowl is raised to at least a 45 degree cone from the opening's edge and the rim's wall leans at most
  40 degrees; the automatic opening is the tube's bore (a small opening would leave a shallow cone). The insert
  funnel then drops into the opening and hangs on that cone. No pins, no lip; the snuffer is left out (it would bridge).
- `tray_pattern_area`: the pattern can also run over the rim's top (flat 2D relief or engraving, inside the top edge)
  and down the rim's inner wall: `container_wall_taper()` with the circle's points in reverse order builds a leaning
  wall whose pattern faces the axis (the wall's body goes into the rim). Facets of that wall are fine enough that
  no plain posts appear at its joints (`n_in`). Recessed: the rim's material behind it is replaced by the wall.
- Checked: 45 variants in `tests.txt` (+6 one piece, +4 pattern areas).

## Prints and feedback
- (none yet) Print the mount first and screw it onto your jar to check `thread_d`, `thread_depth` and `thread_clr`.

## Open questions
- Mason preset sizes are from the 70-450 / 86-450 finish names and common 6 TPI; measured jars may need 0.2 to 0.5 mm
  changes to `thread_d` or `thread_clr`.

## v1.3 (2026-11-30)
- Attachment plates (user request): `/* [Mounting] */`; with a type set, the tube below the lip gets a pad with the
  standard socket and grows as long as the pad needs (`tt`), so the ashtray hangs on a wall, railing, desk edge or
  pegboard without a table hole. The table reference and its checks are left out then. No roof / stand / fin.
- Checked: 6 new test variants (wall, clamp + printed container, pipe M, skadis with angle joint, two hooks, one-piece top with a wall plate).

## Print settings (2026-12-31)
- `print_settings` table for the 3MF export (sliced, not printed): PETG in one colour, 4 walls, mount on its own plate first; supports only at the sockets' lower ends, the one-piece fixed funnel's upper edge (a 2.4 mm ledge that starts in the air) and in funnels under 45 degrees. README names the heat limits.

## v1.4 (2026-12-31) – one piece: no ledge at the fixed funnel
- The one-piece top took the insert's seat height for the fixed funnel too, so its upper end stood 2.5 mm above the opening's edge as a
  free ring in the bowl (2.4 mm wide, 664 mm²) that started in the air in print. It starts at the opening's edge now; the support
  enforcer is gone. Check part `hw_bowl`: nothing may stand in the bowl's hollow of a one-piece top.
- A one-piece top with a small `open_d` (e.g. 50) has a flat ring in its bowl, 2 mm over the bed and up to 15 mm wide: gets support in the export.
