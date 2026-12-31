# Table ashtray on a jar

<table><tr><td align="center"><img src="images/ashtray.png" width="250" alt="default: tray with four rests on the mounting lip, glass jar below the table (back half shown)"><br><sub>default: Mason regular jar under the table</sub></td><td align="center"><img src="images/ashtray_section.png" width="250" alt="cut-away: tray, lip, tube through the table, fixed funnel, threaded connector on the jar"><br><sub>cut-away: fixed funnel, thread on the jar</sub></td><td align="center"><img src="images/ashtray_container.png" width="250" alt="cut-away: printed screw container with a cut can as liner, funnel insert"><br><sub>printed container + cut can, funnel insert</sub></td></tr><tr><td align="center"><img src="images/ashtray_tray.png" width="250" alt="the tray: four U rests, curved bowl, opening"><br><sub>the tray (prints flat, no support)</sub></td><td align="center"><img src="images/ashtray_snuffer.png" width="250" alt="tray with three V rests, straight bowl and snuffer bar"><br><sub>V rests, snuffer bar</sub></td><td align="center"><img src="images/ashtray_lid.png" width="250" alt="with the lid on, Mason wide-mouth jar"><br><sub>lid, wide-mouth jar</sub></td></tr><tr><td align="center"><img src="images/ashtray_pattern.png" width="250" alt="octagonal tray with a honeycomb relief on its side"><br><sub>octagon, honeycomb relief</sub></td><td align="center"><img src="images/ashtray_waves.png" width="250" alt="wavy tray outline with recessed flowing waves"><br><sub>wavy outline, recessed waves</sub></td><td align="center"><img src="images/ashtray_lugs.png" width="250" alt="jar neck with four short interrupted thread pieces"><br><sub>lug / twist-off jar (4 pieces)</sub></td></tr><tr><td align="center"><img src="images/ashtray_onepiece.png" width="250" alt="cut-away: one-piece top with honeycomb over wall, rim and inner wall, funnel insert in the opening"><br><sub>one piece, pattern over the rim, insert</sub></td><td align="center"><img src="images/ashtray_wrap.png" width="250" alt="wavy tray with recessed waves on the outer wall, the rim top and the inner wall"><br><sub>waves over wall, top and inner wall</sub></td><td></td><td align="center"><img src="images/ashtray_mount.png" width="250" alt="tube with a mounting pad and a clamp plate socket, no table"><br><sub>no table hole: clamp plate on the tube</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/ashtray)** · or open `ashtray_configurator.html` from this folder · [one-file model for MakerWorld](ashtray_makerworld.scad) · [model](ashtray.scad) · [print files](ashtray_print) · [design log](ashtray_log.md)

An ashtray for a table with a hole in it (an outdoor table, a bar top, a balcony shelf). The **tray** with the
cigarette rests lies on the **mounting lip**, the lip rests on the table, and a tube through the hole ends in a
**threaded connector** that screws onto a glass jar under the table. A **funnel** guides ash and ends into the jar;
to empty it, unscrew the jar. Instead of a jar, you can print a **screw container** with the matching thread and
put a cut can inside it as a metal liner. Concept: [issue 9](https://github.com/tamaygz/tg_3d_modelling/issues/9).

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Ashtray top | `tray` | PETG / ASA |
| Mounting lip + connector | `mount` | PETG / ASA |
| Funnel insert | `funnel` | PETG / ASA |
| Lid | `lid` | PETG / PLA |
| Screw container | `container` | PETG |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

How they print:

| Part | Print | Notes |
|---|---|---|
| Ashtray top (`tray`) | flat on its underside, no support | bowl, rests, opening; lies on the lip, centred by 3 pins |
| Mounting lip + connector (`mount`) | upside down (lip on the bed), no support | lip, tube through the table, internal thread; the fixed funnel is part of it |
| One-piece top (`tray` with `tray_lip = "one_piece"`) | upside down (rim on the bed); support only under the fixed funnel's upper edge, none with the insert | tray, tube and connector in one part, no lip, no pins; see [One piece](#one-piece) |
| Funnel insert (`funnel`) | upside down, no support | only with `funnel = "insert"`: lifts out for cleaning; its 45 degree flange sits in a countersink at the top of the tube |
| Lid (`lid`) | upside down, no support | optional: disc on the rim with a pull tab at the front |
| Screw container (`container`) | upright, no support | only with `reservoir = "printed"` |
| Centring pins | 3 pieces of filament | cut to the length in the report (5.4 mm by default); `centring = "none"` leaves them out |

The table, the jar and the can are shown as reference (`hw_*`), not printed.

## Settings

| Group | Settings |
|---|---|
| Jar and thread | `reservoir` (jar, printed), `jar_preset` (custom, mason_regular, mason_wide), `jar_d`, `jar_h`, `jar_mouth_d`, `neck_h`, `thread_d`, `thread_pitch`, `thread_profile` (round, iso, trapezoid, buttress), `thread_depth`, `thread_starts`, `thread_dir` (right, left), `thread_clr`, `thread_len` (engagement), `neck_clr`, `jar_drop`, `gasket`, `gasket_w`, `gasket_depth` |
| Table and lip | `tray_lip` (separate, one_piece), `hole_d`, `table_t`, `hole_clr`, `lip_w` (visible rim), `lip_t`, `lip_edge` (flat, chamfer, round), `lip_edge_r`, `centring` (none, pins), `pin_d`, `tube_wall`, `conn_wall` |
| Tray | `tray_d` (0 = automatic), `tray_h`, `tray_depth`, `rim_w`, `rim_slope`, `base_t`, `bowl` (straight, curved, flat), `open_d`, `tray_edge`, `tray_edge_r` |
| Tray style | `tray_shape` (round, polygon, wavy), `tray_sides`, `tray_wave`, `tray_wave_count`, `tray_pattern` (none or any of the 16 library patterns: honeycomb, waves, scales, weaves, Voronoi, Girih, ...), `tray_pattern_area` (wall, wall_top, wall_top_inner: also over the rim's top and down its inner wall), `tray_mode` (raised, recessed), `tray_cell`, `tray_strut`, `tray_angle`, `tray_relief`, `tray_band` (plain band at top and bottom), `tray_seed` |
| Funnel | `funnel` (none, fixed, insert), `funnel_d` (lower opening), `funnel_angle`, `funnel_depth` (0 = from the angle), `funnel_t`, `chute_len` |
| Cigarette rests | `cig` (regular, slim, superslim, cigarillo, cigar, custom) + `cig_d`, `rest_count`, `rest_spacing` (0 = even), `rest_start`, `rest_depth` (0 = automatic), `rest_profile` (U, V, flat), `rest_turn` |
| Screw container | `cont_d`, `cont_h` (0 = automatic), `cont_wall`, `cont_floor`, `cont_clr`, `liner`, `can_d`, `can_h`, `rail_bottom`, `rail_top`, `rail_style` (ring, tabs), `rail_h`, `rail_t`, `rail_clr`, `rail_top_drop` |
| Extras | `lid`, `lid_t`, `snuffer`, `snuff_d`, `snuff_h`, `snuff_dir` |
| Mounting | `attach_type` (none, wall, keyhole, skadis, hook, magnet, flat, slide, clamp, pipe), `attach_size`, `attach_count`, `attach_dir`, `mount_margin`, `attach_joint` (none, ball, angle), `attach_angle`, `attach_angle_axis`, `slide_axis`, per-type options (`screw_d`, `magnet`, `hook_gap`, `track_len`, `ball_d`, `clamp_*`, `pipe_*`) |

## Your jar

Jars differ: **measure yours** with a caliper and use `jar_preset = "custom"`.

| Preset | Thread | Pitch | Notes |
|---|---|---|---|
| `mason_regular` | 70 mm (70-450 finish) | 4.23 mm (6 per inch) | regular-mouth Mason / Ball / Kerr jars; pint size |
| `mason_wide` | 86 mm (86-450 finish) | 4.23 mm | wide-mouth jars; needs a hole of about 100 mm |

- `thread_d` is the diameter across the jar's thread crests, `thread_depth` the height of the thread (about 1.2 to
  1.5 mm on glass), `thread_pitch` the distance between two turns. Count the turns over 25.4 mm to get the threads per inch.
- Twist-off jam jars with lugs (3 to 6 short ramps instead of a thread) are close to a thread with as many
  `thread_starts` and a large pitch; try it with a test print of the connector first (`part = "mount"`, low `table_t`).
- **Lug / twist-off jars** (short slanted thread pieces round the neck, not one continuous line): `jar_preset = "custom"`,
  `thread_profile = "round"`, `thread_dir = "right"`, `thread_starts` = the number of pieces you count round the neck
  (usually 4, 6 on large jars), `thread_segment` = the share of a full turn one piece covers (about 0.25 to 0.35).
  `thread_pitch` is the height between two neighbouring pieces at one spot (not the rise of one piece over a turn).
  The connector cuts continuous grooves that take the pieces; `thread_segment` only changes the reference jar.
- `thread_clr` (0.4 mm per side) is the play to the glass; glass jars vary, so print one connector before the rest.
  The printed container gets `cont_clr` (0.2 mm) more, because printed threads on printed threads need it.
- `gasket` adds a groove in the face the jar's rim presses on, for a ring cut from a rubber sheet or printed in TPU.
- The jar's rim sits `jar_drop` mm below the table. The connector is `thread_len` long (10 mm) and stops
  `neck_clr` above the jar's shoulder; a shorter neck reduces the engagement (report + WARNING).

## One piece

`tray_lip = "one_piece"` makes the tray, the tube and the connector one part: no lip, no centring pins, nothing to
line up. The tray then lies on the table itself, so its outline, edges and pattern are the whole visible top
(`lip_w` sets how far an automatic tray reaches past the hole). It prints upside down with the rim on the bed,
which keeps it nearly free of support (only the fixed funnel's upper edge needs some); for that:

- the bowl never lies flatter than a 45 degree cone from the opening's edge, and the automatic opening is as wide as
  the tube (the report says how deep the bowl became), and the rim's inner wall leans at most 40 degrees;
- `funnel = "fixed"` stays part of it; `funnel = "insert"` drops into the tray's opening and hangs on that cone;
- the snuffer is left out (its bar would bridge the opening in print), and a raised pattern on the rim's top makes
  the part stand on its ribs: recessed prints cleaner there. A chamfered top edge prints better on the bed than a round one.

The tray can no longer be lifted off to clean it: unscrew the jar and rinse the whole part.

## The table

`hole_d` is the hole you have (or will drill: a 90 mm hole saw for the regular jar, about 105 mm for the wide one);
the tube is `hole_clr` smaller all round. The connector must pass through the hole: if it does not, the model
says which hole it needs. The lip reaches `lip_w` past the hole onto the table and is the visible rim round the tray.

No table with a hole? Set `attach_type`: the tube below the lip gets a pad with the repo's standard plate socket,
so the ashtray hangs on a wall, a railing (`pipe`), a desk or balcony edge (`clamp`) or a pegboard. The tube grows
as long as the pad needs (the report shows its length), and the jar or container still screws on below it.

## Screw container and can liner

`reservoir = "printed"` prints a container with the matching thread instead of a jar. Its size follows the can liner
unless you set `cont_d` / `cont_h`. A **cut can** inside it keeps the hot ash off the plastic and is easy to empty:

- Two minimal rails hold the can: one round its foot on the floor (`rail_bottom`) and one round its top edge
  (`rail_top`, `rail_top_drop` below it). Both have `rail_clr` play and 45 degree lead-ins, so the can slides in and
  out without forcing; `rail_style = "tabs"` makes them four short tabs instead of rings.
- The can goes in through the container's neck, so it must be narrower than the neck's opening. A slim 250 ml can
  (53 mm) fits the regular 70 mm thread; a standard 330 ml can (66 mm) needs the wide 86 mm thread. If it does not
  fit, the can is left out with a WARNING. The report gives the tallest can that fits: cut it to that height and
  file the cut edge, or fold it over.
- The funnel ends at least 15 mm above the floor; an automatic container grows to keep that room.

## Fit, do not fail

Settings that do not fit are reduced and reported (WARNING in the log, `settings used as asked` = 0 in the report):
a short neck reduces the thread, a tight hole thins the connector wall, a tray too large for the lip is made
smaller, a funnel that would hit the jar's mouth, the floor or (insert) the stop ring is shortened, rests deeper
than the bowl are made shallower. Only a connector that cannot pass through the hole, a neck without room for a
thread or a container too short for its neck stop with a message.

## Printing and safety

Starting values (calculated, nothing printed yet). **Export .3MF** sets them for a Bambu Lab P1S, 0.4 mm nozzle:

- **Material:** PETG for every part, all in one colour, so there are no filament changes. ASA for a tray in full sun (pick the
  filament in Bambu Studio). No PLA.
- **Walls:** 4 on every part, which fills the 2 to 3 mm walls of tube, funnel and container and backs the threads; 15% infill
  and 6 top layers in the tray; 6 bottom layers in the container; solid infill in the pad of the mounting plates.
- **Supports:** none in the usual versions, and never in the thread. The export adds them in three places only: at the lower end
  of the plate sockets (with `attach_type`), under the upper edge of the fixed funnel (with `tray_lip = "one_piece"`) and inside
  a funnel flatter than 45 degrees. Some attachment plates bring their own.
- **Plates (default):** 1 = mount (2.4 h, 83 g), 2 = tray (1.4 h, 46 g), as sliced. Print the mount first and screw it onto your
  jar; internal threads print best with the axis vertical, as here. Do not scale parts to correct a thread, change `thread_clr`.
- **Water:** the container's floor and walls are solid in the slicer, but a printed wall can still weep. Fill it with water
  and leave it on paper overnight before you trust it. The screw joint is not a seal without a `gasket`.

**Heat: no filament here withstands a burning cigarette.**

| | Temperature |
|---|---|
| PETG goes soft | about 70 to 80 °C |
| ASA goes soft | about 95 to 105 °C |
| Glowing tip of a cigarette | several hundred °C, about 900 °C while drawing |

(Typical values for the materials, not measured on these parts.)

- **A glowing end that touches the tray, a rest, the funnel or the snuffer melts it, and the plastic can catch fire.** More walls or
  ASA do not change that. The rests are for a cigarette whose tip stays over the bowl:
  take it away before it burns down to the rest, and never leave one burning alone.
- Stub cigarettes out on metal, glass or stone, not on the tray. The snuffer is plastic too: use it only with a metal cap over
  the cone, or for ends that are already out.
- Use the glass jar with 1 to 2 cm of water or sand in it. Use the printed container only with the metal can inside:
  without it (`liner = false`, or a can that does not fit) it is for cold ends only.
- Dark plastic in full sun on a hot day can come close to PETG's limit; the lip and thread then creep under the weight of the jar.
- The model makes no claim that it extinguishes anything.
- Keep the jar or the metal can separate from the printed parts where ash collects: the funnel reaches into the jar
  so hot ends fall past the printed connector.

Files: `ashtray.scad` (model), `ashtray_print/` (print files), `ashtray_configurator.html`, `tests.txt` (checked
variants), `shots.txt` + `images/` (pictures: `python3 tools/make_screenshots.py ashtray`), `ashtray_log.md`.
