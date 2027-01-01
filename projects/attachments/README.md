# Attachment plates

<table>
<tr><td align="center"><img src="images/attachments.png" width="200" alt="wall plate and test coupon"><br><sub>wall plate under the test coupon</sub></td><td align="center"><img src="images/attachments_coupon.png" width="200" alt="test coupon"><br><sub>test coupon: the socket</sub></td><td align="center"><img src="images/attachments_wall.png" width="200" alt="wall plate"><br><sub>wall: 2 countersunk screws</sub></td><td align="center"><img src="images/attachments_keyhole.png" width="200" alt="keyhole plate"><br><sub>keyhole: hangs on one screw</sub></td></tr>
<tr><td align="center"><img src="images/attachments_skadis.png" width="200" alt="Skådis plate"><br><sub>Skådis: IKEA pegboard</sub></td><td align="center"><img src="images/attachments_hook.png" width="200" alt="hook plate"><br><sub>hook: over a rail or door</sub></td><td align="center"><img src="images/attachments_magnet.png" width="200" alt="magnet plate"><br><sub>magnet: 8 × 2 mm magnets</sub></td><td align="center"><img src="images/attachments_stand.png" width="200" alt="stand plate"><br><sub>stand: leans on a desk</sub></td></tr>
<tr><td align="center"><img src="images/attachments_flat.png" width="200" alt="flat plate"><br><sub>flat: glue or tape</sub></td><td align="center"><img src="images/attachments_roof.png" width="200" alt="ceiling plate"><br><sub>roof: hangs from the ceiling</sub></td><td align="center"><img src="images/attachments_slide.png" width="200" alt="slide plate on its track"><br><sub>slide: plate on its track</sub></td><td align="center"><img src="images/attachments_fin.png" width="200" alt="fin"><br><sub>fin: blade between cushions</sub></td></tr>
<tr><td align="center"><img src="images/attachments_clamp.png" width="200" alt="clamp"><br><sub>clamp with its printed screw</sub></td><td align="center"><img src="images/attachments_pipe.png" width="200" alt="pipe claw"><br><sub>pipe claw (Ø25)</sub></td><td align="center"><img src="images/attachments_ball.png" width="200" alt="ball joint"><br><sub>ball joint with a Skådis plate</sub></td><td align="center"><img src="images/attachments_angle.png" width="200" alt="angle joint"><br><sub>wall plate on a 30° angle joint</sub></td></tr>
<tr><td align="center"><img src="images/attachments_curved.png" width="200" alt="curved coupon"><br><sub>curved wall: pad on a Ø200 tube</sub></td><td align="center"><img src="images/attachments_sphere.png" width="200" alt="coupon on a sphere"><br><sub>curved wall: pad on a Ø220 ball</sub></td></tr>
</table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/attachments)** · or open `attachments_configurator.html` from this folder · [model](attachments.scad) · [print files](attachments_print) · [design log](attachments_log.md)

Interchangeable mounting plates for every project in this repo, from [`lib/attach.scad`](../../lib/README.md#attachment-plates).
Every host (box, holders, scoreboard, logo plaque …) has the same snap-in socket in its back or under its floor,
so any plate fits any host and you can swap plates at any time. This project prints the test coupon and one plate
of each kind, plus the extra parts some types and joints need: **12 plate types** and **2 joints**.

## Print this first

The **test coupon** is a small rounded block with one socket, exactly as thin as a host may be (5.2 mm: 4.0 mm
socket + 1.2 mm closed back, `coupon_margin` = 4 mm of solid rim, like the mounting zones in the hosts). Print it and
a plate to check the snap fit on your printer before printing a whole project. In the configurator pick a type and a
size, then download the STLs.

**How it fits:** push the plate straight into the socket until it clicks. Two flexible arms at each end of the plate
(1.2 mm thick) carry bumps that snap into grooves in the socket; the plate's solid corners carry the load, so hanging
or standing cannot unsnap it. To remove it, put a flat screwdriver in the notch below the plate and lever it out.
If it is too stiff or too loose on your printer, change `SNAP_B` (bump height, default 0.8 mm) or `ATTACH_CLR`
(clearance per face, default 0.2 mm) at the top of `lib/attach.scad`.

## Curved walls

A socket needs a flat face, so a host with a curved wall (a round or oval box, a pot, a dome) gets a **pad**: the
same flat face as on a flat wall, placed just far enough behind the wall's highest point for the socket and its
1.2 mm closed back, with a skirt that runs down to the curve at 45° on every side. The skirt meets the wall further out
where the wall falls away more, so the pad's footprint follows the curve; the wall under it stays solid. Every face
is at 45° or steeper, so the pad prints without support, and the socket is the usual one, so every plate fits.

Try it with the coupon: `coupon_wall` = `cylinder_vertical` (the axis runs up and down, like a round pot on a wall),
`cylinder_horizontal` or `sphere`, `coupon_radius` = the wall's outer radius, `coupon_wall_t` its thickness. The
curved coupon is a patch of that wall cut along the pad's footprint; print it face down. A wall that falls away faster
than 45° under the pad cannot hold it, so each plate size needs a minimum radius (with a 2 mm wall):

| Plate | vertical cylinder | horizontal cylinder | sphere |
|---|---|---|---|
| S | 55 mm | 60 mm | 80 mm |
| M | 75 mm | 70 mm | 100 mm |
| L | 90 mm | 85 mm | 120 mm |

A smaller radius uses the smallest that works and says so in the log. The report shows the radius used and how deep
the pad reaches at its edge. In the hosts, [`custombox`](../custombox/README.md) puts the pad on an oval, squircle or
round-cornered back on its own (see `lib/container.scad`); concave walls (the inside of a ring) are not supported.

## Plate types

| `attach_type` | Mounts to | Settings |
|---|---|---|
| `wall` | a wall, with 2 countersunk wood screws | `screw_d` (4.5), `head_d` (8.5) |
| `keyhole` | one screw or nail head in the wall | head up to Ø9 × 2 mm |
| `skadis` | IKEA Skådis pegboard | M and L plates have two hooks 40 mm apart |
| `hook` | a rod, rail, wire shelf or door | `hook_gap` = its thickness (6) |
| `magnet` | steel surfaces | `magnet` = [diameter, height] of the round magnets (8 × 2), glued in from the wall side |
| `stand` | a table: two fins make a kickstand | `stand_reach` (40), `stand_angle` (15°), `stand_depth` (40) |
| `flat` | glue or double-sided tape | grooved back for a better bond |
| `roof` | a ceiling: a stem up behind the host to a flange with 4 screws | `roof_reach` (60), `roof_angle` (45–135°, 90 = hangs straight down), `roof_depth` (40) |
| `slide` | a dovetail track screwed to the wall (extra part `attach_track`) | `slide_axis`: horizontal = slide the host along one long track, vertical = drop it onto a short one; `track_len` (0 = automatic). The host stands 5 mm off the wall. |
| `fin` | a blade under the host that anchors it, e.g. between two sofa cushions (extra part `attach_track`: track + blade) | `fin_len` (120), `fin_w` (80), `fin_t` (4). For hosts with the socket under the floor (containers such as `custombox`). |
| `clamp` | a desk top, shelf or flat bar, gripped by a C-clamp (extra part `attach_screw`) | `clamp_gap` = opening between the jaws (40), `clamp_reach` = from the clamp's back to the edge of the screw hole (25), `clamp_screw` M10 / M12 / M16 / M20 |
| `pipe` | a pipe, tube, round rail or conduit, snapped on | `pipe_d` = outer diameter (6–60 mm, 20), `pipe_axis` horizontal / vertical |

`attach_size` sets the plate: **S** 30 × 30, **M** 45 × 40, **L** 60 × 50 mm. The socket is the plate length + 3 mm
(43 mm for M), for the pry notch.

**Clamp:** print the screw (`attach_screw`, with its wavy grip knob and pad) standing, knob down, in PETG. Add a
felt or rubber pad on the upper jaw and on the screw pad to protect furniture.

**Pipe claw:** its opening (72–88% of the diameter) is chosen so the claw bends about 1.5% when pushed on
(1.1% at Ø20, limit 2%); the report shows the value for your pipe.

## Joints

`attach_joint` puts a joint between the host and the plate. It works with every plate type.

- **`ball`**: turn and tilt the host freely, then lock it. Parts: `attach_ball` (plate with a ball, goes into the
  host), `attach_joint` (adapter: slotted cup + a standard socket for the plate) and `attach_ring` (lock ring).
  `ball_d` 12–24 mm (16). For M with the 16 mm ball: cup strain 1.4% (limit 2%), 37° tilt each way, 29 mm stand-off.
  Print a ball plate, an adapter and a ring first to check how firmly the ring clamps.
- **`angle`**: a fixed wedge (part `attach_angle`) that snaps into the host's socket and carries a standard socket
  tilted by `attach_angle` degrees (−75 to 75). `attach_angle_axis = "tilt"`: + = the host leans back and faces up
  (a bin you look into from above), − = it faces down; `"turn"`: + = it faces left, − = right. Any plate snaps into
  it. The wedge is 5.7 mm at its thin end and 31.2 mm at its thick end for M at 30°.

## Parameters

| Parameter | Default | Meaning |
|---|---|---|
| `part` | all | part to export: `coupon`, `plate`, `attach_track`, `attach_screw`, `attach_ball`, `attach_joint`, `attach_ring`, `attach_angle`, or `all` (assembly) |
| `attach_type` | wall | plate type (table above) |
| `attach_size` | M | S, M, L |
| `attach_joint` | none | none, ball, angle |
| `attach_angle`, `attach_angle_axis` | 30, tilt | angle joint only |
| `ball_d` | 16 | ball joint only |
| `coupon_margin` | 4 | solid rim around the coupon's socket (1–30 mm); the corners are rounded by the same |
| `coupon_wall` | flat | flat, cylinder_vertical, cylinder_horizontal, sphere: the wall the coupon is cut from |
| `coupon_radius`, `coupon_wall_t` | 50, 2 | curved coupon: outer radius and thickness of that wall |
| per type | | `screw_d`, `head_d`, `magnet`, `hook_gap`, `stand_*`, `roof_*`, `slide_axis`, `track_len`, `fin_*`, `clamp_*`, `pipe_*` (table above) |

Hosts expose the same settings (as `attach_type`, `attach_size`, `attach_count`, `attach_joint`, `slide_axis` and the
per-type options), so what you test here carries over unchanged.

## Parts and report

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Test coupon | `coupon` | PETG |
| Attachment plate | `plate` | PETG |
| Slide track / fin | `attach_track` | PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

When they appear and how they print:

| Part | When | Print |
|---|---|---|
| Test coupon (`coupon`) | always | upside down, socket up; curved: face down, support in the socket |
| Attachment plate (`plate`) | always | wall side up, so the snap arms lie flat; clamp, pipe claw and roof bracket on their side (claw for a vertical pipe: standing), so the load stays in the layers |
| Track (`attach_track`) | slide, fin | track flat; fin on its side edge |
| Clamp screw (`attach_screw`) | clamp | standing, knob down |
| Ball plate, ball joint adapter, lock ring | ball joint | ball up; cup up, support in the socket below; flat |
| Angle adapter (`attach_angle`) | angle joint | snap core down, tilted socket up |

**Print notes** (calculated starting values, not printed yet; the 3MF export sets all of this): PETG, 5 walls and 40%
infill (coupon 4 walls and 20%, clamp screw 6 walls, ball plate solid). Supports (normal, 0.2 mm gap) only for: Skådis,
hook, clamp, roof, pipe, stand fins that lean far out, ball joint adapter, angle adapter and the curved coupon. Plates
printed on their side or standing have support beside the snap arms: free the arms with a thin blade before the first use. The angle
adapter's arms have 0.6 mm of air above them in the print and its supports keep out of their slots. Track and
fin get a 5 mm brim. Plate 1 is the coupon (fit test), plate 2 everything else in one colour.

The render log reports the plate size, the socket length, the ball joint's cup strain, tilt and stand-off, the slide's
stand-off, the pipe claw's strain and opening, the angle joint's angle and wedge ends, and the curved coupon's radius and pad depth. The checks confirm that
the plate is clear of the coupon and every extra part is clear of the parts it meets.

## Files

- `attachments.scad`: the model (needs `../../lib`); `attachments_makerworld.scad`: the same as one file for MakerWorld
- `attachments_print/`: print-ready STLs (coupon upside down, plate) of the default build
- `attachments_configurator.html`: change the settings in your browser and download STLs (internet needed for the OpenSCAD engine)
- `attachments.html`: interactive 3D viewer of the default build; `attachments_bom.csv`: parts list
- `attachments_log.md`: design log (v5.5)

Rebuild and check with `python3 tools/build.py attachments --test` (42 variants in `tests.txt`: every type in S and L,
slide, fin, clamp, pipe, both joints, coupon margins, curved coupons). Re-render the pictures with
`python3 tools/make_screenshots.py attachments`.

Skådis sizes (5 × 15 mm slots, 40 mm pitch, 5 mm board) are community measurements, not published by IKEA.
Check them against your board.
