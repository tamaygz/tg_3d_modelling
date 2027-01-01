# Self-watering planter

<table><tr><td align="center"><img src="images/planter.png" width="250" alt="default: raised honeycomb band above a wavy bead line, flower float"><br><sub>default: raised honeycomb band above a wavy bead, flower float</sub></td><td align="center"><img src="images/planter_terracotta.png" width="250" alt="terracotta preset: rolled lip, fluted band"><br><sub>terracotta: rolled lip</sub></td><td align="center"><img src="images/planter_honeycomb.png" width="250" alt="honeycomb preset: cut-through band"><br><sub>honeycomb: band cut through</sub></td><td align="center"><img src="images/planter_crown.png" width="250" alt="crown preset: hexagonal pot, petal rim"><br><sub>crown: hexagon, petal rim and line</sub></td></tr><tr><td align="center"><img src="images/planter_blossom.png" width="250" alt="blossom preset: wavy outline, Voronoi"><br><sub>blossom: wavy outline, Voronoi</sub></td><td align="center"><img src="images/planter_side_tank.png" width="250" alt="sealed side tank with screw cap, saucer"><br><sub>sealed side tank, saucer</sub></td><td align="center"><img src="images/planter_tower.png" width="250" alt="fill tower on the side, scallop preset, mushroom float"><br><sub>fill tower, scallops, mushroom float</sub></td><td align="center"><img src="images/planter_inside.png" width="250" alt="the soil insert with fill shaft, sensor holder and drip line clip"><br><sub>insert: fill shaft, sensor holder, drip clip</sub></td><td align="center"><img src="images/planter_leaves.png" width="250" alt="laurel sprig topper"><br><sub>leaf topper: laurel sprig</sub></td></tr><tr><td align="center"><img src="images/planter_liner.png" width="250" alt="liner mode: water tub with the soil insert stacked on it, rim collar, inside a container (back half shown)"><br><sub>liner mode: stacked tub + insert in your container</sub></td><td align="center"><img src="images/planter_liner_tank.png" width="250" alt="liner mode with the sealed tank beside the liner, cap through the collar"><br><sub>liner mode with the side tank</sub></td><td align="center"><img src="images/planter_mount.png" width="250" alt="back of the pot with a mounting pad and an M wall plate socket above the water"><br><sub>mounting pad on the back</sub></td><td align="center"><img src="images/planter_reef.png" width="250" alt="reef preset: raised sandy stone with pits and grain over most of the pot"><br><sub>reef: sandy stone</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/planter)** · or open `planter_configurator.html` from this folder · [one-file model for MakerWorld](planter_makerworld.scad) · [model](planter.scad) · [print files](planter_print) · [design log](planter_log.md)

A self-watering pot in the usual two-part form: a water-tight outer pot with a reservoir in its lower part, and a
soil insert standing on a ledge above it. A perforated wick basket, filled with soil, reaches down into the water
and keeps the soil moist; an air gap between the water and the soil keeps the roots out of standing water, and an
overflow hole stops the water rising above it. A float in the fill shaft lifts a rod with a cute topper: when the
topper sits low, it is time to water. The visible upper part of the wall carries a decorated band (any of the 16
library patterns) above a styled line, and the rim can be wavy, scalloped, slanted or rolled.

## Liner mode: for a container you already have

`outer_pot = "liner"` leaves the decorated pot out and makes plain water-tight parts that stand inside your own
container (a metal cylinder that would rust, a basket, a ceramic pot without a hole). Enter its inside diameter at
the rim (`can_d`) and at the floor (`can_d_bottom`, 0 = the same), its inside depth (`can_depth`) and the wall
thickness at the rim (`can_wall`); the parts are `can_clear` (2 mm) smaller all round. The pictures show your
container as a grey back half (`hw_can`, not printed).

| `liner_layout` | What you get |
|---|---|
| `stacked` (default) | a water tub only as tall as the water and the air gap; the soil insert stands on its rim and is the outer wall above it (one wall round the soil instead of two). Its foot steps into the tub like a roof tile and rests on a 1 mm land: water running down the outside drips into the tub. Print the insert water-tight too (PETG, 4 perimeters) |
| `full` | a liner up to the rim with the insert on a ledge inside it, as in the printed pot: your container stays dry even when water is spilled |

- **Rim collar** (`collar`, `collar_w`, `collar_skirt`): a plain ring on your container's rim over the gap, with a
  skirt down its outside and a ring in the gap that centres the liner (needs `can_clear` of 2 mm or more). It is
  printed upside down. With a tank, the collar has a hole for the tower or the tank's neck; the neck is longer so
  the cap screws on above the collar.
- **Floor ribs** (`feet_h`): ribs with 45 degree channels under the floor, so air reaches the bottom and moisture
  can dry; they print without support.
- **Riser** (`riser`): a ring under the liner for a container deeper than the soil you want.
- **No overflow hole** (it would wet your container): the rod has a groove, the max mark. Stop pouring when it
  sinks to the guide ring. For a skewer, the report gives the mark's height from the rod's foot.
- **Side tower or tank** (`reservoir = below_side / side`): the liner gets smaller and moves away from the tank so
  both fit inside your container (exact for round containers; a square one keeps some room on the other sides).
- Style and Size settings are not used: a liner is plain (the decorated pot is `outer_pot = "printed"`). The
  sensor cable runs over the collar, so there is no notch.

## How it works

| Reservoir | What it is |
|---|---|
| `below` (default) | stacked pots: the reservoir is under the insert; pour into the fill shaft (it is also the float's guide) |
| `below_side` | the same reservoir, filled through an open tower on the outside of the pot, which also holds the float |
| `side` | a sealed tank on the side, closed with a screw cap: it lets water out at the bottom until the reservoir covers its feed opening, then holds the rest (bird-bath principle). Much more water; the float in the insert's shaft shows when the tank has run dry |

Heights from the floor up: the reservoir to `water_height` (overflow hole / feed opening), then `air_gap`, then the
insert's floor; the wick basket (or rope wicks) bridges the gap. The report shows the water and soil volume in ml,
how far the topper rises and how much spare lift the float has.

## Settings

| Group | Settings | What you get |
|---|---|---|
| Outer pot | `outer_pot` (printed / liner), `liner_layout` (stacked / full), `can_d`, `can_d_bottom`, `can_depth`, `can_wall`, `can_clear`, `collar`, `collar_w`, `collar_skirt`, `feet_h`, `riser` | the decorated pot, or plain parts for your own container (see above) |
| Size | `r_bottom`, `r_top`, `pot_height`, `shape` (round / polygon / rounded_square / squircle), `sides`, `corner_r`, `squareness`, `aspect`, `side_wave`, `side_wave_count` | a cone (or pyramid) from the foot radius to the rim radius; `r_top` smaller than `r_bottom` gives an urn; `aspect` makes it oval; `side_wave` flutes the outline |
| Style | `style_preset` (terracotta, honeycomb, scallop, fluted, crown, blossom, reef = raised sandy stone), `sandy_*` (pits, grain), `band_from` (% of the height, 66 = upper third), `band_pattern`, `band_mode`, `band_cell`, `band_strut`, `band_angle`, `band_relief`, `seed` | the decorated band: raised, recessed, overlay, or cut through (only above the reservoir) |
| Band line | `band_line` (straight / wave / zigzag / scallop / petal), `band_line_amp`, `band_line_count`, `band_line_tilt`, `band_edge` (none / bead / groove), `band_edge_w`, `band_edge_h`, `band_gap` | where the band starts and how that line looks |
| Rim | `rim_line`, `rim_amp`, `rim_count`, `rim_tilt`, `rim_tilt_dir`, `rim_dip`, `rim_dip_w`, `rim_band`, `lip_h`, `lip_out` | wavy, scalloped, crowned, slanted or dipped rim; a rolled lip like a terracotta pot |
| Water | `reservoir`, `water_height`, `air_gap`, `overflow`, `overflow_dir`, `fill_d`, `fill_dir`, `tank_d`, `tank_dir` | reservoir type and size, overflow, the fill shaft / tower / tank |
| Insert | `insert_gap`, `insert_t`, `insert_drop`, `wick` (cup / rope / both), `wick_d`, `rope_count`, `rope_d`, `drain_holes` | the soil insert and how the soil drinks |
| Level indicator | `indicator`, `topper` (flower, sun, star, heart, drop, leaf, mushroom, cloud, none), `topper_size`, `topper_face`, `leaf_form` (single / sprout / trio / sprig), `leaf_style` (almond / pointed / round), `leaf_width`, `leaf_bend`, `leaf_vein`, `rod` (printed / skewer), `rod_d` | the float, its rod and the topper with an optional face in a second colour; the leaf topper uses the laurel leaf of `lib/emblem.scad` (measured for the Bola Vuit logo): one leaf, a sprout, three leaves or a laurel sprig, with engraved veins |
| Extras | `sensor` (capacitive), `sensor_w`, `sensor_t`, `sensor_dir`, `drip_d`, `drip_dir`, `hanger`, `hanger_count`, `saucer`, `saucer_margin`, `saucer_h` | soil moisture sensor holder with a cable notch in the rim, drip irrigation line clip, lugs for hanging cords, a saucer |
| Mounting | `attach_type` (none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, clamp, pipe), `attach_size`, `attach_count`, `attach_dir`, `mount_margin`, `attach_joint` (none, ball, angle), `attach_angle`, `attach_angle_axis`, `slide_axis`, per-type options (`screw_d`, `magnet`, `hook_gap`, `roof_*`, `track_len`, `ball_d`, `clamp_*`, `pipe_*`) | snap-in attachment plates on a pad on the pot's back (see below) |
| Print | `wall_t`, `floor_t`, `facet` | wall and floor thickness, smoothness |

Settings that do not fit are reduced or left out with a `WARNING` (a band that would cut into the reservoir, a
rim dip that would leave too little soil, a wick basket with no room next to the fill shaft, a float that cannot
lift its topper).

## Mounting

With `attach_type` set, the pot gets the same plate sockets as every other host in this repo, so it hangs on a
wall, a pegboard, a railing or a desk edge. The round wall gets a pad: the usual flat socket face with skirts down
to the curve (45 degrees above and below, steeper at the sides, which stand upright in print). The pad sits in
`attach_dir` (90 = back) between the water line and the rim, so it never touches the reservoir; a side tank or
fill tower in the way turns it to the opposite side. Small pots get fewer or smaller plates, or none, with a
`WARNING`. Not in liner mode (your own container carries the weight).

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Pot | `pot` | PETG, 4+ perimeters |
| Soil insert | `insert` | PETG |
| Wick basket | `wick` | PETG |
| Float | `float` | PETG, air-tight |
| Rod | `rod` | PETG |
| Topper | `topper` | PETG, 15% infill |
| Topper face | `face` | PETG black |
| Tank cap | `cap` | PETG |
| Saucer | `saucer` | PETG |
| Tower guide ring | `tower_ring` | PETG |
| Rim collar | `collar` | PETG |
| Riser ring | `riser` | PETG |
| Attachment plate | `attach` | PETG |
| Slide track / fin | `attach_track` | PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

## Printing

Everything prints in PETG. **Export .3MF** in the configurator holds these settings, ready for a P1S (calculated
starting values, not printed yet). The default is 3 plates, about 8 h and 215 g: the pot; the insert with wick basket, float
and rod in one colour; the topper with its face (one filament change).

- **Pot, saucer, liner, stacked insert (water-tight):** 5 walls and 100 % infill, so floor, tank web and mounting
  pad have no hollow path inside, and a **random seam**: aligned, the ends of all wall loops lie in one narrow strip from
  top to bottom, a likely leak. It leaves small marks all over the wall; `seam_position` "back" looks cleaner and is less
  tight. Not vase mode. Fill it with water once before use; if it weeps, a coat of clear sealant inside fixes it.
  Overhangs stay near 45 degrees, no supports: the ledge for the insert is stepped, the tower window is a pointed arch.
- **Supports** stand only under the insert's guide ring (a column in the fill shaft: pull it out through the open
  bottom), under the step of the stacked insert, in the sockets of the mounting pad and in very large cut-out
  pattern cells (over 25 mm: that can take as much filament as the pot itself, smaller cells need none). They need `support_top_z_distance` 0.2, or PETG welds to them.
- **Wick basket, collar, riser:** 3 walls, no supports, the collar upside down.
- **Float:** opening down on the bed, with a 3 mm brim (remove it cleanly, the gap to the guide is 1 mm); its 1.2 mm
  walls are all perimeters. The rod's socket has a closed floor (1.2 mm over the bell's tip), so the float stays
  air-tight without glue; a drop of glue only keeps the rod from pulling out. Rod lying flat with a brim (or a bamboo skewer cut to the length in the
  report; the export leaves the printed one out). **Topper** lying flat, 2 walls and 15 % infill to stay light, its
  face in a second colour on the same plate (`plate=topper`).
- **Fill tower (`below_side`) with a float:** the guide ring is a loose part (`tower_ring`). Drop the float with its rod into
  the tower from above, slide the ring over the rod into its seat in the tower's top, then push on the topper. The ring lies on
  its flat side, no supports.
- **Tank cap (side tank):** the tank must be air-tight for the bird-bath principle: put a silicone washer or
  PTFE tape on the neck. Printed solid, closed end on the bed, no supports in the thread.
- Assembly: put the float into its guide (the shaft in the pot), lower the insert onto its ledge so the
  rod comes up through the guide ring, push on the topper; drop the wick basket into the insert's floor, fill it
  and the insert with soil.

Soil moisture sensor: the holder takes a capacitive v1.2 board (about 98 x 23 mm, 1.6 mm PCB; measure yours,
the boards vary) by its top edge, with the electronics above the soil; the cable leaves through the notch in the rim.

Known limits (details in the [design log](planter_log.md)): a few style combinations leave a speck under 0.1 mm
loose on the wall near the top of the band (slicers drop it); wall-mounting plates are not offered, as a round
tapered wall has no flat zone for their socket; joints where a wavy outline bends inwards get narrow plain posts.

Files: `planter.scad` (model), `planter_print/` (print files), `planter_configurator.html`, `tests.txt` (checked
variants), `shots.txt` + `images/` (README pictures: `python3 tools/make_screenshots.py planter`), `planter_log.md`.
