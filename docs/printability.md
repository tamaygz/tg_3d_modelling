# Printing economy: less filament, less time, no supports, strong where it counts

Design rules for FDM parts that are cheap and quick to print and need no supports. Collected from printer makers'
and university design guides (sources at the end), then checked against what this repository already does. The
numbers are rules of thumb for a 0.4 mm nozzle, PLA / PETG and 0.2 mm layers: print tests (issue #22) override them.
The short form of these rules is in [`CLAUDE.md`](../CLAUDE.md) ("Print economy"); [conventions.md](conventions.md)
lists the rules every model follows.

## Where the filament and time go

- **Infill is the bulk of a solid part.** Dropping it from 20% to 10% removes about 40% of the mass of a chunky
  part. Walls (perimeters) carry far more load per gram than infill, because they sit where bending stress is
  highest. So: thin shells and ribs instead of blocks, and keep the walls when saving.
- **Top and bottom skins are solid layers over every flat area.** A big flat top over infill costs skins plus the
  infill holding them up. A shape that has no hidden inside (a wall, a rib, an open box) has no infill and no skins
  at all: the cheapest shape is one whose cross-section is all walls.
- **Time follows extruded volume, travel and Z height.** Fewer, longer, uninterrupted paths are faster than many
  islands (every island adds travel and retractions); tall thin parts waste time per layer on cooling.
- **Supports cost twice:** the material of the support, plus the time and the scarred surface. Designing them out
  is always cheaper than printing them.

## Saving filament (design side)

| Rule | Why | In this repo |
|---|---|---|
| Walls as whole numbers of extrusion lines: 0.8 / 1.2 / 1.6 / 2.0 / 2.4 mm (n × 0.4, slicers make lines ≈ 0.45) | a wall between two counts gets a thin gap fill or an extra line: slower, weaker, no lighter | container walls default to 2 mm; new defaults use 1.2–2.4 mm. 0.8 mm is the floor for anything structural |
| Hollow by shape, not by infill: shells, ribs and gussets instead of solid blocks | no infill, no skins; ribs stiffen where it matters | containers and shells are walls by construction; tool_hanger is an extruded profile |
| Cut-through patterns instead of plain plates where a wall carries little load | less material and fewer layers of skin; also lighter to ship | `lib/patterns.scad` (`through_cut`, `open_lattice`), tied so they stay stiff; a solid plate behind a pattern is forbidden (user rule) |
| Build solid zones into the wall, not on it | a boss on a wall doubles the thickness locally | mounting zones flush with the inside face, only the socket depth grows outward (`attach_host_t()`) |
| Floor: a grid or holes where nothing must stay inside | a solid floor is all skin | `container_floor()` with holes; keep solid where liquid / small parts must stay |
| Size to the item, with a clearance, not a round number | every extra mm of a box is a full loop of wall per layer | holder presets (`earbuds`, `sunglasses`) + clearance |
| No decoration that adds height to the whole part | Z height = layers = time | reliefs stay shallow (0.4–1.2 mm) |

## Fast and support-free (geometry side)

| Rule | Why | In this repo |
|---|---|---|
| **Flat side down:** every part has one large flat face to print on, chosen when it is designed, not afterwards | adhesion, no brim, no supports, best accuracy in XY | `print=` tag in the parts table (`print=x180`, `x-90`, `auto`) rotates each part to its print pose; a part with no flat face is split |
| **45° rule:** no face leaning more than 45° from vertical without something under it | each layer must rest on at least half of the one below. Good cooling reaches 60°, but design for 45° | ledges, stack foot, label rail stops, `container_ridge()` ends, attach pad skirts are 45°; round-host pads use 75° side skirts |
| **Chamfer, not fillet, on downward edges** (45°) | a fillet starts flat and droops; a 45° chamfer supports itself | CLAUDE.md: chamfer every part that stands out |
| **0.4–0.5 mm chamfer on the bed edge** | hides elephant's foot (first layer squashed wider) and keeps the outline true for fits | add to new parts that must slide or snap into something at their bottom edge |
| **Horizontal holes as teardrops** (45° roof) or with a flat roof of a short bridge | the top of a round horizontal hole is a flat overhang that sags | `teardrop_2d(d, flat)` in `lib/core.scad` (used by tool_hanger) |
| **Bridges short and straight:** under ~10 mm prints clean, up to 20–40 mm works with good cooling; anchor both ends | a bridge is a free strand between two supports | the attach socket ceiling is a bridge as wide as the socket (40–65 mm) when the host prints back-down: keep that direction in mind |
| **Sacrificial layer** for a hole that starts in a ceiling (counterbore from below, nut trap facing down): close it with one 0.2–0.3 mm layer, drill or poke it open after printing | the printer then bridges a flat floor instead of a hole in mid air | `thread_nut_trap()` and countersinks: cut the countersink from the face that prints up when possible |
| **Vertical holes print undersize;** horizontal ones go oval | slicers lay round contours inward | fits from `lib/fits.scad` and the constant clearances (`ATTACH_CLR`…); test coupon in `projects/attachments` |
| **Clearances:** 0.2–0.3 mm per side for sliding parts, +0.3–0.5 mm on a hole diameter for a free shaft, more for long holes | FDM tolerances are ±0.1–0.2 mm | sliders 0.25 mm per side; ISO 286 for press fits |
| **Minimum features:** walls ≥ 0.8 mm (2 lines), pins ≥ 2–3 mm Ø, gaps ≥ 0.4 mm between parts that must not fuse, text ≥ 0.4 mm stroke and ≥ 0.6 mm high | a feature under one line width is skipped by the slicer | `pattern_problem()` (`min_strut`, `min_opening`), `pattern_features()` |
| **Split instead of support:** a part with an overhang it cannot avoid is two parts on two flat faces, joined by pegs, dovetails or snaps | two support-free prints beat one supported print, and each part can lie on its best face | separate printable parts are a house rule; long parts split for a 250 mm bed with dowels |
| **Low Z:** lay long parts flat unless a layer direction must carry the load | XY is fast, every layer costs time and a seam | strength across layers is the weak direction: snap arms and hooks lie with their bending plane in XY |
| **Fewer islands per layer** | each island adds travel, retraction and a seam | tie patterns into one network (they are), avoid forests of thin pins |
| **Vase mode** (spiral, one wall, no top) for shades, sleeves and pot covers | fastest and lightest possible print | a candidate for a pot cover / shade option: one continuous wall, no internal walls, flat bottom |

## Where not to save: strength

Saving stops where a part carries load. FDM parts are strong along their lines and weak across layers: a part
pulled or bent so that layers separate can hold as little as a fifth of what it holds along the layers.

| Rule | Why | In this repo |
|---|---|---|
| **Load along the layers.** Orient (or split) a part so that bending and pulling run in XY; snap arms, hooks, clips and pegs lie flat with their bending plane in the bed plane | layers peel apart under tension across them | tool_hanger prints on its back (`print=x-90`), attachment plates lie flat; a hook printed standing breaks at a layer line |
| **Walls before infill.** Strength per gram comes from perimeters (outside of the section, where bending stress is highest); infill adds little beyond ~25%, walls little beyond ~6 | | recommend 3 walls as a baseline, 4–6 for parts that carry tools or screws, in the README print notes |
| **Design load paths solid by size.** A feature thinner than 2 × walls × line width (≈ 2.7 mm with 3 walls) is all perimeters, whatever infill the user picks: make arms, ribs, lugs and hook necks that thin or a little less, and they are solid without slicer modifiers | the model then decides the strength, not the slicer settings | snap arms, pipe claw, clamp jaw; thicken them by adding ribs, not by one fat block filled with 15% infill |
| **Round or chamfer inside corners at roots** (arm meets body, hook neck, rib foot): r ≥ 1 mm, or a 45° gusset where the corner faces down | a sharp inside corner multiplies stress several times and starts the crack | vertical roots can be round; roots on a downward face get a 45° gusset so they stay support-free |
| **No sudden steps in thickness** under load: taper from thick to thin | the step is a stress raiser | check hook and arm profiles when adding them |
| **Screws:** ≥ 1.6–2 mm solid wall round a screw hole (4–6 perimeters), heat-set insert bosses ≥ 1.5–2 × the insert's knurl diameter; screw axis vertical where possible so the threads are not cut across layers | thin walls round a screw split along a layer | tool_hanger: countersunk screws in ears beside the walls; `lib/thread.scad` threads print with their axis vertical |
| **Spread the load** at mounting points: solid corners, wide ears, washers or plates instead of a single small hole | point loads tear perimeters | attachment plates: solid corners carry the load; mounting zones blend into rim / base bands |
| **Snap fits ≤ 2% strain**, in the bed plane, with a root radius | repeated bending fatigues; across layers it cracks | `projects/led_kit` probe, `pipe` claw ≤ 2% |
| **Material by job:** PLA stiff but creeps under constant load and warms soft (~55 °C); PETG / ASA for loaded, warm or outdoor parts | a hanger in a sunny window or car sags in PLA | parts tables name the material (ashtray: PETG / ASA) |
| **Tell the user what must stay strong.** A part that needs more walls or infill than the defaults says so in the README print notes (walls, infill, material, orientation) | slicer defaults are made for looks | README "Printing" sections |

Where to save freely: decorative walls, covers, lids, trays, diffusers, labels, anything that only holds its own
shape. Where never: hook necks, snap arms, screw ears, pegs and dowels, thread roots, the band that ties a patterned
wall into its rim and base.

## Checks before calling a part printable

1. Its print face: which face lies on the bed (`print=` tag), and is it flat and big enough?
2. Every downward-facing face at 45° or steeper, or a bridge shorter than ~10 mm with both ends anchored.
3. Horizontal holes are teardrops or have a short flat roof.
4. Wall and rib thicknesses are whole numbers of 0.4 mm lines; nothing under 0.8 mm carries load.
5. No solid block where a shell or ribs would do; no solid plate behind a pattern.
6. Loaded features: bending in the bed plane, thin enough to be all perimeters, rounded roots, ≥ 2 mm round screws.
7. Each part is one watertight piece (build.py's tests) and the islands per layer are few.

For a numeric check of overhangs on an exported STL, the `mesh-3dprint` skill can report the faces steeper than
45° and slice previews.

## Sources

- Prusa: [Modeling with 3D printing in mind](https://help.prusa3d.com/en/article/modeling-with-3d-printing-in-mind_164135/)
- Snapmaker: [The 45-degree rule](https://www.snapmaker.com/blog/45-degree-rule-3d-printing/), [Hollow 3D printing](https://www.snapmaker.com/blog/hollow-3d-printing/)
- QIDI: [How do you reduce 3D print material?](https://qidi3d.com/blogs/news/how-do-you-reduce-3d-print-material)
- Ultimaker: [Design for FFF 3D printing](https://ultimaker.com/learn/design-for-fff-3d-printing-maximize-your-success/)
- University of Louisville AMIST: [Design rules for FFF 3D printing cheat sheet](https://louisville.edu/amist/amist-print-farm/design-rules-for-fff-3d-printing-cheat-sheet)
- University of Melbourne: [Modelling for FDM](https://ms-kb.msd.unimelb.edu.au/the-fablab/3d-printing/fdm/modelling-for-fdm), [General slicing settings](https://ms-kb.msd.unimelb.edu.au/the-fablab/3d-printing/fdm/general-slicing-settings)
- Hackaday: [Designing to remove supports](https://hackaday.com/2022/12/05/designing-to-remove-supports), [Sacrificial bridge avoids supports](https://hackaday.com/2017/10/17/sacrificial-bridge-avoids-3d-printed-supports)
- Markforged: [Design for 3D printing: decreasing print time](https://www.markforged.com/blog/design-for-3d-printing-part-3-decreasing-print-time)
- PrintPal: [Wall thickness, tolerances and overhangs](https://printpal.io/docs/3d-printing-design-guide)
- Enraged Rabbit Community: [ERCF v2 design notes](https://github.com/Enraged-Rabbit-Community/ERCF_v2/blob/master/Assets/Dev_Notes.md)
- University of Wisconsin ME Design Lab: [Printing a strong part](https://medesignlab.me.wisc.edu/?p=160), [Heat set inserts](https://medesignlab.me.wisc.edu/?p=162)
- Sovol: [Why do 3D printed parts break](https://www.sovol3d.com/blogs/news/why-do-3d-printed-parts-break-5-design-mistakes-that-affect-strength-and-durability), [Strong screw bosses for heat-set inserts](https://www.sovol3d.com/blogs/news/3d-printing-with-heat-set-inserts-design-strong-screw-bosses-that-last)
- Spirol: [Selecting a threaded insert for 3D printed assemblies](https://www.spirol.com/resources/white-papers/how-to-select-a-threaded-insert-for-your-3d-printed-assembly/)
- DoITPoMS (Cambridge): [Fused deposition modelling](https://www.doitpoms.ac.uk/tlplib/add_manuf/fdm.php)
- Bambu Lab forum: [Fixing sagging in supportless holes](https://forum.bambulab.com/t/3-ways-to-fix-filament-sagging-in-supportless-holes/192129)
