# Measuring kit for the dispenser projects: design log

## v1 (2026-12-17)
- Request (idea B1, picked by Tamay): one print that replaces the guesses in `dispenser_lock` and
  `dispenser_bottle_tray`. The tray's lip and step sizes are already Tamay's measurements, so the kit covers the
  lock: paddle stand-out and travel, the clip's clearance on the band (and the bead's height), the beam's width
  for the anti-twist jaws.
- Depth staircase: steps `depth_min`..`depth_max` by `depth_step` (default 1..15 by 0.5), 4 mm each, whole mm
  engraved on the step. Hold its bottom on the wall beside the paddle: reading at rest = `paddle_proud`, reading
  pressed (water flowing) = `paddle_proud - press`.
- Test clips: `lib/clip.scad`, the lock's clip (wall, opening, optional bead) at each clearance in `clip_clears`
  (up to 4), 8 mm tall, the value engraved on a tab at the front. Snap strain reported and warned over 2 %.
- Beam gauge: a tapered slot from `beam_max` to `beam_min` over `beam_len`, a tick every 2 mm of width, a number
  every 10. Push it onto the beam until both sides touch.
- 2026-12-31: `print_settings` for the 3MF export: PETG, no supports, one colour, gauges and clips on a plate each; staircase in 0.1 mm
  layers when its steps leave the 0.2 mm grid; clips all walls (`ring_wall`). Calculated and sliced, not printed.
