// Pins and pivots: pieces of 1.75 mm filament, printed press-fit pegs, and screws that tap their own hole.
//   use <../../lib/pins.scad>
// Frame: every pin, peg and hole stands on the XY plane at the origin and runs along +Z (rotate it into place).
// Fits (diameter of the hole for a pin of diameter d), as PIN_FITS:
//   press  = d          filament pressed into a printed hole (the hole prints a little small): it stays put
//   snug   = d + 0.1    held by friction, goes in by hand
//   hold   = d + 0.15   through a part that is also held by another hole (shafts)
//   slip   = d + 0.25   slides in easily: centring pins, a pin that is pushed out again
//   turn   = d + 0.3    the part turns freely on the pin (hinges, swinging arms)
//   tap    = d - 0.2    a screw cuts its own thread (M2 to M5 in PETG / PLA)
//   clear  = d + 0.3    a screw passes and the part turns on it
// Printed pegs (pin_peg) are ISO fits from fits.scad: p6 peg in an H7 hole (pressed), turning in a `turn` hole.
use <fits.scad>

PIN_FITS = ["press", "snug", "hold", "slip", "turn", "tap", "clear"];
function filament_d() = 1.75;                       // filament pin diameter (a function: variables of a used file are not visible)

// hole diameter for a pin of diameter d with the given fit (see the table above; an unknown fit = turn)
function pin_hole_d(d=filament_d(), fit="turn") =
    fit == "press" ? d : fit == "snug" ? d + 0.1 : fit == "hold" ? d + 0.15 : fit == "slip" ? d + 0.25 :
    fit == "tap" ? d - 0.2 : d + 0.3;

// hole cutter along +Z from z = 0 to h for a pin of diameter d (center = true: from -h/2 to h/2)
module pin_hole(d=filament_d(), h=10, fit="turn", center=false, fn=24) {
    cylinder(d=pin_hole_d(d, fit), h=h, center=center, $fn=fn);
}

// a filament (or dowel) pin of diameter d and length h, for drawings and the BOM
module pin_rod(d=filament_d(), h=10, center=false, fn=24) { cylinder(d=d, h=h, center=center, $fn=fn); }

// ---- printed pegs: a head and a p6 shaft pressed into an H7 hole; the other part turns on it (`turn` hole) ----
function pin_peg_d(d) = fit_mid("p6", d);           // shaft
function pin_peg_hole_d(d) = fit_mid("H7", d);      // the hole it is pressed into
function pin_peg_head_h(d, countersunk=false) = countersunk ? d*0.55 : 1.6;
// peg standing on its head (prints that way): flat head (d + 3 wide) or countersunk (2d at 90°, sits flush in a
// countersunk hole, see pin_csk_cutter), shaft `len` long above the head with a 0.5 mm lead-in at the tip
module pin_peg(d=5, len=10, countersunk=false, fn=40) {
    hh = pin_peg_head_h(d, countersunk);
    pd = pin_peg_d(d);
    if (countersunk) cylinder(d1=d*2, d2=pd, h=hh, $fn=fn); else cylinder(d=d + 3, h=hh, $fn=fn);
    translate([0, 0, hh - 0.01]) cylinder(d=pd, h=len - 0.5, $fn=fn);
    translate([0, 0, hh + len - 0.51]) cylinder(d1=pd, d2=pd - 1, h=0.5, $fn=fn);
}
// countersink cutter for a peg or screw head of diameter d: opens from the hole (`turn`) at z = depth to 2d + 0.4
// at z = 0 (the surface), so the head ends flush
module pin_csk_cutter(d, fn=40) {
    translate([0, 0, -0.01]) cylinder(d1=d*2 + 0.4, d2=pin_hole_d(d, "turn"), h=d*0.55 + 0.01, $fn=fn);
}

// stock screw length (even mm, rounded down) that stays inside when n mm would end flush
function pin_screw_len(n) = floor(n/2)*2;
