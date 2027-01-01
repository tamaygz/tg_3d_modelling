# Dispenser paddle lock – design log

## v1 (2026-12-16)
- Tamay's ask: a round clamp on the fridge water dispenser (91 mm band) with a mount plate beside it and a lock
  that keeps the push paddle pressed until a person opens it. Five lock ideas were sketched (sliding wedge,
  over-centre toggle, rotating cam, push-push latch, swing catch); Tamay chose the rotating cam, turning all the
  way round: right -> bottom -> left slides on (locked), on over the top -> right slides off, with clicks at both.
- Cam axle runs front to back on a bar hanging from the ring, just right of the paddle. Stack from the front:
  knob, bar, cam, paddle. The cam's presser has sloped edges on every side so it rides onto the paddle from either
  direction; only the presser reaches behind the paddle's face.
- Ring: one split ring with an M3 screw, slid up over the band from below (replaced in v1.1).
- Clicks: bump on a tongue in the bar (bends back, 1.6 mm, 12 mm long), dimples in the knob's back at locked and
  open. `probe = 1` intersection: 0.5 mm deflection between clicks (report shows the worst case, 1.5 %).
- Shaft is a separate D-shaft with a flange, printed on its flat; the knob is pinned with 1.75 mm filament.
- Paddle position and travel are guesses from the photos (scale from the 91 mm head): paddle right edge 33 mm
  right of centre, front face 20 mm behind centre, 3 mm travel. All settable.

## v1.1 (2026-12-16)
- Tamay: the head is joined to the fridge by a beam at the back, so no full ring and no screw: a snap-on clip like
  a pipe clamp. The ring is now a C-clip open at the back (`opening`, default 50 mm, capped at 0.88 x head_d like
  lib/attach.scad's pipe claw), 45° lead-in on the tips, wall 4 mm, snap strain 0.8 % (split-ring formula from
  pipe_strain). The beam between the tips keys the clip against turning. Screw ears, nut trap and hardware rows gone.
- Review fixes: the clip was 0.2 mm loose (no screw any more, nothing held it up): now 0.6 mm smaller than the
  band (`ring_clear = -0.6`, down to -2), the interference counted in the snap strain. A wide opening with the
  paddle far back cut the clip off the bar: the opening is narrowed until 2 mm of wall stay beside the bar (WARNING).
  WARNING when the presser's slope is over 50° (short reach jams on the paddle's edge). Tests for all three.

## v1.2 (2026-12-16)
- Tamay's first try (press 20, reach 20, head 80): the presser tip scratched the fridge. Its hull ended in a sharp
  ridge (offset-shrunk top). Now a hull from a rounded base outline up to a ball: the largest ball that keeps the
  flank at 40° (default 2.7 mm), or the fattest ball that fits when 40° is impossible (large press). WARNING over
  50°. README: fine layers, wet sanding, optional PTFE tape.

## v1.3 (2026-12-16)
- Tamay: the dispenser has a slight dent above the clamp area; a smooth inner bead should grip into it so the clip
  cannot slide down, with configurable height, depth and width. Added `bead_z` (middle above the clip's bottom
  edge, default 11.5), `bead_depth` (0.8, 0 = off), `bead_w` (3): a circular arc in the ring's rotate_extrude
  profile, depth capped at half the width (no sharp edge), clip grows taller to hold it, bead depth counted in the
  snap strain. Real dent position not measured yet.

## v1.4: review fixes (PR 49 review)
- Rib in front of the bar where it meets the clip (45° bottom above the knob's sweep): the 7.6 x 5 mm neck flexed
  about 0.2 mm at the axle under a 10 N paddle, now about 0.02 mm (`bar flex` in the report, WARNING over 0.15).
- Outer edges chamfered: cam body (0.8 mm at the back edge next to the paddle), ring outside, bar (0.2 mm steps), knob.
- Click strain counts the bump's real lever (tl - 2 = 10 mm) and the knob pressed against the bar: 1.7 %.
- Flange flat cut in the shaft's plane, so the shaft prints lying on its flats.

## v2.0: gate-slot wedge lock (default), cam optional
- Tamay: turning the cam twisted the clip out of its seat. Sketched alternatives (lock_options_v2 / _BC in the
  project files); Tamay proposed a handle in a gate slot (up, then left into a notch) driving a rising wedge.
  A wedge coming down from above cannot work: only ~3 mm between the dispenser and the paddle's top.
- `mechanism = "wedge"` (default): housing under the bar (part of the ring print), wedge rising in a cavity open at
  the bottom (room to the left for the notch), pusher sliding in a channel open at the back (dome onto the paddle,
  rounded front on the ramp), handle pressed into the wedge through the gate slot. Ramp `wedge_angle` 15° (self-
  locking with friction 0.3), then a 3 mm flat foot where it sits when locked (no back-push on the notch). Hand
  force ~0.62 x paddle force. Pusher axis at least 3 mm below the paddle's top edge.
- `notch_side` left / right: which way the handle goes into the notch (Tamay).
- The housing grows right past the bar when the paddle's edge is far right (it ended at the bar and the slot cut
  its side open, Tamay's screenshot); `housing_wall` sets its wall all round, report shows its x range.
- `bar_offset` moves the bar front / back on the ring (Tamay). Wedge: the housing grows forward to meet the bar
  (longer handle and slot tunnel); back limit = just in front of the paddle. Cam: forward thickens the cam body.
- Tamay: parts under the dispenser's band collide with the box. `lock_shift` moves the box right (the pusher's
  centre stays 1 mm on the paddle, so only ~4 mm at the defaults; `notch_side = right` frees ~10 mm more on the
  left), `box_drop` lowers it below those parts (the bar grows down with a 45° gusset).
- `mechanism = "cam"` keeps v1.4 unchanged. Tests marked per mechanism (35 variants).

- (none yet)
- v2.1 (2026-12-17): third mechanism `push` (push to lock, push again to open): plunger with a heart track in its side, free-swinging follower arm on a filament pivot, filament track pin; every slope the pin slides on is 35°. Needs 5.2 mm lock travel + 3.1 mm extra push (paddle travel ~8 mm), WARNING when `press` is smaller. The Printables model (496329) could not be fetched (403), so this is an own design of the usual heart cam.
- v2.1 review fixes: access hole for the track pin (it goes in last; the old order could not be assembled), plunger goes in from the front, always-on WARNING that the paddle must travel press + 3.1 mm, `track_check.py` walks a pin round the track (latch + open, walls >= 30°), duplicate check removed, wording.

## v2.2 (2026-12-17): library parts, anti-twist jaws
- Tamay picked ideas from the improvement round: the clip now comes from `lib/clip.scad` (ring, bead, opening,
  bending check), the heart track and gate slot from `lib/latch.scad` (`track_check.py` moved to
  `tools/check_latch.py`), pins from `lib/pins.scad`, chamfered slabs from `lib/shapes.scad`. Parts unchanged
  (volumes and triangle counts compared for wedge, cam and push).
- L1 anti-twist jaws: `beam_w` (0 = none). The paddle's push sits ~28 mm right of the band's centre and twists the
  clip; friction and the bead were all that held it. Rigid jaws in the opening would narrow it and make the clip bend
  far over 2 % while it snaps on, so the jaws are separate: two blocks pushed up into grooves in the clip's 45°
  ends after it is on, one either side of the beam; the grooves narrow from 2.3 to 1.9 mm towards the top, the
  2.0 mm tongues wedge. Left out with a WARNING under 2 mm of jaw beside the beam. Overlap with the ring is only the
  wedge (0.26 mm³ at the groove tops), so there is no clash check for them.
- Measuring kit for paddle, clip grip and beam: `projects/dispenser_gauge`.

- 2026-12-31: `print_settings` for the Bambu 3MF export (calculated, not printed): all PETG in one colour on one plate; the handle now
  prints lying (standing, a 50 N push 14 mm out would load its layers with about 30 MPa); clip walls follow the same rule as the test clips.

## v2.3 (2026-12-31): click tongue prints without support
- The cam's click tongue was a 12 mm cantilever lying across the print direction: its first layer started in the air, held at one end, with
  support packed into the 0.8 mm slot beside it. Now it is the bar's bottom edge, held at both ends (22 x 3 x 1.2 mm, slot
  1.2 mm above it): a bridge with nothing to print over it. Upright (free end up) or at 45° it would bend across its layers.
- Fixed at both ends: strain = 12 t h / L² + 2.4 (h / L)² = 1.6 % at the full 0.5 mm bump (was 1.7 % at 0.7 mm). The bump
  bends it 0.3 mm in normal use (probe 1; 0.2 mm axial play), about 5 N calculated (was 3 N). Bar 28 mm wide round the axle, 3 mm shorter.

## Open questions
- Real paddle depth, travel and side-wall position: measure and update the defaults.
