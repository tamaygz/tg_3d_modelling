// ashtray.scad with its library inlined into one file (tools/flatten_scad.py); do not edit:
// change projects/ashtray/ashtray.scad and lib/ in https://github.com/tamaygz/tg_3d_modelling and regenerate.
// Licence: CC BY-NC-SA 4.0 (see LICENSE in the repository).
// Table ashtray that hangs in a hole in the tabletop: a tray with cigarette rests lies in the mounting lip, the lip
// rests on the table, and the threaded connector below it screws onto a glass jar (or a printed screw container with
// rails for a cut can as liner) that collects ash and ends. A funnel (fixed in the connector or a removable insert)
// guides them into the jar. Threads from lib/thread.scad (glass-jar profile, any pitch, starts and hand).
// Frame: z = 0 is the tabletop, the axis is the hole's axis; the table reaches down to z = -table_t.

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Jar and thread] */
// what collects the ash: a glass jar you have (set its size below, or pick a preset), or a printed screw container
reservoir = "jar"; // [jar, printed]
// jar preset (sets the jar and thread sizes below; measure yours, jars differ); custom = the values below
jar_preset = "mason_regular"; // [custom, mason_regular, mason_wide]
// jar: outer diameter of the body (mm)
jar_d = 78; // [30:1:250]
// jar: height including the neck (mm)
jar_h = 130; // [30:1:400]
// jar: inner diameter of the opening (mm)
jar_mouth_d = 60; // [20:0.5:200]
// jar: height of the threaded neck, from the shoulder to the rim (mm)
neck_h = 14; // [5:0.5:40]
// thread: outer diameter across the jar's thread crests (mm)
thread_d = 70; // [20:0.1:200]
// thread: pitch, the distance between two turns along the axis (mm; 6 turns per inch = 4.23)
thread_pitch = 4.23; // [1:0.01:10]
// thread: profile (round = glass jars and bottles; iso = metric; trapezoid = lids and lead screws)
thread_profile = "round"; // [round, iso, trapezoid, buttress]
// thread: depth from crest to root (mm; 0 = the profile's default)
thread_depth = 1.4; // [0:0.1:5]
// thread: number of starts (lug-style twist-off caps have 3 to 6)
thread_starts = 1; // [1:1:6]
// thread: hand (nearly all jars are right-handed)
thread_dir = "right"; // [right, left]
// thread: play between the jar's thread and the connector's, per side (mm)
thread_clr = 0.4; // [0.1:0.05:1.5]
// engagement: length of the connector's thread (mm; reduced if the jar's neck is shorter)
thread_len = 10; // [4:0.5:40]
// gap between the connector's lower end and the jar's shoulder (mm)
neck_clr = 2; // [0:0.5:10]
// where the jar's rim sits below the underside of the table (mm; negative = up inside the table opening)
jar_drop = 2; // [-40:1:100]
// gasket groove in the face the jar's rim presses against (for a cut rubber ring or a printed TPU ring)
gasket = false;
// gasket groove: width (mm)
gasket_w = 2.5; // [1:0.5:6]
// gasket groove: depth (mm)
gasket_depth = 1.2; // [0.4:0.2:3]

/* [Table and lip] */
// diameter of the hole in the tabletop (mm)
hole_d = 90; // [30:0.5:300]
// thickness of the tabletop (mm)
table_t = 25; // [5:1:120]
// play between the mount's tube and the hole, per side (mm)
hole_clr = 0.5; // [0:0.1:3]
// mounting lip: how far it reaches past the hole onto the table (mm; this is the visible rim)
lip_w = 15; // [4:0.5:80]
// mounting lip: thickness above the tabletop (mm)
lip_t = 5; // [3:0.5:20]
// mounting lip: outer top edge
lip_edge = "chamfer"; // [flat, chamfer, round]
// mounting lip: size of that edge (mm)
lip_edge_r = 2; // [0.5:0.5:10]
// pins that centre the tray on the lip: 3 pieces of 1.75 mm filament in holes in both (none = it just lies on the lip)
centring = "pins"; // [none, pins]
// pin diameter (mm; 1.75 = filament, 3 = 3 mm filament or a dowel)
pin_d = 1.75; // [1:0.05:5]
// wall of the mount's tube through the table (mm)
tube_wall = 2.4; // [1.6:0.2:8]
// wall round the connector's thread (mm)
conn_wall = 2.4; // [1.2:0.2:8]

/* [Tray] */
// outer diameter of the tray (mm; 0 = automatic: lies in the lip with a 3 mm band of lip round it)
tray_d = 0; // [0:1:400]
// height of the tray's rim above its underside (mm)
tray_h = 18; // [8:0.5:60]
// depth of the bowl below the rim, at the rim's inner wall (mm)
tray_depth = 12; // [3:0.5:50]
// width of the flat top of the rim (mm)
rim_w = 9; // [3:0.5:30]
// slope of the rim's inner wall (degrees from vertical)
rim_slope = 15; // [0:1:60]
// floor thickness at the opening's edge (mm)
base_t = 3; // [1.6:0.2:10]
// shape of the bowl from the rim's inner wall to the opening: straight cone, curved dish, flat floor with a step
bowl = "curved"; // [straight, curved, flat]
// opening in the middle of the tray (mm; 0 = automatic: about half the tray, at most the funnel or the tube)
open_d = 0; // [0:1:300]
// outer top edge of the tray
tray_edge = "round"; // [flat, chamfer, round]
// size of that edge (mm)
tray_edge_r = 2; // [0.5:0.5:10]

/* [Funnel] */
// funnel that guides ash into the jar: none = straight drop, fixed = part of the mount, insert = removable
funnel = "fixed"; // [none, fixed, insert]
// funnel: diameter of its lower opening (mm)
funnel_d = 30; // [10:1:200]
// funnel: wall angle (degrees from horizontal; 45 or more prints without support)
funnel_angle = 55; // [30:1:80]
// funnel: depth (mm; 0 = from the angle)
funnel_depth = 0; // [0:1:150]
// funnel: wall thickness (mm)
funnel_t = 2; // [1.2:0.2:5]
// chute: straight tube below the funnel (mm; 0 = none)
chute_len = 10; // [0:1:120]

/* [Cigarette rests] */
// cigarette size: sets the width of the rests (custom = cig_d)
cig = "regular"; // [regular, slim, superslim, cigarillo, cigar, custom]
// custom: cigarette diameter (mm)
cig_d = 8; // [4:0.1:25]
// number of rests
rest_count = 4; // [0:1:12]
// spacing between rests (degrees; 0 = spread evenly)
rest_spacing = 0; // [0:1:180]
// direction of the first rest (degrees; -90 = front)
rest_start = 45; // [-180:5:180]
// depth of a rest below the rim's top (mm; 0 = automatic from the cigarette)
rest_depth = 0; // [0:0.5:30]
// shape of a rest
rest_profile = "U"; // [U, V, flat]
// orientation of a rest (degrees off the radial direction)
rest_turn = 0; // [-60:5:60]

/* [Screw container] */
// printed container: outer diameter of the body (mm; 0 = automatic from the can liner or the thread)
cont_d = 0; // [0:1:300]
// printed container: height from its floor to its rim (mm; 0 = automatic from the can liner)
cont_h = 0; // [0:1:400]
// printed container: wall thickness (mm)
cont_wall = 2; // [1.2:0.2:6]
// printed container: floor thickness (mm)
cont_floor = 2; // [1.2:0.2:6]
// printed container: extra play of its thread in the connector, per side (mm; printed on printed)
cont_clr = 0.2; // [0:0.05:1]
// can liner: a cut can inside the container, located by rails (metal, easy to empty and to wash)
liner = true;
// can liner: outer diameter of the can (mm; slim 250 ml can 53, standard 330 ml can 66: needs a wide thread)
can_d = 53; // [20:0.5:200]
// can liner: height of the cut can (mm)
can_h = 80; // [10:1:300]
// rails: ring at the floor round the can's foot
rail_bottom = true;
// rails: ring round the can's top edge
rail_top = true;
// rails: full rings, or four short tabs (less in the way)
rail_style = "ring"; // [ring, tabs]
// rails: height (mm)
rail_h = 3; // [1:0.5:15]
// rails: thickness inwards from the wall, for the automatic container size (mm)
rail_t = 1.6; // [0.8:0.2:10]
// rails: play round the can, per side (mm)
rail_clr = 0.5; // [0.1:0.1:3]
// top rail: how far below the can's top edge its upper edge sits (mm)
rail_top_drop = 0; // [0:1:50]

/* [Extras] */
// lid on the tray: a disc with a pull tab, printed upside down
lid = false;
// lid thickness (mm)
lid_t = 2.4; // [1.2:0.2:6]
// snuffer: a bar across the tray's opening with a cone to stub out on
snuffer = false;
// snuffer: cone diameter at its foot (mm)
snuff_d = 14; // [6:1:40]
// snuffer: cone height (mm)
snuff_h = 12; // [4:1:40]
// snuffer: direction of the bar (degrees)
snuff_dir = 0; // [-90:5:90]

/* [Hidden] */

// ======================= library (inlined) =======================

// ----------------------- lib/core.scad -----------------------
// Core atoms shared by every project and library file.
// Projects:  include <../../lib/core.scad>   (include, not use: pick() reads the project's `part` variable and
//            the palette below are variables).   Library files: use <core.scad> for the modules and functions.

// ---------- project plumbing ----------
// render children only for the selected part ("all" = whole assembly); every part of a project goes through this
// and shows the part in its colour from the `parts` table (previews only; exports are unaffected)
function part_colour(n) = is_undef(parts) ? undef : let(r = [for (p=parts) if (p[0] == n && is_string(p[4]) && p[4][0] == "#") p[4]]) r[0];
// $shown = [[id, true / false], ...] switches parts of "all" off (the web configurator's "Show parts" checkboxes,
// added by tools/make_pages.py): a part that is switched off is neither shown nor exported with "all"
function part_shown(n) = is_undef($shown) ? true : let(r = [for (s=$shown) if (s[0] == n) s[1]]) len(r) == 0 || r[0];
module pick(n) {
    if ((part == "all" && part_shown(n)) || part == n) { c = part_colour(n); if (is_undef(c)) children(); else color(c) children(); }
}

// ---------- solids and transforms ----------
// extrude 2D children between two heights
module slab(z1, z2) { translate([0, 0, z1]) linear_extrude(z2 - z1) children(); }
// apply a 2x3 affine matrix [[a, b, tx], [c, d, ty]] to 2D children (fitted glyph / artwork placement)
module affine2d(m) { multmatrix([[m[0][0], m[0][1], 0, m[0][2]], [m[1][0], m[1][1], 0, m[1][2]], [0, 0, 1, 0], [0, 0, 0, 1]]) children(); }
// children plus their mirror image across the y axis
module mirror_pair() { children(); mirror([1, 0]) children(); }

// countersunk screw hole through a wall of thickness t (z=0..t), head sunk into the top face. Defaults: M3
module csk_hole(t, d=3.4, head_d=6.6, depth=1.55) {
    translate([0, 0, -1]) cylinder(d=d, h=t + 2, $fn=24);
    translate([0, 0, t - depth]) cylinder(d1=d, d2=head_d, h=depth + 0.01, $fn=32);
}

// ---------- 2D outline atoms ----------
// outline of children() as a band of width w, centred on the edge (or inside it with inside=true)
module stroke_2d(w=1, inside=false) {
    difference() { offset(delta=inside ? 0 : w/2) children(); offset(delta=inside ? -w : -w/2) children(); }
}
// band of width w set `inset` inside the edge of children() (borders, decorative grooves)
module border_2d(inset=0.9, w=0.5) { difference() { offset(delta=-inset) children(); offset(delta=-inset - w) children(); } }

// ---------- functions ----------
function sum(v, i=0) = i >= len(v) ? 0 : v[i] + sum(v, i + 1);
function polar(r, a) = [r*cos(a), r*sin(a)];
// quadratic Bezier p0 - c - p1 as n+1 points
function qbez(p0, c, p1, n=24) = [for (i=[0:n]) let(t=i/n) (1-t)*(1-t)*p0 + 2*(1-t)*t*c + t*t*p1];
// list without its first / without its first and last element (for joining curves)
function rest(l) = [for (i=[1:1:len(l)-1]) l[i]];
function inner(l) = [for (i=[1:1:len(l)-2]) l[i]];
// circle through three points -> [centre, radius]
function circle3(a, b, c) = let(
    d = 2*(a[0]*(b[1]-c[1]) + b[0]*(c[1]-a[1]) + c[0]*(a[1]-b[1])),
    ux = ((a*a)*(b[1]-c[1]) + (b*b)*(c[1]-a[1]) + (c*c)*(a[1]-b[1]))/d,
    uy = ((a*a)*(c[0]-b[0]) + (b*b)*(a[0]-c[0]) + (c*c)*(b[0]-a[0]))/d)
    [[ux, uy], norm(a - [ux, uy])];

// ---------- palette (viewer / 3MF colours; use these in `parts` tables so projects look alike) ----------
COL_WOOD      = "#7a2e1c";   // mahogany boards
COL_WOOD_DARK = "#3a2418";   // surround plates
COL_RAIL_WOOD = "#6b2f1a";
COL_BRASS     = "#c9a13b";   // rails
COL_GOLD      = "#e0b84a";   // sliders, highlights
COL_PLATE     = "#cdb87a";   // number plates
COL_TAN       = "#d9b98a";   // leather, titles
COL_SILVER    = "#b8b8b8";   // stoppers, hardware
COL_INK       = "#1a1a1a";   // black inlays, text
COL_BLACK     = "#151515";
COL_WHITE     = "#f2f2f2";
COL_GREY      = "#9aa4ad";   // utility parts
COL_GREY_DARK = "#3d4a54";
COL_FIXTURE   = "#4d6170";   // attachment plates
COL_CLEAR     = "#e9eef0";   // diffusers
COL_TERRACOTTA = "#c56a45";  // plant pots
COL_SAGE      = "#8fa98a";   // pot inserts, leaves
COL_WATER     = "#5aa7d8";   // water parts: floats, tanks
COL_PETAL     = "#f4c542";   // flowers, toppers


// ----------------------- lib/thread.scad -----------------------
// Printable screw threads, nuts and knobs: clamp screws, lids, adjusters, levelling feet.
// Use:  use <../../lib/thread.scad>
// Frame: the thread's axis is +Z, it starts at z = 0 and runs up to z = len.
//
// Any thread (jar necks, lids, containers): thread_solid() with a profile, depth, starts and hand; see below.
// Metric threads with the ISO coarse pitch (THREAD_ISO), a 60 degree profile with flat crests and roots. Printed
// threads need play: the rod is made `clr` smaller and the hole (thread_cutter) `clr` larger on the radius.
// Print rods standing (axis vertical); a threaded hole prints best with its axis vertical too. Below about M8,
// printed threads are weak: use a real bolt and a captive nut (thread_nut_trap) instead.
//
// The thread is built as one surface whose radius follows the helical profile, so it is always a single closed,
// manifold solid and renders fast in OpenSCAD 2021.

// [name, diameter, pitch] (ISO 261 coarse series)
THREAD_ISO = [["M6", 6, 1], ["M8", 8, 1.25], ["M10", 10, 1.5], ["M12", 12, 1.75], ["M16", 16, 2],
              ["M20", 20, 2.5], ["M24", 24, 3], ["M30", 30, 3.5]];
THREAD_SIZES = ["M6", "M8", "M10", "M12", "M16", "M20", "M24", "M30"];
THREAD_CLR = 0.25;          // play per side between a printed rod and a printed hole
function thread_clr() = THREAD_CLR;      // (for files that `use` this one: they cannot see its variables)
KNOB_STYLES = ["wave", "knurl", "round"];

function thread_spec(name) = let(r = [for (t=THREAD_ISO) if (t[0] == name) t]) len(r) > 0 ? r[0] : THREAD_ISO[4];
function thread_d(name) = thread_spec(name)[1];
function thread_pitch(name) = thread_spec(name)[2];
function thread_depth(pitch) = 0.5413*pitch;          // ISO basic profile: 5/8 of the fundamental triangle height

// Profiles (THREAD_PROFILES), share of one pitch: iso = 60 degree metric (crest 1/8, root 1/4); trapezoid = flat
// crest and root, 30 degree flanks (lead screws, lids); round = smooth wave like a glass jar or bottle neck;
// buttress = one steep and one gentle flank (takes load in one direction)
THREAD_PROFILES = ["iso", "trapezoid", "round", "buttress"];
// default thread depth (radial) of a profile at pitch p
function thread_profile_depth(p, profile="iso") = profile == "trapezoid" ? 0.5*p : profile == "round" ? 0.33*p
    : profile == "buttress" ? 0.6*p : thread_depth(p);
// height of the profile (0 = root, 1 = crest) at fraction f of a pitch
function _thr_t(f, profile) =
    profile == "round" ? 0.5 + 0.5*cos(360*f)
  : profile == "trapezoid" ? (f < 0.25 ? 1 : f < 0.5 ? 1 - (f - 0.25)/0.25 : f < 0.75 ? 0 : (f - 0.75)/0.25)
  : profile == "buttress" ? (f < 0.15 ? 1 : f < 0.75 ? 1 - (f - 0.15)/0.6 : f < 0.9 ? 0 : (f - 0.9)/0.1)
  : (f < 0.125 ? 1 : f < 0.5 ? 1 - (f - 0.125)/0.375 : f < 0.75 ? 0 : (f - 0.75)/0.25);
// radius of the threaded surface at angle a (degrees) and height z: depth h (0 = the profile's default), `starts`
// thread starts (the lead is starts * p), left = left-hand
function _thr_r(d, p, a, z, h=0, profile="iso", starts=1, left=false) = let(
    f = ((z/p - starts*(left ? -a : a)/360)%1 + 1)%1, hh = h > 0 ? h : thread_profile_depth(p, profile))
    d/2 - hh + hh*_thr_t(f, profile);
// the threaded solid: rod of nominal diameter d (minus 2*clr), pitch p, length len; chamfer = 45 degree lead-in at
// both ends (0 = none). grow > 0 makes a cutter for a threaded hole (the same surface, larger).
// profile / depth / starts / left: see _thr_r (defaults = ISO metric). Two threads are in phase (they mate) when
// their z = 0 lie a whole number of pitches apart. fn: points round the axis (use ~2 per mm of circumference for
// large jar threads, and at least 24 per start)
module thread_solid(d, p, len, grow=0, chamfer=true, fn=48, profile="iso", depth=0, starts=1, left=false) {
    n = fn; k = max(2, ceil(len/(p/8)));
    hh = depth > 0 ? depth : thread_profile_depth(p, profile);
    ch = chamfer ? hh : 0;
    pts = concat(
        [for (j=[0:k]) let(z = len*j/k) for (i=[0:n-1]) let(a = 360*i/n,
            r = _thr_r(d, p, a, z, hh, profile, starts, left) + grow,
            cut = d/2 + grow - (ch > 0 ? max(0, ch - min(z, len - z)) : 0))   // chamfered ends: the crest is cut down
            [min(r, cut)*cos(a), min(r, cut)*sin(a), z]],
        [[0, 0, 0], [0, 0, len]]);
    c0 = (k + 1)*n; c1 = c0 + 1;
    faces = concat(
        [for (j=[0:k-1]) for (i=[0:n-1]) each [[j*n + i, (j+1)*n + (i+1)%n, j*n + (i+1)%n], [j*n + i, (j+1)*n + i, (j+1)*n + (i+1)%n]]],
        [for (i=[0:n-1]) [c0, i, (i+1)%n]],
        [for (i=[0:n-1]) [c1, k*n + (i+1)%n, k*n + i]]);
    polyhedron(pts, faces, convexity=4);
}
// a printed threaded rod of size `name` (THREAD_SIZES), `len` long
module thread_rod(name="M16", len=30, clr=THREAD_CLR) {
    thread_solid(thread_d(name) - 2*clr, thread_pitch(name), len);
}
// cutter for a threaded hole of size `name`, `len` deep (reaches 0.01 past both ends); countersink = lead-in cone
module thread_cutter(name="M16", len=20, clr=THREAD_CLR, countersink=true) {
    d = thread_d(name); p = thread_pitch(name);
    translate([0, 0, -0.01]) thread_solid(d, p, len + 0.02, grow=clr, chamfer=false);
    if (countersink) for (z=[0, len]) translate([0, 0, z]) cylinder(d1=z == 0 ? d + 2*clr + 1 : d - 2*thread_depth(p), d2=z == 0 ? d - 2*thread_depth(p) : d + 2*clr + 1,
        h=(1 + 2*clr + 2*thread_depth(p))/2, center=true, $fn=61);   // 61: no vertex in line with the thread's 48
}
// pocket for a real hex nut (across flats s, height h), axis +Z from z = 0 (cutter)
module thread_nut_trap(s=13, h=6.5, clr=0.2) { cylinder(d=(s + 2*clr)/cos(30), h=h + clr, $fn=6); }

// grip knob, axis +Z from z = 0: "wave" = wavy rim (as on many printed clamps), "knurl" = straight ridges,
// "round" = plain with a rounded top edge
module thread_knob(d=30, h=12, style="wave", waves=8) {
    if (style == "round") hull() { cylinder(d=d, h=h - 1.5, $fn=72); cylinder(d=d - 3, h=h, $fn=72); }
    else if (style == "knurl") linear_extrude(h) polygon([for (i=[0:71]) let(a = i*5, r = d/2 - (i%3 == 0 ? 1.2 : 0)) r*[cos(a), sin(a)]]);
    else for (s=[0, 1]) translate([0, 0, s*h/2]) linear_extrude(h/2 + (s == 0 ? 0.01 : 0), twist=(s == 0 ? 1 : -1)*180/waves, slices=8)
        rotate(s == 0 ? 0 : -180/waves) polygon([for (i=[0:143]) let(a = i*2.5) (d/2 - 1.2 + 1.2*cos(a*waves))*[cos(a), sin(a)]]);
}


// ======================= ashtray.scad: the rest =======================
/* [Hidden] */
$fn = 96;
cutaway = false;                                                 // README pictures: the front half cut away
// jar presets: [jar_d, jar_h, mouth, neck_h, thread_d, pitch, profile, depth, starts]. Mason jars: 70-450 and 86-450
// finishes (70 / 86 mm), 6 turns per inch; pint sizes. Measured jars differ by a few tenths: check with a caliper
JARS = [
  ["mason_regular", [78, 130, 60, 14, 70, 4.23, "round", 1.4, 1]],
  ["mason_wide",    [92, 122, 75, 14, 86, 4.23, "round", 1.4, 1]]
];
// cigarette diameters (mm)
CIGS = [["regular", 7.8], ["slim", 6.2], ["superslim", 5.4], ["cigarillo", 8.5], ["cigar", 18]];
ji = search([jar_preset], JARS)[0];
J = is_num(ji) ? JARS[ji][1] : [jar_d, jar_h, jar_mouth_d, neck_h, thread_d, thread_pitch, thread_profile, thread_depth, thread_starts];
j_d = J[0]; j_h = J[1]; j_neck = J[3]; td = J[4]; tp = J[5]; tprof = J[6];
th = J[7] > 0 ? J[7] : thread_profile_depth(tp, tprof);         // thread depth used
tst = J[8]; tleft = thread_dir == "left";
j_mouth = min(J[2], 2*(J[4]/2 - th - 1.5));                      // the jar's opening (inside its neck)
ci = search([cig], CIGS)[0];
c_d = is_num(ci) ? CIGS[ci][1] : cig_d;                          // cigarette diameter
printed = reservoir == "printed";
fnt = max(96, ceil(PI*td/1.5/4)*4);                              // points round the thread (~1.5 mm apart)
ch_e = 0.6;                                                      // small chamfers on edges that touch something

// ---------- heights and radii ----------
tl = min(thread_len, j_neck - neck_clr);                         // connector thread length
tl_note = thread_len > tl + 0.01 ? str("thread engagement reduced to ", tl, " mm: the jar's neck is only ", j_neck, " mm high (less neck_clr)") : "";
assert(tl >= 3, str("the jar's neck (", j_neck, " mm) leaves no room for a thread: lower neck_clr"));
r_root = td/2 - th;                                              // the jar thread's root radius
r_minor = r_root + thread_clr;                                   // the connector's thread crests (inner radius)
tube_or = hole_d/2 - hole_clr;                                   // tube through the table
cw = max(1.2, min(conn_wall, tube_or - td/2 - thread_clr));      // wall round the thread (thinner if the hole is tight)
conn_or = td/2 + thread_clr + cw;                                // connector outer radius
assert(conn_or <= tube_or + 0.01, str("the connector (", 2*(td/2 + thread_clr + 1.2), " mm) does not pass through the table opening (",
       hole_d, " mm): make hole_d at least ", ceil(td + 2*thread_clr + 2.4 + 2*hole_clr), " mm or use a jar with a smaller thread"));
cw_note = cw < conn_wall - 0.01 ? str("connector wall reduced to ", cw, " mm so the connector passes through the table opening") : "";
r_b = tube_or - tube_wall;                                       // bore of the tube
r_stop = r_minor - 3;                                            // the jar rim presses on the ring from r_stop to r_minor
sh_t = 2;                                                        // thickness of that ring
lip_r = hole_d/2 + lip_w;
// funnel insert: flange in a counterbore under the tray
// the insert's flange is a 45 degree cone in a matching countersink at the top of the bore (both print without support)
fl_w = 2.5;
pins = centring == "pins";
pin_l = 3;                                                       // pin depth in each part
lip_need = max(funnel == "insert" ? fl_w + 0.3 : 0, pins ? pin_l + 1.2 : 0, 3);
lip_tu = max(lip_t, lip_need);                                   // lip thickness used
lip_note = lip_t < lip_need - 0.01 ? str("lip made ", lip_tu, " mm thick: the ", pins ? "pin holes" : "funnel's flange", " need it") : "";
z_p = lip_tu;                                                    // the tray's underside (the lip's flat top)
r_cb = r_b + fl_w;                                               // countersink for the insert's flange, at the top
cs_dz = 0.3*sqrt(2);                                             // the insert sits this much lower: 0.3 mm play in the bore
z_ft = z_p - (funnel == "insert" ? cs_dz : 0);                   // funnel top (inside the mount)
// the jar's rim: its shoulder stays below the table, the stop ring below the tray
neck_up = reservoir == "printed" ? tl + neck_clr : j_neck;
z_rim_ask = -table_t - jar_drop;
z_rim = min(z_rim_ask, -table_t + neck_up, z_ft - sh_t - max(0, r_b - r_stop) - 2);
rim_note = z_rim < z_rim_ask - 0.01 ? str("jar rim set ", -z_rim - table_t, " mm below the table instead of ", jar_drop, ": its shoulder must stay below the table") : "";
z_bot = z_rim - tl;                                              // connector's lower end
z_s = z_rim + sh_t;

// ---------- tray ----------
tr_auto = lip_r - 3;
tr_want = tray_d > 0 ? tray_d/2 : tr_auto;
tr_max = lip_r;
tr_min = (funnel == "insert" ? r_cb : r_b) + (pins ? 4 + pin_d + funnel_t/sin(funnel_angle) : 4);   // it must lie on at least 4 mm of lip (and the pins)
r_tr = max(tr_min, min(tr_want, tr_max));
tr_note = abs(r_tr - tr_want) > 0.01 ? str("tray made ", 2*r_tr, " mm wide: ", r_tr < tr_want ? "it must fit in the lip" : "it must lie on the lip") : "";
z_rt = z_p + tray_h;                                             // rim top
// funnel
fa = funnel_angle; ft_h = funnel_t/sin(fa);                      // wall thickness measured level
r_fm = funnel == "insert" ? r_b - 0.3 - ft_h : r_b;              // funnel mouth (inner)
r_th = funnel_d/2;                                               // throat (inner)
f_depth0 = funnel_depth > 0 ? funnel_depth : max(0, r_fm - r_th)*tan(fa);
f_ok = funnel != "none" && r_fm > r_th + 1;
f_note = funnel != "none" && !f_ok ? "funnel left out: its lower opening is as wide as the tube" : "";
z_th = z_ft - f_depth0;                                          // throat
z_fb0 = z_th - chute_len;                                        // lower end
// outer radius of the funnel at height z
function f_out(z) = z >= z_th ? r_th + (z - z_th)*(r_fm - r_th)/max(0.01, z_ft - z_th) + ft_h : r_th + funnel_t;
// it must not hit the jar's mouth or the printed container's neck, nor (insert) the stop ring in the mount
cp_core = td/2 - cont_clr - th;                                  // printed container: thread root radius
cp_ni = cp_core - cont_wall;                                     // printed container: neck inner radius
r_mo = printed ? cp_ni : j_mouth/2;                              // opening below the rim
z_clip_jar = f_ok && z_fb0 < z_rim && f_out(z_rim) > r_mo - 1 ? z_rim + 0.5 : -1e4;
z_clip_stop = f_ok && funnel == "insert" && z_fb0 < z_s + max(0, r_b - r_stop) && f_out(min(z_ft, z_s + max(0, r_b - r_stop))) > r_stop - 0.3
              ? z_s + max(0, r_b - r_stop) + 0.5 : -1e4;
z_floor_in = printed ? (cont_h > 0 ? z_rim - cont_h + cont_floor : -1e4) : z_rim - j_h + 5;   // inside floor (an automatic container grows instead)
z_clip_floor = f_ok && z_fb0 < z_floor_in + 15 ? z_floor_in + 15 : -1e4;
z_fb = max(z_fb0, z_clip_jar, z_clip_stop, z_clip_floor);        // lower end used
fc_note = f_ok && z_fb > z_fb0 + 0.01 ? str("funnel shortened to end ", round((z_ft - z_fb)*10)/10, " mm below its top: further down it would hit ",
          z_clip_floor >= max(z_clip_jar, z_clip_stop) ? "the floor (it stays 15 mm above it)" : z_clip_stop > z_clip_jar ? "the stop ring in the mount (insert)" : printed ? "the container's neck" : "the jar's mouth") : "";
// tray opening
r_o_max = f_ok ? r_fm : r_b;                                     // ash must fall into the funnel or the tube
r_o = open_d > 0 ? min(open_d/2, r_o_max) : min(r_o_max, max(r_th + 5, 0.55*r_tr));   // automatic: a bowl round it
o_note = open_d > 0 && open_d/2 > r_o_max + 0.01 ? str("tray opening reduced to ", 2*r_o, " mm: ash must fall into the ", f_ok ? "funnel" : "tube") : "";
// bowl: from the rim's inner wall foot to the opening's edge
rim_wu = max(2, min(rim_w, r_tr - r_o - 6));                     // rim width used
r_wi = r_tr - rim_wu;                                            // rim's inner edge at the top
rw_note = rim_w > rim_wu + 0.01 ? str("rim made ", rim_wu, " mm wide: the tray is small for its opening") : "";
z_bw = z_rt - min(tray_depth, tray_h - base_t);                  // bowl edge at the rim wall
r_bw = max(r_o + 2, r_wi - (z_rt - z_bw)*tan(rim_slope));
z_bo = z_p + base_t;                                             // bowl at the opening's edge
// rests
r_dep = rest_depth > 0 ? rest_depth : max(5, 0.8*c_d);
r_dep_u = min(r_dep, z_rt - z_bw + 1.5);                         // not much below the bowl's edge
rd_note = rest_count > 0 && r_dep > r_dep_u + 0.01 ? str("rests made ", r_dep_u, " mm deep: the bowl is shallower") : "";
rest_w = c_d + 1;
rest_step = rest_spacing > 0 ? rest_spacing : 360/max(1, rest_count);

// ---------- printed container ----------
can_r = can_d/2;
ci_auto = can_r + rail_clr + rail_t;                             // inner radius from the rails
cr_auto = max(ci_auto + cont_wall, cp_core);                     // never narrower than the neck
r_c = cont_d > 0 ? max(cont_d/2, cp_core) : cr_auto;          // never narrower than the neck (no overhang)
cd_note = printed && cont_d > 0 && cont_d/2 < cp_core - 0.01 ? str("container made ", 2*r_c, " mm wide: as wide as its threaded neck") : "";
r_ci = r_c - cont_wall;                                          // container inner radius (body)
neck_c = tl + neck_clr;                                          // container neck from its rim to the shoulder
z_neck = z_rim - neck_c;
sh_c = max(0, r_c - cp_core);                                    // 45 degree shoulder height
can_fits_neck = can_r + rail_clr <= cp_ni + 0.01;
can_fits_body = can_r + rail_clr <= r_ci + 0.01;
can_ok = printed && liner && can_fits_neck && can_fits_body;
rail_tu = r_ci - can_r - rail_clr;                               // rail thickness used
cont_h_auto = max(cont_floor + (liner ? can_h + 3 : 40) + sh_c + neck_c, z_rim - (f_ok ? z_fb : z_rim) + 15 + cont_floor);   // the can, or 15 mm under the funnel
c_h = cont_h > 0 ? cont_h : cont_h_auto;
z_cf = z_rim - c_h;                                              // container's underside
z_cft = z_cf + cont_floor;                                       // floor top
can_hmax = (z_neck - sh_c) - z_cft - 1;                          // room below the shoulder
can_hu = min(can_h, can_hmax);
can_note = !printed || !liner ? "" : !can_fits_neck ? str("the can (", can_d, " mm) does not pass through the neck (", 2*cp_ni - 2*rail_clr,
           " mm): pick a wider thread (mason_wide) or a slimmer can; left out")
         : !can_fits_body ? str("the can (", can_d, " mm) is wider than the container (", 2*r_ci, " mm inside): left out")
         : can_h > can_hu + 0.01 ? str("cut the can to ", floor(can_hu), " mm: the container is only that tall below the shoulder") : "";
rails_on = can_ok && rail_tu >= 0.4;
c_ml = printed ? PI*r_ci*r_ci*((z_neck - sh_c) - z_cft)/1000 : 0;
assert(!printed || c_h >= neck_c + sh_c + cont_floor + 10, str("the container is too short: make cont_h at least ", ceil(neck_c + sh_c + cont_floor + 10), " mm"));

// centring pins
pin_a0 = rest_count > 0 ? rest_start + rest_step/2 : 90;          // between rests
pin_r = (max(funnel == "insert" ? r_cb : f_ok ? r_b + ft_h : r_b, r_o) + 1.5 + pin_d/2 + min(r_tr, lip_r) - 2 - pin_d/2)/2;   // over the lip, under the tray
pin_lt = min(pin_l, (pin_r >= r_bw ? z_bw - z_p : base_t) - 1);  // depth in the tray (thinner where the bowl is low)
pin_len = pin_l + pin_lt - 0.6;                                  // cut the pins to this
notes = [rim_note, rw_note, cd_note, tl_note, cw_note, lip_note, tr_note, f_note, fc_note, o_note, rd_note, can_note,
         f_ok && fa < 45 ? str("funnel angle ", fa, " degrees: under 45 the funnel needs support in print") : ""];
for (n=notes) if (n != "") echo(str("WARNING: ", n));

// tables read by the tools
parts = [
  ["tray", "Ashtray top", "PETG / ASA", [0, 0, 70], COL_GREY_DARK],
  ["mount", "Mounting lip + connector", "PETG / ASA", [0, 0, 30], COL_FIXTURE, "print=x180"],
  ["funnel", "Funnel insert", "PETG / ASA", [0, 0, 50], COL_GREY, "print=x180"],
  ["lid", "Lid", "PETG / PLA", [0, 0, 100], COL_GREY_DARK, "print=x180"],
  ["container", "Screw container", "PETG", [0, 0, -40], COL_GREY],
  ["hw_jar", "Glass jar (reference, back half)", "your jar", [0, 0, -40], COL_CLEAR],
  ["hw_can", "Cut can liner (reference)", "your can", [0, 0, -40], COL_SILVER],
  ["hw_table", "Tabletop (reference, back half)", "your table", [0, 0, 0], COL_WOOD],
  ["hw_pins", str("Centring pins, ", pin_d, " x ", pin_len, " mm (filament)"), "", [0, 0, 50], COL_WHITE, "pieces=3"]
];
checks = concat(
  [["tray", "mount", ">=", 0], ["tray", "mount", "<=", 0.05], ["mount", "hw_table", ">=", 0], ["mount", "hw_table", "<=", 0.05]],
  [[printed ? "container" : "hw_jar", "mount", ">=", 0]],
  f_ok && funnel == "insert" ? [["funnel", "mount", ">=", 0], ["funnel", "mount", "<=", 0.05], ["funnel", "tray", ">=", 0]] : [],
  f_ok && funnel == "insert" ? [["funnel", printed ? "container" : "hw_jar", "clear"]] : [],
  can_ok ? [["hw_can", "container", ">=", 0]] : [],
  lid ? [["lid", "tray", ">=", 0], ["lid", "tray", "<=", 0.05]] : []);
report = [["thread (mm)", td], ["pitch", tp], ["engagement", tl], ["connector outer diameter", 2*conn_or],
          ["tube outer diameter", 2*tube_or], ["lip outer diameter", 2*lip_r], ["tray diameter", 2*r_tr],
          ["tray opening", 2*r_o], ["funnel", f_ok ? 1 : 0], ["funnel lower end below the tabletop", f_ok ? -z_fb : 0],
          ["jar rim below the tabletop", -z_rim], ["rest width", rest_w], ["rest depth", r_dep_u],
          ["container outer diameter", printed ? 2*r_c : 0], ["container height", printed ? c_h : 0],
          ["container (ml)", c_ml], ["can liner fits", can_ok ? 1 : 0], ["max can height", printed ? floor(can_hmax) : 0],
          ["rail thickness", rails_on ? rail_tu : 0], ["pin length", pins ? pin_len : 0], ["settings used as asked", len([for (n=notes) if (n != "") n]) == 0 ? 1 : 0]];

// ---------- profiles (r, z) for rotate_extrude ----------
// a top outer corner at (r, z): flat, chamfer or round of size e, as points from the side up to the top
function edge_pts(r, z, style, e) = style == "chamfer" ? [[r, z - e], [r - e, z]]
    : style == "round" ? [for (i=[0:8]) let(a = 90*i/8) [r - e + e*cos(a), z - e + e*sin(a)]] : [[r, z]];

// tray: underside at z_p, rim top at z_rt
function bowl_pts() = let(r_s = r_o + (z_bw - z_bo))
    bowl == "flat" && r_s < r_bw - 2 ? [[r_bw, z_bw], [r_s, z_bw], [r_o, z_bo]]   // flat floor, 45 degree step down to the opening
  : bowl == "curved" ? qbez([r_bw, z_bw], [r_o + (r_bw - r_o)*0.15, z_bo], [r_o, z_bo], 16)   // dish
  : [[r_bw, z_bw], [r_o, z_bo]];
function tray_pts() = concat([[r_o, z_p], [r_tr - ch_e, z_p], [r_tr, z_p + ch_e]],
    edge_pts(r_tr, z_rt, tray_edge, min(tray_edge_r, rim_wu - 1, tray_h - 2)), [[r_wi, z_rt]], bowl_pts());
// mount solid: lip, tube through the table, 45 degree taper down to the connector
module mount_body() {
    k = max(0, tube_or - conn_or);
    zt1 = -table_t - k;                                          // the taper starts here
    r_bot = max(conn_or, tube_or - max(0, -table_t - z_bot));
    rotate_extrude($fn=fnt) polygon(concat(
        [[0, z_bot], [r_bot - ch_e, z_bot], [r_bot, z_bot + ch_e]],
        z_bot + ch_e < zt1 ? [[conn_or, zt1]] : [], z_bot + ch_e < -table_t ? [[tube_or, -table_t]] : [],
        [[tube_or, 0], [lip_r, 0]], edge_pts(lip_r, lip_tu, lip_edge, min(lip_edge_r, lip_w - 1, lip_tu - 1)), [[0, lip_tu]]));
}
// mount bore above the jar's rim: stop ring, then 45 degrees out to the tube's bore (or a step in)
module mount_bore() {
    // the 45 degree cone keeps tube_wall from the outside: up the connector's wall, then along the taper to the tube
    rc = conn_or - tube_wall; zt1 = -table_t - max(0, tube_or - conn_or);
    hits = z_s < zt1 && r_stop + (zt1 - z_s) > rc;
    rotate_extrude($fn=fnt) polygon(concat([[0, z_rim - 0.01], [r_stop, z_rim - 0.01], [r_stop, z_s]],
        r_b <= r_stop ? [[r_b, z_s]] : hits ? [[rc, z_s + rc - r_stop], [rc, zt1], [r_b, zt1 + r_b - rc]] : [[r_b, z_s + r_b - r_stop]],
        [[r_b, lip_tu + 1], [0, lip_tu + 1]]));
    if (funnel == "insert") translate([0, 0, z_p - fl_w]) cylinder(r1=r_b, r2=r_cb + 0.01, h=fl_w + 0.01);   // countersink for the flange
}
// thread of the connector (cutter) and the jar or container (rod): z = 0 of both a whole number of pitches below the rim
module jar_thread(len, grow=0, d=td, chamfer=true) {
    thread_solid(d, tp, len, grow=grow, chamfer=chamfer, fn=fnt, profile=tprof, depth=th, starts=tst, left=tleft);
}
module mount_thread_cut() {
    z0 = z_rim - tp*ceil(tl/tp + 1);
    translate([0, 0, z0]) jar_thread(z_rim + 0.01 - z0, grow=thread_clr, chamfer=false);
    translate([0, 0, z_bot - 0.01]) cylinder(r1=td/2 + thread_clr + 0.6, r2=r_minor - 0.01, h=td/2 + 0.6 - r_root + 0.01, $fn=fnt + 1);   // lead-in
}
module gasket_groove() {
    rg = (r_stop + r_minor)/2;
    translate([0, 0, z_rim - 0.01]) difference() { cylinder(r=rg + gasket_w/2, h=gasket_depth + 0.01); translate([0, 0, -1]) cylinder(r=rg - gasket_w/2, h=gasket_depth + 2); }
}
// funnel shell: inner surface from the mouth r_fm at z_ft down to the throat, chute below; clipped at z_fb
module funnel_shell(flange=false) {
    sl = (r_fm - r_th)/max(0.01, z_ft - z_th);                   // run per mm of height
    fth = funnel_t*sqrt(1 + sl*sl);                              // wall measured level
    intersection() {
        rotate_extrude($fn=fnt) polygon(concat([[r_fm, z_ft], [r_th, z_th]],
            chute_len > 0 ? [[r_th, z_fb0 - 1], [r_th + funnel_t, z_fb0 - 1], [r_th + funnel_t, z_th - (fth - funnel_t)/max(0.01, sl)]]
                          : [[r_th + fth, z_th]],
            [[r_fm + fth, z_ft]]));
        translate([0, 0, z_fb]) cylinder(r=r_fm + fth + 1, h=z_ft - z_fb);
    }
    // insert: 45 degree flange resting in the countersink (its cone lies on the countersink's, cs_dz lower)
    if (flange) rotate_extrude($fn=fnt) polygon([[r_fm, z_ft], [r_cb - cs_dz, z_ft], [r_b - 0.3, z_p - fl_w - 0.3], [r_fm, z_p - fl_w - 0.3]]);
}

// ---------- centring pins ----------
module pin_holes(z0, h) { for (k=[0:2]) rotate(pin_a0 + 120*k) translate([pin_r, 0, z0]) cylinder(d=pin_d + 0.25, h=h + 0.01, $fn=16); }
module pins_ref() { for (k=[0:2]) rotate(pin_a0 + 120*k) translate([pin_r, 0, z_p - pin_l + 0.3]) cylinder(d=pin_d, h=pin_len, $fn=16); }

// ---------- solids ----------
module tray() {
    difference() {
        rotate_extrude($fn=fnt) polygon(tray_pts());
        if (rest_count > 0) for (i=[0:1:rest_count - 1]) rotate(rest_start + i*rest_step) translate([(r_wi + r_tr)/2, 0, z_rt - r_dep_u]) rotate(rest_turn)
            rotate([90, 0, 90]) linear_extrude(r_tr - r_bw + 8, center=true) rest_2d();   // across the rim
        if (pins) pin_holes(z_p - 0.01, pin_lt);
    }
    if (snuffer) {                                               // bar across the opening, cone in the middle
        intersection() {
            rotate(snuff_dir) translate([-r_o - 1, -3, z_p]) cube([2*r_o + 2, 6, base_t]);
            translate([0, 0, z_p - 1]) cylinder(r=r_o + 0.5, h=base_t + 2);
        }
        translate([0, 0, z_p + base_t - 0.01]) cylinder(d1=min(snuff_d, 2*r_o - 4), d2=2, h=snuff_h, $fn=48);
        translate([0, 0, z_p]) cylinder(d=min(snuff_d, 2*r_o - 4), h=base_t, $fn=48);
    }
}
// cross-section of a rest (in the plane across it), bottom at y = 0
module rest_2d() {
    big = 40;
    if (rest_profile == "U") { translate([0, rest_w/2]) circle(d=rest_w, $fn=32); translate([-rest_w/2, rest_w/2]) square([rest_w, big]); }
    else if (rest_profile == "V") polygon([[0, 0], [rest_w*0.75, rest_w*0.75*1.2], [rest_w*0.75 + big, big], [-rest_w*0.75 - big, big], [-rest_w*0.75, rest_w*0.75*1.2]]);
    else translate([-rest_w/2, 0]) square([rest_w, big]);
}
module mount() {
    difference() {
        mount_body();
        mount_bore();
        mount_thread_cut();
        if (gasket) gasket_groove();
        if (pins) pin_holes(z_p - pin_l, pin_l);
    }
    if (f_ok && funnel == "fixed") funnel_shell();
}
module lid_part() {                                              // disc on the rim, centring ring inside it, pull tab at the front
    translate([0, 0, z_rt]) {
        cylinder(r=r_tr, h=lid_t);
        translate([0, -r_tr + 2, 0]) hull() { cylinder(r=2, h=lid_t, $fn=24); translate([0, -10, 0]) cylinder(r=6, h=lid_t, $fn=32); }
        rr = r_wi - 0.4;                                         // follows the rim's sloped inner wall
        translate([0, 0, -2.5]) difference() { cylinder(r1=rr - 2.5*tan(rim_slope) - 0.2, r2=rr, h=2.51); translate([0, 0, -1]) cylinder(r=rr - 2.5*tan(rim_slope) - 2, h=5); }
    }
}
// printed screw container: body, 45 degree shoulder, threaded neck; rails for the can
module container() {
    rn = cp_ni;
    difference() {
        union() {
            rotate_extrude($fn=fnt) polygon(concat([[0, z_cf], [r_c - ch_e, z_cf], [r_c, z_cf + ch_e]],
                sh_c > 0 ? [[r_c, z_neck - sh_c], [cp_core + 0.01, z_neck]] : [[r_c, z_neck]], [[rn, z_neck], [0, z_neck]]));
            z0 = z_rim - tp*floor(neck_c/tp);                    // in phase with the connector
            translate([0, 0, z0]) jar_thread(z_rim - z0, d=td - 2*cont_clr);
            translate([0, 0, z_neck - 0.01]) cylinder(r=cp_core + 0.02, h=z0 - z_neck + 0.02);
        }
        dz = cont_wall*(sqrt(2) - 1);                            // the 45 degree shoulder keeps the wall's thickness
        rotate_extrude($fn=fnt) polygon(concat([[0, z_cft], [r_ci, z_cft]], sh_c > 0 ? [[r_ci, z_neck - sh_c - dz], [rn, z_neck - sh_c - dz + r_ci - rn]] : [],
            [[rn, z_rim + 1], [0, z_rim + 1]]));
    }
    if (rails_on) {
        if (rail_bottom) rail(z_cft, false);
        if (rail_top) rail(z_cft + can_hu - rail_top_drop - rail_h, true);
    }
}
// rail: ring (or four tabs) from the wall in to the can's play; 45 degree lead-in above, the top one 50 degrees below
module rail(z0, top) {
    ri = can_r + rail_clr; t = rail_tu;
    if (rail_style == "tabs") intersection() { rail_ring(z0, top, ri, t); for (a=[45:90:315]) rotate(a) translate([0, -6, z0 - t - 1]) cube([r_ci + 2, 12, rail_h + 2*t + 2]); }
    else rail_ring(z0, top, ri, t);
}
module rail_ring(z0, top, ri, t) {
    rotate_extrude($fn=fnt) polygon(top ? [[r_ci + 0.01, z0 - 1.2*t], [ri, z0], [ri, z0 + rail_h], [r_ci + 0.01, z0 + rail_h + t]]
                                        : [[r_ci + 0.01, z0 - 0.01], [ri, z0 - 0.01], [ri, z0 + rail_h], [r_ci + 0.01, z0 + rail_h + t]]);
}
// reference: the jar (back half), the can, the table
module jar_ref() {
    zt0 = z_rim - tp*max(1, floor((j_neck - 1)/tp));                    // jar thread, in phase with the connector
    jt_len = z_rim - 1.5 - zt0;
    zn = z_rim - j_neck;                                         // shoulder
    rb = j_d/2; sh = max(0, rb - r_root); zb = z_rim - j_h;
    intersection() {
        difference() {
            union() {
                rotate_extrude($fn=fnt) polygon([[0, zb], [rb - 3, zb], [rb, zb + 3], [rb, zn - sh], [r_root, zn], [r_root, z_rim - 0.5], [r_root - 0.5, z_rim], [0, z_rim]]);
                translate([0, 0, zt0]) jar_thread(jt_len);
            }
            rotate_extrude($fn=fnt) polygon([[0, zb + 5], [rb - 3, zb + 5], [rb - 3, zn - sh], [j_mouth/2, zn - sh + rb - 3 - j_mouth/2], [j_mouth/2, z_rim + 1], [0, z_rim + 1]]);
        }
        translate([-rb - 1, 0, zb - 1]) cube([2*rb + 2, rb + 1, j_h + 2]);   // back half (sized to the jar: previews frame it)
    }
}
module can_ref() {
    translate([0, 0, z_cft]) difference() { cylinder(r=can_r, h=can_hu); translate([0, 0, 0.3]) cylinder(r=can_r - 0.3, h=can_hu); }
}
module table_ref() {
    s = lip_r + 30;
    intersection() {
        translate([0, 0, -table_t]) difference() { translate([-s, -s, 0]) cube([2*s, 2*s, table_t]); translate([0, 0, -1]) cylinder(d=hole_d, h=table_t + 2); }
        translate([-s - 1, 0, -table_t - 1]) cube([2*s + 2, s + 1, table_t + 2]);
    }
}

// ---------- assembly ----------
module cut() { if (cutaway) intersection() { children(); let(zl = min(z_rim - j_h, z_cf) - 5) translate([-lip_r - 40, 0, zl]) cube([2*lip_r + 80, lip_r + 40, z_rt + 30 - zl]); } else children(); }
pick("tray") cut() tray();
pick("mount") cut() mount();
if (f_ok && funnel == "insert") pick("funnel") cut() funnel_shell(true);
if (lid) pick("lid") cut() lid_part();
if (printed) pick("container") cut() container();
if (!printed) pick("hw_jar") jar_ref();
if (can_ok) pick("hw_can") can_ref();
pick("hw_table") table_ref();
if (pins) pick("hw_pins") pins_ref();

