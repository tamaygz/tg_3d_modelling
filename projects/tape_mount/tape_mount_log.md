# Tape mount: design log

## v1 (2026-12-16)
- Request: a tape roll mount like a reference photo (a yellow half-moon hook on a steel surface, a FrogTape roll
  hanging on it by its core), mounted on the back (wall) or top with the regular attachment system, configurable
  sizes, presets for common tapes with EU sizes and standards, plus a custom option.
- Hook: top of a circle `hook_clearance` (1.5 mm) under the core radius minus a 1.3 × larger circle below, horn tips
  rounded by 1.2 mm. Automatic depth 0.4 × radius (5..20 mm).
- Lip: a full-outline lip could not be passed (the horns grow beyond the core and lifting does not widen the sides).
  So the lip is the moon grown by `lip_h` clipped to the hook circle lifted by `lip_h`; the lifted core must hold
  both the hook and the lip, which works up to 2 × play. Proved with an intersection probe on the duct, washi and
  electrical presets: lifted by the lip height the core ring is clear, 0.3 mm lower it hits.
- Mount faces: back (sockets in the round plate, placed in its inscribed square), top (flange over the roll, under
  a shelf) and bottom (flange under the roll, on a desk). The flange runs the whole hook length, so the roll's
  weight sits under / over the sockets; 45° gusset to the web. "Top" was read as "under a shelf"; "bottom" was
  added for the other reading (standing on a surface).
- Printed as modelled (plate on the bed): the layers cross the hook, but its section is so large that a 1 kg roll
  gives well under 1 MPa of bending stress.
- Preset roll diameters are estimates from length × thickness (tesa / 3M data sheets), not measured.
- Not printed yet.
