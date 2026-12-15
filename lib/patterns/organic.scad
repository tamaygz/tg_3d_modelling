// Organic patterns: Voronoi cell network, sandy (porous stone with pits and grain).
// Use:  use <../../lib/patterns.scad> and pattern_2d("voronoi", ...), or use this file for the single generator.
// Frame: XY plane, covers `size` (centred) and a little more; not clipped. Returns the MATERIAL (the cell walls).
//
// Method (deterministic and bounded): one site per square of a grid with pitch `cell`, moved by up to half a
// cell (`irregularity` 0 = square grid .. 1 = fully irregular). A site's Voronoi cell is cut from a square by the
// bisector to each of the 24 sites around it, which is exact for this kind of site set. Shifting every bisector
// by strut/2 gives all walls the same width, and cutting the cells out of one plate keeps the network connected.
// The pattern depends only on the grid indices and the seed: the same seed always gives the same geometry, and a
// larger `size` only adds cells around the same centre.
// Limits: cell sizes vary around `cell` (about 0.5x to 1.5x); there is no relaxation step, so high irregularity
// gives some small or slim cells. `min_cell` fills in cells that would be smaller (their area stays solid).
use <tiling.scad>

// wrap = n > 0 makes the pattern repeat every n cells along X (the random numbers are taken from column i mod n),
// so it closes without a seam on a wall that is n cells round.
function voronoi_site(i, j, cell, seed=1, irregularity=1, wrap=0) = let(k = wrap > 0 ? (i%wrap + wrap)%wrap : i)
    cell*[i + 0.5 + irregularity*(pat_hash(k, j, seed, 0) - 0.5), j + 0.5 + irregularity*(pat_hash(k, j, seed, 1) - 0.5)];
function _vor_clip(poly, s, nb, inset, k=0) = k >= len(nb) || len(poly) < 3 ? poly :
    let(d = nb[k] - s, n = d/norm(d)) _vor_clip(pat_clip_halfplane(poly, (s + nb[k])/2 - n*inset, n), s, nb, inset, k + 1);
// opening of cell (i, j): its Voronoi polygon moved in by strut/2 on every side ([] if nothing is left)
function voronoi_cell_pts(i, j, cell, strut, seed=1, irregularity=1, wrap=0) = let(
    s = voronoi_site(i, j, cell, seed, irregularity, wrap), q = 2.5*cell,
    nb = [for (dj=[-2:2]) for (di=[-2:2]) if (di != 0 || dj != 0) voronoi_site(i + di, j + dj, cell, seed, irregularity, wrap)])
    _vor_clip([s + [-q, -q], s + [q, -q], s + [q, q], s + [-q, q]], s, nb, strut/2);
function voronoi_holes(size, cell=14, strut=1.5, seed=1, irregularity=1, min_cell=0, center=[0, 0], wrap=0) = let(
    nx = pat_n(size[0], cell), ny = pat_n(size[1], cell), ic = floor(center[0]/cell), jc = floor(center[1]/cell))
    [for (j=[jc-ny:jc+ny]) for (i=[ic-nx:ic+nx]) let(p = voronoi_cell_pts(i, j, cell, strut, seed, irregularity, wrap))
        if (len(p) >= 3 && sqrt(abs(pat_area(p))) >= min_cell) p];
// round = corner radius of the openings (0 = sharp polygons)
module voronoi_2d(size, cell=14, strut=1.5, seed=1, irregularity=1, min_cell=0, round=0, center=[0, 0], wrap=0) {
    difference() {
        translate(center) square(size + [2*cell, 2*cell], center=true);
        for (h = voronoi_holes(size, cell, strut, seed, irregularity, min_cell, center, wrap))
            if (round > 0) offset(r=round, $fn=16) offset(delta=-round) polygon(h); else polygon(h);
    }
}

// ---------- sandy: porous sandstone / reef rock ----------
// Round pits of mixed sizes and depths scattered over a plate, plus a fine grain of small dimples on top
// (the look of sandstone, pumice or a reef rock). Returns the MATERIAL: the plate with the pits cut out.
// Method: one candidate pit per square of a grid with pitch `cell`. A cell gets a pit with chance `holes`; its
// diameter lies between hole_min and hole_max times the largest pit that fits (cell - strut), small ones more often,
// and it moves inside its square only as far as keeps it there. So two pits are always at least `strut` apart and
// the material stays one connected network. Pits are slightly oval and turned at random.
// Depth (sandy_level_2d, for reliefs): each pit is a bowl 1..steps levels deep (between depth_min and the full
// relief, bigger pits tend to be deeper); the grain is `grain` dimples per cell, grain_size wide, one level deep.
// The flat pattern (sandy_2d: through-cuts, engraving) has every pit at its full size and no grain.
// wrap = n > 0 repeats the pits every n cells along X (seamless on a closed wall).
function sandy_pit(i, j, cell, strut, holes=0.75, hole_min=0.25, hole_max=1, seed=1, wrap=0) = let(
    k = wrap > 0 ? (i%wrap + wrap)%wrap : i, room = cell - strut,
    u = pat_hash(k, j, seed, 3), d = room*(hole_min + (hole_max - hole_min)*pow(u, 1.3)),
    play = (room - d)/2, o = [(2*pat_hash(k, j, seed, 4) - 1)*play, (2*pat_hash(k, j, seed, 5) - 1)*play])
    pat_hash(k, j, seed, 6) >= holes || d <= 0 ? [] :
    [cell*[i + 0.5, j + 0.5] + o, d/2, 0.82 + 0.18*pat_hash(k, j, seed, 7), 180*pat_hash(k, j, seed, 8),
     u, pat_hash(k, j, seed, 9)];                                // [centre, radius, oval, turn, size share, depth draw]
function sandy_pits(size, cell, strut, holes=0.75, hole_min=0.25, hole_max=1, seed=1, center=[0, 0], wrap=0) = let(
    nx = pat_n(size[0], cell), ny = pat_n(size[1], cell), ic = floor(center[0]/cell), jc = floor(center[1]/cell))
    [for (j=[jc-ny:jc+ny]) for (i=[ic-nx:ic+nx]) let(p = sandy_pit(i, j, cell, strut, holes, hole_min, hole_max, seed, wrap))
        if (len(p) > 0) p];
// levels a pit is deep (1..steps)
function sandy_pit_levels(p, steps, depth_min=0.3) = max(1, round(steps*(depth_min + (1 - depth_min)*(0.5*p[4] + 0.5*p[5]))));
module _sandy_pit_2d(p, r) { translate(p[0]) rotate(p[3]) scale([1, p[2]]) circle(r=r, $fn=max(10, min(20, round(r*4)))); }
module sandy_2d(size, cell=8, strut=1.2, holes=0.75, hole_min=0.25, hole_max=1, seed=1, center=[0, 0], wrap=0) {
    difference() {
        translate(center) square(size + [2*cell, 2*cell], center=true);
        for (p = sandy_pits(size, cell, strut, holes, hole_min, hole_max, seed, center, wrap)) _sandy_pit_2d(p, p[1]);
    }
}
// level k of `steps` (1 = lowest): the material whose height reaches k/steps of the relief
module sandy_level_2d(size, k, steps=4, cell=8, strut=1.2, holes=0.75, hole_min=0.25, hole_max=1, depth_min=0.3,
                      grain=4, grain_size=1.2, seed=1, center=[0, 0], wrap=0) {
    below = steps - k;                                           // levels between this one and the top
    difference() {
        translate(center) square(size + [2*cell, 2*cell], center=true);
        for (p = sandy_pits(size, cell, strut, holes, hole_min, hole_max, seed, center, wrap))
            let(m = sandy_pit_levels(p, steps, depth_min)) if (below < m) _sandy_pit_2d(p, p[1]*sqrt(1 - pow(below/m, 2)));
        if (k == steps && grain > 0 && grain_size > 0) {
            nx = pat_n(size[0], cell); ny = pat_n(size[1], cell); ic = floor(center[0]/cell); jc = floor(center[1]/cell);
            for (j=[jc-ny:jc+ny]) for (i=[ic-nx:ic+nx]) let(kk = wrap > 0 ? (i%wrap + wrap)%wrap : i)
                for (g=[0:1:ceil(grain)-1]) if (g < floor(grain) || pat_hash(kk, j, seed, 40) < grain - floor(grain))
                    translate(cell*[i + pat_hash(kk, j, seed, 100 + 2*g), j + pat_hash(kk, j, seed, 101 + 2*g)])
                        circle(d=grain_size*(0.8 + 0.5*pat_hash(kk, j, seed, 300 + g)), $fn=8);
        }
    }
}
