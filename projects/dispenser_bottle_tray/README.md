# Folding bottle tray for a fridge water dispenser

<table><tr><td align="center"><img src="images/dispenser_bottle_tray.png" width="250" alt="cradle open, hanging from the base"><br><sub>cradle open, hanging from the base</sub></td><td align="center"><img src="images/dispenser_bottle_tray_side.png" width="250" alt="side view: bottle leaning on the base's front edge, mouth under the spout"><br><sub>side view: bottle leaning on the base's front edge, mouth under the spout</sub></td></tr><tr><td align="center"><img src="images/dispenser_bottle_tray_folded.png" width="250" alt="folded into the base's pocket, flush with its top"><br><sub>folded into the base's pocket, flush with its top</sub></td><td align="center"><img src="images/dispenser_bottle_tray_screws.png" width="250" alt="from below: snap hook and the optional thumb screws"><br><sub>from below: snap hook and the optional thumb screws</sub></td></tr><tr><td align="center"><img src="images/dispenser_bottle_tray_emblem.png" width="250" alt="emblem: text and icon raised on the front face"><br><sub>emblem: text and icon raised on the front face</sub></td><td align="center"><img src="images/dispenser_bottle_tray_bolts.png" width="250" alt="clip = bolts, from behind: screws in tunnels behind a smooth front, heads hook under the lip"><br><sub>clip = bolts, from behind: screws in tunnels behind a smooth front, heads hook under the lip</sub></td></tr><tr><td align="center"><img src="images/dispenser_bottle_tray_pegs.png" width="250" alt="pivots = printed pegs: the 10 pegs that replace the M3 screws"><br><sub>pivots = printed pegs: the 10 pegs that replace the M3 screws</sub></td><td></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_bottle_tray)** · **[studio page](https://tamaygz.github.io/tg_3d_modelling/studio/dispenser_bottle_tray.html)** (plays the fold / unfold) · or open `dispenser_bottle_tray_configurator.html` from this folder · [model](dispenser_bottle_tray.scad) · [print files](dispenser_bottle_tray_print) · [design log](dispenser_bottle_tray_log.md)

Many fridge dispensers are too short for a water bottle. This tray clips onto the dispenser's drip tray and the lip
below it. A cradle hangs from it on two pairs of parallel links: swing it forward and it drops below the lip and
stays level, so a bottle stands in it leaning back on the base's front edge with its mouth under the spout. Swing it
back over the top and it folds into a pocket in the base, flush with its top: one flat 24.5 mm slab, no hinges
sticking out (idea from under-desk drawer cup holders). The tray in the cradle hangs from a hinge at
its front: open, it tips back until its lip block meets a cross bar, so it slopes to match the bottle's lean
(`tray_angle`, -1 = automatic) and the bottle bottom sits flat on it; a front lip (`tray_lip`) keeps the bottle
from sliding off. Folded, the pocket floor pushes the tray level.

| Group | Settings |
|---|---|
| Fridge | `tray_w`, `tray_d`, `spout_h`, `spout_y`, `opening_h`, `lip_h`, `step_h`, `step_d` |
| Bottle | `bottle_d`, `bottle_h`, `spout_gap`, `drop` (0 = automatic) |
| Cradle | `tray_angle`, `tray_lip`, `deploy_angle`, `wall`, `link_w`, `link_t`, `pin_d`, `pivots` (screws, printed pegs), `round_r` (edge rounding, 0 = sharp), `clip` (snap, snap + screw, bolts), `clamp_screw` |
| Emblem | `emblem` (none, text and icon, stl, svg), `emblem_text`, `emblem_pt` (0 = as large as fits), `emblem_font`, `emblem_icon_side`, `emblem_icon`, `emblem_stl`, `emblem_svg`, `emblem_relief` |
| Preview | `fold` (0 = open … 1 = folded), `ghosts` |

## Measure your fridge

The defaults are guesses for an LG GSXE90EVDD (LG publishes no drawing of the dispenser; the lip numbers 40 / 12 come
from a photo). Measure and type your own:

- `tray_w`, `tray_d`: width of the drip tray, and depth from its front edge to the back wall. The plate reaches the
  wall: that is what stops it tipping forward under a bottle.
- `spout_h`, `spout_y`: height of the spout tip above the drip tray and how far its centre sits behind the front edge.
- `opening_h`: height of the top edge of the opening (the bottle top passes under it).
- `lip_h`: the front face below the drip tray edge. `step_h`, `step_d`: the gap under it and how far it goes in.
- `bottle_d`, `bottle_h`: your tallest bottle.

With `drop` = 0 the model works out how far the cradle has to hang below the drip tray for the bottle top to end
`spout_gap` under the spout, and the bottle's lean. The report lists the drop, lean, link length, folded height and
the screws to buy; a WARNING says when the bottle cannot reach the spout or the folded cradle does not fit the pocket.

## How it works

- **Base**: a slab on the drip tray with a pocket for the folded cradle and drain slots through both. Its snap arm runs down the front face and a hook clicks
  into the step under it. The arm bends at most 2 % while clipping on (the hook is made shallower if it would bend
  more; `snap strain %` in the report). The arm is as long as the lip is high, so a short lip (under ~25 mm) only allows a hook of a millimetre or two:
  use `clip = "bolts"` there. The front stays smooth: two tunnel blocks on the back of the arm take printed
  screws from the step side, and their heads hook under the lip; turn them out to reach deeper into the step. Put the
  plate on with its back raised (the blocks are rigid; they sit just low enough to tilt past the lip), then turn the
  screws in from below. `clip = "snap + screw"`: two printed thumb screws through the hook press up
  into the step and clamp the plate (only if the step is deep enough for the screw, otherwise left out with a WARNING).
- **Links**: four, two per side, in planes side by side. When open, the lower links rest on the pocket floor's front edge:
  that edge is the stop, the fridge's lip takes the load.
- **Cradle**: a frame (two side walls on the link pins, a cross bar at the front) that the links keep level, and a
  tray hinged in it on two countersunk M3 screws. The tray tips back to `tray_angle` against the cross bar when open
  and lies flat when folded. With a tray flatter than the bottle, a wedge in front of the bottle's back edge carries
  its tilted bottom. `deploy_angle = 0` (default) picks the link angle so the folded cradle just fits on the plate. A tray
  longer than the recess is deep (a wide bottle in a shallow recess) is cut at the back so it still folds in: the
  bottle's back edge then overhangs it (a WARNING says by how much).
- **Width**: the plate is built out from the bottle (cradle wall, two links and a cheek per side, then just room for
  the pivot screw heads). `tray_w` smaller than that is widened with a WARNING; `bottle_d`, `link_t` (4 mm per mm) and
  `pin_d` make it narrower.
- Folding passes the parallelogram's dead point (links pointing straight up): guide the cradle by hand there.
- Pivots: M3 screws (`pin_d`) that tap into the links. Two go in through each cheek (reached through a bore in the base's side face), two from inside the cradle
  (countersunk, so their heads stay clear of the tray); the report and the BOM list their lengths (the longest stock
  length that stays inside the link; a WARNING if one would hold with under 3 mm of thread). `pivots = "printed pegs"`: no hardware, ten 5 mm printed pegs (part `pegs`, printed
  on their heads) pressed through the links (H7/p6) and turning in the other part; they go in the same way. 5 mm pegs
  make the plate 4 mm wider, and links narrower than pin + 4 mm are widened. The checked swing (every 15° from open to folded) has no part touching another.

## Printing

- PETG for every part (water, and PLA creeps under a constant load). The configurator's 3MF export brings the settings below
  (calculated starting values, nothing printed yet): two plates, the base on one, all moving parts in one colour on the other.
- Base, `clip = "snap"` or `"snap + screw"`: on its side (the print file is turned for you), so the snap arm bends along the layers and the
  pivot holes print vertical. The upper side hangs over the pocket and gets tree supports there only; 5 mm brim. 4 walls, 15% infill, solid cheeks round the pivots.
- Base, `clip = "bolts"`: nothing bends, so it prints on its smooth front face without supports, threads upright.
  Only when that face is flat: with an emblem, or pivot bosses standing out in front of the arm (as with the default sizes), it prints on its side like the others.
- Links and tray flat, the cradle as it stands, pegs and thumb screws upright on their heads: no supports, 5 to 6 walls (thin parts end up solid).
- The emblem has the base's colour in the export: a second colour changes the filament in every layer it spans (sliced: 679 changes,
  28 instead of about 7 hours). Assign another filament in Bambu Studio if you want it anyway.
- Screw holes are 0.2 mm under the screw size so the screws cut their own thread; widen `pin_d` if they are too tight.

Files: `dispenser_bottle_tray.scad` (model), `dispenser_bottle_tray_print/` (print files), `dispenser_bottle_tray_configurator.html`,
`tests.txt` (checked variants), `shots.txt` + `images/`, `dispenser_bottle_tray_log.md`.

## Emblem

`emblem` puts a raised design in the middle of the front face that hangs down the lip: text with an icon from the
shared icon set (as on custombox's labels; `emblem_text = ""` gives the icon alone), or your own STL or SVG file. The text
grows to the largest size that fits (`emblem_pt` caps it); the top of the area stays low enough that the leaning bottle
clears it. An STL is drawn in XY, raised along +Z and scaled to the face's height (keep it wider than tall); on the
studio page pick the file with its button, on the desktop give its path in `emblem_stl` (centre it on the origin).
An SVG is centred and scaled to the face's height too (by size, not by the file's units, so desktop and browser
OpenSCAD give the same result); its file button is on the studio page, on the desktop give the path in `emblem_svg`.
The emblem is its own part on the base's plate, so it can print in a second colour (slow: see Printing).

