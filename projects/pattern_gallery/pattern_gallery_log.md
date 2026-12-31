# Pattern gallery – design log

## v1 (2026-11-15)
- New library `lib/patterns.scad` + `lib/patterns/` with 12 patterns in three layers: pattern engine
  (`pattern_2d`, `pattern_3d`), surface application (`pattern_cutout_2d`, `pattern_panel_2d`, `pattern_relief`,
  `pattern_cutter`, `pattern_lining`, `pattern_panel`), project geometry (this gallery).
- Decisions:
  - Lattices are a plate with the cells cut out, never separate outlines: one connected network, equal rib width.
  - Voronoi: one site per grid square, cell = intersection of the bisector half-planes of the 24 sites around
    it, each moved in by strut/2. Exact for this site set, deterministic, no dependence on the panel size.
  - Random numbers come from a small integer generator, not `rands()`, so desktop and browser builds agree.
  - Weaves: every strand is one swept solid; the height wave has its period along the strand. Tri-weave is the
    kagome weave (third family shifted half a cell; 0° over 60° over 120° over 0°). Checked: on every strand the
    over and under crossings are exactly half a period apart.
  - Clipping, thick-to-thin steps and through-cuts are done in 2D and then extruded; only the weaves need a 3D
    intersection. This keeps desktop OpenSCAD 2021 (CGAL) fast enough.
  - Fish-scale shingles and ripple falloff are stacked 2D levels (steps), which is also how they print.
- Checks: every part of every variant in tests.txt is one watertight piece (lattices connected to their frame,
  reliefs fused to their panel), across all 12 patterns, all modes, rotations, odd sizes and outline shapes.

## v1.1 (2026-11-16) – windows, ties
- Library: `$pat_window` (build a panel piece by piece), generator `center`, frame widths per edge, `pattern_shift()`.
- User feedback: line patterns cut through had no cross connections (unprintable, not rigid). `pattern_tied()` adds
  bars between wave ribs at their closest points (brick-bond style for parallel ribs) and spokes to ripples,
  automatically wherever cells are cut out. Two test variants added.

## v1.2 (2026-11-16) – patterns that close round a loop
- `pattern_period()`, `pattern_wrapped(p, L)`; voronoi and truchet take `wrap` (random numbers from column i mod n).
  Check used: the pattern in a window at -L/2 minus the same pattern moved by L must be empty (it is, for all 11
  repeatable patterns; unfitted it differs by 140-340 mm2).

## v1.3 (2026-11-21) – cube rosette, asanoha, fluted
- From the user's reference pictures. Cube rosette: the repeat was measured from the picture (autocorrelation: one
  triangular grid, side = repeat/3, 18 triangles per repeat of which 6 are merged into one cube's three rhombi, 12
  stay open as two rosettes); `cubes` also gives the dense variant and tumbling blocks. Asanoha: triangle grid with
  centre-to-corner lines (the standard construction). Fluted: straight ribs with a true round profile (reeded =
  convex, fluted = concave with a floor, ribbed = flat); tied like waves when cut through; touching ribs stay
  touching when fitted round a wall.

## 2026-12-31 – print settings
- `print_settings` table for the 3MF export: PETG instead of PLA, one colour, 15% infill, 0.12 mm layers for weaves and fine relief steps, supports only under raised box walls deeper than 1 mm (calculated, not printed).

## 2026-12-31 – openings stay inside their cells
- `_pat_open` (drops openings narrower than `min_opening`) grew the rest back with sharp corners, which overshoots at
  acute ones: it ate the ribs between two openings where the edge of a panel cuts the cells. The result is now cut
  back to the drawn cells. Thinnest ribs before -> after: ripples 0.93 -> 1.99, voronoi 0.83 -> 1.50, fish scales
  0.43 -> 0.78 mm. Checked on 16 patterns at 10 heights: no opening is larger than before.
- Check parts `hw_ribs` / `hw_openings` (sample view, cut through) and 4 test variants; they fail with the old library.

## Prints and feedback
- (none yet)

## Open questions
- Default minimum rib (0.8 mm) and opening (1 mm) are for a 0.4 mm nozzle: confirm on a test print.
- Weave lift default (0.6 × strand thickness): check that crossings print cleanly without stringing.
