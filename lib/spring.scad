// Cups for bought compression springs: a closed channel on a flat surface that holds the spring's lower part,
// with its open end towards the part that presses on it (a pin inside the spring keeps it from bending sideways).
// Use:  use <../../lib/spring.scad>
//
// Frame: the cup's axis runs along +Y; y = 0 is the outer face of its floor, the opening is at
// y = spring_cup_len(...). The surface it stands on is z = 0 and the bore touches it (that surface is the bore's back
// wall); the spring's axis is at z = spring_bore_r(d), x = 0. Prints with z up: the bore's top has 45 degree sides
// and a short flat bridge, the outside a flat top, so neither needs support.
// Sizes: d = the spring's outer diameter; a bore 0.4 mm wider (clr) lets a wound spring slide.

function spring_bore_r(d, clr=0.4) = d/2 + clr;
// height of the cup above its surface, and its length for a given room inside (floor included)
function spring_cup_h(d, wall=1.6, clr=0.4) = 2*spring_bore_r(d, clr) + wall;
function spring_cup_len(inner_len, floor_t=1.6) = floor_t + inner_len;
// half width of a pin of half height hz (from the spring's axis) that still fits in a spring of wire `wire`
// (0.3 mm clearance); 0 when none fits
function spring_pin_half_w(d, wire, hz) = let(r = d/2 - wire - 0.3) r > hz ? sqrt(r*r - hz*hz) : 0;
// rate (N/mm) of a steel spring: wire diameter, outer diameter, active coils (G = 79 GPa)
function spring_rate(wire, d, coils, G=79000) = G*pow(wire, 4)/(8*pow(d - wire, 3)*coils);

// bore outline in the XZ plane (x across, second coordinate = z), axis at the origin
module spring_bore_2d(d, clr=0.4) {
    r = spring_bore_r(d, clr);
    hull() { circle(r, $fn=48); translate([-(sqrt(2) - 1)*r, r - 0.01]) square([2*(sqrt(2) - 1)*r, 0.01]); }
}

// the cup: inner_len = room for the spring above the floor (its length when the press is fully down)
module spring_cup(d, inner_len, wall=1.6, floor_t=1.6, clr=0.4) {
    r = spring_bore_r(d, clr);
    len = spring_cup_len(inner_len, floor_t);
    difference() {
        translate([0, len, 0]) rotate([90, 0, 0]) linear_extrude(len)
            intersection() {
                translate([0, r]) offset(delta=wall) spring_bore_2d(d, clr);
                translate([-r - wall - 1, 0]) square([2*(r + wall + 1), 2*r + wall]);
            }
        translate([0, len + 1, 0]) rotate([90, 0, 0]) linear_extrude(inner_len + 1) translate([0, r]) spring_bore_2d(d, clr);
    }
}
