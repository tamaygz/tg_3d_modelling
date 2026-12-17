// Parallelogram linkages: two equal links side by side swing a part (the coupler) round without turning it,
// e.g. a cradle that folds from below a lip over the top into a pocket (projects/dispenser_bottle_tray).
//   use <../../lib/linkage.scad>
// Frame: the links turn in the YZ plane about axes parallel to X; points and centres are [y, z]; an angle is
// measured from +Y towards +Z (so -30 = pointing forward and down). The two links of a pair hang one above the
// other (pin spacing s) and turn in planes side by side: a swing past 180° goes through the dead point, where a
// single-plane parallelogram could fold the wrong way.

// link angle while folding: from `open` (fold = 0) by `sweep` degrees (fold = 1)
function plink_angle(open, sweep, fold) = open + fold*sweep;
// the link's far pin: from pivot c, length L, at angle `ang`
function plink_end(c, L, ang) = c + L*[cos(ang), sin(ang)];
// link length that drops the far pin by `drop` at angle `ang` below horizontal
function plink_len(drop, ang) = drop/sin(ang);
// pin spacing in a pair (one above the other) so that a pin crossing the other link's plane misses that link at
// the open angle `ang` (link end radius r, pin diameter pin): at least 1 mm of link round both
function plink_spacing(r, pin, ang) = max(r + pin/2 + 1, (r + pin/2 + 0.6)/cos(ang));
// a link (2D) from its pin at the origin to the other at [L, 0], ends of radius r, holes of diameter `hole`
module plink_link_2d(L, r, hole) {
    difference() {
        hull() { circle(r=r); translate([L, 0]) circle(r=r); }
        for (x=[0, L]) translate([x, 0]) circle(d=hole);
    }
}
// motion tags for the configurators' animation (studio page): a link turning about its pivot c by `sweep`, a part
// carried round on the coupler (orbit: it keeps its orientation, point p is on the link's far pin), a part that turns
// about c by `angle` while it travels with the coupler
function plink_turn_tag(c, angle) = str("turn=1,0,0,0,", c[0], ",", c[1], ",", angle);
function plink_orbit_tag(c, sweep, p) = str("orbit=1,0,0,0,", c[0], ",", c[1], ",", sweep, ",0,", p[0], ",", p[1]);
