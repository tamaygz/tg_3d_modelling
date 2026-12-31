# LED kit – design log

## v1 (2026-11-15)
- lib/led.scad: one cross-section (3 mm floor with T-slot, 1.6 mm walls, diffuser grooves) drives the track,
  diffusers, keys, end caps, corners (sweep with 12 mm straight ends) and the host recess cutter.
- lib/cable.scad: cable clip, flat cable clip, zip-tie mount, duct + snap lid, split grommet; route/notch/hole cutters.
- Checks: strip, diffuser, key, cap, corner and lid clear their mates. Diffuser and lid snaps bend 0.25 mm (probes).
  Combinations tested: all corners × flat/dome/none × 5/8/10/12 mm and IP65 × shallow/deep × glue/screw.
- Fixes during design: the duct lid's legs were too short (15% bend; now 5 mm long, about 1.4%); the dome diffuser
  needed ledges to join its legs; the end-cap hole was tangent to the top face.

## v1.1 (2026-11-15) – housekeeping
- Screw holes use the shared `csk_hole()`; geometry unchanged. 6 variants in tests.txt, all passing.

## 2026-12-31 – print settings
- `print_settings` table for the 3MF export; PETG throughout, grommet TPU. Orientation: key x180, clip on its side, dome
  diffuser on its legs (`auto` stood it on end, 200 mm tall), corners as modelled, bent corner diffusers on their edge.
  Sliced in Bambu Studio, geometry unchanged, not printed.

## v1.2 (2026-12-31) – diffuser snap under 2%
- Leg (0.8 mm) and track wall (1.6 mm) share the bump's 0.25 mm by their stiffness; the first estimate looked at neither. Worst
  contact point: 2.1% with 10 / 12 mm strips, 2.7% with 5 / 8 mm strips (shallow track), 1.1% or less with IP65 strips and deep tracks.
- The bump follows the wall height now (`led_snap_bump()`): 0.21 mm over the wall at 10 mm, 0.17 mm at 5 / 8 mm, 0.25 mm where the
  strain allows it; at most 1.84%. `probe = 1` shows the same overlaps. Straight pieces only: a bent corner's wall is stiffer.

## Prints and feedback
- (none yet)

## Open questions
- Strip sizes are typical values: check them against the user's actual strips.
- Diffuser snap force in PETG; the clear-PETG wall thickness (1.0 mm) versus how much light it lets through.
