# Measuring kit for the dispenser projects

<table><tr><td align="center"><img src="images/dispenser_gauge.png" width="250" alt="the kit: depth staircase, beam gauge, three test clips"><br><sub>the kit</sub></td><td align="center"><img src="images/dispenser_gauge_depth.png" width="250" alt="depth staircase with numbered steps"><br><sub>depth staircase (paddle)</sub></td></tr><tr><td align="center"><img src="images/dispenser_gauge_beam.png" width="250" alt="tapered beam gauge with ticks"><br><sub>beam gauge</sub></td><td align="center"><img src="images/dispenser_gauge_clip.png" width="250" alt="test clip with grip bead and engraved clearance"><br><sub>test clip (clearance on the tab)</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_gauge)** · or open `dispenser_gauge_configurator.html` from this folder · [model](dispenser_gauge.scad) · [print files](dispenser_gauge_print) · [design log](dispenser_gauge_log.md)

Print this before the [dispenser lock](../dispenser_lock): it measures what the lock can only guess from a photo.

| Tool | How to read it | Setting in the lock |
|---|---|---|
| Depth staircase | Hold its flat bottom on the wall beside the paddle and slide it along until a step is level with the paddle's front: that step is `paddle_proud`. Press the paddle until water flows and read again: `paddle_proud` minus that reading is `press`. Push-push needs `press` + 3.1 mm of travel. | `paddle_proud`, `press` |
| Test clips | Snap each onto the band from the front. The one that goes on without forcing and does not turn by hand gives `ring_clear` (the number on its tab). With `clip_bead` on, the bead clicks into the dent when `bead_z` is right. | `ring_clear`, `bead_z` |
| Beam gauge | Push the open end of the slot onto the beam that joins the dispenser to the fridge until it touches both sides; read the width at the ticks (one every 2 mm, numbers every 10). | `beam_w` (anti-twist jaws), `opening` |

| Group | Settings |
|---|---|
| Depth gauge (paddle) | `depth_min`, `depth_max`, `depth_step`, `depth_w` |
| Clip tests (band) | `head_d`, `clip_clears` (up to 4 values), `ring_wall`, `opening`, `clip_h`, `clip_bead` + `bead_z` / `bead_depth` / `bead_w` |
| Beam gauge | `beam_min`, `beam_max`, `beam_len` |

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Depth gauge | `depth` | PETG or PLA, printed flat on its bottom |
| Beam gauge | `beam` | PETG or PLA, printed flat |
| Test clip 1 (-1.2) | `clip1` | PETG, printed flat; snap it onto the band from the front |
| Test clip 2 (-0.6) | `clip2` | PETG, printed flat; snap it onto the band from the front |
| Test clip 3 (0) | `clip3` | PETG, printed flat; snap it onto the band from the front |
| Test clip 4 | `clip4` | PETG, printed flat; snap it onto the band from the front |
<!-- /parts -->

**Print notes** (calculated starting values, set in the 3MF export): everything in PETG, flat as drawn, no supports, one
light colour so the engraved numbers read well. Two plates: the gauges and the test clips.

- Depth staircase: 0.1 mm layers when a step is not a multiple of 0.2 mm (the default 0.5 mm steps), otherwise those steps come out 0.1 mm wrong.
  Its bottom is the reference: it must come off the bed flat and clean.
- Test clips: walls only (5 for a 4 mm ring), so the lines run round the ring, along the bending. Print them with the same filament
  and walls as the lock's clip, or they do not show how the real one snaps on.
- Beam gauge: 3 walls, 20% infill.
