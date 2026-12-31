// Containers: the parts of an open box built on a shell outline. Patterned walls with openings and plain areas,
// floor, lid ledge, ridge, compartments (divider walls), and a mounting zone for the attachment plates built into the back wall or the floor. Used by projects/custombox, projects/earbuds, projects/sunglasses.
// Use:  use <../../lib/container.scad>   (builds on shell.scad, patterns.scad, attach.scad)
//
// Frame: the outline `pts` (see shell.scad) is the outer face of the walls in the floor plane; the floor's
// underside is z = 0 and everything rises along +Z. "Front" is -Y, "back" is +Y.
// Openings (cable holes, slots) are 2D children:
//   container_walls / container_wall  in the wall's unrolled frame: x = distance along the outline measured from
//                                     the middle of the whole loop (use container_u() to get it from a plan
//                                     point), y = height above the floor plane minus h/2
//   container_floor                   in plan (x, y)
// Each opening gets a plain collar `frame` wide, so it never ends in the middle of a lattice.
use <shell.scad>
use <patterns.scad>
use <attach.scad>
use <strings.scad>

// x in the loop's unrolled frame of the outline point nearest to plan point q; y of a height z
function container_u(pts, q) = shell_dist_at(pts, q) - shell_len(pts)/2;
function container_v(z, h) = z - h/2;

// ---------- outline ----------
// The outline of a box from its runs (shell_rect_runs). split = true: every side is its own panel, the outline
// starts at the front. Otherwise the wall is one loop, and its seam is put in the back left corner, where no
// opening, mount or grip ever sits.
function container_box_pts(runs, split=false) = let(e = shell_runs_edges(runs), p = shell_runs_pts(runs),
    c = [for (r=e) if (r[0] == "corner_bl") r])
    split ? p : shell_start_at(p, len(c) > 0 ? c[0][1] + floor((c[0][2] - c[0][1] + 1)/2) : shell_run(e, "left")[1]);

// ---------- walls ----------
// One stretch of wall over outline edges e0..e1 as a patterned panel bent round the outline.
// t = wall thickness, h = reference height (the highest point of the rim), hf = function (p) -> rim height,
// p / mode = pattern spec and how it is applied (PATTERN_MODES), border = [sides, bottom, top] plain bands,
// depth = relief height / engraving depth, lining_t = lining thickness in overlay mode.
// plain  = areas without pattern (solid wall): [[x, z, w, h, r, snap], ...] centre x in the loop frame, bottom z, size,
//          optional corner radius r and snap = true: the area grows to the pattern openings it touches (like the
//          mounting zone), so its edge runs along the ribs and leaves no sharp stubs (label holders, fixtures)
// mount  = a container_mount() spec: its solid zone and sockets are built into the wall where they belong
// anchor = plan point the pattern is centred on (default: the middle of the strip)
// The optional child cuts openings (loop frame, see the top of this file).
// fit    = on a wall that runs all the way round, adjust the pattern so it closes without a seam (pattern_wrapped)
module container_wall(pts, e0, e1, t, h, hf, p, mode="solid", border=[0, 4, 4], depth=0.8, lining_t=0.6, frame=2, plain=[], mount, anchor, fit=true) {
    q = fit && e0 == 0 && e1 == len(pts) - 1 ? pattern_wrapped(p, shell_len(pts)) : p;
    if ($children > 0) _container_wall(pts, e0, e1, t, h, hf, q, mode, border, depth, lining_t, frame, true, plain, mount, anchor) children();
    else _container_wall(pts, e0, e1, t, h, hf, q, mode, border, depth, lining_t, frame, false, plain, mount, anchor) square(1);
}
module _container_plain_2d(zones, h) { for (z=zones) translate([z[0] - z[2]/2, z[1] - h/2]) _container_rrect([z[2], z[3]], len(z) > 4 ? z[4] : 0); }
// rectangle [0, 0] .. size with round corners of radius r (as far as it fits)
module _container_rrect(size, r=0) {
    rr = max(0, min(r, size[0]/2 - 0.01, size[1]/2 - 0.01));
    if (rr <= 0) square(size); else translate([rr, rr]) offset(r=rr, $fn=max(24, ceil(rr*8))) square(size - [2*rr, 2*rr]);
}
// The solid area of a mounting zone (child 1) grows to the whole pattern openings it touches, so its edge runs
// along the pattern's ribs and never ends next to an opening. The openings (pattern cells of child 0, the outline
// the pattern fills, with the panel's border) are grown from the zone in steps smaller than a rib, so the growth
// fills each opening it reaches but never jumps a rib into the next one. Only for patterns with openings.
// The growth repeats the openings once per step, which costs gigabytes of memory: they are taken as drawn
// (min_opening 0; slivers are solid in the panel anyway), and wall facets out of the zones' reach skip it
// (zones = rows [centre x, any, width, ...] in the strip frame; undef = always grow).
module _container_snap_2d(p, mode, size, border, zones) {
    children(1);
    if (mode == "through_cut" || mode == "open_lattice") {
        f = pattern_features(p);
        step = max(0.25, 0.4*f[0]);                     // well under a rib, round: never reaches past one
        k = min(60, ceil((f[1] + 2*f[0])/step) + 1);
        raw = is_string(p) ? pattern_spec(p, min_opening=0) : [for (i=[0:len(p)-1]) i == 10 ? 0 : p[i]];
        near = is_undef(zones) || is_undef($pat_window) ||
            len([for (z=zones) if (abs(z[0] - $pat_window[0][0]) < (z[2] + $pat_window[1][0])/2 + 2*step) 1]) > 0;
        if (near) _container_grow_2d(k, step) { pattern_cutout_2d(raw, size, inset=border) children(0); children(1); }
    }
}
module _container_grow_2d(k, step) {
    intersection() {
        children(0);
        offset(r=step, $fn=12) if (k <= 0) children(1); else _container_grow_2d(k - 1, step) { children(0); children(1); }
    }
}
module _container_wall(pts, e0, e1, t, h, hf, p, mode, border, depth, lining_t, frame, holes, plain, mount, anchor) {
    u = shell_dists(pts); L = u[e1 + 1] - u[e0];
    dx = u[len(pts)]/2 - (u[e0] + u[e1 + 1])/2;                 // loop frame -> this strip's frame
    strip = shell_strip_pts(pts, e0, e1, hf, h);
    // the mount belongs to the strip that holds the middle of its zone
    mx = is_undef(mount) || mount[16] != "back" ? undef : container_u(pts, mount[3] + [mount[11], 0]) + dx;
    has_m = !is_undef(mx) && mount[16] == "back" && abs(mx) < L/2;
    zones = [for (z=plain) [z[0] + dx, z[1], z[2], z[3], len(z) > 4 ? z[4] : 0]];
    szones = [for (z=plain) if (len(z) > 5 && z[5]) [z[0] + dx, z[1], z[2], z[3], z[4]]];   // grown to the pattern
    mzones = concat(has_m ? _container_mount_plain(mount, mx, h) : [], szones);
    has_s = len(mzones) > 0;
    pp = is_undef(anchor) ? p : pattern_shift(p, [container_u(pts, anchor) + dx, 0]);
    // the solid areas that snap (mounting zone, snap = true plain areas), grown to the pattern openings they touch
    module mount_area() { _container_snap_2d(pp, mode, [L + 1, h], border, mzones) { polygon(strip); _container_plain_2d(mzones, h); } }
    module plain_area() { _container_plain_2d(zones, h); if (has_s) offset(delta=0.15) mount_area(); }   // overlaps the ribs a hair (facets are pulled in by SHELL_SHRINK)
    // with openings in the wall, the pattern is laid over the whole wall (its bands follow the wall's edges only)
    // and the snapped zone is cut out of it in 2D: cutting the zone out of the pattern's outline instead would put
    // the bands' frame along the zone's zig-zag edge
    flat = has_s && (mode == "through_cut" || (mode == "open_lattice" && !pattern_is_3d(pp)));
    module region() { difference() { polygon(strip); if (holes) translate([dx, 0]) children(); offset(delta=-0.3) _container_plain_2d(zones, h); } }
    module fill_2d() {
        difference() {
            intersection() { polygon(strip); plain_area(); }
            if (holes) translate([dx, 0]) children();
            if (has_m && !container_mount_curved(mount)) offset(delta=-0.3) _container_plain_2d(_container_mount_zones(mount, mx), h);
        }
    }
    curved = container_mount_curved(mount);
    difference() {                                              // a curved back's sockets cut into the wall too
    union() {
    if (has_m && curved) _container_mount_pad(mount, pts, t);
    shell_wrap(pts, t, e0, e1, h=h, above=depth) {
        if (flat) linear_extrude(t) offset(delta=0.29) offset(delta=-0.29) union() {    // the opening drops slivers thinner than 0.6 mm
            difference() { pattern_panel_2d(pp, [L + 1, h], border=border) region() children(); mount_area(); }
            shell_window_2d() fill_2d() children();
        }
        else {
            pattern_panel(mode, pp, [L + 1, h], t=t, depth=depth, border=border, lining_t=lining_t)
                difference() {
                    polygon(strip);
                    if (holes) translate([dx, 0]) children();
                    offset(delta=-0.3) plain_area();                   // the pattern stops at the plain areas ...
                }
            // ... which are filled with solid wall (minus the mount's own block, which is thicker)
            if (len(zones) > 0 || has_s) linear_extrude(t) shell_window_2d() fill_2d() children();
        }
        if (holes && frame > 0) linear_extrude(t) shell_window_2d() intersection() {
            polygon(strip);
            difference() { offset(delta=frame) translate([dx, 0]) children(); translate([dx, 0]) children(); }
        }
        if (has_m && !curved) _container_mount_block(mount, mx, t, h);
    }
    }
    if (curved) _container_mount_sockets(mount);
    }
}
// All walls of a container. runs = undef: one panel all the way round (the pattern runs through the corners).
// runs = shell_runs_edges(...) of a box outline: every side is its own panel with `post_w` of plain wall at both
// ends, and the corner runs are plain. bands = [bottom, top] plain bands; plain, mount, anchor: see container_wall
// (anchor only matters for the single panel; separate sides are centred on themselves).
module container_walls(pts, t, h, hf, p, mode="solid", bands=[4, 4], depth=0.8, lining_t=0.6, runs, post_w=3, frame=2, plain=[], mount, anchor, fit=true) {
    if ($children > 0) _container_walls(pts, t, h, hf, p, mode, bands, depth, lining_t, runs, post_w, frame, true, plain, mount, anchor, fit) children();
    else _container_walls(pts, t, h, hf, p, mode, bands, depth, lining_t, runs, post_w, frame, false, plain, mount, anchor, fit) square(1);
}
module _container_walls(pts, t, h, hf, p, mode, bands, depth, lining_t, runs, post_w, frame, holes, plain, mount, anchor, fit) {
    if (is_undef(runs)) {
        if (holes) container_wall(pts, 0, len(pts) - 1, t, h, hf, p, mode, [0, bands[0], bands[1]], depth, lining_t, frame, plain, mount, anchor, fit) children();
        else container_wall(pts, 0, len(pts) - 1, t, h, hf, p, mode, [0, bands[0], bands[1]], depth, lining_t, frame, plain, mount, anchor, fit);
    }
    else for (r=runs) {
        corner = container_is_corner(r[0]);
        if (holes) container_wall(pts, r[1], r[2], t, h, hf, p, corner ? "solid" : mode, [corner ? 0 : post_w, bands[0], bands[1]], depth, lining_t, frame, plain, mount) children();
        else container_wall(pts, r[1], r[2], t, h, hf, p, corner ? "solid" : mode, [corner ? 0 : post_w, bands[0], bands[1]], depth, lining_t, frame, plain, mount);
    }
}
function container_is_corner(name) = len(name) > 6 && name[0] == "c" && name[6] == "_";
// a pattern that would fall apart when cut through is raised instead
function container_safe_mode(mode, p) = (mode == "through_cut" || mode == "open_lattice") && !pattern_is_connected(p) ? "raised" : mode;

// ---------- tapered walls ----------
// A wall that leans in or out (pots, vases, cups, shades): the outline pts (outer face at z = 0) is scaled by s
// at z = ht (see shell_wrap_taper). Built as one solid wall bent onto the facets, with the pattern's openings
// and engravings cut out of it afterwards and reliefs added on top, so holes that cross a joint between two
// facets come out clean (two facets with their own copy of such a hole leave slivers).
//   t, h, hf  wall thickness, reference height (highest rim point), rim height function hf(p) (p on the foot)
//   p, mode   pattern spec and PATTERN_MODES mode (open_lattice works like through_cut here; weaves are cut
//             through flat, without over-under)
//   border    [sides, bottom, top] plain margins of the pattern area, mm
//   lf        the pattern area starts at this line (height function, like hf; undef = the floor): the wall
//             below it stays plain, e.g. a water-tight lower part with a styled band above it
//   zones     plain areas: [[u, width], ...] = vertical stripes of the wall centred at distance u along the foot
//             (shell_dist_at_dir() gives u for a direction); one that crosses the outline's point 0 (the seam,
//             where the unrolled wall's two ends meet) is split there by itself (container_taper_zones)
//   children  openings, 2D in the fan frame: they must not cross the seam (shell_taper_at clamps at the ends);
//             put the seam where there is none, or behind a plain zone
//   line      [style, width, height]: a decoration along lf: "bead" (raised), "groove" (engraved), "none"
//   lip       [height, out]: the top `height` mm of the wall `out` mm thicker (a rolled rim), 45 degree underside
//   frame     plain collar round each opening (2D children in the fan frame, cut through the wall)
// Joints where the wall bends sharply (outwards more than ~20 degrees, inwards more than ~5 degrees for a 2.4 mm
// through-cut) get a narrow plain post: give curved outlines enough points.
module container_wall_taper(pts, s, ht, t, h, hf, p, mode="solid", border=[0, 4, 4], depth=0.8, lining_t=0.6, lf,
                            zones=[], line=["none", 2, 0.8], lip=[0, 0], frame=2, z0) {
    if ($children > 0) _container_wall_taper(pts, s, ht, t, h, hf, p, mode, border, depth, lining_t, lf, zones, line, lip, frame, z0, true) children();
    else _container_wall_taper(pts, s, ht, t, h, hf, p, mode, border, depth, lining_t, lf, zones, line, lip, frame, z0, false) square(0.01);
}
// a facet's cut-out, th deep into the material, grown near its ends on every other facet so it contains the
// neighbour's (see shell_wrap_taper); joints sharper than CONTAINER_TAPER_POST get a plain post instead
CONTAINER_TAPER_GROW = 0.25;     // mm: the most a cut is grown at a joint (more would eat thin ribs that cross it)
CONTAINER_TAPER_POST = 1.2;      // mm: outward joints that would need more growth than this get a plain post
                                 // (inward joints: more than CONTAINER_TAPER_GROW; partial containment fails there)
function container_taper_grow(th, turn) = th*tan(1.15*turn) + 0.1;
module _container_taper_cut(th) {
    a = is_undef($shell_alt) ? 0 : $shell_alt;
    g = a*min(CONTAINER_TAPER_GROW, container_taper_grow(th, is_undef($shell_turn) ? 0 : $shell_turn));
    if (g <= 0) children();
    else union() { children(); intersection() { offset(delta=g) children(); union() { polygon($shell_ends[0]); polygon($shell_ends[1]); } } }
}
// plain zones [[u, width], ...] with any that cross the seam (u = 0 = the perimeter L) split into its two ends,
// and u taken round the loop (a zone at u = -10 is the one at L - 10)
function container_taper_zones(zones, L) = [for (z=zones) let(c = z[0] - floor(z[0]/L)*L, a = c - z[1]/2, b = c + z[1]/2)
    each (a < 0 ? [[b/2, b], [L + a/2, -a]] : b > L ? [[(a + L)/2, L - a], [(b - L)/2, b - L]] : [[c, z[1]]])];
// [u0, u1] stripes -> fan-frame polygons (sampled, they may span several facets)
function container_taper_zone_pts(F, zn, zlo, zhi, step=2) = let(a = zn[0] - zn[1]/2, b = zn[0] + zn[1]/2,
    m = max(1, ceil((b - a)/step)), us = [for (k=[0:m]) a + (b - a)*k/m])
    concat([for (x=us) shell_taper_at(F, x, zlo)], [for (k=[m:-1:0]) shell_taper_at(F, us[k], zhi)]);
module _container_wall_taper(pts, s, ht, t, h, hf, p, mode, border, depth, lining_t, lf, zones, line, lip, frame, z0, holes) {
    zf = is_undef(z0) ? shell_taper_foot(pts, s, ht, t) : z0;
    strip = shell_taper_strip_pts(pts, s, ht, hf=hf, h=h, z0=zf);
    b0 = _pat_b3(border);
    b = [b0[0], b0[1], max(b0[2], lip[0] + 1)];                         // the pattern stays below a rolled lip
    area = is_undef(lf) ? strip : shell_taper_strip_pts(pts, s, ht, hf=hf, h=h, lf=lf);
    sz = shell_taper_size(strip);
    F = shell_taper_frame(pts, s, ht, 0, len(pts) - 1, h);
    q = container_safe_mode(mode == "open_lattice" ? "through_cut" : mode, p);
    sp = q == "through_cut" ? pattern_tied(p) : p;
    rh = q == "raised" ? depth : q == "overlay" ? lining_t : 0;           // relief height
    lw = line[1]; lh = line[0] == "bead" ? line[2] : 0;
    up = max(rh, lh, lip[1]);
    th = q == "through_cut" ? t : q == "recessed" ? depth : rh;           // how deep the pattern cuts into material
    // joints too sharp for the cuts to be grown into each other get a plain post (split at the seam, point 0)
    posts = th <= 0 ? [] : [for (j=shell_joints(pts)) if (container_taper_grow(th, j[1]) > (j[2] ? CONTAINER_TAPER_GROW : CONTAINER_TAPER_POST))
        [j[0], 2*container_taper_grow(th, j[1]) + 2]];
    zs = container_taper_zones(concat(zones, posts), shell_len(pts));
    // where the pattern may go: its area minus the plain zones and the openings' collars, inset by the border
    module field_2d() {
        _pat_inset(b) difference() {
            polygon(area);
            for (zn=zs) polygon(container_taper_zone_pts(F, zn, zf - 2, h + 2));
            if (holes) offset(delta=frame) children();
        }
    }
    module line_2d(w) { polygon(shell_taper_strip_pts(pts, s, ht, hf=function(x) lf(x) + w/2, h=h, lf=function(x) lf(x) - w/2)); }
    render(convexity=6) difference() {                                  // render(): previews cannot show this many cuts
        // solids: the wall, the relief layer over the pattern area, the bead, the lip (none of them has holes)
        shell_wrap_taper(pts, s, ht, t, h=h, above=up) {
            linear_extrude(t) shell_window_2d() difference() { polygon(strip); if (holes) children(); }
            if (rh > 0) translate([0, 0, t - 0.5]) linear_extrude(rh + 0.5) shell_window_2d() field_2d() children();   // relief layer, deep in the wall
            if (lh > 0 && !is_undef(lf)) translate([0, 0, t - 0.5]) linear_extrude(lh + 0.5) shell_window_2d() line_2d(lw);
            if (lip[0] > 0 && lip[1] > 0) let(k = max(1, ceil(lip[1]/0.4)))
                for (j=[1:k]) translate([0, 0, t - 0.5]) linear_extrude(lip[1]*j/k + 0.5) shell_window_2d()
                    polygon(shell_taper_strip_pts(pts, s, ht, hf=hf, h=h, lf=function(x) hf(x) - lip[0] + lip[1]*(j - 1)/k));
        }
        // cuts: openings through the wall, engraved lines, and the spaces between the pattern's ribs (through the
        // wall, or only through the relief layer). They reach further past each joint than the wall's facets (their
        // ends must not lie in the facets' end faces); near the joints every other cut is grown so it contains its
        // neighbour's (see shell_wrap_taper): the cut faces of two facets then never cross in a hair-thin wedge.
        shell_wrap_taper(pts, s, ht, t, h=h, above=up, lap=0.3, shrink=false) {
            if (q == "through_cut") translate([0, 0, -1]) linear_extrude(t + up + 2) _container_taper_cut(t)
                pattern_cutout_2d(sp, sz, inset=0) field_2d() children();
            if (q == "recessed" && pattern_recess_levels(sp) > 1) _container_recess_cut(sp, sz, t, depth, up) field_2d() children();
            else if (q == "recessed") translate([0, 0, t - depth]) linear_extrude(depth + up + 1) _container_taper_cut(depth)
                pattern_cutout_2d(sp, sz, inset=0, cut=pattern_engrave_cut(sp)) field_2d() children();
            // raised: the relief layer minus the spaces between the ribs; overlay: the same inside a 1.5 mm frame
            if (q == "raised") _container_relief_cut(sp, sz, t, depth) field_2d() children();
            if (q == "overlay") _container_relief_cut(sp, sz, t, lining_t, true, 1.5) field_2d() children();
            if (line[0] == "groove" && !is_undef(lf)) translate([0, 0, t - line[2]]) linear_extrude(line[2] + up + 1) _container_taper_cut(line[2]) shell_window_2d() line_2d(lw);
            if (holes) translate([0, 0, -1]) linear_extrude(t + up + 2) _container_taper_cut(t + up) shell_window_2d() children();
        }
    }
}
// an engraving in levels (sandy): level k's holes (the area minus the material that reaches level k) are cut
// from (k - 1)/K of the depth below the face, so deep holes go in furthest and the top level carries dents and grain
module _container_recess_cut(p, sz, t, depth, up) {
    sp = _ps(p); K = pattern_recess_levels(sp); w = _pat_win(sz); $sd_cache = _pat_level_cache(sp, sz);
    for (k=[1:K]) let(d = depth*(K - k + 1)/K)
        translate([0, 0, t - d]) linear_extrude(d + up + 1) _container_taper_cut(d) shell_window_2d()
            difference() { children(); _pat_place(sp) _pat_level_2d(sp, _pat_cover(sp, w[1]), k, K, _pat_gcenter(sp, w[0])); }
}
// the spaces between a raised pattern's ribs, level by level (fluted and reeded ribs, fish-scale shingles keep
// their profile; flat = one level): above the height of level k everything but the material of levels k..K is cut
// away. Child: the area of the relief; frame > 0 keeps a plain frame that wide inside it (a lining). The first
// level's cut starts 0.2 mm inside the wall (no film is left on the wall's face, which a joint would pinch off),
// the others 0.01 above their level; all reach 0.5 past the area's edge. As in pattern_cutout_2d, the pattern is
// generated for the window but not clipped to it, opened, and then clipped.
module _container_relief_cut(p, sz, t, h, flat=false, frame=0) {
    sp = _ps(p); K = flat ? 1 : pattern_levels(sp); w = _pat_win(sz); $sd_cache = flat ? undef : _pat_level_cache(sp, sz);
    for (k=[1:K]) let(zk = k == 1 ? 0 : h*_pat_level_top(sp, k - 1, K))
        translate([0, 0, t + (k == 1 ? -0.2 : zk + 0.01)]) linear_extrude(h - zk + 1.2) _container_taper_cut(h - zk) shell_window_2d() _pat_trim(max(0.3, sp[10]))
            difference() {
                offset(delta=0.5) children();
                _pat_trim(0.4) union() {                           // the ribs (without stubs too thin to print), and the frame
                    intersection() {
                        children();
                        if (K == 1) _pat_place(sp) _pat_gen_2d(sp, _pat_cover(sp, w[1]), _pat_gcenter(sp, w[0]));
                        else union() for (j=[k:(sp[0] == "sandy" ? k : K)]) _pat_place(sp) _pat_level_2d(sp, _pat_cover(sp, w[1]), j, K, _pat_gcenter(sp, w[0]));   // sandy's levels nest: level k holds the higher ones
                    }
                    if (frame > 0) difference() { children(); offset(delta=-frame) children(); }
                }
            }
}

// ---------- floor ----------
// Floor plate z = 0..t on the outline (a hair inside it, so its edge does not lie in the walls' outer faces).
// border = plain margin from the outline to the pattern (wall thickness + what you want to see). Child: holes in plan.
// mount = a container_mount() spec: if it mounts under the floor, its solid zone and sockets are built in here.
module container_floor(pts, t, p, mode="solid", border=5, depth=0.6, lining_t=0.6, frame=2, mount) {
    if ($children > 0) _container_floor(pts, t, p, mode, border, depth, lining_t, frame, true, mount) children();
    else _container_floor(pts, t, p, mode, border, depth, lining_t, frame, false, mount) square(1);
}
module _container_floor_zones_2d(m, grow=0) { for (g=m[15]) translate(m[3] + [g[0] - g[1]/2 - grow, -m[6]/2 - grow]) _container_rrect([g[1] + 2*grow, m[6] + 2*grow], m[17] + grow); }
module _container_floor(pts, t, p, mode, border, depth, lining_t, frame, holes, mount) {
    has_m = !is_undef(mount) && mount[16] == "bottom";
    plan = container_plan(pts);
    // the mounting zone's solid area, grown to the floor pattern's openings it touches
    module mount_area() { _container_snap_2d(p, mode, plan, border) { offset(delta=-0.05) polygon(pts); _container_floor_zones_2d(mount, 2); } }
    // with openings, the pattern is laid over the whole floor and the snapped zone cut out of it in 2D (cutting it
    // out of the pattern's outline would frame it with the floor's border)
    flat = has_m && (mode == "through_cut" || (mode == "open_lattice" && !pattern_is_3d(p)));
    if (flat) linear_extrude(t) offset(delta=0.29) offset(delta=-0.29) difference() {
        pattern_panel_2d(p, plan, border=border) difference() { offset(delta=-0.05) polygon(pts); if (holes) children(); }
        mount_area();
    }
    else pattern_panel(mode, p, plan, t=t, depth=depth, border=border, lining_t=lining_t)
        difference() {
            offset(delta=-0.05) polygon(pts);
            if (holes) children();
            if (has_m) offset(delta=-0.3) mount_area();                 // the pattern stops at the mounting zone ...
        }
    if (holes && frame > 0) linear_extrude(t) intersection() {
        offset(delta=-0.05) polygon(pts);
        difference() { offset(delta=frame) children(); children(); }
    }
    // ... which is solid floor (rounded, as far as the pattern openings it touches), thickened upwards with 45
    // degree edges where the floor is thinner than the sockets need; sockets from below
    if (has_m) difference() {
        union() {
            linear_extrude(t) intersection() { offset(delta=-0.05) polygon(pts); offset(delta=0.15) mount_area(); }   // overlaps the ribs a hair
            if (mount[8] > 0) for (g=mount[15]) translate(mount[3] + [g[0], 0]) hull() {
                translate([-g[1]/2, -mount[6]/2, t - 0.01]) linear_extrude(0.01) _container_rrect([g[1], mount[6]], mount[17]);
                translate([-g[1]/2 + mount[8], -mount[6]/2 + mount[8], t + mount[8] - 0.01]) linear_extrude(0.01)
                    _container_rrect([g[1] - 2*mount[8], mount[6] - 2*mount[8]], max(0, mount[17] - mount[8]));
            }
        }
        for (g=mount[15]) translate([mount[3][0], 0, 0]) attach_sockets(mount[0], mount[1], g[2], attach_y(mount[3][1]));
    }
}
function container_plan(pts) = let(bb = shell_bounds(pts)) [2*max(abs(bb[0][0]), abs(bb[1][0])) + 2, 2*max(abs(bb[0][1]), abs(bb[1][1])) + 2];

// ---------- ridge ----------
// A rounded ridge standing on z = 0, centred on the origin, running along Y: a saddle that an item rests on or
// is centred by (the bridge of a pair of glasses, a bottle neck, a cable). It only ever rises from the floor:
// nothing reaches below z = 0, however wide and low it is.
//   w = width of the rounded top, foot = width on the floor, h = height, len = length on the floor (along Y)
//   run = [front, back]: how far the top is set in from the foot at the -Y and +Y end (0 = vertical face, more =
//         a gentler slope, so things slide over the ridge instead of catching behind it)
//   crown = 0..1: 0 = the top is a straight bar, 1 = fully domed along Y
module container_ridge(w=13, foot=24, h=26, len=12, run=[2, 6], crown=0.5) {
    r = min(w/2, h);                                       // top radius, never more than the height
    top = max(0.02, len - run[0] - run[1]);                // length of the top
    yc = (run[0] - run[1])/2;                              // the top sits towards the steeper end
    intersection() {
        hull() {
            translate([-max(foot, w)/2, -len/2, 0]) cube([max(foot, w), len, 0.01]);
            translate([0, yc, h - r]) rotate([90, 0, 0]) cylinder(r=r, h=max(0.02, top*(1 - crown)), center=true, $fn=48);
            if (crown > 0) translate([0, yc, h - r]) scale([1, max(0.02, top/2)/r, 1]) sphere(r=r, $fn=48);
        }
        translate([-max(foot, w), -len, 0]) cube([2*max(foot, w), 2*len, h + 1]);     // nothing below the floor
    }
}

// ---------- lid ledge ----------
// ring inside the walls with its top at z, `w` wide, growing out of the wall at 45 degrees (prints without support)
module container_ledge(pts, wall_t, z, w=1.6, steps=4) {
    for (k=[0:steps-1]) translate([0, 0, z - w*(k + 1)/steps]) linear_extrude(w/steps + 0.01) difference() {
        offset(delta=-wall_t + 0.1) polygon(pts);
        offset(delta=-wall_t - w*(steps - k)/steps) polygon(pts);
    }
}

// ---------- compartments ----------
// Divider walls that split the inside into compartments. The layout is a list of groups: rows (front to back)
// that are each split into compartments from left to right, or with order = "columns", columns (left to right)
// each split from front to back. Sizes are relative weights (percentages or any numbers): [[33, 33, 33], [50, 50],
// [100]] = a row of three, a row of two and one long compartment. The sizes are the compartments' own inside
// sizes: the divider thickness is taken off before sharing out the room.
//
//   g = container_layout(text, rows, cols, sizes_text);                 // from Customizer fields (see below)
//   grid = container_grid(pts, wall_t, g[0], g[1], order, divider_t);
//   container_walls(..., plain=container_grid_plain(pts, grid, post));  // solid joints in the outer walls
//   container_dividers(pts, grid, divider_t, h, hf, [px, mode_x], [py, mode_y], bands, ...);
//   grid[2] = notes ("" or what was changed), grid[3] = [smallest compartment x, y]
//
// Dividers along x (between rows) and along y (between columns) can carry different patterns (match them to the
// front / back and the side walls). They follow the rim height function hf (slopes, waves); lower them with an
// hf of their own. Their ends reach into the middle of the outer wall, where a plain joint keeps the pattern
// clear; a solid strip under each divider keeps a patterned floor closed under it.
CONTAINER_MIN_CELL = 8;      // narrowest compartment (mm); a layout that would go below it is thinned out
CONTAINER_DIV_FOOT = 2;      // solid floor strip on each side of a divider
// layout from text: "33,33,33 / 50,50 / 100" = one group per row (or column) with the compartments' sizes;
// empty = a plain grid of `rows` x `cols`. sizes_text = the rows' (columns') own sizes, empty = equal.
// Returns [groups, sizes, note]; weights of 0 or less are dropped.
function container_layout(text, rows=1, cols=1, sizes_text="") = let(
    g0 = [for (g=str_groups(text)) let(v = [for (x=g) if (x > 0) x]) if (len(v) > 0) v],
    groups = len(g0) > 0 ? g0 : [for (i=[1:1:max(1, rows)]) [for (j=[1:1:max(1, cols)]) 1]],
    s0 = [for (x=str_nums(sizes_text)) if (x > 0) x],
    sizes = len(s0) == len(groups) ? s0 : [for (g=groups) 1],
    off = [for (v=concat(len(g0) > 0 ? g0 : [], len(s0) == len(groups) ? [s0] : [])) let(t = v*[for (x=v) 1]) if (abs(t - 100) > 1.5 && len(v) > 1) 1])
    [groups, sizes, str(
        len(s0) > 0 && len(s0) != len(groups) ? str("compartments: ", len(s0), " row/column sizes given for ", len(groups), " rows/columns, using equal sizes") : "",
        len(s0) > 0 && len(s0) != len(groups) && len(off) > 0 ? "; " : "",
        len(off) > 0 ? "compartments: sizes that do not add up to 100 are scaled to fill the box" : "")];
// cells of span [a, b] for weights w with dividers t thick between them: [[start, end], ...]
function _ctr_cum(v, k) = k <= 0 ? 0 : _ctr_cum(v, k - 1) + v[k - 1];
function container_split(a, b, w, t) = let(n = len(w), s = w*[for (x=w) 1], avail = b - a - (n - 1)*t)
    [for (k=[0:1:n - 1]) let(c0 = a + avail*_ctr_cum(w, k)/s + k*t) [c0, c0 + avail*w[k]/s]];
// keep the groups and their compartments to what fits CONTAINER_MIN_CELL (the last ones are dropped)
function _ctr_fit(w, span, t) = len(w) <= 1 || (span - (len(w) - 1)*t)*min(w)/(w*[for (x=w) 1]) >= CONTAINER_MIN_CELL - 0.01 ? w
    : _ctr_fit([for (i=[0:1:len(w) - 2]) w[i]], span, t);
// where the line c + l*d leaves the outline: [l backwards (< 0), l forwards (> 0), cos of the angle at each wall]
function _ctr_hits(pts, c, d) = let(n = len(pts),
    h = [for (i=[0:n-1]) let(A = pts[i], B = pts[(i+1)%n], e = B - A, den = d[0]*e[1] - d[1]*e[0]) if (abs(den) > 1e-9)
        let(w = A - c, l = (w[0]*e[1] - w[1]*e[0])/den, m = (w[0]*d[1] - w[1]*d[0])/den) if (m >= -1e-6 && m <= 1 + 1e-6)
        [l, abs(d*[e[1], -e[0]])/norm(e)]],
    neg = [for (x=h) if (x[0] < 0) x], pos = [for (x=h) if (x[0] > 0) x],
    a = [for (x=neg) if (x[0] == max([for (y=neg) y[0]])) x][0], b = [for (x=pos) if (x[0] == min([for (y=pos) y[0]])) x][0])
    [a, b];
// how far in from the outer face (along the divider) its end must stop: the centre in the middle of the wall,
// both corners inside the outer face
function _ctr_inset(wall_t, t, cs) = let(c = max(0.5, cs), tn = sqrt(1 - c*c)/c) (wall_t/2 + t/2*tn)/c;
// The grid: [cells, dividers, notes, [smallest x, smallest y]]
//   cells    = [[x0, y0], [x1, y1]] inside each compartment
//   dividers = [A, B, axis ("x" = runs along x), junctions (distances from A where other dividers meet it), ends
//               in the outer wall [at A, at B]]
function container_grid(pts, wall_t, groups, sizes, order="rows", t=2) = let(
    bb = shell_bounds(pts), lo = bb[0] + [wall_t, wall_t], hi = bb[1] - [wall_t, wall_t],
    ax = order == "columns" ? 0 : 1, bx = 1 - ax,                       // groups are stacked along ax, split along bx
    P = function(a, b) ax == 1 ? [b, a] : [a, b],
    n0 = len(groups),
    sz = _ctr_fit(sizes, hi[ax] - lo[ax], t), n = len(sz),
    gr = [for (k=[0:1:n - 1]) _ctr_fit(groups[k], hi[bx] - lo[bx], t)],
    prim = container_split(lo[ax], hi[ax], sz, t),
    sec = [for (k=[0:1:n - 1]) container_split(lo[bx], hi[bx], gr[k], t)],
    cells = [for (k=[0:1:n - 1]) for (c=sec[k]) let(p0 = P(prim[k][0], c[0]), p1 = P(prim[k][1], c[1])) [p0, p1]],
    // dividers between groups: across the whole box, ends found on the outline
    mains = [for (k=[1:1:n - 1]) let(a = prim[k][0] - t/2, c = P(a, (lo[bx] + hi[bx])/2), d = P(0, 1), h = _ctr_hits(pts, c, d),
        A = c + d*(h[0][0] + _ctr_inset(wall_t, t, h[0][1])), B = c + d*(h[1][0] - _ctr_inset(wall_t, t, h[1][1])),
        js = [for (kk=[k - 1, k]) for (j=[1:1:len(sec[kk]) - 1]) (sec[kk][j][0] - t/2) - (c + d*(h[0][0] + _ctr_inset(wall_t, t, h[0][1])))[bx]])
        [A, B, ax == 1 ? "x" : "y", js, [true, true]]],
    // dividers inside a group: from divider to divider, or into the outer wall at the first and last group
    cross = [for (k=[0:1:n - 1]) for (j=[1:1:len(sec[k]) - 1]) let(b = sec[k][j][0] - t/2, c = P((prim[k][0] + prim[k][1])/2, b), d = P(1, 0),
        h = _ctr_hits(pts, c, d),
        a0 = k == 0 ? (c + d*(h[0][0] + _ctr_inset(wall_t, t, h[0][1])))[ax] : prim[k][0] - t/2,
        a1 = k == n - 1 ? (c + d*(h[1][0] - _ctr_inset(wall_t, t, h[1][1])))[ax] : prim[k][1] + t/2)
        [P(a0, b), P(a1, b), ax == 1 ? "y" : "x", [], [k == 0, k == n - 1]]],
    small = [min([for (c=cells) c[1][0] - c[0][0]]), min([for (c=cells) c[1][1] - c[0][1]])],
    cut = n < n0 || len([for (k=[0:1:n - 1]) if (len(gr[k]) < len(groups[k])) 1]) > 0)
    [cells, concat(mains, cross),
     cut ? str("compartments: fewer than asked, each needs at least ", CONTAINER_MIN_CELL, " mm inside") : "", small];
// plain (pattern-free) joints in the outer walls where the dividers meet them: pass as `plain` to container_walls
function container_grid_plain(pts, grid, t=2, post=3) = [for (dv=grid[1]) for (e=[0, 1]) if (dv[4][e])
    [container_u(pts, dv[e] + (dv[e] - dv[1 - e])/norm(dv[e] - dv[1 - e])*t), -1, t + 2*post, 1e4]];
// One divider wall from A to B (plan points), t thick, centred on the line. hf = top height function (plan point),
// h = reference height (the highest point), p / mode = pattern, border = [ends, bottom, top] plain bands,
// junctions = distances from A where other dividers meet it (kept plain), notch = [depth, width]: a finger notch
// in the middle of its top edge.
module container_divider(A, B, t, h, hf, p, mode="solid", border=[3, 4, 4], depth=0.8, lining_t=0.6, junctions=[], notch=[0, 30]) {
    L = norm(B - A); d = (B - A)/L; n = [d[1], -d[0]];
    q = [A + n*t/2, B + n*t/2];                                          // shell_wrap builds on the inner side of the line
    hn = function(x) is_undef(notch) || notch[0] <= 0 ? 0 : shell_rim_dip([(x - A)*d - L/2, -50], [L, 100], notch[0], notch[1], 0, "front");
    hfd = function(x) hf(x) - hn(x);
    jp = [for (s=junctions) [s - L, -1, t + 2*border[0], 1e4]];         // loop frame of a two-point outline
    container_wall(q, 0, 0, t, h, hfd, p, mode, border, depth, lining_t, 0, plain=jp, fit=false);
}
// all dividers of a grid. specs = [[pattern, mode] for dividers along x, [pattern, mode] along y]; bands = [bottom,
// top]; post = plain band at their ends and joints; floor_t = floor thickness (a solid strip under each divider)
// mount = the container_mount() spec: a mount under the floor keeps its sockets clear of the dividers
module container_dividers(pts, grid, t, h, hf, specs, bands=[4, 4], post=3, depth=0.8, lining_t=0.6, notch=[0, 30], floor_t=2, mount) {
    difference() {
        _container_dividers(grid, t, h, hf, specs, bands, post, depth, lining_t, notch, floor_t);
        if (!is_undef(mount) && mount[16] == "bottom") for (g=mount[15])
            translate([mount[3][0], 0, 0]) attach_sockets(mount[0], mount[1], g[2], attach_y(mount[3][1]));
    }
}
module _container_dividers(grid, t, h, hf, specs, bands, post, depth, lining_t, notch, floor_t) {
    for (dv=grid[1]) {
        s = dv[2] == "x" ? specs[0] : specs[1];
        container_divider(dv[0], dv[1], t, h, hf, s[0], s[1], [post, bands[0], bands[1]], depth, lining_t, dv[3], notch);
        L = norm(dv[1] - dv[0]);
        if (floor_t > 0) translate(dv[0]) rotate(atan2(dv[1][1] - dv[0][1], dv[1][0] - dv[0][0]))
            translate([0, -t/2 - CONTAINER_DIV_FOOT, 0]) cube([L, t + 2*CONTAINER_DIV_FOOT, floor_t]);
    }
}

// ---------- mounting ----------
// The snap-in attachment plates (attach.scad) need a socket ATTACH_T deep plus ATTACH_BACK of closed wall behind
// it (attach_host_t() = 5.2 mm), usually more than a wall is thick. So the back wall (the straight wall at the
// largest y) gets a solid zone that is part of the wall itself: the pattern stops at it and joins it. The zone is
// flush with the wall's INSIDE face (nothing stands into the container, its content keeps all its room) and uses
// the wall's own thickness; only what is missing (CONTAINER_BOSS_T - t) grows OUTWARDS, with 45 degree edges all
// round (a flat bottom where it stands on the floor), so it prints upright without support. The sockets are cut
// into it from behind and the plates sit flush with its outer face. Every plate type uses the same socket, so the
// plates stay interchangeable. If the rim band or the base band is close, the solid area of the wall runs on into
// it (following a sloped or wavy rim) instead of leaving a strip of pattern.
// Plates that sit close together share one zone; further apart, each gets its own and the pattern continues between.
//
//   m = container_mount(pts, attach_type, attach_size, attach_count, rim, wall_t, [bottom band, rim band]);
//   attach_note(container_mount_note(m, attach_type, attach_size, attach_count));   // warns if it had to be reduced or left out
//   container_walls(..., mount=m);                       // or container_wall(..., mount=m) for every run
//   container_floor(..., mount=m);                       // builds it instead when the type mounts under the floor
//   container_attach(part, m, attach_opts(), 0, h_top, attach_joint);     // plates, track / fin, ball joint parts
//   parts rows: each container_attach_rows(attach_type, m, attach_joint)
CONTAINER_BOSS_T = attach_host_t();   // wall thickness in the mounting zone: socket + closed back (5.2 mm)
CONTAINER_ZONE_M = 4;        // default margin: solid wall around the sockets (corners rounded by the same)
CONTAINER_MERGE  = 10;       // a strip of pattern narrower than this between the zone and a band is made solid too

// mount spec: [type, size, xs, back centre [x, y] (outer face of the wall), z0, total width, zone height, floating,
//              protrusion (how far the zone stands out behind the wall), t,
//              straight back length, centre x offset, lowest rim over the zones, merge up, merge down,
//              zones [[centre x offset, width, its plates' x], ...], face ("back" / "bottom"), margin used, margin asked]
// (undef for type "none"). hf = rim height function, t = wall thickness, bands = [bottom, top] plain bands.
// face = "back" (sockets in the straight back wall), "bottom" (under the floor) or "auto" (the type's own face:
// the fin under the floor, everything else on the back; the fin always goes under the floor).
// margin = solid wall around the sockets (mm): the zone is the sockets grown by it, with corners rounded by it;
// on the back it is at least the pad's protrusion, so the pad's 45 degree edges stay clear of the sockets.
// The mount is fitted to the container: if the plates asked for do not fit, fewer plates and then the next
// smaller plate size are tried; if nothing fits there is no mount (undef). container_mount_note() says what was
// changed, so a project can warn instead of stopping:  attach_note(container_mount_note(m, type, size, count, face));
function container_face(type, face="auto") = type == "fin" || face == "auto" || is_undef(face) ? attach_face(type) : face;
function container_mount(pts, type, size, count, hf, t, bands=[4, 4], floor_t=2, face="auto", margin=CONTAINER_ZONE_M) =
    type == "none" ? undef : _container_mount_fit(pts, type, size, count, count, hf, t, bands, floor_t, container_face(type, face), margin);
function _container_mount_fit(pts, type, size, count, count0, hf, t, bands, floor_t, face, margin) =
    let(m = _container_mount_try(pts, type, size, count, hf, t, bands, floor_t, face, margin))
    container_mount_problem(m) == "" ? m :
    count > 1 ? _container_mount_fit(pts, type, size, count - 1, count0, hf, t, bands, floor_t, face, margin) :
    attach_smaller(size) != "" ? _container_mount_fit(pts, type, attach_smaller(size), count0, count0, hf, t, bands, floor_t, face, margin) : undef;
function container_mount_note(m, type, size, count, face="auto") = let(f = container_face(type, face))
    type == "none" ? "" :
    is_undef(m) ? str("mounting left out: not even one S plate fits this ", f == "bottom" ? "floor" : "back wall",
                      f == "bottom" ? " (it needs about 38 x 41 mm of floor inside the walls)"
                                    : " (it needs about 41 mm of height and 38 mm of straight width: raise the back or the height)") :
    str(type == "fin" && face == "back" ? str("mounting: the fin always goes under the floor", m[1] != size || len(m[2]) < count || m[17] > m[18] + 0.01 ? "; " : "") : "",
        m[1] != size ? str("mounting: plate size reduced from ", size, " to ", m[1], ", ", len(m[2]), " plate(s), to fit the ", m[16] == "bottom" ? "floor" : "back wall") :
        len(m[2]) < count ? str("mounting: ", len(m[2]), " plate(s) instead of ", count, " fit the ", m[16] == "bottom" ? "floor" : "back wall") : "",
        m[17] > m[18] + 0.01 ? str(m[1] != size || len(m[2]) < count ? "; " : "", "mounting: margin ", m[18], " mm raised to ", m[17], " mm for the pad's 45 degree edges") : "");
function _container_mount_try(pts, type, size, count, hf, t, bands, floor_t, face, margin) =
    face == "bottom" ? _container_mount_bottom(pts, type, size, count, t, floor_t, margin) : let(
    bb = shell_bounds(pts), yb = bb[1][1],
    bx = [for (q=pts) if (q[1] > yb - 0.01) q[0]],                      // the points of the straight back wall
    len = max(bx) - min(bx), cx = (max(bx) + min(bx))/2,
    prot = max(0, CONTAINER_BOSS_T - t),
    mg = max(margin, prot, 1),                                         // the pad's edges need at least its protrusion
    sw = attach_socket_w(size), sl = attach_socket_len(size),
    xs = attach_xs(count, max(1, len - sw - 2*mg)/0.6, type, size=size),   // attach_xs spreads over 60% of its span
    xm = (max(xs) + min(xs))/2, zw = max(xs) - min(xs) + sw + 2*mg,
    hmin = min([for (i=[0:8]) hf([cx + xm + (i/8 - 0.5)*zw, yb - 0.01])]),
    zh0 = sl + 2*mg,
    z_mid = max(0, min(hmin - zh0, (hmin - zh0)/2)),                   // centred on the wall ...
    floating = z_mid - prot > bands[0] + 1,                            // ... unless that leaves it close to the floor
    zh = zh0 + (floating ? prot : 0),                                  // room for the pad's 45 degree underside
    z0 = floating ? max(0, min(hmin - zh, (hmin - zh)/2)) : 0,
    // plates close together share one zone; plates further apart get a zone each, with pattern between them
    gw = sw + 2*mg,
    apart = len(xs) > 1 && xs[1] - xs[0] - gw >= CONTAINER_MERGE,
    groups = apart ? [for (x=xs) [x, gw, [x]]] : [[xm, zw, xs]])
    zw > len + 0.01 ? _container_mount_curved(pts, type, size, count, hf, t, bands, margin) :   // no straight back for it: a pad on the curve
    [type, size, xs, [cx, yb], z0, zw, zh, floating, prot, t, len, xm, hmin,
     hmin - bands[1] - (z0 + zh) < CONTAINER_MERGE, floating && z0 - bands[0] < CONTAINER_MERGE, groups, "back", mg, margin];
// A back wall that is curved (an oval or round box, corners rounder than the plates are wide): the sockets go into
// a pad (attach_pad in attach.scad) whose flat face stands just far enough behind the wall's highest point for the
// socket and its closed back, with a 45 degree skirt down to the curve. The wall under it stays solid; the pattern
// stops round its footprint. Same layout as above, with [5] = footprint width, [10] = room in x, [17] = margin
// round the sockets on the face, and [19] = [plate centre z, face plane y, face lo, face hi (pad frame), pad reach,
// flat bottom].
function container_top_y(pts, x) = let(n = len(pts), ys = [for (i=[0:n-1]) let(a = pts[i], b = pts[(i+1)%n])
    if ((a[0] - x)*(b[0] - x) <= 0 && a[0] != b[0]) a[1] + (b[1] - a[1])*(x - a[0])/(b[0] - a[0])]) len(ys) == 0 ? -1e4 : max(ys);
function container_pad_drop(pts, cx, P) = function(x, y) P - container_top_y(pts, cx + x);
function _container_mount_curved(pts, type, size, count, hf, t, bands, margin) = let(
    bb = shell_bounds(pts), yb = bb[1][1],
    bx = [for (q=pts) if (q[1] > yb - 0.01) q[0]], cx = (max(bx) + min(bx))/2,
    ins = shell_inset_pts(pts, t),
    fm = max(1, margin - max(0, CONTAINER_BOSS_T - t)),                 // margin round the sockets on the face
    sw = attach_socket_w(size), sl = attach_socket_len(size), l = attach_dims(size)[1],
    xs = attach_xs(count, (count*(sw + 6) + 6)/0.6, type, size=size),   // close together: the curve falls away fast
    xm = (max(xs) + min(xs))/2, F = max(xs) - min(xs) + sw + 2*fm,
    P = max(max([for (i=[0:8]) container_top_y(pts, cx + xm + (i/8 - 0.5)*F)]),
            max([for (i=[0:8]) container_top_y(ins, cx + xm + (i/8 - 0.5)*(F - 2*fm))]) + CONTAINER_BOSS_T),
    drop = container_pad_drop(pts, cx, P),
    lo = [xm - F/2, -l/2 - ATTACH_NOTCH_ - fm], hi = [xm + F/2, l/2 + fm],   // face, plate centre at y = 0
    D = attach_pad_reach(lo, hi, drop),
    ring = attach_pad_ring(lo, hi, drop),
    rx = [for (q=ring) q[0]], fw = max(rx) - min(rx),
    hmin = min([for (i=[0:8]) hf([cx + min(rx) + i/8*fw, yb - 0.01])]),
    Fh = sl + 2*fm,
    z_mid = max(0, (hmin - Fh - 2*D)/2),                               // footprint centred on the wall ...
    floating = z_mid > bands[0] + 1,                                   // ... unless that leaves it close to the floor
    z0 = floating ? z_mid : 0, zh = Fh + (floating ? 2*D : D),
    mz = z0 + (floating ? D : 0) + fm + ATTACH_NOTCH_ + l/2,
    uw = abs(container_u(pts, [cx + max(rx), container_top_y(pts, cx + max(rx))]) - container_u(pts, [cx + min(rx), container_top_y(pts, cx + min(rx))])))
    [type, size, xs, [cx, yb], z0, D >= 1e3 ? 1e4 : fw, zh, floating, P - yb, t, bb[1][0] - bb[0][0] - 2*t, xm, hmin,
     hmin - bands[1] - (z0 + zh) < CONTAINER_MERGE, floating && z0 - bands[0] < CONTAINER_MERGE, [[xm, uw + 2, xs]], "back", fm, margin,
     [mz, P, lo, hi, D, !floating]];
function container_mount_curved(m) = !is_undef(m) && len(m) > 19;
// The same under the floor (face = "bottom"): the zone is in the floor, in the middle of the plan, the floor is
// as thick as the sockets need (container_mount_floor) and the sockets open downwards.
// Same layout; [3] = plan centre, [9] = floor thickness, [10] / [12] = room inside the walls in x / y.
function _container_mount_bottom(pts, type, size, count, t, floor_t, margin) = let(
    bb = shell_bounds(pts), c = (bb[0] + bb[1])/2,
    room = bb[1] - bb[0] - 2*[t + 2, t + 2],
    mg = max(margin, 1),
    sw = attach_socket_w(size), sl = attach_socket_len(size),
    xs = attach_xs(count, max(1, room[0] - sw - 2*mg)/0.6, type, size=size),
    xm = (max(xs) + min(xs))/2, zw = max(xs) - min(xs) + sw + 2*mg, gw = sw + 2*mg,
    apart = len(xs) > 1 && xs[1] - xs[0] - gw >= CONTAINER_MERGE)
    [type, size, xs, c, 0, zw, sl + 2*mg, false, max(0, CONTAINER_BOSS_T - floor_t), floor_t, room[0], xm, room[1],
     false, false, apart ? [for (x=xs) [x, gw, [x]]] : [[xm, zw, xs]], "bottom", mg, margin];

function container_mount_count(m) = is_undef(m) ? 0 : len(m[2]);
// "" if the mount fits, otherwise what is wrong
function container_mount_problem(m) = is_undef(m) ? "" :
    m[16] == "bottom" ? (m[5] > m[10] + 0.01 || m[6] > m[12] + 0.01 ? str("mounting under the floor: ", len(m[2]), " plate(s) of size ", m[1], " need ", m[5], " x ", m[6],
        " mm of floor inside the walls, there is ", m[10], " x ", m[12], " mm.") : "") :
    m[12] < m[6] - 0.01 ? str("mounting: the back wall is ", m[12], " mm high at its lowest point, the ", m[1], " plate needs ", m[6], " mm. Use a smaller plate or a higher back.") :
    m[5] > m[10] + 0.01 ? str("mounting: ", len(m[2]), " plate(s) of size ", m[1], " need ", m[5], " mm of straight back wall, there is ", m[10], " mm.") : "";
// height of the plate centres above the floor plane
function container_mount_z(m) = container_mount_curved(m) ? m[19][0] : m[4] + (m[7] ? m[8] : 0) + m[17] + ATTACH_NOTCH_ + attach_dims(m[1])[1]/2;
ATTACH_NOTCH_ = attach_socket_len("S") - attach_dims("S")[1];          // pry notch below a plate
// the zones and the plain (pattern-free) areas of the wall, in the strip frame (mx = strip x of the mount's middle;
// along the back wall the strip's x runs against the plates' x)
function _container_mount_zones(m, mx) = [for (g=m[15]) [mx - (g[0] - m[11]), m[4], g[1], m[6], m[17]]];   // rounded by the margin
function _container_mount_plain(m, mx, h) = [for (z=_container_mount_zones(m, mx)) each concat(
    [[z[0], z[1] - 2, z[2] + 4, z[3] + 4, z[4] + 2]],
    m[13] ? [[z[0], z[1], z[2] + 4, 2*h]] : [],                        // on up to the rim
    m[14] ? [[z[0], -h, z[2] + 4, z[1] + h + 1]] : [])];               // on down to the floor
// The thick parts, built in the strip frame of their facet (z = 0 inside face, z = t outside face). The zone is
// flush with the inside face; the thickness the sockets need beyond the wall (c = m[8]) stands out behind it as a
// pad with 45 degree edges (flat at the bottom when the zone stands on the floor). The sockets are cut in from
// the pad's outer face, leaving ATTACH_BACK of closed wall on the inside.
module _container_mount_block(m, mx, t, h) {
    for (g=m[15]) {
        gx = mx - (g[0] - m[11]); w = g[1]; r = m[17];
        c = m[8] + (is_undef($pat_shrink) ? 0 : $pat_shrink);            // shell_wrap pulls some facets in a hair: the pad face stays on the plane
        inside = is_undef($pat_window) || abs($pat_window[0][0] - gx) < $pat_window[1][0]/2;    // only on the facet that holds it
        if (inside) translate([gx, 0, t + c]) rotate([0, 180, 0]) difference() {             // now z = 0 is the pad's outer face, +z into the container
            union() {                                                                         // rounded by the margin
                translate([-w/2, m[4] - h/2, c - 0.01]) linear_extrude(t + 0.01) _container_rrect([w, m[6]], r);   // the wall itself, solid
                if (c > 0) hull() {
                    translate([-w/2, m[4] - h/2, c - 0.01]) linear_extrude(0.01) _container_rrect([w, m[6]], r);
                    translate([-w/2 + c, m[4] - h/2 + (m[7] ? c : 0), 0]) linear_extrude(0.01)
                        _container_rrect([w - 2*c, m[6] - c - (m[7] ? c : 0)], max(0, r - c));
                }
            }
            attach_sockets(m[0], m[1], [for (x=g[2]) x - g[0]], container_mount_z(m) - h/2);
        }
    }
}
// The pad of a curved back mount with its sockets cut through it and into the wall (world frame). pad = false:
// only the sockets (to cut them from the wall). The pad keeps out of the container's inside.
module _container_mount_pad(m, pts, t) {
    c = m[19]; cx = m[3][0];
    difference() {
        translate([cx, c[1], c[0]]) rotate([90, 0, 0])
            attach_pad(c[2], c[3], container_pad_drop(pts, cx, c[1]), deep=t + 1, flat_bottom=c[5]);
        translate([0, 0, -1]) linear_extrude(1e3) offset(delta=-t) polygon(pts);
        _container_mount_sockets(m);
    }
}
module _container_mount_sockets(m) {
    translate([m[3][0], m[19][1], 0]) rotate([90, 0, 0]) attach_sockets(m[0], m[1], m[2], m[19][0]);
}
// ---------- mounting on an upright round host ----------
// For a host that is round (or any convex outline) all the way up, with no back wall: a pot, a tube, a jar holder.
// The sockets go into a pad (attach_pad) on the host's side, facing direction `a` (degrees, 90 = +Y), between the
// heights z_lo and z_hi. outer / inner = function(z) -> the host's outer / inner outline (points) at height z, so a
// tapered host works too. The face stands just behind the outline's furthest point plus what the socket needs,
// side = the skirt angle on the left and right (steeper fits a narrower host). align = "centre" or "top" of the
// room. Fitted like container_mount(): fewer plates, then a smaller size, then undef.
// spec: [type, size, xs, a, face plane P (from the axis), plate centre z, face lo, face hi (pad frame), reach,
//        footprint width, footprint z range [bottom, top], side]
function _cr_rot(pts, a) = [for (p=pts) [p[0]*sin(a) - p[1]*cos(a), p[0]*cos(a) + p[1]*sin(a)]];   // direction a -> +Y
function container_round_drop(outer, a, P, mz) = function(x, y) P - container_top_y(_cr_rot(outer(mz + y), a), x);
function container_round_mount(outer, inner, a, type, size, count, z_lo, z_hi, margin=CONTAINER_ZONE_M, side=45, align="centre") =
    type == "none" ? undef : _cr_fit(outer, inner, a, type, size, count, count, z_lo, z_hi, margin, side, align);
function _cr_fit(outer, inner, a, type, size, count, count0, z_lo, z_hi, margin, side, align) =
    let(m = _cr_try(outer, inner, a, type, size, count, z_lo, z_hi, margin, side, align))
    !is_undef(m) ? m :
    count > 1 ? _cr_fit(outer, inner, a, type, size, count - 1, count0, z_lo, z_hi, margin, side, align) :
    attach_smaller(size) != "" ? _cr_fit(outer, inner, a, type, attach_smaller(size), count0, count0, z_lo, z_hi, margin, side, align) : undef;
function _cr_try(outer, inner, a, type, size, count, z_lo, z_hi, margin, side, align) = let(
    t = norm(outer(z_lo)[0]) - norm(inner(z_lo)[0]),                    // wall thickness (about)
    fm = max(1, margin - max(0, CONTAINER_BOSS_T - t)),                 // margin round the sockets on the face
    sw = attach_socket_w(size), l = attach_dims(size)[1],
    xs = attach_xs(count, (count*(sw + 6) + 6)/0.6, type, size=size),
    xm = (max(xs) + min(xs))/2, F = max(xs) - min(xs) + sw + 2*fm,
    lo = [xm - F/2, -l/2 - ATTACH_NOTCH_ - fm], hi = [xm + F/2, l/2 + fm],
    mz0 = align == "top" ? z_hi - hi[1] - 1 : (z_lo + z_hi)/2 - (lo[1] + hi[1])/2,
    mz = _cr_settle(outer, a, lo, hi, side, align, z_lo, z_hi, mz0, 3),
    zs = [mz + lo[1], mz, mz + hi[1]],
    P = max(max([for (z=zs, i=[0:8]) container_top_y(_cr_rot(outer(z), a), lo[0] + i/8*F)]),
            max([for (z=zs, i=[0:8]) container_top_y(_cr_rot(inner(z), a), lo[0] + fm + i/8*(F - 2*fm))]) + CONTAINER_BOSS_T),
    drop = container_round_drop(outer, a, P, mz),
    ring = attach_pad_ring(lo, hi, drop, side=side),
    D = max([for (q=ring) q[2]]), ry = [for (q=ring) q[1]], rx = [for (q=ring) q[0]],
    fz = [mz + min(ry), mz + max(ry)])
    D >= 1e3 || fz[0] < z_lo - 0.01 || fz[1] > z_hi + 0.01 ? undef :
    [type, size, xs, a, P, mz, lo, hi, D, max(rx) - min(rx), fz, side];
// the skirt's reach depends on the height for a tapered host: place, measure, place again
function _cr_settle(outer, a, lo, hi, side, align, z_lo, z_hi, mz, k) = k <= 0 ? mz : let(
    P = max([for (z=[mz + lo[1], mz + hi[1]], i=[0:8]) container_top_y(_cr_rot(outer(z), a), lo[0] + i/8*(hi[0] - lo[0]))]) + 3,
    ry = [for (q=attach_pad_ring(lo, hi, container_round_drop(outer, a, P, mz), side=side)) q[1]],
    mz1 = align == "top" ? z_hi - max(ry) - 0.5 : (z_lo + z_hi)/2 - (min(ry) + max(ry))/2)
    _cr_settle(outer, a, lo, hi, side, align, z_lo, z_hi, mz1, k - 1);
function container_round_note(m, type, size, count) = type == "none" ? "" :
    is_undef(m) ? "mounting left out: not even one S plate fits this side of the host (too low, or curved too tightly)" :
    m[1] != size ? str("mounting: plate size reduced from ", size, " to ", m[1], ", ", len(m[2]), " plate(s), to fit") :
    len(m[2]) < count ? str("mounting: ", len(m[2]), " plate(s) instead of ", count, " fit") : "";
// the frame of the plates (attach host frame) in the world
module container_round_frame(m) { rotate(m[3] - 90) translate([0, m[4], m[5]]) rotate([90, 0, 0]) children(); }
// the pad, cut back to the host's outside (child: the host's inside, world frame) and with its sockets
module container_round_pad(m, outer, deep=3) {
    difference() {
        container_round_frame(m) attach_pad(m[6], m[7], container_round_drop(outer, m[3], m[4], m[5]), deep=deep, side=m[11]);
        children();
        container_round_sockets(m);
    }
}
// the sockets alone, to cut them from the host's wall as well
module container_round_sockets(m) { container_round_frame(m) attach_sockets(m[0], m[1], m[2], 0); }
// plates, track, joints: like container_attach()
module container_round_attach(part, m, opts, z_bottom=0, z_top=100, joint="none") {
    if (!is_undef(m)) container_round_frame(m) attach_all(part, m[0], m[1], m[2], 0, opts, z_bottom - m[5], z_top - m[5], joint);
}
function container_round_rows(type, m, joint="none", opts=undef) =
    attach_rows(is_undef(m) ? "none" : type, is_undef(m) ? 0 : len(m[2]), joint, is_undef(m) ? [0, 40, 0] : 40*[cos(m[3]), sin(m[3]), 0], frame="back", opts=opts);
// Print settings of a round mount in part `id`, printed upright, for the `print_settings` table: container_mount_print()
// for container_round_mount(). Boxes are upright in x / y, so at oblique plate directions they are the box round the turned one.
//   print_settings = [ ["pot", ...], each container_round_print("pot", mount), ... ];
function container_round_print(id, m) = is_undef(m) ? [] : let(
    d = attach_dims(m[1]), a = m[3] - 90,
    box = function(x0, x1, y0, y1, z, h) let(q = [for (x=[x0, x1], y=[y0, y1]) [x*cos(a) - y*sin(a), x*sin(a) + y*cos(a)]],
        lo = [min([for (p=q) p[0]]), min([for (p=q) p[1]])], hi = [max([for (p=q) p[0]]), max([for (p=q) p[1]])]) [concat(lo, [z]), concat(hi - lo, [h])]) concat(
    [[id, "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
     concat([id, "modify"], box(m[6][0], m[7][0], m[4] - 2*CONTAINER_BOSS_T, m[4] + 1, m[5] + m[6][1], m[7][1] - m[6][1]), ["sparse_infill_density=100%"])],
    [for (x=m[2]) concat([id, "enforce"], box(x - d[0]/2, x + d[0]/2, m[4] - attach_depth(), m[4], m[5] + d[1]/2 - 1, 1.5))]);

// How thick a container's floor must be for a mount underneath (attach_face(type) == "bottom"): the whole floor
// gets that thickness, so it stays flat inside and the container still stands flat outside.
// How much deeper a container must be inside so that the pad of a back mount does not take room from its
// content, and how thick its floor must be for a mount underneath (the floor stays flat inside).
function container_mount_floor(type, floor_t, face="auto") = type != "none" && container_face(type, face) == "bottom" ? max(floor_t, CONTAINER_BOSS_T) : floor_t;
// Everything that hangs on the mount, seated: plates, slide track or fin, ball joint parts. `part` = the project's
// part variable: one line draws whichever of them is selected (see attach_all). z_bottom / z_top = lowest and
// highest point of the container (for roof plates).
module container_attach(part, m, opts, z_bottom=0, z_top=100, joint="none") {
    if (!is_undef(m)) {
        if (m[16] == "bottom") translate([m[3][0], 0, 0]) attach_all(part, m[0], m[1], m[2], attach_y(m[3][1]), opts, joint=joint);
        else translate([m[3][0], m[3][1] + m[8], container_mount_z(m)]) rotate([90, 0, 0])      // on the pad's outer face
            attach_all(part, m[0], m[1], m[2], 0, opts, z_bottom - container_mount_z(m), z_top - container_mount_z(m), joint);
    }
}
// Print settings of the mount in container part `id`, printed upright, for the `print_settings` table (docs/printing.md):
// solid infill in the mounting zone, support only under the socket ceilings (see attach_socket_print).
//   print_settings = [ ["box", ...], each container_mount_print("box", mount), ... ];
function container_mount_print(id, m) = is_undef(m) ? [] : let(
    d = attach_dims(m[1]), x0 = m[3][0] + m[11] - m[5]/2, back = m[16] == "back", yb = attach_y(m[3][1])) concat(
    [[id, "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
     back ? [id, "modify", [x0, m[3][1] - 2*m[9], m[4]], [m[5], 2*m[9] + m[8] + 1, m[6]], "sparse_infill_density=100%"]
          : [id, "modify", [x0, yb - m[6]/2, 0], [m[5], m[6], attach_host_t()], "sparse_infill_density=100%"]],
    [for (x=m[2]) back
        ? [id, "enforce", [m[3][0] + x - d[0]/2, m[3][1] + m[8] - attach_depth(), container_mount_z(m) + d[1]/2 - 1], [d[0], attach_depth(), 1.5]]
        : [id, "enforce", [m[3][0] + x - d[0]/2 + 1, yb - d[1]/2 + 1, attach_depth() - 1], [d[0] - 2, d[1] - 2, 1.5]]]);
// rows for the project's `parts` table:  parts = [ ..., each container_attach_rows(attach_type, m, attach_joint) ];
function container_attach_rows(type, m, joint="none", pull=[0, 40, 0], opts=undef) =
    attach_rows(is_undef(m) ? "none" : type, container_mount_count(m), joint, is_undef(m) || m[16] == "back" ? pull : [0, 0, -40],
                frame=is_undef(m) || m[16] == "back" ? "back" : "flat", opts=opts);
