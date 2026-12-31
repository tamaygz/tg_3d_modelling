# Bola Vuit logo

<table><tr><td align="center"><img src="images/bolavuit_logo.png" width="250" alt="exact, from the SVG"><br><sub>exact, from the SVG</sub></td><td align="center"><img src="images/bolavuit_logo_rebuilt.png" width="250" alt="rebuilt from library elements with custom text"><br><sub>rebuilt from library elements with custom text</sub></td></tr><tr><td align="center"><img src="images/bolavuit_logo_mount.png" width="250" alt="back with keyhole plate"><br><sub>back: keyhole plate in a socket behind the ball</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/bolavuit_logo)** · or open `bolavuit_logo_configurator.html` from this folder · [model](bolavuit_logo.scad) · [print files](bolavuit_logo_print) · [design log](bolavuit_logo_log.md)

The Bola Vuit logo (8-ball, laurel wreath, ribbon banner, lettering) as a printable 2-colour plaque.
Open `bolavuit_logo_configurator.html` to set the size, background and style, and download the STLs.

| Setting | Options |
|---|---|
| `source` | **exact** (default): the original artwork, element by element, from `reference/bolavuit.svg`. **rebuilt**: the same design from the generic elements in `lib/emblem.scad`, fitted to the original (0.90 overlap overall); then leaf layout, banner style, bow, text and ball number can be changed |
| `banner_text`, `font_style`, `text_size`, `text_fill` | rebuilt only: any text is set on the banner's curve and condensed to fit; the original text, font and size use the exact fitted letters |
| `logo_width` | width of the artwork in mm (lines are 0.95 mm at 120 mm; keep it ≥ 102 mm for a 0.4 mm nozzle) |
| `show_ball`, `show_wreath`, `show_banner`, `show_text` | use any element on its own |
| `base_shape` | silhouette (follows the outline), square (the original artboard), round, none |
| `art_style` | raised (white on a black base) or inlay (flush, 2-colour) |
| `attach_type`, `attach_size`, `attach_count`, `attach_joint`, `attach_angle`, … | hang it with the universal snap-in plates (wall, keyhole, Skådis, hook, magnet, stand, glue, ceiling, slide, clamp, pipe; ball or angle joint): the sockets sit in the back of the base behind the ball, and the base is made 5.2 mm thick for them. A plate too big for the ball is replaced by a smaller one or left out, with a warning |

**Exact means exact:** rasterised at the original's 1809 × 1716 px, the exact version and `reference/bolavuit.png`
differ only in edge anti-aliasing. No pixel differs further than 2 px from an edge.

**Rebuilt, element by element** (overlap with the exact artwork, measured on the OpenSCAD output):
leaves 0.95–0.99 each, ball crescent 0.90, numeral 0.87, lettering 0.85, banner pieces 0.90–0.96
(the thin outlines score lower on overlap but sit within a few px), whole logo **0.90**. How it was fitted, with
all scripts and results: [`fitting/`](fitting/README.md).

**Fonts:** the original lettering font could not be identified among about 120 freely licensed fonts (it is warped
and its exact letterforms do not match any of them). The closest is **Source Serif 4 Bold**, which the rebuilt
version uses; the "8" is closest to **Lato Bold**. Rockwell Extra Bold was tested and does not match (0.72): it is a
slab serif with a round O. If the real font turns up, see `fitting/README.md` to refit the letters with it.

The elements live in the shared library, so other projects can use them: [`lib/emblems/bolavuit.scad`](../../lib/emblems/bolavuit.scad)
(exact) and [`lib/emblem.scad`](../../lib/emblem.scad) (generic generators).

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Base | `base` | PLA black |
| Artwork | `art` | PLA white |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

## Printing

The configurators' **Export .3MF** holds these settings; they are calculated starting values, nothing is printed yet
(background: [`docs/printing.md`](../../docs/printing.md)).

- **Material:** PETG black (base and attachment parts) and PETG white (artwork), 3 walls, 15% infill in the base.
- **Plates:** base and artwork are one two-colour print, sliced at about 1.0 h and 30 g for the 120 mm default.
  Attachment parts are black too and get a plate of their own.
- **Filament changes:** `raised` prints back down and needs one, at the first artwork layer, also possible by hand
  without an AMS. `inlay` prints face down, so the face takes the bed's texture and the sockets are open upwards; both
  colours share its layers: 5 changes at 0.8 mm depth. Keep `base_t` and `art_h` multiples of the 0.2 mm layer.
- **Supports:** none without an attachment, and none for `inlay`. A `raised` logo with sockets gets support under each socket's
  ceiling (a bridge of 30 mm or more); pull it out of the back before the plate snaps in.
- **Strength:** 6 walls and 40% infill in a box round each socket.
- **Size:** above about 200 mm `logo_width` there is no room for the prime tower and it is switched off; above about 230 mm the silhouette no longer fits the P1S plate.

Files: `bolavuit_logo.scad`, `reference/` (original SVG and PNG), `bolavuit_logo_print/` (base + artwork 3MF),
`bolavuit_logo_configurator.html`, `bolavuit_logo_<rev>.zip` (bundle with lib).

Rebuild and check with `python3 tools/build.py bolavuit_logo --test` (variants in `tests.txt`).
