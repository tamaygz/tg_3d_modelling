// Stacking: boxes of one outline stand on each other and cannot slide off. Three ways (STACK_STYLES):
//   foot   - the bottom steps in at 45 degrees (a hollow foot: the wall carries on round it, the floor stays at the
//            bottom) and drops into the box below, whose inner rim edge is chamfered into a seat for that step.
//            Outer size unchanged; like Gridfinity's stacking lip, but with the step on the box itself.
//   collar - a low collar round the rim, flaring out at 45 degrees, holds the flat bottom of the box above.
//            The bottom stays flat (floor patterns and plates under the floor keep working); the top is wider.
//   pegs   - pegs on posts in the top corners go into sockets in posts in the bottom corners.
// Every way prints without support. Clearance STACK_CLR per side (Gridfinity uses 0.25).
// Use:  use <../../lib/stack.scad>   (builds on shell.scad)
//
// Frame: as container.scad: the outline `pts` (counter-clockwise) is the outer face of the walls in plan, the
// floor's underside is z = 0 and the rim is flat at height h (stacking needs a flat rim).
//
//   st = stack_spec("foot", wall_t);              // or "collar" / "pegs", see its parameters
//   stack_box(st, pts, h, floor_t) box();         // box() = floor + walls + ...: adds / cuts what the style needs
//   stack_pitch(st, h)                            // how much higher each box above stands
//   stack_free(st, h)                             // highest point for anything inside (dividers, lid top)
//   stack_bands(st)                               // [bottom, top] plain wall the style builds on (give walls at least these bands)
//   stack_outside(st)                             // [bottom, top] heights of the outer wall face the style takes (labels keep off)
// Open walls: pass keep = [[e0, e1], ...] (the outline edges that stand) and the foot ring and collar follow only
// those; peg_keep = 4 booleans for the posts at the corners in the order of STACK_CORNERS.
use <shell.scad>

STACK_STYLES = ["none", "foot", "collar", "pegs"];
STACK_CORNERS = ["back_right", "back_left", "front_left", "front_right"];
STACK_CLR = 0.3;        // play per side
STACK_STEP = 0.2;       // 45 degree faces are built in steps of one print layer
STACK_GAP = 0.6;        // foot: flat land left on the rim of the box below (less STACK_STEP: the shadow line between two boxes)
STACK_LEAD = 0.6;       // foot: 45 degree lead-in round its lower edge (and no elephant's foot)
STACK_POST_HEAD = 1.6;  // pegs: height of the top post's cylinder above its 45 degree underside

// spec: [style, h, clearance, wall_t, collar_t, peg_d, peg_h, peg_n]
// h = foot height (how far it reaches below the box's own rim line) or collar height above the rim
function stack_spec(style="foot", wall_t=2.4, h=5, clearance=STACK_CLR, collar_t=1.6, peg_d=5, peg_h=4, peg_n=4) =
    let(s = wall_t + clearance)
    [style, style == "foot" ? max(h, s + STACK_LEAD + 0.4) : h, clearance, wall_t, collar_t, peg_d, peg_h, peg_n == 2 ? 2 : 4];
function stack_on(st) = !is_undef(st) && st[0] != "none";
function stack_inset(st) = st[3] + st[2];                              // foot: how far it steps in
function stack_seat(st) = max(0, st[3] - min(STACK_GAP, st[3]/2));    // foot: chamfer on the inner rim edge
// how deep the box above reaches in: the seat is cut one step deeper than the foot's slope, so their layer steps never overlap
function stack_engage(st) = st[0] == "foot" ? st[1] - (st[3] - stack_seat(st)) + STACK_STEP : 0;
function stack_pitch(st, h) = stack_on(st) ? h - stack_engage(st) : h;
function stack_free(st, h) = !stack_on(st) ? h : st[0] == "foot" ? h - stack_engage(st) - st[2] : h;
function stack_out(st) = stack_on(st) && st[0] == "collar" ? st[2] + st[4] : 0;           // collar: wider per side
function stack_post_r(st) = st[5]/2 + 2;
function stack_post_h(st, floor_t) = floor_t + st[6] + 0.4 + 1.2;    // bottom posts (with the socket)
function stack_bands(st, floor_t=2) = !stack_on(st) ? [0, 0] :
    st[0] == "foot" ? [st[1], stack_seat(st) + 0.6] :
    st[0] == "collar" ? [0, stack_out(st) + 0.6] :
    [stack_post_h(st, floor_t), STACK_POST_HEAD + stack_post_r(st)];
function stack_outside(st) = !stack_on(st) ? [0, 0] : st[0] == "foot" ? [st[1], 0] : st[0] == "collar" ? [0, stack_out(st)] : [0, 0];
// the four post centres in plan (STACK_CORNERS order): towards the corners of the bounding box, touching the
// inside of the wall (a round corner keeps them clear of both sides)
function stack_peg_pts(st, pts) = let(b = shell_bounds(pts), a0 = atan2(b[1][1], b[1][0]), d = st[3] + stack_post_r(st) - 0.6)
    [for (a=[a0, 180 - a0, 180 + a0, -a0]) shell_fit_along(pts, a, d)*[cos(a), sin(a)]];
function stack_peg_keep(st, keep=[true, true, true, true]) = st[7] == 2 ? [keep[0], false, keep[2], false] : keep;

// keep ranges [[e0, e1], ...] from one flag per outline edge (true = the foot ring / collar runs there); a run may
// wrap past the last edge (e1 >= n, read modulo n). All true = undef (nothing to clip).
function stack_keep(flags) = let(n = len(flags), on = [for (f=flags) if (f) 1])
    len(on) == n ? undef : len(on) == 0 ? [] : let(
    st = [for (i=[0:n-1]) if (flags[i] && !flags[(i + n - 1)%n]) i])
    [for (a=st) [a, a + _stack_run(flags, a, n) - 1]];
function _stack_run(flags, a, n, k=0) = k < n && flags[(a + k)%n] ? _stack_run(flags, a, n, k + 1) : k;

// ---------- slices: 45 degree faces in print-layer steps ----------
// ring between the outline moved in by a(z) and by b(z) (b undef = solid), from z0 to z1; below = the first
// slice reaches that much lower (a cutter that must clear a face at z0)
module _stack_ring(pts, z0, z1, a, b, below=0) {
    n = max(1, ceil((z1 - z0)/STACK_STEP - 0.01));
    for (i=[0:n-1]) let(za = z0 + i*(z1 - z0)/n, zb = z0 + (i + 1)*(z1 - z0)/n, zm = (za + zb)/2, lo = i == 0 ? below : 0)
        translate([0, 0, za - lo]) linear_extrude(zb - za + lo + (i < n - 1 ? 0.01 : 0)) difference() {
            offset(delta=-a(zm)) polygon(pts);
            if (!is_undef(b)) offset(delta=-b(zm)) polygon(pts);
        }
}
// plan area within w of the standing outline edges (open walls: the parts of foot ring and collar that stay)
module stack_keep_2d(pts, keep, w=10) {
    n = len(pts);
    for (k=keep) for (e=[k[0]:1:k[1]]) let(A = pts[e%n], B = pts[(e + 1)%n], m = shell_edge_normal(pts, e%n)) {
        polygon([A - m*w, B - m*w, B + m*w, A + m*w]);
        if (e < k[1]) let(m2 = shell_edge_normal(pts, (e + 1)%n)) { polygon([B, B + m*w, B + m2*w]); polygon([B, B - m2*w, B - m*w]); }
    }
}
module _stack_clip(pts, keep, z0, z1, w) {
    if (is_undef(keep)) children();
    else intersection() { children(); translate([0, 0, z0 - 1]) linear_extrude(z1 - z0 + 2) stack_keep_2d(pts, keep, w); }
}

// ---------- the parts each style adds and cuts ----------
function _stack_foot_x(st) = let(d = st[1], s = stack_inset(st), L = STACK_LEAD)
    function(z) z < L ? s + L - z : z < d - s ? s : max(0, d - z);
// foot: everything outside the stepped-in outline (cutter)
module stack_foot_cut(st, pts) { _stack_ring(pts, 0, st[1], function(z) -1e3, _stack_foot_x(st), below=1); }
// foot: the wall round it (the box's own floor, cut to the foot, closes it)
module stack_foot_ring(st, pts, keep) {
    x = _stack_foot_x(st);
    _stack_clip(pts, keep, 0, st[1], stack_inset(st) + st[3] + 1) _stack_ring(pts, 0, st[1], x, function(z) x(z) + st[3]);
}
// foot: the seat chamfered into the inner rim edge (cutter)
module stack_seat_cut(st, pts, h) {
    c = stack_seat(st) + STACK_STEP; w = st[3];
    if (c > 0) _stack_ring(pts, h - c, h + 1, function(z) w - min(c, z - (h - c)));
}
// collar: 45 degree flare under it and the collar on the rim, with a lead-in on its inner top edge
module stack_collar(st, pts, h, keep) {
    o = stack_out(st); clr = st[2]; d = st[1]; lc = st[4]/2; w = st[3];
    _stack_clip(pts, keep, h - o, h + d, o + w + 1) {
        _stack_ring(pts, h - o, h, function(z) -(z - (h - o)), function(z) w/2);
        _stack_ring(pts, h - 0.01, h + d, function(z) -o + max(0, z - (h + d - 0.4)), function(z) -clr - max(0, z - (h + d - lc)));
    }
}
// pegs: posts with pegs at the top, posts with sockets at the bottom (keep: 4 booleans, STACK_CORNERS order)
module stack_pegs(st, pts, h, floor_t, keep=[true, true, true, true]) {
    R = stack_post_r(st); pd = st[5]; ph = st[6]; hb = stack_post_h(st, floor_t); k = stack_peg_keep(st, keep);
    P = stack_peg_pts(st, pts);
    for (i=[0:3]) if (k[i]) translate(P[i]) {
        translate([0, 0, h - STACK_POST_HEAD - R]) cylinder(r1=0.01, r2=R, h=R + 0.01);          // 45 degree underside
        translate([0, 0, h - STACK_POST_HEAD]) cylinder(r=R, h=STACK_POST_HEAD);
        translate([0, 0, h - 0.01]) { cylinder(d=pd, h=ph - 0.8 + 0.01); translate([0, 0, ph - 0.8]) cylinder(d1=pd, d2=pd - 1.6, h=0.8); }
        cylinder(r=R, h=hb - 1);                                                                  // bottom post
        translate([0, 0, hb - 1 - 0.01]) cylinder(r1=R, r2=R - 1, h=1.01);
    }
}
module stack_sockets(st, pts, keep=[true, true, true, true]) {           // cutter
    d = st[5] + 2*st[2]; k = stack_peg_keep(st, keep); P = stack_peg_pts(st, pts);
    for (i=[0:3]) if (k[i]) translate(P[i]) {
        translate([0, 0, -0.01]) cylinder(d=d, h=st[6] + 0.4 + 0.01);
        translate([0, 0, -0.01]) cylinder(d1=d + 1.2, d2=d, h=0.6);
    }
}

// The box (children) with what the style adds and cuts. keep / peg_keep: open walls, see the top of the file.
module stack_box(st, pts, h, floor_t=2, keep, peg_keep=[true, true, true, true]) {
    s = stack_on(st) ? st[0] : "none";
    if (s == "foot") {
        difference() { children(); stack_foot_cut(st, pts); stack_seat_cut(st, pts, h); }
        stack_foot_ring(st, pts, keep);
    }
    else if (s == "collar") { children(); stack_collar(st, pts, h, keep); }
    else if (s == "pegs") difference() { union() { children(); stack_pegs(st, pts, h, floor_t, peg_keep); } stack_sockets(st, pts, peg_keep); }
    else children();
}
// plan outline of what an inset lid must leave free (pegs: the posts), for the lid's 2D shape
module stack_lid_cut_2d(st, pts, clr=0.3, keep=[true, true, true, true]) {
    if (stack_on(st) && st[0] == "pegs") let(k = stack_peg_keep(st, keep), P = stack_peg_pts(st, pts))
        for (i=[0:3]) if (k[i]) translate(P[i]) circle(r=stack_post_r(st) + clr, $fn=32);
}
