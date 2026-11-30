# Slide rail

<table>
<tr><td align="center"><img src="images/attachment_slide_rail.png" width="260" alt="rail with plate and stoppers"><br><sub>rail in two pieces, test plate, two stoppers, closed right end</sub></td><td align="center"><img src="images/attachment_slide_rail_snap.png" width="260" alt="snap point"><br><sub>a snap point: spring bumps in both flanks</sub></td><td align="center"><img src="images/attachment_slide_rail_stopper.png" width="260" alt="stopper"><br><sub>stopper with its thumb screw</sub></td></tr>
<tr><td align="center"><img src="images/attachment_slide_rail_spacers.png" width="260" alt="wall spacers"><br><sub>8 mm wall spacers: room for cables behind</sub></td><td align="center"><img src="images/attachment_slide_rail_joint.png" width="260" alt="puzzle joint"><br><sub>first piece of a split rail with its joint tab</sub></td><td align="center"><img src="images/attachment_slide_rail_seated.png" width="260" alt="slide plate"><br><sub>the slide plate's channel (fit test part)</sub></td></tr>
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
| | `end_start`, `end_end` | `open`: plates and stoppers slide on here. `closed`: a 6 mm end block stops the plate's carriage, so the host cannot slide off. |
| | `fit` | extra play per side for your printer (+ = looser). Moves the rail's flanks and the snap springs with them. |
| Screws | `screw` | presets: wood 3.5 / 4 / 4.5 mm, M3 / M4 countersunk, M3 / M4 pan head, #6 / #8 wood, or `custom` (`screw_d`, `screw_head_d`, `screw_head`, `screw_head_h`). Countersinks are 90° and flush; pan heads sit in a counterbore. A head that does not fit the 4.5 mm rail is reduced and reported. |
| | `hole_count`, `hole_spacing`, `hole_margin` | holes per piece (0 = automatic: at most `hole_spacing` apart), first and last hole `hole_margin` from each end of a piece. |
| Wall spacers | `spacer_h`, `spacer_d` | off by default. A stand-off behind every screw hole (45° flare into the rail), so the rail stands clear of the wall: room for cables, skirting or an uneven wall. Keep the hole spacing short (≤ 60 mm) when the rail carries weight on spacers. |
| Snap points | `detent_count`, `detent_spacing`, `detent_depth`, `plate_size` | positions where the plate clicks in (see below). `plate_size` = the slide plate on your host (S / M / L), it sets where the bumps go. |
| Stoppers | `stopper_count`, `stopper_len`, `stopper_screw` | sliding stoppers locked by a printed M8 / M10 thumb screw (see below). |
| Test plate | `test_plate` | an M (or `plate_size`) slide plate to try the fit on your printer before printing a host. |

The report (render log / configurator) lists the pieces, the holes per piece, the snap points made, the screw length
you need (rail + spacer + 25 mm into the wall) and the snap springs' bending.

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

A stopper is a C-block around the rail. Slide it on from an open end, move it where the host should stop, and turn
its thumb screw down onto the rail top: it locks anywhere. It stands out past the host's back face (the host sits
only 5 mm off the wall, too close for a stopper hidden under it), so the host's edge runs into it. On a vertical
rail a stopper below the host is a height stop that carries it. Don't lock it over a screw hole.

With both ends closed a stopper cannot get onto the rail (WARNING): leave one end open, or slide the stoppers on at a
joint before pushing the next piece in.

## Mounting

1. Print the rail pieces top down (the sliding face on the bed: smooth, no supports), stoppers roof down, screws knob down. PETG for a loaded rail, PLA is fine for light hosts.
2. Slide the test plate on and check it runs freely; change `fit` if it doesn't.
3. Screw the rail to the wall (pieces: press the tab into the next piece's socket from the front).
4. **Open end:** push the host's slide plates on from it. **Both ends closed:** slide the bare plate onto the rail first, screw the rail through the holes beside it, then press the host onto the plate (it snaps into the host's socket).
5. Slide the stoppers on, set them, tighten the thumb screws.

## Parts

| Part | Print | Notes |
|---|---|---|
| `rail1`, `rail2` … | top down | one per piece |
| `stopper` | roof down | `stopper_count` pieces |
| `stopper_screw` | knob down | one per stopper |
| `plate` | wall side up | slide plate for a fit test |

Build and test: `python3 tools/build.py attachment_slide_rail --test` (variants in `tests.txt`).
