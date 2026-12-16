# Dispenser paddle lock – design log

## v1 (2026-12-16)
- Tamay's ask: a round clamp on the fridge water dispenser (91 mm band) with a mount plate beside it and a lock
  that keeps the push paddle pressed until a person opens it. Five lock ideas were sketched (sliding wedge,
  over-centre toggle, rotating cam, push-push latch, swing catch); Tamay chose the rotating cam, turning all the
  way round: right -> bottom -> left slides on (locked), on over the top -> right slides off, with clicks at both.
- Cam axle runs front to back on a bar hanging from the ring, just right of the paddle. Stack from the front:
  knob, bar, cam, paddle. The cam's presser has sloped edges on every side so it rides onto the paddle from either
  direction; only the presser reaches behind the paddle's face.
- Ring: one split ring with an M3 screw, slid up over the band from below (no halves needed).
- Clicks: bump on a tongue in the bar (bends back, 1.6 mm, 12 mm long), dimples in the knob's back at locked and
  open. `probe = 1` intersection: 0.5 mm deflection between clicks (report shows the worst case, 1.5 %).
- Shaft is a separate D-shaft with a flange, printed on its flat; the knob is pinned with 1.75 mm filament.
- Paddle position and travel are guesses from the photos (scale from the 91 mm head): paddle right edge 33 mm
  right of centre, front face 20 mm behind centre, 3 mm travel. All settable.

## Prints and feedback
- (none yet)

## Open questions
- Real paddle depth, travel and side-wall position: measure and update the defaults.
