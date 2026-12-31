# Firework burst lamp: design log

## Print settings (2026-12-31)
- 2026-12-31: `print_settings` table for the 3MF export: clear PETG sparkles on one plate, grommet in TPU, denser tower, stem socket and wall screw places, supports only for tubes over 20 mm and plate sockets. Sliced for the default and four variants, not printed.

## v1.2 (2026-12-31)
- Request: clip-on lid as the default for the electronics box (`lid_fixing`; `screw` = the four corner screws as before).
- New `lib/snap.scad`: tab under the lid, 45 degree hook, groove in the wall. Checked by lifting the lid in the model: free
  up to 0.2 mm, then the hooks catch. Clips avoid tower, wall screws, cable holes and weight chamber.
- The box's mesh had open edges on a wall: the tower's back lay exactly in the box's back face. It now ends 0.05 mm inside.

## v1.1 (2026-12-31)
- Request: wall mounting as the default (screw holes in the tubes and in the radial joint, stem at the wall, box below
  it), the self-supporting stand as an option. New setting `mounting`; `stand` gives the parts of v1.
- On the wall the joint is mirrored: its closed face lies on the wall, cover and clamp screws look to the front. The
  wall plane is as far back as clips and caps need (9.2 mm from the middle of a 12 mm tube), so tubes get spacers.
- Joint: two countersunk holes through its back in the wiring space, placed clear of the connector block and the anchor.
- Stem holes stand off the middle, away from the wires. First draft had them mirrored onto the wires: the `hw_screws` ~
  `hw_cable` check found it. That check now runs for every variant.
- Review fixes: on a wall the clamp screws come from the front, onto the strip. The strip now ends before the sockets
  (`hw_clamps` ~ `hw_strip` checks it) and straight connectors have no screws there (the stem is screwed to the wall).
  Missing holes in joint or box give a WARNING, the stem's drill list is per piece, `skirting_t` for a skirting board.
- Second review: screw lengths follow the wall thicknesses (`SCREW LIST`; M3 x 6 countersunk barely reached the stem in
  the box, so clamping uses grub screws), tube screw positions are defined once, an assert compares drill list and holes.
- No rod, ballast, tilt or buckling checks on a wall; the rod would block the screws.

## v1 (2026-12-31)
- Request: a parametric generator for LED firework lamps from 12 x 12 mm cable tubes: floor box for WLED, one stem, a
  radial joint with a planar burst, plus clip-on translucent sparkles that spread the light of the LEDs below them.
- Tube interface in `lib/tube.scad`: sockets with a stop and a flared window for the wires, retained by a screw from
  behind that cuts its thread in the printed wall and presses on the tube (no hole in the tube).
- Joint: sockets start where the narrowest gap still leaves 2.4 mm between neighbours. Arms that would push it past the
  bed are left out. The back is one cover: all wiring is reached without pulling a tube.
- The wiring space is round and the socket windows are straight, so a 20 mm tube left a sliver of wall at the
  window's corners that the wires hit. `window_through()` clears it.
- Stem: a 12 x 12 x 1 PVC tube of 1 m under the `large` burst has a buckling safety of about 1.1. A 6 mm steel rod
  beside the strip raises it to about 6. Report rows and a WARNING below 4.
- Balance: the floor may tilt at least 10 degrees before the lamp falls (own target, not a standard). `organic` had a
  900 mm stem and 9.8 degrees, now 800 mm and 10.7.
- Sparkles: 45 degree pit over the LED (clear PETG reflects totally above 39.6 degrees), 45 degree bevels behind the
  rays. Geometry only; brightness not tested.
- Strain of the clips 1.5 %. Weights, tilt, buckling and droop are estimates from typical material values.
- Not printed yet.
