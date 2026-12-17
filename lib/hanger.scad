// Keyhole hangers between two printed parts: mushroom pins on a host plate, keyhole strips in the part that
// hangs on them (a pot on a back plate, a cover on a box). Push the part onto the pins, then it drops by the
// spec's drop and the pin heads hold it against the plate.
// Use:  use <../../lib/hanger.scad>
//
// Frame: the host's face is z = 0 and the pins stand along +Z; a pin is at x = y = 0 with the hung part in its
// resting place (dropped). The hung part's strip lies on the host face (z = clr .. clr + plate_t) and its keyhole
// runs from the pin down to the wide hole `drop` below it (-Y): the part is put on `drop` higher (wide holes over the
// heads), pushed against the host and let go: it drops, the slots slide under the heads, and its weight holds it.
// Prints: the pin stands up with a 45 degree cone under its head (no support); the strip is flat, the slot cut through.
// spec = hanger_spec(neck, head, plate_t, drop).

function hanger_spec(neck=4.5, head=8, plate_t=3, drop=6) = [neck, head, plate_t, drop];
function hanger_drop(s) = s[3];
function hanger_plate_t(s) = s[2];
// height of a pin above the host face, and the y range a strip needs round its pin (below incl. the drop, above)
function hanger_pin_h(s, clr=0.25) = s[2] + 2*clr + (s[1] - s[0])/2 + 0.5;
function hanger_strip_y(s) = [-s[1] - s[3], s[1]];
// room the pin needs round it on the host (radius), e.g. to keep it clear of moving parts
function hanger_pin_r(s, clr=0.25) = s[1]/2 + clr;

// pin on the host face: neck, 45 degree cone, short cap
module hanger_pin(s, clr=0.25) {
    neck = s[0]; head = s[1]; t = s[2];
    cylinder(d=neck, h=t + 2*clr + 0.01, $fn=32);
    translate([0, 0, t + 2*clr]) cylinder(d1=neck, d2=head, h=(head - neck)/2, $fn=32);
    translate([0, 0, t + 2*clr + (head - neck)/2 - 0.01]) cylinder(d1=head, d2=head - 1, h=0.51, $fn=32);
}
// strip of the hung part round a pin, from x0 to x1 (clip it to the part's outline, then subtract hanger_cut())
module hanger_plate(s, x0, x1, clr=0.25) {
    y = hanger_strip_y(s);
    translate([x0, y[0], clr]) cube([x1 - x0, y[1] - y[0], s[2]]);
}
// keyhole in the strip and the room the head needs in front of it (subtract from the hung part); `back` = how far
// behind the host face the slot reaches (to clear anything of the hung part behind its strip)
module hanger_cut(s, clr=0.25, back=1) {
    neck = s[0]; head = s[1]; t = s[2]; drop = s[3];
    hull() for (d=[0, -drop]) translate([0, d, -back]) cylinder(d=neck + 2*clr, h=back + clr + t + 0.02, $fn=32);
    translate([0, -drop, -back]) cylinder(d=head + 2*clr, h=back + clr + t + 0.02, $fn=32);
    hull() for (d=[0, -drop]) translate([0, d, clr + t - 0.01]) cylinder(d=head + 2*clr, h=hanger_pin_h(s, clr) - t + clr, $fn=32);
}
