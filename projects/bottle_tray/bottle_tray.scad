// Folding bottle tray for a fridge water dispenser whose recess is too short for bottles.
// A base plate lies on the drip tray and snaps under the front lip (optional thumb screws clamp it). A cradle hangs
// from it on two parallelogram link pairs: swung forward it drops below the lip and stays level, so a bottle stands
// in it leaning back on the plate's front edge with its mouth under the spout. Swung back over the top it lies flat
// on the plate. The lower links rest on the plate's front edge when open: that edge is the stop.
// Frame: X across the fridge, Y forward (+ = towards you), Z up. Z = 0 is the drip tray top, Y = 0 the lip's front face.
// Sizes of the fridge are assumptions (LG GSXE90EVDD: no published dispenser drawing): measure yours.
include <../../lib/core.scad>
use <../../lib/thread.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Fridge] */
// width of the base plate (mm; at most the drip tray's width)
tray_w = 200; // [80:1:600]
// depth of the dispenser recess: front edge of the drip tray to the back wall (mm; the plate reaches the wall)
tray_d = 100; // [40:1:300]
// height of the spout tip above the drip tray (mm)
spout_h = 205; // [60:1:500]
// how far the spout's centre sits behind the front edge (mm)
spout_y = 45; // [0:1:200]
// height of the top edge of the dispenser opening above the drip tray (mm)
opening_h = 250; // [60:1:600]
// height of the front face below the drip tray edge (mm; the snap arm reaches down it)
lip_h = 40; // [10:0.5:150]
// height of the gap (step) under that face (mm; the hook goes in there)
step_h = 12; // [3:0.5:60]
// how far the step goes in behind the front face (mm)
step_d = 8; // [2:0.5:40]

/* [Bottle] */
// bottle diameter (mm)
bottle_d = 72; // [30:1:200]
// bottle height (mm)
bottle_h = 260; // [50:1:600]
// gap between the bottle top and the spout tip (mm)
spout_gap = 10; // [0:1:60]
// how far the cradle floor sits below the drip tray (mm; 0 = automatic: the bottle top ends spout_gap under the spout)
drop = 0; // [0:1:300]

/* [Cradle] */
// angle of the links below horizontal when open (degrees; steeper = the cradle sits closer to the fridge)
deploy_angle = 55; // [30:1:65]
// thickness of the plate and the snap arm (mm)
wall = 3; // [2:0.5:6]
// width of the links (mm)
link_w = 10; // [6:0.5:20]
// thickness of the links (mm)
link_t = 5; // [3:0.5:10]
// pivot screws (M3 = 3 mm; the holes are tapped by the screw)
pin_d = 3; // [2:0.5:5]
// clamp: snap = the arm clicks under the lip; snap + screw = two printed thumb screws also press up into the step
clip = "snap"; // [snap, snap + screw]
// thumb screw size (it has to fit into the step's depth)
clamp_screw = "M6"; // [M6, M8, M10]

/* [Preview] */
// cradle open (bottle in) or folded onto the plate
pose = "open"; // [open, folded]
// grey stand-ins for the fridge and a bottle (preview only, never exported)
ghosts = "fridge and bottle"; // [none, fridge, fridge and bottle]

/* [Hidden] */
$fn = 40;
probe = 0;   // 1 = plate pressed onto the lip with the hook level with the face edge (snap deflection check)
all = !is_undef($all_parts) && $all_parts;                     // the tools list every optional part
t = wall; pt = t; ta = t;                                      // plate thickness = plate top; snap arm thickness = its front face
D = tray_d - 1;                                                // plate depth (1 mm short of the back wall)
r = link_w/2;                                                  // link end radius
ft = 3;                                                        // cradle floor thickness
f = max(4, pin_d/2 + 2);                                       // lower cradle pin above the floor top
g = 0.5;                                                       // gap between moving parts side by side
pw = 5; ct = 6;                                                // cradle side wall, cheek thickness
pin_tap = pin_d - 0.2; pin_clr = pin_d + 0.3;                  // screw taps into / turns in
a = deploy_angle;
// X layout from the middle out: cup, side wall, lower link, upper link, cheek. The two links of a pair turn in
// planes side by side: on the way over the top they pass each other (the parallelogram's dead point)
ci = bottle_d/2 + 4;                                           // (the cradle screw heads sit inside the cup)
x_lo = ci + pw + g;                                            // inner face of a lower link
x_up = x_lo + link_t + g;                                      // inner face of an upper link
x_cheek = x_up + link_t + g;                                   // inner face of a cheek
// pin spacing in a pair (vertical): the screw that crosses the other link's plane must miss that link when open
s = max(r + pin_d/2 + 1, (r + pin_d/2 + 0.6)/cos(a));
x_out = x_cheek + ct;                                          // outer face of a cheek
W = max(tray_w, 2*x_out + 20);                                 // plate width (raised to hold the cradle)
// pivots on the cheeks: the lower link rests on the plate's front edge C = [ta, pt] when open
P2z = pt + 0.5 + ft + f;                                       // folded, the floor clears the plate by 0.5
P1z = P2z + s;
h2 = P2z - pt;
py = ta - (h2*cos(a) - (r + 0.05))/sin(a);                     // pivot Y: the open lower link touches C
// the bottle leans on C; its back bottom edge stands on the floor (top at Zf); solve the lean phi so the mouth is under the spout
function bisect(fn, lo, hi, n=40) = n == 0 ? (lo + hi)/2 : let(m = (lo + hi)/2)
  (fn(m) > 0) == (fn(lo) > 0) ? bisect(fn, m, hi, n - 1) : bisect(fn, lo, m, n - 1);
// gf can dip below 0 and rise again: take the first 1° step where it turns negative, then refine in that step
function phi_for(dr) = let(gf = function(p) ta + (pt + dr)*tan(p) + bottle_d/2*cos(p) - bottle_h*sin(p) + spout_y,
                           p0 = [for (p=[1:1:70]) if (gf(p) <= 0) p][0])
  is_undef(p0) ? 70 : bisect(gf, p0 - 1, p0);
function top_for(dr) = let(p = phi_for(dr)) -dr + bottle_d/2*sin(p) + bottle_h*cos(p);   // height of the bottle top
target = spout_h - spout_gap;
dr_auto = top_for(5) <= target ? 5 : bisect(function(d) top_for(d) - target, 5, 400);
Dr = drop > 0 ? drop : dr_auto;                                // floor top below the drip tray
phi = phi_for(Dr);                                             // bottle lean from vertical
L = (P2z - f + Dr)/sin(a);                                     // link length (pin to pin)
Yk = ta + (pt + Dr)*tan(phi);                                  // back bottom edge of the bottle
top_z = top_for(Dr);
front_y = Yk + bottle_d*cos(phi);                              // front bottom edge (raised)
open_q2 = [py + L*cos(a), P2z - L*sin(a)];                     // lower cradle pin, open
fold_q2 = [py - L, P2z];                                       // and folded
// cradle floor along Y, relative to the lower cradle pin
y0 = max(min(Yk - 3 - open_q2[0], -r - 1.5), ta + 1 - open_q2[0]);
y1 = max(front_y + 6 - open_q2[0], r + 1.5);
rim_h = 10;                                                    // side walls and front rim above the floor
seat_h = 8;                                                    // wedge in front of the bottle's back edge
H_fold = P1z + r;                                              // folded height above the drip tray
// links: id, side, inner face x, pivot height, label
LINKS = [["link_lower_left", -1, x_lo, P2z, "Lower link, left"], ["link_lower_right", 1, x_lo, P2z, "Lower link, right"],
         ["link_upper_left", -1, x_up, P1z, "Upper link, left"], ["link_upper_right", 1, x_up, P1z, "Upper link, right"]];
screw_l = function(n) ceil(n/2)*2;                             // screw length rounded to even mm
screws = str("M", pin_d, " screws: 2 x ", screw_l(ct + g + link_t*0.8), " (cheek -> upper link), 2 x ", screw_l(ct + 2*g + link_t*1.8),
  " (cheek -> lower link), 2 x ", screw_l(pw + g + link_t*0.8), " and 2 x ", screw_l(pw + 2*g + link_t*1.8), " (from inside the cradle -> lower / upper link)");
fold_front = fold_q2[0] + y1;                                  // folded floor front (Y)
fold_back = fold_q2[0] + min(y0, -r);
// snap arm: a cantilever from the plate down the front face; bend it 2% at most
La = lip_h + pt;
hook_t0 = clip == "snap" ? 3 : 8;
hook_t = min(hook_t0, step_h - 1);
hook_d0 = step_d - 0.5;
hook_d = min(hook_d0, 0.02*La*La/(1.5*t));
strain = 1.5*t*hook_d/(La*La)*100;
sc_d = thread_d(clamp_screw);
screw_ok = clip != "snap" && hook_d >= sc_d + 1.5 - 0.01 && hook_t >= 6 - 0.01;
sc_x = W/2 - 12;                                               // thumb screws near both ends
knob_d = min(sc_d*2 + 4, 2*(step_d - hook_d/2) - 1);           // the knob stays in front of the step's back wall
bed = 250;                                                     // printer bed: the plate prints on its side, W tall
// bottle top must not hit the opening's top edge (front surface where it passes Y = 0)
tf = (front_y)/sin(phi);                                       // distance up the bottle's front surface to Y = 0
z_at_opening = -Dr + bottle_d*sin(phi) + tf*cos(phi);
notes = concat(
  W > tray_w + 0.01 ? [str("plate widened from ", tray_w, " to ", W, " mm to hold the cradle")] : [],
  hook_d < hook_d0 - 0.01 ? [str("hook depth reduced from ", hook_d0, " to ", round(hook_d*10)/10, " mm: the snap arm would bend more than 2%")] : [],
  hook_t < hook_t0 - 0.01 ? [str("hook thickness reduced to ", hook_t, " mm to fit the ", step_h, " mm step")] : [],
  clip != "snap" && !screw_ok ? [str("thumb screws left out: a ", clamp_screw, " needs a step ", sc_d + 2, " mm deep and 7 mm high (step ", step_d, " x ", step_h, ")")] : [],
  phi >= 69.9 ? ["the bottle cannot lean far enough to reach the spout: move the spout setting or lower the cradle"] : [],
  top_z > spout_h + 0.01 ? [str("the bottle top (", round(top_z), " mm) is above the spout tip (", spout_h, "): set drop to ", ceil(dr_auto), " or more")] : [],
  tf < bottle_h && z_at_opening > opening_h ? [str("the bottle would hit the top edge of the opening (", round(z_at_opening), " mm > ", opening_h, ")")] : [],
  fold_back < -D - 0.01 ? [str("folded, the cradle reaches ", round(-fold_back), " mm back: deeper than the ", D, " mm plate (lower deploy_angle or drop)")] : [],
  fold_front > ta + 0.01 ? [str("folded, the cradle floor sticks out ", round(fold_front - ta), " mm in front of the plate")] : [],
  W > bed + 0.01 ? [str("the plate prints on its side ", W, " mm tall: more than a ", bed, " mm printer")] : []);
for (n=notes) echo(str("WARNING: ", n));

// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
parts = concat([
  ["plate", "Base plate", "PETG, printed on its side (the snap arm bends along the layers)", [0,0,0], COL_FIXTURE, "print=y90", "mat=PETG"],
  ["cradle", "Cradle", "PETG; the bottle stands in it", [0,40,0], COL_GOLD, "mat=PETG"],
  for (k=LINKS) [k[0], k[4], "PETG; the M3 screws tap into both holes", [k[1]*12, 20, 0], COL_SILVER, "print=y90", "mat=PETG"]],
  screw_ok || all ? [["screws", "Thumb screws", str("PETG, 2 printed ", clamp_screw, " screws pressing up into the step"), [0,0,-20], COL_GREY, "pieces=2", "mat=PETG"]] : []);
checks = [];
report = concat([["plate", str(W, " x ", D, " mm")], ["cradle drop", str(round(Dr*10)/10, " mm below the drip tray")],
  ["link length", round(L*10)/10], ["bottle lean", str(round(phi*10)/10, "°")], ["bottle top", str(round(top_z), " mm (spout ", spout_h, ")")],
  ["folded height", round(H_fold*10)/10], ["hook depth", round(hook_d*10)/10], ["snap strain %", round(strain*100)/100], ["thumb screws", screw_ok ? 2 : 0], ["pivot screws", screws]],
  [for (n=notes) ["note", n]]);

// ---------- 2D profiles (Y, Z) ----------
module plate_2d() {
  translate([-D, 0]) square([D + ta, pt]);                         // plate on the drip tray
  translate([0, -lip_h - hook_t]) square([ta, lip_h + hook_t + pt]);   // snap arm down the front face
  c = min(hook_d, hook_t)*0.6;                                     // lead-in: slides down the face when clipping on
  polygon([[0.01, -lip_h - 0.2], [-hook_d, -lip_h - 0.2], [-hook_d, -lip_h - hook_t + c], [-hook_d + c, -lip_h - hook_t], [0.01, -lip_h - hook_t]]);
}
module cheek_2d() {                                                // carries both pivots, overhangs the front edge
  hull() {
    for (z=[P1z, P2z]) translate([py, z]) circle(r=r + 1.5);
    translate([-25, 0]) square([25 + ta, pt]);
  }
}
module link_2d() difference() {                                    // pin to pin along +X; both holes tapped by the screws
  hull() { circle(r=r); translate([L, 0]) circle(r=r); }
  for (y=[0, L]) translate([y, 0]) circle(d=pin_tap);
}
module wall_2d() {                                                 // cradle side wall: low rim + post round both pins
  translate([y0, -f - ft]) square([y1 - y0, ft + rim_h]);
  hull() { translate([0, s]) circle(r=r); circle(r=r); translate([-r, -f - ft]) square([2*r, 1]); }
}
// drain slot seen from above: narrow in Y, pointed along X (prints as a self-supporting hole on the plate's side)
module slot_2d() { polygon([[-7, 0], [-5.5, -1.5], [5.5, -1.5], [7, 0], [5.5, 1.5], [-5.5, 1.5]]); }

// ---------- solids ----------
module yz(x0, w) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(w) children();   // 2D (Y, Z) -> slab from x0, w wide
module plate() difference() {
  union() {
    yz(-W/2, W) plate_2d();
    for (sg=[-1, 1]) yz(sg < 0 ? -x_out : x_cheek, ct) cheek_2d();
  }
  for (sg=[-1, 1]) for (z=[P1z, P2z]) translate([sg < 0 ? -x_out - 1 : x_cheek - 1, py, z]) rotate([0, 90, 0]) cylinder(d=pin_clr, h=ct + 2);
  // drain slots: behind the cheeks across the width, between them up to the front
  for (x=[-W/2 + 14:18:W/2 - 14], y=[-D + 7:8:-6])
    if (y < -30 || abs(x) + 7 < x_cheek - 2) translate([x, y, -1]) linear_extrude(pt + 2) slot_2d();
  if (screw_ok) for (sg=[-1, 1]) translate([sg*sc_x, -hook_d/2, -lip_h - hook_t - 0.2]) thread_cutter(clamp_screw, hook_t + 0.4);
}
module link() rotate([90, 0, 90]) linear_extrude(link_t) link_2d();   // in the YZ plane from x = 0, along +Y
module cradle() difference() {                                     // origin at the lower pin
  union() {
    translate([-ci - pw, y0, -f - ft]) cube([2*(ci + pw), y1 - y0, ft]);               // floor
    for (sg=[-1, 1]) yz(sg < 0 ? -ci - pw : ci, pw) wall_2d();
    translate([-ci, y1 - 3, -f - 0.01]) cube([2*ci, 3, rim_h*0.6]);                     // front rim
    // wedge in front of the bottle's back edge: the tilted bottom rests on it, so the bottle cannot slide out
    yk = Yk - open_q2[0];
    translate([-ci, 0, -f - 0.01]) rotate([90, 0, 90]) linear_extrude(2*ci)
      intersection() {                                             // a near-upright bottle makes a long wedge: end it at the floor front
        polygon([[yk, 0], [yk + seat_h/tan(phi), seat_h], [yk + seat_h/tan(phi) + seat_h, 0]]);
        translate([y0, 0]) square([y1 - 3 - y0, seat_h]);
      }
  }
  for (sg=[-1, 1]) for (z=[0, s]) translate([sg < 0 ? -ci - pw - 1 : ci - 1, 0, z]) rotate([0, 90, 0]) cylinder(d=pin_clr, h=pw + 2);   // screws from inside the cup
  for (y=[y0 + 6:10:y1 - 6], x=[-ci + 8:12:ci - 8]) translate([x, y, -f - ft - 1]) cylinder(d=5, h=ft + 2);   // drain holes
}
module screw() {                                                   // knob below, tip up against the step ceiling
  kh = 6;
  thread_knob(d=knob_d, h=kh, style="knurl");
  translate([0, 0, kh - 0.01]) thread_rod(clamp_screw, hook_t + 1.2);
}

// ---------- ghosts (preview only) ----------
module ghosts() {
  %union() {                                                       // fridge: lip, step, lower face, recess back wall, spout
    yz(-W/2 - 60, W + 120) polygon([[0, 0], [0, -lip_h], [-step_d, -lip_h], [-step_d, -lip_h - step_h], [0, -lip_h - step_h - 45],
      [0, -lip_h - step_h - 160], [-tray_d - 30, -lip_h - step_h - 160], [-tray_d - 30, opening_h + 30], [-tray_d, opening_h + 30],
      [-tray_d, -6], [-1, -6], [-1, 0]]);
    translate([0, -spout_y, spout_h]) cylinder(d=24, h=25);
    translate([-W/2 - 60, -20, opening_h]) cube([W + 120, 20, 25]);   // top edge of the opening
  }
  if (ghosts == "fridge and bottle" && pose == "open")             // bottle on its back edge, leaning on the plate's front edge
    %translate([0, Yk, -Dr]) rotate([phi, 0, 0]) translate([0, bottle_d/2, 0]) cylinder(d=bottle_d, h=bottle_h, $fn=48);
}

// ---------- assembly ----------
ang = pose == "open" ? -a : 180;                                   // link angle about the cheek pivots
q2 = [py, P2z] + L*[cos(ang), sin(ang)];
if (probe == 1) intersection() {                                 // overlap depth in Y = how far the snap arm bends
  translate([0, 0, hook_t + 0.2]) plate();
  yz(-W/2, W) translate([-step_d - 5, -lip_h]) square([step_d + 5, lip_h]);   // the lip's 40 mm face block
} else {
pick("plate") plate();
pick("cradle") translate([0, q2[0], q2[1]]) cradle();
for (k=LINKS) pick(k[0]) translate([k[1] < 0 ? -k[2] - link_t : k[2], py, k[3]]) rotate([ang, 0, 0]) link();
if (screw_ok || (all && part == "screws")) pick("screws") for (sg=[-1, 1])
  translate([sg*sc_x, -hook_d/2, -lip_h - hook_t - 0.2 - 6 - 0.3]) screw();
if (ghosts != "none" && part == "all" && $preview) ghosts();
}
