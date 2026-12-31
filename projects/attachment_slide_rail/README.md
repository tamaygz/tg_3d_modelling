# Slide rail

<img src="../../marketing/images/10_slide_rail.png" alt="a labelled box, a planter, an ashtray and a scoreboard hanging on three joined slide rails, with close-ups of the rail features">

<table>
<tr><td align="center"><img src="images/attachment_slide_rail.png" width="260" alt="rail with plate and stoppers"><br><sub>rail in two pieces, test plate, two clip-on stoppers, closed right end</sub></td><td align="center"><img src="images/attachment_slide_rail_snap.png" width="260" alt="snap point"><br><sub>a snap point: spring bumps in both flanks</sub></td><td align="center"><img src="images/attachment_slide_rail_ends.png" width="260" alt="tab and socket ends"><br><sub>rail ends set to <code>tab</code> / <code>socket</code>: separate rails join into one</sub></td></tr>
<tr><td align="center"><img src="images/attachment_slide_rail_clip.png" width="260" alt="stopper clipped on, wall side"><br><sub>a stopper clipped on, seen from the wall: its plug runs through a groove in the rail's back</sub></td><td align="center"><img src="images/attachment_slide_rail_plug.png" width="260" alt="stopper"><br><sub>the stopper: low jaw and split snap plug, printed flat</sub></td><td align="center"><img src="images/attachment_slide_rail_groups.png" width="260" alt="grooves in groups"><br><sub>stopper grooves in groups of 3, with gaps between the groups (rail's back)</sub></td></tr>
<tr><td align="center"><img src="images/attachment_slide_rail_runner.png" width="260" alt="runner on the rail"><br><sub>a runner pulled out on the rail, the plate rides on the runner</sub></td><td align="center"><img src="images/attachment_slide_rail_latch.png" width="260" alt="runner end stop"><br><sub>the runner's end stop: a tooth on a spring tongue in the rail, in the groove under the runner (see-through)</sub></td><td align="center"><img src="images/attachment_slide_rail_runner_end.png" width="260" alt="runner end on"><br><sub>end on: the runner's channel over the rail, its own rail below</sub></td></tr>
<tr><td align="center"><img src="images/attachment_slide_rail_spacers.png" width="260" alt="wall spacers"><br><sub>8 mm wall spacers: room for cables behind</sub></td><td align="center"><img src="images/attachment_slide_rail_joint.png" width="260" alt="puzzle joint"><br><sub>first piece of a split rail with its joint tab</sub></td><td align="center"><img src="images/attachment_slide_rail_seated.png" width="260" alt="slide plate"><br><sub>the slide plate's channel (fit test part)</sub></td></tr>
<tr><td align="center"><img src="images/attachment_slide_rail_runner_pieces.png" width="260" alt="runner piece"><br><sub>first piece of a split runner: puzzle tabs in the channel walls</sub></td><td></td><td></td></tr>
</table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/attachment_slide_rail)** · or open `attachment_slide_rail_configurator.html` from this folder · [model](attachment_slide_rail.scad) · [print files](attachment_slide_rail_print)

The rail for the **slide** attachment plate ([`lib/attach.scad`](../../lib/README.md#attachment-plates)), configured the way your
wall needs it. Every project in this repo with `attach_type = "slide"` (horizontal) exports a host with slide plates;
those plates ride on this rail, because both use the same dovetail from the library (16 mm wide, 4.5 mm high, 0.25 mm
play per side). So: configure the rail and its stoppers here, print them, then export your project with the slide
attachment and push its plates onto the rail.

## Settings

| Section | Setting | What it does |
|---|---|---|
| Rail | `length` | total length. Longer than `max_piece` → equal pieces joined by a puzzle tab (pushed together from the front, then screwed). |
| | `end_start`, `end_end` | `open`: plates and stoppers slide on here. `closed`: a 6 mm end block stops the plate's carriage, so the host cannot slide off. `tab` / `socket`: a puzzle joint to another rail (the same joint as between pieces; any tab fits any socket), so several rails, each configured on its own, make one long one. |
| | `fit` | extra play per side for your printer (+ = looser). Moves the rail's flanks and the snap springs with them. |
| Screws | `screw` | presets: wood 3.5 / 4 / 4.5 mm, M3 / M4 countersunk, M3 / M4 pan head, #6 / #8 wood, or `custom` (`screw_d`, `screw_head_d`, `screw_head`, `screw_head_h`). Countersinks are 90° and flush; pan heads sit in a counterbore. A head that does not fit the 4.5 mm rail is reduced and reported. |
| | `hole_count`, `hole_spacing`, `hole_margin` | holes per piece (0 = automatic: at most `hole_spacing` apart), first and last hole `hole_margin` from each end of a piece. |
| Wall spacers | `spacer_h`, `spacer_d` | off by default. A stand-off behind every screw hole (45° flare into the rail), so the rail stands clear of the wall: room for cables, skirting or an uneven wall. Keep the hole spacing short (≤ 60 mm) when the rail carries weight on spacers. |
| Snap points | `detent_count`, `detent_spacing`, `detent_depth`, `plate_size` | positions where the plate clicks in (see below). `plate_size` = the slide plate on your host (S / M / L), it sets where the bumps go. |
| Stoppers | `stopper_count`, `stop_pitch`, `stop_group`, `stop_gap`, `stopper_len` | low jaws that clip into stopper grooves in the rail's back: grooves every `stop_pitch` mm, optionally in groups of `stop_group` with a `stop_gap` between groups (see below). |
| Runner | `runner`, `runner_len`, `runner_clear`, `runner_travel` | a second rail that slides out on this one (telescopic, see below). Length 0 = the rail's length minus `runner_clear` (default 10 mm; never longer than the room between the rail's closed ends), split like the rail: as many pieces, equal lengths, tab / socket joints between them and the rail's own `tab` / `socket` ends. A set length = one piece, at most `max_piece`. Travel 0 = half its length. |
| | `runner_clicks` | snap points made on the rail where the runner clicks in: pushed in, pulled out, both or none. It also clicks at the snap points set above. |
| | `runner_end_start`, `runner_end_end`, `runner_detent_count`, `runner_detent_spacing` | ends and snap points of the runner's own rail, for the plate riding on it. |
| Test plate | `test_plate` | an M (or `plate_size`) slide plate to try the fit on your printer before printing a host. |

The report (render log / configurator) lists the pieces, the holes per piece, the snap points made, the screw length
you need (rail + spacer + 25 mm into the wall), the number of stopper grooves, and how far the snap springs and
the stopper clips bend.

## Joining rails

A long rail is split into pieces on its own (`max_piece`), each joined by a puzzle tab. To build a rail from parts
you configure separately (one with snap points, one with stoppers, a short one to fill a gap), set its ends to `tab`
or `socket`: any tab fits any socket, so the rails press together on the wall into one. Snap points and stopper
grooves stay clear of a socket end.

## Snap points

At each snap point both flanks of the rail get a short spring (16 mm, cut free by a 0.6 mm slot that runs parallel
to the flank) with a ramped bump on it, just outside each end of the plate's carriage. Sliding the host along, the
carriage pushes the bumps in and they spring back once it sits between them: the host clicks into place, and a soft
push takes it on. `detent_depth` (0.4–1.2 mm, default 0.7) sets how firm the click is; the springs bend 0.5% at the
default and 1.2% at the maximum (well under the 2% limit for printed snaps). Snap points need room for their springs:
they are left out (with a WARNING) where they would hit an end block, a joint or another snap point, and screw holes
move out of the springs (a snap point's centre gets a hole instead). For a host with several plates on one rail,
the bumps hold whichever plate sits between them.

## Stoppers

A stopper is a small jaw beside the rail, 4.2 mm high: lower than the rail top, so it stays under the host and out
of sight. On its wall side it has a **split snap plug**. The rail has **stopper grooves** printed into its back,
every `stop_pitch` mm (default 10); with `stop_group` and `stop_gap` they come in groups (for example 3 grooves
12 mm apart, then 50 mm without). Grooves are left out next to screw holes, joints and snap springs.

To set a stopper, push it onto the rail from either side at a groove: it hooks under the dovetail's overhang, the
plug runs through the groove between rail and wall, and its two barbs click behind a step on the far side. A firm
pull takes it off again (the catch is 45°). No drilling, no screws, no pins, no tools; it also goes on between two
closed ends. The plug's legs are 10 mm long and bend 0.3% (well under the 2% limit for printed snaps), and they lie
flat on the bed when printed, so they bend along the layers. The plate's carriage runs into the jaw under the host.

Options looked at:

| Option | Verdict |
|---|---|
| C-block over the rail with a thumb screw (v1) | stood out past the host: the rail top is only 0.5 mm under the host's back, so nothing can go over the rail |
| Snap clip over the rail (as DIN-rail stops do) | same problem: the clip needs a body over or under the rail |
| Jaw screwed into the rail from the side | needs a pilot hole drilled on the wall |
| Jaw pair pinned with 1.75 mm filament through a cross hole | works, but needs a cut piece of filament and two jaws |
| Short snap peg into a 2 mm hole in the flank | the short barb legs bend about 3%, over the 2% limit: breaks |
| Spring plunger / push-button release | needs a spring and more height than the 4.2 mm jaw has |
| **Long split plug through a groove in the rail's back** | one part, clips on and pulls off by hand, 0.3% bend, prints without supports |

## Runner

With `runner = "yes"` a **runner** rides on the rail: on its wall side it has the slide plate's channel, on its
other side the same rail (snap points, closed ends), so the host's slide plate rides on the runner and the host
comes out by the rail's travel plus the plate's. That is how full-extension drawer slides work, for example a drawer
hung under a desk on two rails. The host stands 12.5 mm off the wall instead of 5 mm.

- **Direction:** the runner pulls out towards the rail's open end and stops against the closed one when pushed in
  (with both ends open or both closed you get a WARNING: open the end it slides on from, close the other).
- **End stop:** a tooth on a 19 mm spring tongue in the rail's top face runs in a groove in the runner's roof and
  stops it at `runner_travel`. Slide the runner on from the open end: the tooth's ramp lets the runner's solid back
  over it, then it springs into the groove (tongue bends 0.7%). To take the runner off, push the tooth down through
  the release hole in the runner (a 2–3 mm pin or hex key) and pull. Screw holes move off the tongue.
- **Soft stops:** the runner has pockets in its channel for the spring bumps of the rail's snap points, so it clicks in
  at each snap point it passes over, like a plate. `runner_clicks` adds the snap points for "pushed in" and "pulled
  out"; the travel moves a little (reported) when the tongue or those springs would sit on a joint.
- **Pieces:** with `runner_len = 0` the runner is split like the rail (same number of pieces, each the runner's length
  divided by it) and joined with puzzle tabs in the side walls of its channel; its own rail meets the next piece square. Where the rail has a `tab` / `socket` end, the runner's end on
  that side gets the same (that replaces a closed runner end). The end stop's groove runs through all pieces, the
  release hole is in the back piece.
- **Stoppers** are left out: the runner covers the rail.
- **Print:** the rail back down (the tooth stands on its top face; spacers then need supports). The end stop's tongue
  floats over a 1.2 mm gap: the export puts two small support pads under it. Pick them out through the slots round the
  tongue with a needle or a thin blade and check that the tongue goes down about 1 mm before you mount the rail.
  The runner is printed channel up, on its own rail's sliding face: the channel and the end stop's groove stay free of
  supports, which only stand under the shoulders beside the rail and peel off sideways.
- The report lists the runner's length and travel, how far it overhangs when pushed in, its overlap with the rail
  when pulled out, where it clicks in, and the host's stand-off.

## Mounting

1. Print the rail pieces top down (the sliding face on the bed: smooth) and the stoppers wall side down, all in PETG (see "How they print").
2. Slide the test plate on and check it runs freely; change `fit` if it doesn't.
3. Screw the rail to the wall (pieces, or rails with `tab` / `socket` ends: press the tab into the next one's socket from the front).
4. **Open end:** push the host's slide plates on from it. **Both ends closed:** slide the bare plate onto the rail first, screw the rail through the holes beside it, then press the host onto the plate (it snaps into the host's socket).
5. Clip a stopper on at the groove where the host should stop: push it onto the rail from the side until the plug clicks.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Rail piece 1 | `rail1` | PETG / PLA |
| Rail piece 2 | `rail2` | PETG / PLA |
| Rail piece 3 | `rail3` | PETG / PLA |
| Rail piece 4 | `rail4` | PETG / PLA |
| Rail piece 5 | `rail5` | PETG / PLA |
| Rail piece 6 | `rail6` | PETG / PLA |
| Rail piece 7 | `rail7` | PETG / PLA |
| Rail piece 8 | `rail8` | PETG / PLA |
| Rail piece 9 | `rail9` | PETG / PLA |
| Rail piece 10 | `rail10` | PETG / PLA |
| Rail piece 11 | `rail11` | PETG / PLA |
| Rail piece 12 | `rail12` | PETG / PLA |
| Rail piece 13 | `rail13` | PETG / PLA |
| Rail piece 14 | `rail14` | PETG / PLA |
| Rail piece 15 | `rail15` | PETG / PLA |
| Rail piece 16 | `rail16` | PETG / PLA |
| Stopper | `stopper` | PETG |
| Runner | `runner` | PETG |
| Runner piece 1 | `runner1` | PETG |
| Runner piece 2 | `runner2` | PETG |
| Runner piece 3 | `runner3` | PETG |
| Runner piece 4 | `runner4` | PETG |
| Runner piece 5 | `runner5` | PETG |
| Runner piece 6 | `runner6` | PETG |
| Runner piece 7 | `runner7` | PETG |
| Runner piece 8 | `runner8` | PETG |
| Runner piece 9 | `runner9` | PETG |
| Runner piece 10 | `runner10` | PETG |
| Runner piece 11 | `runner11` | PETG |
| Runner piece 12 | `runner12` | PETG |
| Runner piece 13 | `runner13` | PETG |
| Runner piece 14 | `runner14` | PETG |
| Runner piece 15 | `runner15` | PETG |
| Runner piece 16 | `runner16` | PETG |
| Slide plate (fit test) | `plate` | PLA |
<!-- /parts -->

How they print:

| Part | Print | Notes |
|---|---|---|
| `rail1`, `rail2` … | top down | one per piece; a small support under a joint tab (0.8 mm high) |
| `stopper` | wall side down | one per stopper (none with a runner) |
| `runner` or `runner1`, `runner2` … | channel side up | with `runner = "yes"`, one per runner piece, supports under its shoulders; the rail pieces are then printed back down |
| `plate` | wall side up | slide plate for a fit test |

The 3MF export sets this up (calculated starting values, nothing printed yet; [how it works](../../docs/printing.md)):

- **Material:** PETG for every part, in one colour, so there are no filament changes.
- **Strength:** 5 walls, 40% infill: solid round the screw holes, and the walls run along the snap springs and the end stop's tongue.
- **Bed:** no brim; it would leave burrs on the sliding edges and in the spring slots.
- **Plates:** a "Fit test" plate with the first rail piece, the stoppers and the test plate when the rail has more than one
  piece or a runner. Print it first, adjust `fit` if needed, then print the rest.

Build and test: `python3 tools/build.py attachment_slide_rail --test` (variants in `tests.txt`).
