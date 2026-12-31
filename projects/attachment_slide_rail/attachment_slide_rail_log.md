# Slide rail – design log

## Print settings (2026-12-31)
- 2026-12-31: `print_settings` table for the 3MF export; runner now printed channel up (its channel roof hung free over up to 5.7 mm beside the end stop's groove), test plate and rails PETG, support pads under the end stop's tongue. Sliced in Bambu Studio, not printed yet.

## Springs and tongue free (2026-12-31)
- The snap springs of the runner's own rail were fused to its body along their whole underside (35 mm² each): 0.6 mm of air
  under them now (`under` in `slide_rail()`); three layers, the ceiling above bridges to the shoulders' supports.
- End stop's tongue: the gap under it was closed below, its support could only be picked out through 0.6 mm slots. The rail's back is
  open under the tongue now and one support stands there on the bed. Tongue thickness, length and strain (0.7%) unchanged.
- Check part `hw_flex` = the room both need; a check fails when a rail or runner piece reaches into it.
