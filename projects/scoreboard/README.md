# Sliding-pin scoreboard (parametric)

<table><tr><td align="center"><img src="images/scoreboard.png" width="250" alt="default"><br><sub>default</sub></td><td align="center"><img src="images/scoreboard_modern.png" width="250" alt="preset modern"><br><sub>preset modern</sub></td><td align="center"><img src="images/scoreboard_back.png" width="250" alt="back: slide plates on a track"><br><sub>back: slide plates on a track</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/scoreboard)** · or open `scoreboard_configurator.html` from this folder · [model](scoreboard.scad) · [print files](scoreboard_print) · [design log](scoreboard_log.md)

Open `scoreboard.scad` in OpenSCAD from inside this repo: it uses the shared `../../lib` folder.
The Customizer panel (Window → Customizer) shows every setting below with dropdowns.
Set `part = "board_l"` (or any id below) and press F6 → Export STL to export a single part.

## Files
- `scoreboard.scad`: the model (needs `../../lib`)
- `scoreboard_print/`: print-ready STL/3MF files, oriented for printing
- `scoreboard_parts/`: each part as an STL in its assembled position
- `scoreboard_<rev>.zip`: complete bundle (model, lib, print files, viewer)
- `scoreboard_configurator.html`: change the parameters in your browser, regenerate the 3D view and download STLs (internet needed for the OpenSCAD engine)
- `scoreboard.html`: interactive 3D viewer of the default build

## Main parameters
| Parameter | Default | Meaning |
|---|---|---|
| `players` | 2 | number of tracks; two tracks share one number plate (odd count = last plate has one track) |
| `base_min`, `base_max` | 0, 19 | main score range |
| `steps` | [20,40,60,80,100] | second-dimension steps; `[]` = no second column (one rail, one slider per player, no divider) |
| `zero_step` | true | "0" home position before the steps (ignored when `steps = []`) |
| `title`, `title_size` | SCORES, 9 | raised heading above the first track; set `title` to `""` to remove it and its board space |
| `pitch`, `step_pitch` | 11, 14 | spacing of the numbers (mm), which sets the board length |
| `split_board` | true | cut the board at the divider into two halves joined by dowels |
| `demo_scores` | [[7,2],[15,4]] | where the sliders sit in the preview only |

## Styles

Pick a `style_preset`, or leave it on `custom` and set each style yourself:

| Setting | Options |
|---|---|
| `board_shape` | rect, rounded, chamfered, notched, arched, wave, scalloped |
| `edge_profile` | flat, roundover, chamfer, cove, ogee (classic router-bit profiles) |
| `groove_style` | none, single, double |
| `marker_style` | block, rounded, arrow, knob |
| `pointer_style` | triangle, needle, none |
| `stopper_style` | screw, dome, flat, hex, ball |
| `rail_style` | flat, rounded, beveled |
| `plate_style` | inlay (2-colour), raised, engraved (1 colour) |
| `font_style` | serif, serif bold, sans, sans bold |
| `separator` | dot, bar, diamond, none |

| Preset | Look |
|---|---|
| classic (default) | the reference photo: wave board, roundover, block markers, screw heads, inlaid serif numbers |
| modern | rounded board, chamfer, rounded markers with needle pointers, flat heads, raised sans numbers, bar separators |
| victorian | notched corners, ogee edge, double groove, arrow markers, ball stoppers, bold serif, diamonds |
| pub | scalloped edge, cove, knob markers, dome stoppers |
| minimal | plain rectangle, no profile, hex stoppers, numbers engraved in one colour |

![classic](styles/classic.png)
![modern](styles/modern.png)
![victorian](styles/victorian.png)
![pub](styles/pub.png)
![minimal](styles/minimal.png)

## Mounting (attachment plates)

The board's back has sockets for the shared attachment plates (see [`lib/README.md`](../../lib/README.md)).

| Setting | Default | Meaning |
|---|---|---|
| `attach_type` | keyhole | none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe; with `attach_joint` (none, ball, angle) and the per-type settings in the Customizer's Attachment section |
| `roof_gap`, `roof_angle` | 10, 90 | roof: gap from the board's top edge to the ceiling; angle between board and ceiling |
| `attach_size` | M | S 30×30, M 45×40, L 60×50 mm. The board must be tall enough (L needs 2 players' height) |
| `attach_count` | 2 | 1–4 plates, spread over the back and kept clear of the split dowels. Skådis keeps them on the 40 mm grid |

Push a plate straight into its socket until it clicks; lever it out with a flat screwdriver in the notch
below it. For wall and keyhole plates, screw the plates to the wall first, then press the board onto them. The socket ceilings
are 40–65 mm bridges; the 3MF export puts supports under them, inside the open sockets only.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Board left | `board_l` | PLA wood / brown |
| Board right | `board_r` | PLA wood / brown |
| Headline | `title` | PLA silk gold |
| Number plate main | `plate_u` | PLA silk gold |
| Numbers main | `text_u` | PLA black |
| Number plate steps | `plate_s` | PLA silk gold |
| Numbers steps | `text_s` | PLA black |
| Rail main range | `rail_u` | PLA silk gold |
| Rail steps | `rail_s` | PLA silk gold |
| Marker slider | `slider` | PLA silk gold |
| End stopper | `stop_end` | PLA silver |
| Column divider | `stop_div` | PLA silver |
| Alignment dowel | `dowel` | PLA |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

Quantities: `board_l`, `board_r`, `title` (raised headline), `plate_u`/`text_u`, `plate_s`/`text_s` (number plate + black inlay, 2-colour 3MF),
`rail_u`, `rail_s` (one of each per player), `slider` (2 per player: one for points, one for steps),
`stop_end` (2 per player), `stop_div` (1 per player), `dowel`, `attach` (one per socket).

## Printing
Starting values, calculated and sliced but not printed yet. **Export .3MF** in the configurator sets all of this
(see [`docs/printing.md`](../../docs/printing.md)).

- **Material:** PETG in four colours: brown (board, and the hidden dowels and attachment plates), gold (rails, sliders,
  headline, number plates), silver (stoppers), black (numbers).
- **Plates:** 4 for the default, one per colour set: brown, gold, gold + black (3 filament changes), silver.
- **Orientation:** board face up, rails top face down, sliders lips down, number plates numbers up, dowels lying,
  stoppers head down (ball and dome heads: head up).
- **Supports:** only in the board's mounting sockets, under the slider pointers and under ball / dome stopper heads.
  None inside the slider's channel: its ceiling is a 10.5 mm bridge. Clear any strings there before the first slide.
- **Strength:** board 3 walls, 15% infill, solid round the sockets and the dowel joint; rails and sliders 4 walls, stoppers and dowels 5.
- **Brim:** 3 mm on the stoppers; none on rails and number plates, whose edges have to fit.
- Print one rail and a slider first to check the 0.25 mm clearance.

## Assembly
1. Glue the board halves together with the dowels. Attach the headline letters and press or glue the number plates into their pockets.
2. Lay a main rail and a step rail on each track. They meet at the divider.
3. Press one `stop_end` peg through each outer rail end into the board.
4. Slide one slider onto each rail from the joint end, with the pointer facing the number plate.
5. Press the `stop_div` divider in across the joint. It locks both rails and separates the two sliders.
The peg shafts are an H7/p6 press fit; add a drop of glue if your printer prints holes oversize.
Hang the board from the two keyhole slots on the back.

Rebuild and check with `python3 tools/build.py scoreboard --test` (variants in `tests.txt`).
