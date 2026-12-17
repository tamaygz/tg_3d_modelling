// Printable involute spur gears and racks (2D outlines: extrude them yourself).
// Use:  use <../../lib/gear.scad>
//
// Frames: a gear is centred on the origin in the XY plane with a tooth pointing +X. A rack runs along Y with its
// teeth pointing +X and its pitch line on x = 0; its body lies at x < 0. Tooth gaps of a rack sit at y = k * pitch,
// so a gear whose tooth points at the rack meshes when the rack's pitch line is gear_pitch_r() + GEAR_CLR from the
// gear centre and the gear centre is at y = k * pitch (a gear on the rack's +X side: rotate it by 180 so a tooth points at the rack).
// Motion: a rack moved by s along Y turns the gear by gear_turn(m, z, s) degrees (sign: see gear_turn()).
// Printing: flat on the bed (the tooth profile is in the layer plane). Module 1.25 or more prints well with a
// 0.4 mm nozzle; 13 or more teeth avoid undercut at 20 degrees pressure angle.

use <core.scad>

GEAR_PA       = 20;     // pressure angle (degrees)
GEAR_BACKLASH = 0.15;   // tooth thinning (mm at the pitch line, per gear / rack): printed teeth swell
GEAR_CLR      = 0.10;   // extra centre distance (mm) on top of the backlash: layer lines and elephant foot
GEAR_MIN_Z    = 12;     // fewest teeth worth printing

// (variables of a `use`d file are invisible to the user: read the constants through these)
function gear_min_z() = GEAR_MIN_Z;
function gear_backlash() = GEAR_BACKLASH;
function gear_pitch_r(m, z) = m*z/2;
function gear_outer_r(m, z) = m*z/2 + m;
function gear_root_r(m, z) = m*z/2 - 1.25*m;
function gear_pitch(m) = PI*m;                                    // tooth spacing on a rack (mm)
// teeth that turn a gear by `deg` degrees for a rack travel of `s` (rounded, at least GEAR_MIN_Z)
function gear_teeth_for(m, s, deg) = max(GEAR_MIN_Z, round(2*s*180/PI/deg/m));
// degrees a gear turns when its rack moves by s (positive s = counter-clockwise for a rack on the gear's -X side
// moving -Y, or on its +X side moving +Y)
function gear_turn(m, z, s) = s/gear_pitch_r(m, z)*180/PI;
// rack pitch line to gear centre
function gear_rack_dist(m, z) = gear_pitch_r(m, z) + GEAR_CLR;

function _inv(a) = (tan(a) - a*PI/180)*180/PI;                   // involute function, degrees
function _flank_a(m, z, r, bl, pa) = let(rp = gear_pitch_r(m, z), rb = rp*cos(pa),
    half = (PI*m/2 - bl)/2/rp*180/PI)                            // half tooth angle at the pitch circle
    max(0, half + _inv(pa) - _inv(acos(min(1, rb/max(r, rb)))));

// one tooth as a wedge from the centre (pointing +X)
function gear_tooth_pts(m, z, bl=GEAR_BACKLASH, pa=GEAR_PA, steps=8) = let(
    rp = gear_pitch_r(m, z), rb = rp*cos(pa), ro = gear_outer_r(m, z), rr = gear_root_r(m, z),
    r0 = max(rb, rr),
    rs = [for (i=[0:steps]) r0 + (ro - r0)*i/steps],
    lo = [for (r=rs) polar(r, -_flank_a(m, z, r, bl, pa))],
    hi = [for (i=[steps:-1:0]) polar(rs[i], _flank_a(m, z, rs[i], bl, pa))],
    foot = rr < rb ? [polar(rr, -_flank_a(m, z, rb, bl, pa))] : [],
    head = rr < rb ? [polar(rr, _flank_a(m, z, rb, bl, pa))] : [])
    concat([[0, 0]], foot, lo, hi, head);

// gear outline; bore = hole diameter (0 = none), hex = across-flats of a hex hole instead (0 = none)
module gear_2d(m, z, bl=GEAR_BACKLASH, pa=GEAR_PA, bore=0, hex=0) {
    difference() {
        union() {
            circle(r=gear_root_r(m, z) + 0.01, $fn=max(36, 2*z));
            for (i=[0:z-1]) rotate(i*360/z) polygon(gear_tooth_pts(m, z, bl, pa));
        }
        if (hex > 0) circle(d=hex/cos(30), $fn=6);
        else if (bore > 0) circle(d=bore, $fn=max(24, round(bore*6)));
    }
}

// rack teeth from y0 to y1 (whole teeth only, gaps at y = k * pitch); body = depth of solid behind the roots
module rack_2d(m, y0, y1, body=3, bl=GEAR_BACKLASH, pa=GEAR_PA) {
    p = gear_pitch(m); w = (p/2 - bl)/2; t = tan(pa);
    k0 = ceil(y0/p - 0.5); k1 = floor(y1/p - 0.5);
    translate([-1.25*m - body, y0]) square([body + 0.01, y1 - y0]);
    for (k=[k0:1:k1]) let(c = (k + 0.5)*p)
        polygon([[-1.25*m - 0.01, c - w - 1.25*m*t], [m, c - w + m*t], [m, c + w - m*t], [-1.25*m - 0.01, c + w + 1.25*m*t]]);
}
