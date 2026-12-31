# Dispenser paddle lock

<table><tr><td align="center"><img src="images/dispenser_lock.png" width="250" alt="locked: handle up and left in the notch"><br><sub>locked: handle up and left in the notch</sub></td><td align="center"><img src="images/dispenser_lock_open.png" width="250" alt="open: handle down at the right"><br><sub>open: handle down at the right</sub></td><td align="center"><img src="images/dispenser_lock_front.png" width="250" alt="from the front: handle in the notch"><br><sub>from the front: handle in the notch</sub></td></tr><tr><td align="center"><img src="images/dispenser_lock_gate.png" width="250" alt="the gate slot: up, then left"><br><sub>the gate slot: up, then left</sub></td><td align="center"><img src="images/dispenser_lock_wedge.png" width="250" alt="the wedge: ramp, then a flat foot"><br><sub>the wedge: ramp, then a flat foot</sub></td><td align="center"><img src="images/dispenser_lock_back.png" width="250" alt="from behind: the pusher's dome"><br><sub>from behind: the pusher's dome</sub></td></tr><tr><td align="center"><img src="images/dispenser_lock_cam_mode.png" width="250" alt="optional: the turning cam"><br><sub>optional: the turning cam</sub></td><td align="center"><img src="images/dispenser_lock_cam.png" width="250" alt="the cam: D-hole, smooth presser"><br><sub>the cam: D-hole, smooth presser</sub></td><td align="center"><img src="images/dispenser_lock_bead.png" width="250" alt="inside the clip: the grip bead"><br><sub>inside the clip: the grip bead</sub></td></tr><tr><td align="center"><img src="images/dispenser_lock_push.png" width="250" alt="optional: push-push button"><br><sub>optional: push-push button</sub></td><td align="center"><img src="images/dispenser_lock_jaws.png" width="250" alt="anti-twist jaws in the clip ends"><br><sub>anti-twist jaws either side of the beam</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_lock)** · or open `dispenser_lock_configurator.html` from this folder · [model](dispenser_lock.scad) · [print files](dispenser_lock_print) · [design log](dispenser_lock_log.md)

Keeps a fridge's water dispenser running hands-free: a C-clip snaps onto the dispenser's round head (open at the
back, round the beam that joins the head to the fridge) and carries a housing beside the push paddle that holds the
paddle pressed until you release it.

**How it works (`mechanism = "wedge"`, default).** Push the handle up, then left (or right: `notch_side`) into the notch at the top: inside
the housing a wedge rises behind a pusher and drives it onto the paddle (water runs). The last part of the ramp is
flat, so the paddle can't push the wedge back down, and at 15° it would hold on friction alone; the notch keeps it
there. To stop, move it back out of the notch and let it drop. Nothing turns, so the clip takes no twist (the turning cam
could twist the clip off its seat). The hand force is about 0.6 × the paddle's force while the ramp pushes
(`wedge_angle`: smaller = lighter, longer travel).

**Optional: `mechanism = "cam"`.** Turn the knob round one way: from right over the bottom to the left, the cam's
presser slides onto the paddle (it clicks: locked). Keep turning over the top and it slides off and clicks at the
right (open).

**Optional: `mechanism = "push"`.** Push the button once: the plunger presses the paddle and stays (locked). Push it
again and the paddle's own spring sends it back (open). Inside, a filament pin on a freely swinging arm runs round a
heart-shaped track in the plunger's side, like a click pen. The track needs room: 5.2 mm of travel to the locked
position plus 3.1 mm more while you push, so **the paddle must travel about 8 mm** (`press` 4.7 or more). With less,
a WARNING says so, and after opening you pull the button out the last mm by hand.

[![Settings cheatsheet: every setting on the model](images/dispenser_lock_cheatsheet.png)](images/dispenser_lock_cheatsheet.png)

| Group | Settings |
|---|---|
| Dispenser | `head_d` (91 mm), `ring_h`, `ring_clear`, `ring_wall`, `opening` (wider than the beam), `beam_w` (anti-twist jaws, 0 = none), grip bead `bead_z`, `bead_depth`, `bead_w` |
| Paddle: measure yours | `paddle_edge`, `paddle_front`, `press`, `paddle_proud`, `paddle_top`, `side_wall` |
| Lock | `bar_offset` (move the bar front / back on the ring), `mechanism` (wedge / push / cam), `wedge_angle`, `notch_len`, `notch_side` (left / right), `lock_shift` (box right / left), `box_drop` (box lower), `housing_wall`, `reach`; cam: `lock_drop`, `axle_x` (0 = automatic), `cam_w`, `knob_d`, `clicks` |
| Preview | `show_locked` (wedge, push), `turn` (cam: 180 = locked, 0 = open), `ghosts` |

## Measure before printing

The paddle settings are estimates from photos (91 mm head): **measure yours**, from the centre of the dispenser.
- `paddle_edge`: how far right of the centre the paddle's right edge is (33).
- `paddle_front`: how far behind the centre the paddle's front face is, at rest (20; + = towards the fridge).
  Easiest: lay a ruler across the bottom of the head, front to back, and measure to the paddle.
- `press`: how far the paddle goes in until water runs, at the height of the lock (3). Too little and nothing
  runs; a little more is fine. Reprint only the wedge (or the cam) to change it.
- `paddle_proud`: how far the paddle stands out of the wall behind it (the presser must not reach that wall).
- Push-push only: the paddle must travel `press` + 3.1 mm, or the second push cannot open the lock (the report and a WARNING say how far).
- `side_wall`: where the recess wall right of the dispenser is (the cam's tip and the bar must stay left of it).

Settings that do not fit are adjusted and reported (WARNING lines in the console and the report).

## Assembly

Wedge (default):
1. Slide the pusher into its channel from the back of the housing, rounded front first, so the dome sticks out at the back.
2. Push the wedge up into the housing from below, ramp towards the back, and press the handle through the gate slot into the hole in its front (a drop of glue if it is loose). The handle keeps the wedge in.

Push-push (optional):
1. Push the arm up into its slot from below and push a 1.75 mm filament pin through the housing's side and the arm's
   pivot hole (the front hole). Trim it flush. The arm must swing freely.
2. Slide the plunger into its channel from the front, dome first, until the button is as far from the housing as the report's "button to housing at rest" (10.8 mm by default).
3. Cut a 6.1 mm piece of filament and push it through the small hole in the housing's side (the back hole) into the arm's
   tip with a thin rod until it stops in the track. Push the button twice: it locks, then opens.

Cam (optional):
1. Push the shaft's flange into the cam's back (the D lines up), the shaft through the bar from behind.
2. Slide the knob onto the shaft from the front, its point on the same side as the cam's arm, and push a piece of
   1.75 mm filament through the knob's boss and the shaft. Trim it.

Then push the clip onto the dispenser's band from the front: its open side goes round the head and closes behind
   it, either side of the beam. The beam between the tips also stops the clip from turning. Measure the beam
   first: `opening` (50 mm) must be wider. The clip is 0.6 mm smaller than the band (`ring_clear = -0.6`), so it
   grips and does not slide down; if it is too tight or too loose, change that and reprint the ring only. It bends
   0.8 % while it snaps on (2 % limit); to take it off, pull one tip outwards.
   Inside the clip a smooth round **grip bead** snaps into a dent in the dispenser so the clip cannot slide down:
   `bead_z` = height of the dent's middle above the clip's bottom edge, `bead_depth` (0 = no bead) and `bead_w`.
   It is a round arc, never deeper than half its width; the clip grows taller if the bead needs it.
   **Anti-twist jaws** (`beam_w` = the beam's width, 0 = none): the paddle pushes back about 28 mm right of the
   band's centre, which tries to turn the clip round the band. With the beam measured, two small jaws slide up from
   below into grooves in the clip's ends, one either side of the beam, and wedge there (the grooves narrow 0.4 mm
   towards the top). They lock the clip to the beam, so it cannot turn, and they keep its ends from opening. They
   are left out with a WARNING when the beam leaves under 2 mm beside it in the opening. Measure the beam, the
   paddle and the clip's grip with the [measuring kit](../dispenser_gauge).

## Print

**Print notes** (calculated starting values, set in the 3MF export): everything in PETG, one colour, all parts on one plate
(default set: about 1.5 h and 40 g sliced). The print files hold the default (wedge) set; for the cam export the ring, cam, shaft and
knob from the configurator with `mechanism = "cam"` (its ring has the bar with the click tongue).

- Ring with bar and housing: upside down, so the clip bends along its layers. Walls fill the clip (5 for a 4 mm ring), solid infill in the bar
  where it hangs from the clip. Wedge and push: tree supports from the plate, only under the housing's flat top; the wedge cavity,
  channels, gate slot and pin holes stay free. Cam: no supports; the click tongue is held at both ends and prints as a
  22 mm bridge over its 1.2 mm slot. Check that the slot is open (run a thin blade through it) before you mount the knob.
- Handle: lying down with tree supports, so a push by hand does not split its layers (solid walls). Clean the stick where
  the support was and turn that side away from the notch.
- Wedge on its side, pusher on its flat bottom: no supports, clean sliding faces.
- Push: plunger standing on its button, 0.12 mm layers and a brim, no supports in the track; follower arm flat.
- Cam: cam on its front face with 0.12 mm layers, shaft on its flat, knob on its back; no supports.
- Anti-twist jaws: standing, solid, with a brim. Trim the brim off completely, or the tongues do not go into their grooves.

The test clips of the [measuring kit](../dispenser_gauge) use the same walls, so they show how this clip grips. The real clip is taller
(14 mm, the test clips 8 mm by default), so it takes about 1.75 times the force to snap on (calculated: force grows with the height).

The pusher's back end, the only part that touches the paddle, is a smooth dome that pushes straight in without sliding.

Cam option: the presser (the part that rides on the paddle) has no edges: a rounded base, smooth flanks and a ball on top, the
largest ball that keeps the flank at 40° (with a large `press` it can't stay that gentle: then it is the fattest ball
that fits, and a WARNING asks for more `reach` and `cam_w`). For the smoothest finish print the cam with 0.12 mm
layers (the 3MF export does), sand the presser (400 then 800 grit, wet) and, if you like, cover it with a piece of PTFE (Teflon) tape.
Keep `press` at the paddle's real travel at the lock's height: every extra mm makes the presser taller and steeper.
The click tongue, the bar's bottom edge, bends 1.6 % at most (2 % limit, knob pressed against the bar), checked with `probe = 1`. A rib in front of the bar stiffens its joint to the clip (about 0.02 mm of flex at the axle under a 10 N paddle, in the report). Every outer edge is chamfered, the cam's back edge by 0.8 mm.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Clamp ring with bar | `ring` | PETG; snaps on from the front, open side round the beam |
| Anti-twist jaws | `jaws` | PETG, 2 pieces; push them up into the grooves in the clip's ends, either side of the beam, until they wedge |
| Plunger | `plunger` | PETG; slides in the housing, heart track on its right side, button in front |
| Follower arm | `follower` | PETG; goes up into the housing from below, swings freely on its pivot |
| Wedge | `wedge` | PETG; slides up in the housing, the handle presses into its front |
| Pusher | `pusher` | PETG; slides in from the back of the housing, dome onto the paddle |
| Handle | `handle` | PETG; through the gate slot, pressed into the wedge |
| Cam | `cam` | PETG; presser slides onto the paddle |
| Shaft | `shaft` | PETG; printed lying on its flat |
| Knob | `knob` | PETG; pinned to the shaft with 1.75 mm filament |
<!-- /parts -->

Files: `dispenser_lock.scad` (model), `dispenser_lock_print/` (print files), `dispenser_lock_configurator.html`,
`tests.txt` (checked variants), `shots.txt` + `images/` (README pictures), `dispenser_lock_log.md`.
