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

## v1.1 (2026-12-16, review)
- The lip limit "2 x play" was wrong (too strict): it assumed the hook is a full disc, but the half moon is only the
  top of one, so the lifted core clears it until it meets the horns. The limit is now computed from the moon's
  outline (`lift_max()`: 18.3 / 11.6 / 8.2 mm for 76 / 38 / 25 mm cores at 1.5 mm play).
- New check part `hw_lift` (the core lifted by the lip height, may touch the roll): `hw_lift ~ mount >= 0` in every
  variant. Proved it bites: with the clamp removed, lip_h = 10 on washi and electrical tape fail with an overlap.
- Top flange: `roll_gap` is raised to lip + 1 mm, otherwise a full roll could not be lifted over the lip.
- Removed a root-flare limit that protected nothing.

## v1.2 (2026-12-17)
- Tamay asked for a tape mount in a tape mount: a hook below the main one so a small roll hangs inside the duct
  tape roll's core. `inner_preset` (none default) + custom size. The inner hook stands on the plate (a stem from the
  main hook would cut through the small roll), its roll's top sits 2 mm + its lip under the main hook's belly, and
  the largest roll is solved in closed form (`outer_d2_max`): the lifted main core's bottom is the limit.
- The lip no longer grows below the belly of its half moon (it only has to stand up at the top); otherwise a wide
  inner roll ran into the main lip.
- `hw_lift` / `hw_lift2` are now the whole roll (core to outer diameter) lifted by its lip and swept along the
  hooks, so they also catch a roll running into the other roll or the hook above it. Proved: with the 2 mm margin
  set to -2 five inner variants fail.
- Plate: `plate as asked` warned with plate_d = 0 when root_flare > 4 (auto size below the hook's minimum); it now
  only warns for a typed plate_d.
- Tamay: the inner roll slid back to the wall, where it is hard to fetch; asked for a configurable stopper / forward
  pusher. `inner_align` front (default: front flush with the main roll) / offset (`inner_offset`, capped at the main
  roll's width) / wall; the stop is a tube collar round the inner axis, `inner_stop_h` past the core and kept inside
  the inner roll's outer diameter, so the main roll's clearance rules stay valid. The lifted-roll check starts at the
  collar.
- Tamay: the tube collar used far too much filament; asked for a small lip / wall behind the roll instead. Now a stop
  rib on the inner hook: the lip outline grown by play + `inner_stop_h`, 1.2 mm flat with its front face as the seat,
  45° slope behind it. No room for it behind the roll (small offset): no rib, the roll sits at the plate.
- Review of PR 54: an inner core with 2 x play or less gave an inner hook of radius 0 that was still reported as
  fitted; now the inner hook needs a radius of 4 mm or the roll is left out with a WARNING. The stop rib was dropped
  silently when its 45° slope had no room (offset 5, painter's 25 + office 19): it is now cut off at the plate face
  and stands on the plate there, so it is always built where the roll must stand forward. The rib's height cap now
  subtracts the play (it stood up to play - 1 mm past the inner roll). `inner_offset` is documented as counted from
  the main roll's back face. `stop_rib()` takes its values as parameters; `outer_d2_max` split into named steps.

## Print settings (2026-12-31)
- `print_settings` table for the 3MF export: PETG, 6 walls, supports only under the socket ceilings, brim for a long hook on a small plate; with a flange (`mount_face` top / bottom) the attachment parts are now turned flat for printing (they stood upright). Calculated, not printed.
