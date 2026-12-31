# LED kit

<table><tr><td align="center"><img src="images/led_kit.png" width="250" alt="the kit"><br><sub>the kit</sub></td><td align="center"><img src="images/led_kit_corner.png" width="250" alt="inward corner with dome diffuser"><br><sub>inward corner with dome diffuser</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/led_kit)** · or open `led_kit_configurator.html` from this folder · [model](led_kit.scad) · [print files](led_kit_print) · [design log](led_kit_log.md)

LED strip tracks and cable parts from [`lib/led.scad` and `lib/cable.scad`](../../lib/README.md#led-strips).
Open `led_kit_configurator.html`, pick your strip, track, corner and cable sizes, and download the STLs.

| Part | Notes |
|---|---|
| Track | channel for the strip; glue it (tape) or screw it (M3 countersunk, every 100 mm); optional side wire exit |
| Diffuser | snaps into the track's wall grooves; flat or dome |
| Joiner key | slides into the T-slot under two pieces to line them up |
| End cap | closes a track end, with a hole for the strip's wires |
| Corner + corner diffuser | inward (inside edge), outward (outside edge), flat (turn in the mounting plane) |
| Cable clip / flat cable clip | round cable (snap-in) or flat lead (slide under the lip) |
| Zip-tie mount, cable duct + lid, grommet | routing; the grommet is split so you can add it with the cable already in place |

Strip sizes are typical values; measure your strip, or set `strip_type = custom` and `custom_strip = [w, t]`.
For a flat corner, cut the strip at a cut mark and bridge the corner with a solderless L-connector or two short wires.

## Printing

Calculated starting values, nothing printed yet. **Export .3MF** in the configurator sets all of this
([how](../../docs/printing.md)).

- **Material:** PETG; the strip warms the track, so no PLA. Diffusers in natural (milky) or clear PETG: they are 1 mm
  thick, natural spreads the light better. Grommet in TPU: its slit has to open for the cable.
- **Plates (default):** track, corner, end cap and key; diffusers; cable parts; grommet (TPU).
- **Walls:** 3 walls make the thin walls solid; 4 for the cable clips, 5 for a screwed track.
- **Orientation:** track on its back, flat diffuser face down, dome on its legs, bent corner diffusers on their edge,
  cable clips on their side (the arms bend along the layers).
- **Supports:** outward corner (under the back of one end, the glue face; the T-slot stays free), corner diffusers
  (hidden legs only; none for a flat corner with a flat diffuser) and dome diffusers (under the ledges beside the legs). Everything else prints without.
- Print one joiner key per joint and an end cap per open end (copy them in Bambu Studio). Try the snap fit with
  `track_len = 40` first. Pieces up to about 240 mm lie straight on the bed; join longer runs with keys.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Track | `track` | PLA / PETG |
| Diffuser | `diffuser` | clear PETG |
| End cap | `end_cap` | PLA |
| Joiner key | `key` | PLA |
| Corner | `corner` | PLA / PETG |
| Corner diffuser | `corner_diff` | clear PETG |
| Cable clip | `clip` | PLA |
| Flat cable clip | `flat_clip` | PLA |
| Zip-tie mount | `tie_mount` | PLA |
| Cable duct | `duct` | PLA |
| Duct lid | `duct_lid` | PLA |
| Grommet | `grommet` | TPU / PLA |
<!-- /parts -->

Files: `led_kit.scad`, `led_kit_print/` (oriented for printing), `led_kit_configurator.html`, `led_kit_<rev>.zip` (bundle with lib).

Rebuild and check with `python3 tools/build.py led_kit --test` (variants in `tests.txt`).
