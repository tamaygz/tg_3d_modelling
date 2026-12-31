# Self-watering planter – design log

## v1 (2026-11-28)
- New project from the user's brief: a self-watering pot with the reservoir below (stacked pots), on the side, or
  below with a side intake; a water level float with cute toppers; water-tight walls and floor; a configurable
  cone (foot and rim radius, height); a styled upper band (pattern + line style), "see custombox".
- Research (Printables / MakerWorld / Instructables planters, Lechuza instructions, self-watering patents, Prusa
  water-tight printing tests) gave the extra features: wick basket filled with soil (or rope wicks), air gap
  between water and soil, overflow hole at the highest water level, fill shaft that doubles as the float guide,
  min / max float indicator, drain holes from the soil into the reservoir, saucer, lugs for hanging cords, a holder
  for a capacitive soil moisture sensor with a cable notch, a drip irrigation line clip, and a sealed side tank
  (bird-bath principle) for much more water.
- Library:
  - `lib/shell.scad`: tapered walls. The outline scaled about the z axis is a pyramid frustum; every facet is a
    flat trapezoid and the wall unrolls exactly into a fan (`shell_taper_frame`, `shell_taper_at`,
    `shell_taper_strip_pts`, `shell_wrap_taper`), so patterns keep their true size. Polar rims and line shapes
    (`shell_rim_round`, `shell_wave`: wave, zigzag, scallop, petal), `shell_inset_pts`, `shell_ngon_pts`,
    `shell_area`, `shell_pt_at`, `shell_dist_at_dir`, `shell_joints`.
  - `lib/patterns.scad`: `$pat_window` may be turned (third element) and clipped to a polygon (`$pat_clip`).
  - `lib/container.scad`: `container_wall_taper()`: solid tapered wall, patterned band above a line function,
    plain zones, openings with collars, bead / groove along the line, rolled lip.
  - `lib/core.scad`: COL_TERRACOTTA, COL_SAGE, COL_WATER, COL_PETAL.
- Decisions:
  - Two parts for soil and water (insert on a stepped ledge) instead of a separator plate: the insert prints
    upright without supports, the wick basket is its own part (bottom on the bed, 45 degree collar that seats in
    the insert's floor) and stands on the pot floor, carrying the middle of the insert.
  - The float guide is a tube rising from the pot floor into the insert's fill shaft (telescoping, it also lines
    up the insert); the float is an open-bottom bell printed with 0 % infill, the rod comes out through a ring of
    spokes at the top of the shaft. The report gives the float's spare lift; under 2 g it warns.
  - Tower and tank lean with the pot wall (a sheared cylinder: horizontal sections stay round, overhang = the
    wall's lean); the float, rod and topper lean with them. A web fills the narrow crotch between tank and wall.
  - Through-cut bands only above the insert's floor (the insert holds the soil); lower, the band is raised.
  - Tapered walls are built as one solid wall with the pattern's openings cut out of it afterwards. Two facets
    that each carry their own copy of a hole crossing their joint leave slivers. Near each joint every other
    facet's cut is grown (up to 0.25 mm) so it contains its neighbour's; very sharp joints get a plain post.
    Reliefs: a relief layer minus the spaces between the ribs, level by level (fluted, fish scales keep their
    profile); the first cut starts 0.2 mm inside the wall.
- Fixes found by the checks: wall foot exactly on z = 0 touched the tank's bottom face (foot now 0.02 mm up); the
  end of the unrolled loop wrapped to its start (zone missing on one side of the tower); cap thread out of phase
  with the neck; holder tabs poked through rounded corners; the wick basket hit the float guide in small pots
  (it moves away from the guide, shrinks, or is left out for rope wicks); urns: the upright fill shaft must fit
  at the insert's top too; one scale for the insert must be the tightest, not the average.
- Later fixes: the pattern area is built from height functions (rim minus the rim band, line plus the gap), so
  its corners lie on the facet joints; shifting the outline down in the unrolled fan moved them off the joints and
  left specks along the band's top edge. A rolled lip pushes the pattern's top border down (it was cut into pieces).
  Tapered walls are wrapped in render(): OpenSCAD's preview cannot show that many cuts (empty pictures).
- Final CGAL run (build.py, native OpenSCAD 2021): the sealed tank's roof started 0.01 mm inside the body with the
  same radius (near-coincident faces): it now shares the body's top face exactly. Inward joints (the blossom
  preset's wave troughs) fail with partial containment: they get plain posts when they would need more than 0.25 mm
  of growth, and wavy outlines get twice the points. All 20 variants in tests.txt pass; custombox's box is
  unchanged by the library work (same triangles and volume as its committed print file).
- Tried and rejected (tapered walls):
  - one panel per facet, each with its own holes (as shell_wrap does for upright walls): slivers where a hole
    crosses a joint, on both engines; the 0.04 mm shrink trick does not help on a leaning wall;
  - growing cuts by the full t*tan(turn) at joints: eats thin ribs at sharp joints (walls fell apart); capped at 0.25;
  - reliefs as a union of ribs (thinned near joints): copies from neighbouring facets floated free;
  - a raised frame round the relief, a 0.6 mm inset of cuts from the area's edge, an unshifted wrap for the relief
    layer: each fixed one case and broke others (the inset cut a slot under the rim band along a whole side).
- Open:
  - Some combinations still leave one speck under 0.1 mm (0.00 mm3) on a joint just below the band's top edge, e.g.
    squircle `aspect = 0.7` with the default raised honeycomb, `band_line = "zigzag"` + groove + wavy rim, a lip with
    a recessed Voronoi band, `pot_height = 70` with a 60 mm rim dip. Slicers drop it; the one-piece check flags
    it. Not in tests.txt. Tried: building the pattern area from height functions (corners on the joints): fixed
    two of these, but broke the side-tower modes, so it was reverted.
  - A Voronoi band cut through and pushed down to just above the reservoir (`band_from = 20; band_mode =
    "through_cut"; band_pattern = "voronoi"`) leaves thin strips loose near the band line at the front. The
    blossom preset (Voronoi cut through in the normal place) is fine. Not in tests.txt.
  - Attachment plates: the tapered round wall has no flat zone for the socket; a flat back for wall planters
    would need a D-shaped outline.

## v1.1 (2026-11-28)
- User report (screenshot, configurator): with a side tower the wall did not reach the floor over a third of the
  pot. Cause: the tower sat on the unrolled wall's seam and its feed window straddled it; `shell_taper_at()` wrapped
  positions past either end round to the other end of the fan, so the window became a polygon across the whole
  unrolled wall and cut a long strip out of it. The wall stayed one piece, so no check noticed it.
  Fix (library): positions are clamped to the wall, never wrapped; plain zones that cross the seam are split there
  (`container_taper_zones()`). Fix (planter): the seam sits inside the tower's plain zone but beside the feed
  window; the overflow hole keeps 8 mm off the seam; an assert stops the model if the window would cross it.
  Regression variants in tests.txt (tower at the seam with a small tank, tank and overflow in the same direction).
- Leaf topper: built from `leaf_2d()` of `lib/emblem.scad` (the laurel leaf measured for the Bola Vuit logo)
  instead of two circle-lens leaves. Options: `leaf_form` (single, sprout with a bud, trio, laurel sprig),
  `leaf_style`, `leaf_width`, `leaf_bend`, `leaf_vein` (engraved; on the back when the face is on).

## v1.2 (2026-11-28)
- `shell_dist_at_dir()` had the wrong sign for the edge parameter: positions by direction (tank, zones, overflow)
  were off by up to one facet, and next to the seam out of order, which folded the tank's web polygon over itself
  (CGAL: "mesh is not closed" for `tank_d = 32`). Fixed; direction -> point -> direction now round-trips exactly.
- Feed window between tank and reservoir: ONE 3D cut through wall, web and tank (a 2D opening in the unrolled
  wall plus a separate cut in the tank left near-coincident faces in the web). Seam picked by distance along the
  wall, always with a plain stripe. Overflow moves opposite a tank it would open into (it would also break a
  sealed tank's seal). The filler neck size fits the tank (M30 / M24 / M20 / M16).
- Tried and rejected: a raised frame round raised patterns (clean on the fast engine, but 11 variants failed on
  CGAL); a relief layer reaching past the pattern area (worse on CGAL).
- Open: sub-0.1 mm relief fragments at a joint on the band's edge still appear in some configurations (now in
  the side-tower default, after the direction fix moved the pattern's alignment); harmless for printing.

## v1.3 (2026-11-29)
- User request: the tank and the inner pot for an outer planter they already have (a metal cylinder that rusts when
  it gets wet), without the decorated outer pot. Sketched first (cross-sections of every part), then decided with
  the user: a plain liner, no patterns or rim styles (the decorated pot is for that); no overflow (indoor; the float
  and a max mark on the rod show the limit); rim collar; feet; side tank inside the container.
- The user's idea: stack the soil insert on a short water tub instead of a liner round the whole insert. One wall
  round the soil, about 140 g less PETG for a 150 mm cylinder. Default `liner_layout = "stacked"`; `full` stays
  for containers that must stay dry even when water is spilled. The insert's spigot steps INTO the tub (roof-tile
  order) and rests on a 1 mm land with a 45 degree chamfer, so nothing prints flat over air.
- Floor ribs instead of pads: pads under a floor leave it bridging; ribs with 45 degree channels print clean.
  With a tank, the liner shrinks and moves away from it by half the tank's width, so liner and tank are both
  inside the container; stacked, the tank stands 0.6 mm clear of the insert and is joined to the tub only.
  The tank's neck gets longer by whole thread pitches so the cap stays in phase and screws on above the collar.
- Library: `shell_loft()` in `lib/shell.scad`. The plain walls were first built as `hull()` of thin slices: CGAL's
  hull failed ("assertion violation in applyHull"). A polyhedron loft through outlines with one point count is
  exact and fast; extra levels give chamfers, lands and steps.

## Prints and feedback
- (none yet)

## How the user works
- Wants generalised, configurable solutions; library first; commit and push between steps.

## v1.4 (2026-11-30)
- Attachment plates (user request): `/* [Mounting] */` with the full per-type option set. The pot's back gets a pad
  between the water line and the rim (`container_round_mount()` in `lib/container.scad`, new for upright round
  hosts); a side tank or fill tower in the plate direction turns it round. Side skirts at 75 degrees (`attach_pad(side=)`)
  so an S plate fits a 90 mm pot; the pad is subtracted from the inside so the soil space is unchanged. Not in liner mode.
- Checked: 9 new test variants (every type family, joints, polygon, small pot, liner = no plates).

## v1.4.1 (2026-11-30)
- Fill shaft on narrow pots (issue 10): `fill_d` is reduced to the widest guide whose shaft fits at the pot floor
  and at the insert's floor and top (`shaft_fits()`), with a WARNING and the report lines "fill shaft diameter" /
  "fill shaft as asked". Example: square pot, `aspect = 0.6`, `fill_dir = 45`: 30 → 24 mm. Test variant added.

## Print settings (2026-12-31)
- `print_settings` table for the 3MF export: water-tight parts solid with 5 walls and a random seam (in the sliced G-code
  the ends of all 6 loops lay within 2.5 mm of each other with "aligned" and "back"), supports only under the guide ring, the
  stacked insert's step and the sockets (`container_round_print()`, new in `lib/container.scad`). All parts PETG; rod and topper
  are turned back flat when a tower at the front or back leans them. Calculated and sliced, not printed. Found: the rod's
  socket breaks through into the float's bell (glue the rod), and a float cannot get into a finished fill tower.

## v1.5 (2026-12-31) – float air-tight, float goes into the fill tower
- The bell's 45 degree tip reached 1.4 mm into the rod's socket (a 2.8 mm hole with a 4 mm rod, for every reservoir type): the socket is
  longer (`fl_boss` = `rod_in` + rod radius + 1.6) and its floor lies 1.2 mm over the tip. The rod gets shorter by the same length.
  Default: 14.5 ml of air, float + rod + topper 7.7 g, 6.8 g spare (unchanged); `below_side`: 37.7 ml, 10.9 g, 26.7 g.
- `below_side`: the guide ring closed the tower above the float (42 mm float, the ring's gaps are far smaller). It is a loose part now
  (`tower_ring`), in a 0.8 mm 45 degree seat in the tower's top.
- A rim bead on the pot reached 0.7 mm into the tower's bore (terracotta preset, tower at 135 degrees): cut back there.
- Check parts: `hw_bell` (the air, at least 1 mm from the rod), `hw_float_way` (the float's path down the tower, at least 0.5 mm clear).
