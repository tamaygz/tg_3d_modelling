# Dispenser paddle lock

<table><tr><td align="center"><img src="images/dispenser_lock.png" width="250" alt="locked: the cam holds the paddle pressed"><br><sub>locked: the cam holds the paddle pressed</sub></td><td align="center"><img src="images/dispenser_lock_open.png" width="250" alt="open: the cam points right, away from the paddle"><br><sub>open: the cam points right, away from the paddle</sub></td><td align="center"><img src="images/dispenser_lock_front.png" width="250" alt="from the front: knob with its pointer"><br><sub>from the front: knob with its pointer</sub></td></tr><tr><td align="center"><img src="images/dispenser_lock_back.png" width="250" alt="from behind: the cam's presser"><br><sub>from behind: the cam's presser</sub></td><td align="center"><img src="images/dispenser_lock_cam.png" width="250" alt="the cam: D-hole, flange seat, smooth presser"><br><sub>the cam: D-hole, flange seat, smooth presser</sub></td><td align="center"><img src="images/dispenser_lock_bead.png" width="250" alt="inside the clip: the grip bead"><br><sub>inside the clip: the grip bead</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_lock)** · or open `dispenser_lock_configurator.html` from this folder · [model](dispenser_lock.scad) · [print files](dispenser_lock_print) · [design log](dispenser_lock_log.md)

Keeps a fridge's water dispenser running hands-free: a C-clip snaps onto the dispenser's round head (open at the
back, round the beam that joins the head to the fridge) and carries a bar beside the push paddle, and a cam on that bar holds the paddle pressed until you turn it off.

**How it works.** Turn the knob round one way: from right over the bottom to the left, the cam's presser slides
onto the paddle and pushes it in (it clicks there: locked, water runs). Keep turning over the top and it slides
off again and clicks at the right (open). It turns all the way round, so you can also turn it back. The point on
the knob shows where the presser is.

| Group | Settings |
|---|---|
| Dispenser | `head_d` (91 mm), `ring_h`, `ring_clear`, `ring_wall`, `opening` (wider than the beam), grip bead `bead_z`, `bead_depth`, `bead_w` |
| Paddle: measure yours | `paddle_edge`, `paddle_front`, `press`, `paddle_proud`, `paddle_top`, `side_wall` |
| Lock | `lock_drop`, `axle_x` (0 = automatic), `reach`, `cam_w`, `knob_d`, `clicks` |
| Preview | `turn` (180 = locked, 0 = open), `ghosts` |

## Measure before printing

The paddle settings are estimates from photos (91 mm head): **measure yours**, from the centre of the dispenser.
- `paddle_edge`: how far right of the centre the paddle's right edge is (33).
- `paddle_front`: how far behind the centre the paddle's front face is, at rest (20; + = towards the fridge).
  Easiest: lay a ruler across the bottom of the head, front to back, and measure to the paddle.
- `press`: how far the paddle goes in until water runs, at the height of the lock (3). Too little and nothing
  runs; a little more is fine. Reprint only the cam to change it.
- `paddle_proud`: how far the paddle stands out of the wall behind it (the presser must not reach that wall).
- `side_wall`: where the recess wall right of the dispenser is (the cam's tip and the bar must stay left of it).

Settings that do not fit are adjusted and reported (WARNING lines in the console and the report).

## Assembly

1. Push the shaft's flange into the cam's back (the D lines up), the shaft through the bar from behind.
2. Slide the knob onto the shaft from the front, its point on the same side as the cam's arm, and push a piece of
   1.75 mm filament through the knob's boss and the shaft. Trim it.
3. Push the clip onto the dispenser's band from the front: its open side goes round the head and closes behind
   it, either side of the beam. The beam between the tips also stops the clip from turning. Measure the beam
   first: `opening` (50 mm) must be wider. The clip is 0.6 mm smaller than the band (`ring_clear = -0.6`), so it
   grips and does not slide down; if it is too tight or too loose, change that and reprint the ring only. It bends
   0.8 % while it snaps on (2 % limit); to take it off, pull one tip outwards.
   Inside the clip a smooth round **grip bead** snaps into a dent in the dispenser so the clip cannot slide down:
   `bead_z` = height of the dent's middle above the clip's bottom edge, `bead_depth` (0 = no bead) and `bead_w`.
   It is a round arc, never deeper than half its width; the clip grows taller if the bead needs it.

## Print

PETG. Ring with bar upside down (as in the print file), cam on its front face, shaft on its flat, knob on its back.

The presser (the part that rides on the paddle) has no edges: a rounded base, smooth flanks and a ball on top, the
largest ball that keeps the flank at 40° (with a large `press` it can't stay that gentle: then it is the fattest ball
that fits, and a WARNING asks for more `reach` and `cam_w`). For the smoothest finish print the cam with 0.12 mm
layers, sand the presser (400 then 800 grit, wet) and, if you like, cover it with a piece of PTFE (Teflon) tape.
Keep `press` at the paddle's real travel at the lock's height: every extra mm makes the presser taller and steeper.
The click tongue in the bar bends 1.7 % at most (2 % limit, knob pressed against the bar), checked with `probe = 1`. A rib in front of the bar stiffens its joint to the clip (about 0.02 mm of flex at the axle under a 10 N paddle, in the report). Every outer edge is chamfered, the cam's back edge by 0.8 mm.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Clamp ring with bar | `ring` | PETG; snaps on from the front, open side round the beam |
| Cam | `cam` | PETG; presser slides onto the paddle |
| Shaft | `shaft` | PETG; printed lying on its flat |
| Knob | `knob` | PETG; pinned to the shaft with 1.75 mm filament |
<!-- /parts -->

Files: `dispenser_lock.scad` (model), `dispenser_lock_print/` (print files), `dispenser_lock_configurator.html`,
`tests.txt` (checked variants), `shots.txt` + `images/` (README pictures), `dispenser_lock_log.md`.
