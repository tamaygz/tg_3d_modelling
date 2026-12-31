// Snap tabs for lids: a springy tab under the lid with a small hook, and the groove it clicks into in the box wall.
// use <../../lib/snap.scad>
// Frame: origin on the inner face of the wall at the lid's underside; +Y = out through the wall, +Z = up, X = along
// the wall. Both faces of the hook slope 45 degrees or steeper: the lid pulls off again, and tab (lid printed upside
// down) and groove (box printed upright) need no supports. Keep a stiff lip of the lid 1 mm away from the tab.
SNAP_TAB = [12, 10, 1.4, 0.6, 0.3];   // width, length to the hook, thickness, how far the hook grips into the wall, gap to the wall
function snap_depth(s=SNAP_TAB) = s[1] + 3.2;                                        // how far the tab reaches below the lid
function snap_groove_d(s=SNAP_TAB, clr=0.15) = s[3] + clr;                           // what the groove takes from the wall
function snap_strain(s=SNAP_TAB) = 1.5*s[2]*s[3]/(s[1]*s[1]);                        // bending on the way in (keep it under 0.02)

module _snap_side(s) {                                                               // [outward, up]
    g = s[4]; e = s[3]; L = s[1]; h = g + e;
    polygon([[-g - s[2], 0.01], [-g, 0.01], [-g, -L], [e, -L - h], [e, -L - h - 0.4], [-g - 0.3, -L - 3.2], [-g - s[2], -L - 3.2]]);
}
module _snap_along(w) { rotate([90, 0, 90]) translate([0, 0, -w/2]) linear_extrude(w) children(); }
module snap_tab(s=SNAP_TAB) { _snap_along(s[0]) _snap_side(s); }
// cutter for the box wall
module snap_groove(s=SNAP_TAB, clr=0.15) {
    _snap_along(s[0] + 0.8) intersection() { offset(delta=clr) _snap_side(s); translate([-1, -s[1] - 5]) square([10, 5.2]); }
}
