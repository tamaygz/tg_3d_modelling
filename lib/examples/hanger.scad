// lib/hanger.scad (lib/README.md): a host plate with two keyhole pins (left), the strip of the hung part with its
// keyholes (middle) and the two hung together, cut through one pin (right): put on high, dropped, the head holds it
use <../hanger.scad>
s = hanger_spec();                      // neck 4.5, head 8, strip 3 mm, drop 6
clr = 0.25; xs = [-12, 12];
module host() { translate([-22, -14, -3]) cube([44, 34, 3]); for (x=xs) translate([x, 0, 0]) hanger_pin(s, clr); }
module strip() difference() {
    for (x=xs) translate([x, 0, 0]) hanger_plate(s, x == xs[0] ? -10 : -12, x == xs[0] ? 12 : 10, clr);
    for (x=xs) translate([x, 0, 0]) hanger_cut(s, clr);
}
color("silver") host();
translate([55, 0, 0]) color("tan") strip();
translate([110, 0, 0]) intersection() {
    union() { color("silver") host(); color("tan") strip(); }
    translate([-30, -20, -5]) cube([30 + xs[1], 50, 20]);
}
