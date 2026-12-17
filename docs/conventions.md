# Design conventions

The rules every model and library part follows. The full working notes, with the OpenSCAD pitfalls learned on the
way, are in [`CLAUDE.md`](../CLAUDE.md); the library's own conventions (layers, naming, frames) are in
[`lib/README.md`](../lib/README.md#conventions).

- **Settings never stop the model without need.** Something that does not fit is reduced or left out with a
  `WARNING` in the render log and a line in the `report` table (attachments pick a smaller plate, patterns that
  would fall apart are raised instead of cut). Only settings that cannot produce a printable part stop with a
  message that says what to change.
- **Printable as designed** ([printability.md](printability.md)). Every part has a flat print face, no supports where a 45° face, a teardrop hole or a short bridge will do, snap fits bend 2% or less, cut-through
  patterns are tied into one network, every part is one watertight piece (the tests check this). Parts that stand
  out are chamfered.
- **Library first, one way to do each thing.** Patterns, shells, containers, attachments, LED and cable parts,
  fonts and fits come from `lib/`; projects add only what is specific to them.
- **Separate printable parts** instead of one fused model; multi-colour reliefs are one part per colour on the
  same plate. Long parts are split at a natural joint for a ~250 mm bed and joined with dowels.
- **One mounting system.** Every hanging or standing model has the same socket, and every attachment plate fits it,
  so plates can be swapped at any time. Mounting zones are built into the wall, flush with its inside face.
- **Patterns without waste.** No solid plate behind a patterned wall: solid zones are part of the wall and the
  pattern joins them.
- **Fits** come from `lib/fits.scad` (ISO 286); sliders on rails have 0.25 mm clearance per side.
