# Undershelf tool hanger

<table><tr><td align="center"><img src="images/tool_hanger.png" width="250" alt="drill hanger under a shelf"><br><sub>drill hanger under a shelf</sub></td><td align="center"><img src="images/tool_hanger_heat_gun.png" width="250" alt="heat gun on the lips, cord hook on the right"><br><sub>heat gun on the lips, cord hook on the right</sub></td><td align="center"><img src="images/tool_hanger_jigsaw.png" width="250" alt="jigsaw hook through the handle"><br><sub>jigsaw hook through the handle</sub></td></tr><tr><td align="center"><img src="images/tool_hanger_rack.png" width="250" alt="screwdriver rack"><br><sub>screwdriver rack</sub></td><td align="center"><img src="images/tool_hanger_under.png" width="250" alt="from below: countersunk screws, access holes in the cord hook"><br><sub>from below: countersunk screws, access holes in the cord hook</sub></td><td></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/tool_hanger)** · or open `tool_hanger_configurator.html` from this folder · [model](tool_hanger.scad) · [print files](tool_hanger_print) · [design log](tool_hanger_log.md)

A bracket you screw under a shelf or workbench top. The tool slides in from the front and hangs on the lips; a
wall at the back stops it and a low ridge near the front holds it in. Pick a preset, then measure your tool and
type your own sizes (every size left at 0 comes from the preset).

| Group | Settings |
|---|---|
| Tool | `preset`, `width`, `height`, `depth`, `slot`, `lip_h` |
| Screwdriver rack | `rack_count`, `rack_pitch` |
| Strength and stops | `wall`, `back_stop`, `front_bump` |
| Mounting | `screws_per_side`, `screw_d`, `screw_head_d` |
| Cord storage | `cord_hook` (auto, none, left, right, both), `cord_reach`, `cord_tip`, `coil_d`, `clip_w` |
| Preview | `ghosts` (none, shelf, shelf and tool) |

## Shapes and presets

| Preset | Shape | Width × height × depth, slot (mm) | How the tool hangs |
|---|---|---|---|
| drill | channel | 66 × 72 × 60, slot 40 | compact 10.8 / 12 V drill: head on the lips, grip down through the slot |
| drill 18V | channel | 82 × 85 × 70, slot 48 | 18 V drill or impact driver |
| heat gun | channel | 80 × 80 × 70, slot 44 | pistol heat gun (Steinel HL 1500 S): barrel on the lips, nozzle to the front |
| jigsaw | hook | 30 × 45 × 90 | the lip goes through the closed D-handle; raised tip keeps it on |
| sander | hook | 28 × 45 × 80 | jigsaw or sander with an open loop handle |
| staple gun | hook | 24 × 32 × 70 | hand staple gun by its handle |
| stapler | pocket | 48 × 62 × 80 | desk stapler lying in a closed pocket |
| screwdriver rack | rack | 6 slots × 32, height 105, depth 45 | handles rest on the comb, shanks through slots open to the front |

The sizes are starting points from typical tools, not maker figures: measure your tool. `width` is the inside
width between the walls (the head plus 4-6 mm), `height` the clear height above the lips (head plus room to lift
it over the ridge), `slot` the gap for the grip (grip plus 4 mm). For a hook, `width` is how far the lip reaches
through the handle.

## Mounting

Four countersunk wood screws (two per side, up to four per side), driven from below through ears beside the
walls, so a screwdriver reaches them with nothing in the way. Use 4.5-5 mm screws that end 3 mm short of the
shelf's top. The snap-in attachment plates are not used on purpose: they are not made for the load of a power tool.

## Cord storage

Recommended: the **cord hook** (`cord_hook`, on by default for the corded presets). An arm at lip level beside the
tool with a raised tip: the cord stays plugged into the tool and hangs in a few loose loops next to it. The arm has
a hole under each screw of the ear above it, for the screwdriver.

Why there, and not wrapped round the tool or on a hook under it:
- cords last longer in loose, medium loops; tight wraps kink them and pull on the cord where it leaves the tool;
  over-under coiling keeps them from tangling
  ([Fine Homebuilding](https://finehomebuilding.com/how-to/departments/building-skills/wrapping-cords-and-hoses.aspx),
  [This Old House](https://www.thisoldhouse.com/tools/how-to-coil-an-extension-cord),
  [Woodsmith](https://www.woodsmith.com/article/hanging-cord-control/));
- a hook under the hanger would sit below the hanging tool, in the way of taking it out; beside it, tool and cord
  come off with one hand.

The **coil clip** is a separate open ring that snaps round a loose coil (`coil_d` = the coil's diameter), for
taking the tool away with the cord tidy. Print it if you want one.

## Printing

- PETG or ASA (PLA creeps under a constant load and softens near a warm heat gun). Let a heat gun cool before
  you hang it.
- The hanger prints on its back (the print file is turned for you): the layers then run across the load, so the
  lips cannot split off along a layer. Screw holes are teardrops so they print without support.
- The 3MF export sets this up (calculated starting values, not printed yet): PETG, no supports, 5 walls and 25 % infill,
  solid ears round the screws and solid roots of the rack's teeth, a brim when thin parts stand tall on the bed. If you
  slice the STL yourself, use 5 walls and 100 % infill round the screws. `wall` (6 mm default) can go up to 12.
- Hanger and coil clip share one filament and, if they fit, one plate: about 3.6 h and 127 g for the default drill hanger.
- For a heat gun choose ASA as the filament in Bambu Studio.

Files: `tool_hanger.scad` (model), `tool_hanger_print/` (print files), `tool_hanger_configurator.html`,
`tests.txt` (checked variants), `shots.txt` + `images/`, `tool_hanger_log.md`.
