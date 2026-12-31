# Firework burst lamp: design log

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
