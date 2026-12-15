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
// The look of a weathered reef rock or sandstone: holes of every size scattered without a visible grid, with
// lumpy, uneven outlines, some deep, some shallow, on a surface that is itself uneven and grainy.
// Returns the MATERIAL (the stone with its holes cut out). Built from four kinds of holes, each on its own
// grid with the point anywhere in its square (so no rows show), and each with a wobbly outline (`rough`):
//   cavities  big holes, pitch 3 x cell, the deepest                (chance `cavities`, size `cavity_size`)
//   pits      medium holes, pitch cell, bowls of mixed depth        (chance `holes`, size hole_min..hole_max)
//   pores     small pinholes, pitch cell / 2, full depth             (chance `pores`)
//   basins    wide, shallow dents (one level), pitch 4 x cell: the surface is lumpy, not flat   (`basins`)
// plus the grain: `grain` small dimples per cell, one level deep.
// A cavity, pit or pore shrinks (or is left out) where it would come closer than `strut` to a bigger hole (or to one
// of its own kind that wins a coin toss), so the stone between holes is never thinner than strut and stays one piece
// even when the holes are cut through; pinholes may also sit inside a cavity. Basins and grain only dent the top level, so they may overlap anything.
// Depth works in levels (sandy_level_2d, used by reliefs and by recessed walls): level k of `steps`.
// the defaults of every sandy setting (the one place they are written; patterns.scad reads them from here)
function sandy_defaults() = [["holes", 0.85], ["hole_min", 0.2], ["hole_max", 0.9], ["cavities", 0.6], ["cavity_size", 0.55],
    ["pores", 0.5], ["rough", 0.3], ["basins", 0.6], ["depth_min", 0.3], ["grain", 4], ["grain_size", 1.2], ["steps", 4]];
function sandy_default(key) = [for (e=sandy_defaults()) if (e[0] == key) e[1]][0];
// P = [cell, strut, holes, hole_min, hole_max, cavities, cavity_size, pores, rough, seed, wrap_len, basins, ...]
function sandy_params(cell=8, strut=1.2, holes=sandy_default("holes"), hole_min=sandy_default("hole_min"),
                      hole_max=sandy_default("hole_max"), cavities=sandy_default("cavities"), cavity_size=sandy_default("cavity_size"),
                      pores=sandy_default("pores"), rough=sandy_default("rough"), seed=1, wrap_len=0, basins=sandy_default("basins")) =
    let(Q = [cell, strut, holes, hole_min, hole_max, cavities, cavity_size, pores, rough, seed, wrap_len, basins],
        pit = [for (c=[0:3]) let(p = cell*[3, 1, 0.5, 4][c]) wrap_len > 0 ? wrap_len/max(1, round(wrap_len/p)) : p],
        n = [for (c=[0:3]) wrap_len > 0 ? max(1, round(wrap_len/pit[c])) : 0],
        Q2 = concat(Q, pit, n))
    concat(Q2, [for (c=[0:3]) (1 + rough)*_sd_r(Q2, c, c == 1 && hole_min > hole_max ? 0 : 1)]);   // + pitches, wrap counts, largest radii
// pitch of a kind (0 cavity, 1 pit, 2 pore, 3 basin); on a wrapped wall it divides the wall length exactly
function _sd_pitch(P, c) = P[12 + c];
function _sd_h(P, c, i, j, k) = let(n = P[16 + c], ii = n > 0 ? (i%n + n)%n : i) pat_hash(ii, j, P[9] + 977*c, k);
function _sd_r(P, c, u) = c == 0 ? P[6]*_sd_pitch(P, 0)/2*(0.55 + 0.45*u) :
    c == 1 ? P[0]*(P[3] + (P[4] - P[3])*pow(u, 1.5))/2 : c == 2 ? max(0.5, P[0]*(0.12 + 0.1*u)/2) : P[0]*(0.6 + 0.6*u);
function _sd_rmax(P, c) = P[20 + c];
// a candidate hole: [centre, radius, bounding radius, kind, depth draw, priority, i, j, oval, turn, phase 1..3, size draw]
function _sd_raw(P, c, i, j) = let(B = _sd_lite(P, c, i, j)) len(B) == 0 ? [] : _sd_full(P, B, i, j);
// the part of a candidate the neighbours' check needs: [centre, radius, bounding radius, kind, size draw, priority]
function _sd_lite(P, c, i, j) = let(chance = c == 0 ? P[5] : c == 1 ? P[2] : c == 2 ? P[7] : P[11])
    _sd_h(P, c, i, j, 0) >= chance ? [] : let(u = _sd_h(P, c, i, j, 1), r = _sd_r(P, c, u), p = _sd_pitch(P, c))
    r <= 0 ? [] : [p*[i + _sd_h(P, c, i, j, 2), j + _sd_h(P, c, i, j, 3)], r, r*(1 + P[8]), c, u, _sd_h(P, c, i, j, 5)];
// the whole candidate from its lite part (as _sd_raw)
function _sd_full(P, B, i, j) = let(c = B[3])
    [B[0], B[1], B[2], c, _sd_h(P, c, i, j, 4), B[5], i, j, 0.75 + 0.25*_sd_h(P, c, i, j, 6), 180*_sd_h(P, c, i, j, 7),
     360*_sd_h(P, c, i, j, 8), 360*_sd_h(P, c, i, j, 9), 360*_sd_h(P, c, i, j, 10), B[4], 0.2 + 0.6*_sd_h(P, c, i, j, 11)];
// Hole A shrunk so that it keeps `strut` from every bigger hole and every same-kind hole with a higher priority
// (taken at their full size, so the gap holds whatever happens to them); [] if it would get smaller than 0.5 mm.
// Pores may also sit wholly inside a cavity (a deeper hole in its floor), never across its edge: inside the cavity as
// it is after its own shrinking, and inside its bowl at the narrowest step (0.45 of its radius for up to 8 steps).
// G = the neighbours as grids, one per kind 0..A's kind (_sd_grid; for pores the cavities' grid carries their fitted radius)
function _sd_fitted_r(P, c, i, j) = let(A = _sd_raw(P, c, i, j), F = len(A) == 0 ? [] : _sd_fit(P, A, _sd_grids(P, c, A[0], A[0])))
    len(F) == 0 ? 0 : F[1];
function _sd_fit(P, A, G) = let(
    lim = [for (b=[0:A[3]]) let(g = G[b], pb = _sd_pitch(P, b), R = A[2] + _sd_rmax(P, b) + P[1])
        for (j=[floor((A[0][1] - R)/pb):floor((A[0][1] + R)/pb)]) for (i=[floor((A[0][0] - R)/pb):floor((A[0][0] + R)/pb)])
            if (!(b == A[3] && i == A[6] && j == A[7])) let(B = g[2][j - g[1]][i - g[0]])
            if (len(B) > 0 && (b < A[3] || B[5] > A[5])) let(d = norm(B[0] - A[0]))
                if (d < A[2] + B[2] + P[1] && !(A[3] == 2 && b == 0 && d + A[2] + P[1] <= 0.45*0.75*(1 - P[8])*B[6]))   // 0.75: the narrowest oval
                    (d - B[2] - P[1])/(1 + P[8])],
    r = min(concat([A[1]], lim)))
    r < 0.5 ? [] : [for (q=[0:len(A)-1]) q == 1 ? r : q == 2 ? r*(1 + P[8]) : A[q]];
// the candidates of kind b in the cells covering lo..hi, looked up by index instead of hashed again for every
// neighbour: [i0, j0, rows]; fit adds each one's fitted radius (cavities, for the pores inside them)
function _sd_grid(P, b, lo, hi, fit=false) = let(p = _sd_pitch(P, b), i0 = floor(lo[0]/p), j0 = floor(lo[1]/p))
    [i0, j0, [for (j=[j0:floor(hi[1]/p)]) [for (i=[i0:floor(hi[0]/p)]) let(B = _sd_lite(P, b, i, j))
        fit && len(B) > 0 ? concat(B, [_sd_fitted_r(P, b, i, j)]) : B]]];
// the grids _sd_fit needs for holes of kind c whose centres lie in lo..hi (it looks up to its radius + theirs + strut)
function _sd_grids(P, c, lo, hi) = [for (b=[0:c]) let(e = _sd_rmax(P, c) + _sd_rmax(P, b) + P[1] + 0.01)
    _sd_grid(P, b, lo - [e, e], hi + [e, e], c == 2 && b == 0)];
// the holes of kind c needed to cover `size` around `center`
// (only those that reach into it: on a bent wall every facet asks for its own narrow strip)
function sandy_holes(P, c, size, center=[0, 0]) = let(p = _sd_pitch(P, c), m = _sd_rmax(P, c), lo = center - size/2, hi = center + size/2,
    i0 = floor((lo[0] - m)/p), i1 = floor((hi[0] + m)/p), j0 = floor((lo[1] - m)/p), j1 = floor((hi[1] + m)/p),
    G = c == 3 ? [] : _sd_grids(P, c, lo - [m, m], hi + [m, m]))
    [for (j=[j0:j1]) for (i=[i0:i1]) let(B = c == 3 ? _sd_lite(P, c, i, j) : G[c][2][j - G[c][1]][i - G[c][0]], A = len(B) > 0 ? _sd_full(P, B, i, j) : [])
        if (len(A) > 0 && A[0][0] > lo[0] - A[2] && A[0][0] < hi[0] + A[2] && A[0][1] > lo[1] - A[2] && A[0][1] < hi[1] + A[2])
            let(F = c == 3 ? A : _sd_fit(P, A, G)) if (len(F) > 0) F];
// levels a hole reaches down (1..steps), and whether it narrows like a bowl on the way down
function sandy_hole_levels(A, steps, depth_min=0.3) =
    A[3] == 0 ? max(1, round(steps*(0.7 + 0.3*A[4]))) : A[3] == 1 ? max(1, round(steps*(depth_min + (1 - depth_min)*(0.5*A[13] + 0.5*A[4])))) :
    A[3] == 2 ? steps : 1;
// outline of a hole: a wobbly oval (three waves round it, amplitude `rough`), scaled by f
function sandy_blob_pts(A, rough, f=1) = let(n = max(10, min(28, round(A[1]*f*3.5))))
    [for (q=[0:n-1]) let(a = 360*q/n, rr = A[1]*f*(1 + rough*(A[14]*sin(2*a + A[10]) + (1 - A[14])*0.6*sin(3*a + A[11]) + (1 - A[14])*0.4*sin(5*a + A[12]))))
        A[0] + pat_rot([rr*cos(a), rr*A[8]*sin(a)], A[9])];
module sandy_2d(size, P, center=[0, 0]) {
    difference() {
        translate(center) square(size + 2*[P[0], P[0]], center=true);
        for (c=[0:2]) for (A = sandy_holes(P, c, size, center)) polygon(sandy_blob_pts(A, P[8]));
    }
}
// all four hole lists of a window, to work out once for every level (sandy_level_2d's H)
function sandy_all_holes(P, size, center=[0, 0]) = [for (c=[0:3]) sandy_holes(P, c, size, center)];
// level k of `steps` (1 = lowest): the material whose height reaches k/steps of the relief
// (H = sandy_all_holes(P, size, center), when the caller draws several levels of the same window)
module sandy_level_2d(size, k, steps, P, depth_min=0.3, grain=4, grain_size=1.2, center=[0, 0], H) {
    below = steps - k;                                           // levels between this one and the top
    HH = is_undef(H) ? sandy_all_holes(P, size, center) : H;
    difference() {
        translate(center) square(size + 2*[P[0], P[0]], center=true);
        for (c=[0:2]) for (A = HH[c]) let(m = sandy_hole_levels(A, steps, depth_min))
            if (below < m) polygon(sandy_blob_pts(A, P[8], c == 2 ? 1 : sqrt(1 - pow(below/m, 2))));
        if (k == steps) {
            for (A = HH[3]) polygon(sandy_blob_pts(A, P[8]));   // the lumpy surface
            if (grain > 0 && grain_size > 0) {
                p = _sd_pitch(P, 1);
                for (j=[floor((center[1] - size[1]/2 - grain_size)/p):floor((center[1] + size[1]/2 + grain_size)/p)])
                    for (i=[floor((center[0] - size[0]/2 - grain_size)/p):floor((center[0] + size[0]/2 + grain_size)/p)])
                        for (g=[0:1:ceil(grain) - 1]) if (g < floor(grain) || _sd_h(P, 1, i, j, 400) < grain - floor(grain))
                            translate(p*[i + _sd_h(P, 1, i, j, 100 + 2*g), j + _sd_h(P, 1, i, j, 101 + 2*g)])
                                scale([1, 0.7 + 0.3*_sd_h(P, 1, i, j, 500 + g)]) circle(d=grain_size*(0.6 + 0.8*_sd_h(P, 1, i, j, 300 + g)), $fn=7);
            }
        }
    }
}
