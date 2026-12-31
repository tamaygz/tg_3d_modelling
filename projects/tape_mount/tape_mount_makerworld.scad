// tape_mount.scad with its library inlined into one file (tools/flatten_scad.py); do not edit:
// change projects/tape_mount/tape_mount.scad and lib/ in https://github.com/tamaygz/tg_3d_modelling and regenerate.
// Licence: CC BY-NC-SA 4.0 (see LICENSE in the repository).
// Tape mount: a half-moon hook that a roll of tape hangs on by its core, on a plate that sits against a wall,
// or on a web under a shelf (top) or on a desk (bottom). Presets for common EU tape rolls, or your own sizes.
// Mounts with the snap-in attachment plates from lib/attach.scad (sockets in the plate's back or in the flange).
// Frame: the back plate lies in XY with its back on z = 0, the hook points to +z, +y is up; the roll's axis is z.

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Tape roll] */
// tape roll (EU sizes: 76 mm / 3" core for duct, masking, packing and double-sided tape, 38 mm for electrical, 25 mm / 1" for office and washi tape; outer diameters are estimates from length x thickness: measure yours or use custom)
preset = "duct tape 50 mm x 50 m"; // [duct tape 50 mm x 50 m, duct tape 50 mm x 25 m, painter's tape 50 mm x 50 m, painter's tape 38 mm x 50 m, painter's tape 30 mm x 50 m, painter's tape 25 mm x 50 m, painter's tape 19 mm x 50 m, FrogTape 36 mm x 41 m, packing tape 48 mm x 66 m, double-sided tape 50 mm x 25 m, electrical tape 19 mm x 20 m, electrical tape 15 mm x 10 m, office tape 19 mm x 33 m, office tape 15 mm x 10 m, washi tape 15 mm x 10 m, custom]
// custom roll: tape width (mm)
custom_width = 50; // [5:1:200]
// custom roll: inner diameter of the core (mm)
custom_core_d = 76; // [15:0.5:160]
// custom roll: outer diameter of the full roll (mm)
custom_outer_d = 120; // [20:1:400]
// play between the hook and the core (mm, radial)
hook_clearance = 1.5; // [0.5:0.1:5]
// extra room along the hook beyond the tape width (mm)
width_clearance = 3; // [0:0.5:20]

/* [Inner roll] */
// a second, smaller roll on its own hook below the main one, inside the main roll's core (none = off; left out with a WARNING if it does not fit)
inner_preset = "none"; // [none, electrical tape 15 mm x 10 m, office tape 19 mm x 33 m, office tape 15 mm x 10 m, washi tape 15 mm x 10 m, custom]
// custom inner roll: tape width (mm)
inner_custom_width = 15; // [5:1:200]
// custom inner roll: inner diameter of the core (mm)
inner_custom_core_d = 25; // [10:0.5:100]
// custom inner roll: outer diameter of the full roll (mm)
inner_custom_outer_d = 40; // [15:1:150]
// where the inner roll sits along its hook: front = a stop rib on its hook holds it forward until its front is flush with the main roll's (easy to grab), offset = the rib holds it inner_offset mm off the plate, wall = no rib, it slides back to the plate
inner_align = "front"; // [front, offset, wall]
// offset: distance from the main roll's back face (plate + root flare) to the inner roll (mm)
inner_offset = 15; // [0:1:200]
// how far the stop rib stands out past the inner core, so the roll's side rests on it (mm; lowered so the rib stays inside the inner roll)
inner_stop_h = 3; // [1:0.5:15]

/* [Hook] */
// depth of the half-moon at its middle (mm; 0 = a depth that suits the core)
hook_depth = 0; // [0:0.5:40]
// how far the lip at the front end stands up, so the roll does not walk off (mm; 0 = none; lowered if the roll could not be lifted over it)
lip_h = 2.5; // [0:0.1:10]
// length of the lip's flat top (mm)
lip_len = 2; // [0:0.5:10]
// 45° flare where the hook meets the plate (mm; makes the root stronger)
root_flare = 3; // [0:0.5:8]

/* [Plate] */
// where the mounting sockets go: back = the plate on a wall; top = a flange over the roll (under a shelf or cabinet); bottom = a flange under the roll (stands on a desk or shelf)
mount_face = "back"; // [back, top, bottom]
// plate diameter behind the roll (mm; 0 = automatic: round the hook and the sockets)
plate_d = 0; // [0:1:400]
// plate thickness (mm; 5.2 or more for sockets in the back)
plate_t = 6; // [3:0.5:15]
// top / bottom: gap between the roll and the flange (mm)
roll_gap = 5; // [1:1:50]
// top / bottom: flange thickness (mm; 5.2 or more for sockets)
flange_t = 6; // [5.2:0.2:15]

/* [Mounting] */
// how it mounts: plates snap into sockets in the back of the plate, or in the flange (none = no sockets)
attach_type = "magnet"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:4]
// ball joint between the host and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the host along it) or vertically (drop the host onto it)
slide_axis = "horizontal"; // [horizontal, vertical]
// wall, keyhole, roof, slide track: screw shank diameter (mm)
screw_d = 4.5; // [2.5:0.5:6]
// wall, roof, slide track: countersunk screw head diameter (mm)
screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height of the round magnets glued into the plate (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door the hook goes over (mm)
hook_gap = 6; // [2:0.5:40]
// stand: how far the host leans back (degrees)
stand_angle = 15; // [5:1:30]
// stand: how far behind the host the foot rests (mm)
stand_depth = 40; // [20:5:120]
// roof: gap between the host's top edge and the ceiling (mm)
roof_gap = 10; // [0:1:100]
// roof: angle between the host and the ceiling (90 = hangs straight down)
roof_angle = 90; // [45:5:135]
// roof: depth of the ceiling flange (mm)
roof_depth = 40; // [20:5:80]
// slide: length of the track (mm; 0 = automatic)
track_len = 0; // [0:5:250]
// ball joint: ball diameter (mm)
ball_d = 16; // [12:1:24]
// clamp: opening between the jaws = the thickest desk, shelf or bar it grips (mm)
clamp_gap = 40; // [10:1:120]
// clamp: reach from the clamp's back to the edge of the screw hole (mm)
clamp_reach = 25; // [5:1:120]
// clamp: printed screw size
clamp_screw = "M16"; // [M10, M12, M16, M20]
// pipe: outer diameter of the pipe, tube or rail the claw snaps onto (mm)
pipe_d = 20; // [6:0.5:60]
// pipe: which way the pipe runs
pipe_axis = "horizontal"; // [horizontal, vertical]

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
// thread starts (the lead is starts * p), left = left-hand. segment < 1: an interrupted (lug / twist-off) thread:
// every start carries the thread only over that share of each turn, from 360*k/starts on, with 12 degree ramps
function _thr_r(d, p, a, z, h=0, profile="iso", starts=1, left=false, segment=1) = let(
    aa = left ? -a : a, v = z/p - starts*aa/360, m = floor(v), f = v - m,
    hh = h > 0 ? h : thread_profile_depth(p, profile),
    k = (m%starts + starts)%starts,                                   // which start this groove belongs to
    pos = ((aa - 360*k/starts)%360 + 360)%360,                        // degrees along it from its segment's start
    w = segment >= 1 ? 1 : max(0, min(1, pos/12, (360*segment - pos)/12)))
    d/2 - hh + hh*_thr_t(f, profile)*w;
// the threaded solid: rod of nominal diameter d (minus 2*clr), pitch p, length len; chamfer = 45 degree lead-in at
// both ends (0 = none). grow > 0 makes a cutter for a threaded hole (the same surface, larger).
// profile / depth / starts / left / segment: see _thr_r (defaults = ISO metric). A continuous thread with the same
// starts and lead takes an interrupted one (a printed cap on a lug jar). Two threads are in phase (they mate) when
// their z = 0 lie a whole number of pitches apart. fn: points round the axis (use ~2 per mm of circumference for
// large jar threads, and at least 24 per start)
module thread_solid(d, p, len, grow=0, chamfer=true, fn=48, profile="iso", depth=0, starts=1, left=false, segment=1) {
    n = fn; k = max(2, ceil(len/(p/8)));
    hh = depth > 0 ? depth : thread_profile_depth(p, profile);
    ch = chamfer ? hh : 0;
    pts = concat(
        [for (j=[0:k]) let(z = len*j/k) for (i=[0:n-1]) let(a = 360*i/n,
            r = _thr_r(d, p, a, z, hh, profile, starts, left, segment) + grow,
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


// ----------------------- lib/shapes.scad -----------------------
// Board / plaque shapes: 2D outlines, routed-edge slabs, decorative grooves.
// Use:  use <../../lib/shapes.scad>   (mounting: see attach.scad)
// Conventions: 2D outlines are centred on the origin; slabs sit on z=0 (back face) and rise to z=t.
function has_edge_wave(shape) = shape == "arched" || shape == "wave" || shape == "scalloped";   // these add `amp` above and below

PLAQUE_SHAPES  = ["rect", "rounded", "chamfered", "notched", "arched", "wave", "scalloped"];
EDGE_PROFILES  = ["flat", "roundover", "chamfer", "cove", "ogee"];
GROOVE_STYLES  = ["none", "single", "double"];

// ---------- outlines ----------
// size = [length, height] of the plain body; arched/wave/scalloped edges add up to `amp` above and below.
// r = corner radius (rounded), corner cut (chamfered) or notch radius (notched).
module plaque_2d(size, shape="rounded", r=8, amp=5, waves=2, n=160) {
    L = size[0]; H = size[1];
    function edge(t) =
        shape == "arched"    ? amp * sin(180*t) :
        shape == "wave"      ? amp * 0.5 * (1 + cos(360*waves*t)) :
        shape == "scalloped" ? amp * abs(sin(180*max(1, round(waves*4))*t)) : 0;
    if (shape == "rect") square([L, H], center=true);
    else if (shape == "rounded") offset(r=r) offset(delta=-r) square([L, H], center=true);
    else if (shape == "chamfered") offset(delta=r, chamfer=true) offset(delta=-r) square([L, H], center=true);
    else if (shape == "notched") difference() {
        square([L, H], center=true);
        for (sx=[-1,1], sy=[-1,1]) translate([sx*L/2, sy*H/2]) circle(r=r, $fn=48);
    }
    else {
        top = [for (i=[0:n]) let(t=i/n) [-L/2 + t*L,  H/2 + edge(t)]];
        bot = [for (i=[n:-1:0]) let(t=i/n) [-L/2 + t*L, -H/2 - edge(t)]];
        rr = min(r, H/4);
        offset(r=rr) offset(delta=-rr) polygon(concat(top, bot));
    }
}

// ---------- routed edge ----------
// inset of the edge at height z' (0 = bottom of the profile zone, r = top face)
function edge_inset(profile, r, zp) =
    profile == "roundover" ? r - sqrt(max(0, r*r - zp*zp)) :
    profile == "chamfer"   ? zp :
    profile == "cove"      ? sqrt(max(0, r*r - (r - zp)*(r - zp))) :
    profile == "ogee"      ? (zp < r/2 ? sqrt(max(0, pow(r/2,2) - pow(r/2 - zp, 2)))
                                       : r/2 + (r/2 - sqrt(max(0, pow(r/2,2) - pow(zp - r/2, 2))))) :
    0;

// extrude children() (a 2D outline) to thickness t with a routed top edge of size r
module profiled_slab(t, profile="roundover", r=3, steps=8) {
    if (profile == "flat" || r <= 0) linear_extrude(t) children();
    else {
        linear_extrude(t - r + 0.01) children();
        for (k=[1:steps]) translate([0, 0, t - r + (k-1)*r/steps])
            linear_extrude(r/steps + 0.01) offset(delta=-edge_inset(profile, r, k*r/steps)) children();
    }
}

// decorative groove following children() (2D outline), cut down from the top face z=t
module outline_groove(t, inset=5.5, w=0.8, depth=0.8, style="single", gap=1.6) {
    if (style != "none")
        for (i=[0:(style == "double" ? 1 : 0)]) let(d = inset + i*(w + gap))
            translate([0, 0, t - depth]) linear_extrude(depth + 1)
                border_2d(d, w) children();
}

// round the convex corners of children() (2D) with radius r; concave corners stay sharp
module round_2d(r) { if (r > 0) offset(r=r) offset(delta=-r) children(); else children(); }

// a solid with no sharp edge: children() (2D) with corners rounded by r2d (default r), extruded to t with a roundover
// of r (at most t/2) round both faces. Keep r2d below half the thinnest feature, or that feature disappears.
module rounded_extrude(t, r, r2d=-1, steps=6) {
    rr = min(r, t/2 - 0.01);
    if (rr <= 0) linear_extrude(t) round_2d(max(0, r2d)) children();
    else profiled_slab2(t, "roundover", rr, "roundover", rr, steps) round_2d(r2d < 0 ? r : r2d) children();
}

// slab with routed profiles on BOTH edges: top (as profiled_slab) and bottom (mirrored), e.g. a table top with a
// rounded underside. Profiles from EDGE_PROFILES; r_bottom + r_top must not exceed t.
module profiled_slab2(t, top="roundover", r_top=2, bottom="flat", r_bottom=2, steps=8) {
    intersection() {
        profiled_slab(t, top, r_top, steps) children();
        translate([0, 0, t]) mirror([0, 0, 1]) profiled_slab(t, bottom, r_bottom, steps) children();
    }
}

// chamfered slab of a CONVEX 2D outline: children() extruded from z = 0 to t, with 45° chamfers c0 round the
// z = 0 face and c1 round the z = t face (a hull, so the outline must be convex: chamfer_extrude_steps() for any)
module chamfer_extrude(t, c0=0.6, c1=0.6) {
    k = c0 + c1 > t - 0.02 ? max(0, t - 0.02)/(c0 + c1) : 1;   // thin slab: both chamfers shrink, the middle keeps 0.02 mm
    hull() {                                                    // a hull of three slices: cheap, not a CSG boolean
        linear_extrude(0.01) offset(delta=-c0*k) children();
        translate([0, 0, c0*k]) linear_extrude(t - (c0 + c1)*k) children();
        translate([0, 0, t - 0.01]) linear_extrude(0.01) offset(delta=-c1*k) children();
    }
}

// the same for ANY outline (concave, with holes): the chamfer c at both faces is built from steps of `step` mm
// (default 0.2, a layer), which print as a chamfer. The middle overlaps the steps, so no faces touch.
module chamfer_extrude_steps(t, c=0.6, step=0.2) {
    n = max(1, round(c/step));
    translate([0, 0, c - 0.01]) linear_extrude(t - 2*c + 0.02) children();
    for (i=[1:1:n]) {
        translate([0, 0, c - c*i/n]) linear_extrude(c/n + 0.01) offset(delta=-c*i/n) children();
        translate([0, 0, t - c + c*(i - 1)/n]) linear_extrude(c/n + 0.01) offset(delta=-c*i/n) children();
    }
}


// ----------------------- lib/clip.scad -----------------------
// Snap-on C-clips round a round body (a pipe, a dispenser band, a rod): the ring, its opening with a 45° lead-in,
// an inner grip bead, the bending check, and anti-twist jaws that wedge into the clip's ends either side of a beam
// or rib the body hangs from.
//   use <../../lib/clip.scad>
// Frame: the ring's axis is Z, its bottom edge at z = 0, the opening faces +Y. r_in = inside radius (the body's
// radius plus the clearance; a negative clearance grips), r_out = r_in + wall.
// The clip bends like a split ring while it is pushed on: strain = opening change * wall / (3 pi R^2), R = mean
// radius (lib/attach.scad's pipe claw uses the same numbers). Keep it at 2% or less.

CLIP_JAW_CLR = 0.15;                               // jaw to clip end, each side
CLIP_JAW_TONGUE = [2.0, 1.0];                      // jaw tongue: width along the clip end, height into the groove

// bending strain while a clip of inside diameter d_in (default d) and wall `wall` is pushed onto a body of
// diameter d through `opening`; `bead` = how far a grip bead stands in (it passes the body too)
function clip_strain(d, opening, wall, d_in=-1, bead=0) =
    let(di = d_in < 0 ? d : d_in, R = (di + wall)/2) (d - opening - min(0, di - d) + 2*bead)*wall/(3*PI*R*R);
// the opening that bends the clip by `strain` (no squeeze, no bead)
function clip_open_for(d, wall, strain=0.015) = let(R = (d + wall)/2) d - strain*3*PI*R*R/wall;
// widest opening that still holds the clip on: 0.88 of the diameter
function clip_open_max(d) = 0.88*d;
// where the opening (half width a) meets the inside circle
function clip_open_y(r_in, a) = sqrt(max(0, r_in*r_in - a*a));

// grip bead fitted to its width: never deeper than half its width (no sharp edge), centre at least w/2 + 0.5 up
function clip_bead_depth(depth, w) = min(depth, w/2);
function clip_bead_z(z, depth, w) = clip_bead_depth(depth, w) > 0 ? max(z, w/2 + 0.5) : z;
// clip height that holds the bead (at least h)
function clip_height(h, bead_z, depth, w) = let(bd = clip_bead_depth(depth, w))
    bd > 0 ? max(h, clip_bead_z(bead_z, depth, w) + w/2 + 1) : h;

// the closed ring (cut the opening with clip_opening_cutter): chamfer c outside, 0.5 mm lead-in chamfers inside,
// and an inner grip bead `bead` = [z of its middle, depth, width] as a smooth arc (depth 0 = none)
module clip_ring(r_in, wall, h, bead=[0, 0, 3], c=0.6, fn=180) {
    r_out = r_in + wall;
    bd = clip_bead_depth(bead[1], bead[2]); bz = clip_bead_z(bead[0], bead[1], bead[2]); bw = bead[2];
    bR = bd > 0 ? (bw*bw/4 + bd*bd)/(2*bd) : 0;
    rotate_extrude($fn=fn) {
        polygon([[r_in + 0.5, 0], [r_out - c, 0], [r_out, c], [r_out, h - c], [r_out - c, h], [r_in + 0.5, h],
                 [r_in, h - 0.5], [r_in, 0.5]]);
        if (bd > 0) intersection() {
            translate([r_in - bd + bR, bz]) circle(r=bR, $fn=360);
            translate([r_in - bd - 0.01, bz - bw/2]) square([bd + 0.5, bw]);
        }
    }
}
// cutter: the opening (half width a) with its ends flaring out at 45° as a lead-in, through z = -1 .. h + 1
module clip_opening_cutter(r_in, wall, a, h) {
    r_out = r_in + wall; y = clip_open_y(r_in, a);
    translate([0, 0, -1]) linear_extrude(h + 2)
        polygon([[-a, y], [a, y], [a + 3*r_out, y + 3*r_out], [-a - 3*r_out, y + 3*r_out]]);
}

// ---- anti-twist jaws: two blocks wedged into the clip's 45° ends, either side of a beam `beam_w` wide that
// leaves the body through the opening. A torque on the clip presses an end onto a jaw and the jaw onto the beam,
// so the clip cannot turn round the body. Each jaw slides up from below into a groove in its end (the groove
// narrows towards the top: the jaw wedges in and stays). Left jaw = the right one mirrored. ----
// the right end's face: from p0 on the inside circle along u (45°) to the outside circle, length clip_end_len
function _clip_p0(r_in, a) = [a, clip_open_y(r_in, a)];
function clip_end_len(r_in, wall, a) = let(p = _clip_p0(r_in, a), u = [1, 1]/sqrt(2), r = r_in + wall,
    b = p*u, cc = p*p - r*r) -b + sqrt(max(0, b*b - cc));
// gap between a jaw and the beam's side (the jaw's inner face)
function clip_jaw_x(beam_w) = beam_w/2 + 0.2;
// width of a jaw where it meets the inside circle (0 when the beam leaves no room)
function clip_jaw_w(r_in, a, beam_w) = a - CLIP_JAW_CLR - clip_jaw_x(beam_w);
// jaws fit: a beam, at least 2 mm of jaw beside it, a clip end long enough for the groove
function clip_jaws_ok(r_in, wall, a, beam_w) = beam_w > 0 && clip_jaw_w(r_in, a, beam_w) >= 2 - 0.01
    && clip_end_len(r_in, wall, a) >= CLIP_JAW_TONGUE[0] + 1.5 - 0.01;
// the right jaw's outline (2D, the clip's frame); it reaches `back` mm behind the clip's outside
module clip_jaw_2d(r_in, wall, a, beam_w, back=3) {
    p = _clip_p0(r_in, a); u = [1, 1]/sqrt(2); n = [1, -1]/sqrt(2); L = clip_end_len(r_in, wall, a);
    y1 = p[1] + L/sqrt(2) + back; xj = clip_jaw_x(beam_w); m = p + u*L/2; tw = CLIP_JAW_TONGUE;
    difference() {
        union() {
            intersection() {   // inside the V of the two ends, less the clearance; right of the beam
                polygon([p - n*CLIP_JAW_CLR, [p[0] + (y1 - p[1]), y1] - n*CLIP_JAW_CLR, [xj, y1], [xj, p[1] - 5]]);
                translate([xj, p[1] - 5]) square([a + y1, y1 - p[1] + 5]);
            }
            translate(m) rotate(45) translate([-tw[0]/2, CLIP_JAW_CLR - tw[1]]) square([tw[0], tw[1] + 0.02]);   // tongue (local +y = out of the end)
        }
        circle(r=r_in + 0.5, $fn=180);   // clear of the body
    }
}
// the right jaw, h tall (the tongue stops 1.2 below its top so it seats against the groove's end)
module clip_jaw(r_in, wall, a, beam_w, h, back=3, c=0.4) {
    p = _clip_p0(r_in, a); L = clip_end_len(r_in, wall, a); m = p + [1, 1]/sqrt(2)*L/2; tw = CLIP_JAW_TONGUE;
    difference() {
        chamfer_extrude_steps(h, c) clip_jaw_2d(r_in, wall, a, beam_w, back);
        translate([0, 0, h - 1.2]) linear_extrude(2) translate(m) rotate(45)   // the tongue ends 1.2 below the top
            translate([-tw[0], CLIP_JAW_CLR - tw[1] - 1]) square([2*tw[0], tw[1] + 1]);
    }
}
// cutter: the grooves in both clip ends (open at the bottom, closed 1 mm below the top, 0.4 mm narrower at the top)
module clip_jaw_grooves(r_in, wall, a, h) {
    p = _clip_p0(r_in, a); L = clip_end_len(r_in, wall, a); m = p + [1, 1]/sqrt(2)*L/2; tw = CLIP_JAW_TONGUE;
    for (s=[-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) translate([m[0], m[1], 0]) rotate(45) hull() {
        translate([-(tw[0] + 0.3)/2, CLIP_JAW_CLR - tw[1] - 0.3, -1]) cube([tw[0] + 0.3, tw[1] - CLIP_JAW_CLR + 0.3 + 0.01, 0.01]);
        translate([-(tw[0] - 0.1)/2, CLIP_JAW_CLR - tw[1] - 0.3, h - 1 - 0.01]) cube([tw[0] - 0.1, tw[1] - CLIP_JAW_CLR + 0.3 + 0.01, 0.01]);
    }
}


// ----------------------- lib/attach.scad -----------------------
// Universal attachment plates: one socket in a host's back, many interchangeable plates.
// Use:  use <../../lib/attach.scad>
//
// How it works: push the plate straight into the socket and it snaps in. Each end of the plate (top and
// bottom) has two flexible arms with a bump on a 45° lead-in. The bumps bend the arms inward through the
// socket mouth and click into grooves in the socket's end walls. The plate's solid corners carry the load,
// not the arms, so hanging or standing cannot unsnap it. To remove it, lever it out with a flat
// screwdriver in the notch below the plate.
//
// Conventions (host frame): the host's back face is z=0 and its body is z>0. The plate is drawn seated,
// centred on the origin; it fills z=0..ATTACH_T and its features point to -z (the wall). +Y is up when the
// host hangs. The socket reaches from y=-l/2-ATTACH_NOTCH (pry notch) to y=+l/2.


ATTACH_TYPES = ["none", "wall", "keyhole", "skadis", "hook", "magnet", "stand", "flat", "roof", "slide", "fin", "clamp", "pipe"];
PIPE_AXES = ["horizontal", "vertical"];
ATTACH_JOINTS = ["none", "ball", "angle"];   // optional joint between the host and the plate (any type): ball = free, angle = fixed tilt
ANGLE_AXES = ["tilt", "turn"];             // angle joint: tilt = the host faces up / down, turn = left / right
SLIDE_AXES    = ["horizontal", "vertical"];
ATTACH_SIZES = ["S", "M", "L"];
ATTACH_T     = 4.0;   // socket depth = plate core thickness (the snap grooves reach 3.5 mm deep; 0.5 mm above them)
ATTACH_BACK  = 1.2;   // closed host wall behind a socket (3 perimeters): a host needs ATTACH_T + ATTACH_BACK = 5.2 mm
ATTACH_CLR   = 0.2;   // plate-to-socket clearance per face
ATTACH_NOTCH = 3;     // pry notch below the plate
SNAP_LIP     = 1.5;   // socket mouth wall above the groove
SNAP_B       = 0.8;   // bump height (arm deflection on the way in = SNAP_B - ATTACH_CLR)
SNAP_ARM     = 1.2;   // arm thickness
SNAP_GAP     = 1.0;   // slot behind each arm
SNAP_CORNER  = 4;     // solid corners at each end of the arms (they carry the load)
SNAP_BUMP    = 6;     // bump length along each arm, at its free tip
SNAP_UNDER   = 0.6;   // air under the arms (three layers) where a part's body carries on below its core

function attach_dims(size) = size == "S" ? [30, 30] : size == "L" ? [60, 50] : [45, 40];   // [w (x), l (y)]
function attach_socket_len(size) = attach_dims(size)[1] + ATTACH_NOTCH;                   // socket length (y)
function attach_socket_w(size) = attach_dims(size)[0];                                     // socket width (x)
function attach_depth() = ATTACH_T;
function attach_host_t() = ATTACH_T + ATTACH_BACK;          // host thickness a socket needs (socket + closed back)
function attach_strip() = ATTACH_CLR + SNAP_ARM + SNAP_GAP;    // end strips taken by the snap arms (keep features out)
// bump profile, (y outward, z): retention ramp, flat top, 45° lead-in towards +z (the way in)
function snap_z0() = SNAP_LIP + 0.05 + 0.35*SNAP_B;   // ramp foot just inside the groove: no preload when seated
function snap_z1() = snap_z0() + 0.35*SNAP_B + 0.4 + SNAP_B;
function snap_groove() = [SNAP_LIP, snap_z1() + ATTACH_CLR];   // groove z range in the socket

// ---------- host side ----------
// cutter for the host: subtract it from the host body (back face z=0)
module attach_socket(size="M") {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; g = snap_groove();
    translate([-w/2, -l/2, -1]) cube([w, l, ATTACH_T + 1]);                                   // pocket
    for (s=[-1,1]) translate([-w/2 + SNAP_CORNER - 0.5, s > 0 ? l/2 - 0.01 : -l/2 - SNAP_B - 0.01, g[0]])
        cube([w - 2*SNAP_CORNER + 1, SNAP_B + 0.02, g[1] - g[0]]);                            // snap grooves
    translate([-4, -l/2 - ATTACH_NOTCH, -1]) cube([8, ATTACH_NOTCH + 0.01, 2 + 1]);         // pry notch
}

// ---------- plates ----------
// the interface every plate shares: core with snap arms, seated position
module attach_core(size="M") {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; c = ATTACH_CLR;
    ya = l/2 - c;                                    // arm outer face
    xa = w/2 - SNAP_CORNER;                          // arms reach from the corners (x=±xa) to the centre
    difference() {
        translate([-w/2 + c, -l/2 + c, 0]) cube([w - 2*c, l - 2*c, ATTACH_T - c]);
        for (s=[-1,1]) mirror([0, s > 0 ? 0 : 1, 0]) {
            translate([-xa, ya - SNAP_ARM - SNAP_GAP, -1]) cube([2*xa, SNAP_GAP, ATTACH_T + 2]);   // slot behind the arms
            translate([-SNAP_GAP/2, ya - SNAP_ARM - SNAP_GAP, -1]) cube([SNAP_GAP, SNAP_ARM + SNAP_GAP + 1, ATTACH_T + 2]);  // split at the tips
        }
    }
    for (s=[-1,1], sx=[-1,1]) mirror([0, s > 0 ? 0 : 1, 0]) mirror([sx > 0 ? 0 : 1, 0, 0])
        translate([SNAP_GAP/2 + 0.3, ya - 0.01, 0]) rotate([90,0,90]) linear_extrude(min(SNAP_BUMP, xa - SNAP_GAP/2 - 2))
            polygon([[0, snap_z0() - 0.35*SNAP_B], [SNAP_B, snap_z0()], [SNAP_B, snap_z1() - SNAP_B], [0, snap_z1()]]);
}

// the room under the arms (z = -h .. 0) that must stay empty, or they are fused to what is below and cannot bend:
// cut it out of a body wider than the core's middle; also drawn as a check part (projects/attachments, hw_arms)
module attach_arm_room(size="M", h=SNAP_UNDER, over=0) {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; y0 = l/2 - attach_strip();
    for (s=[-1,1]) translate([-w/2 + SNAP_CORNER, s > 0 ? y0 : -y0 - (SNAP_ARM + SNAP_GAP + over), -h]) cube([w - 2*SNAP_CORNER, SNAP_ARM + SNAP_GAP + over, h]);
}

// type: see ATTACH_TYPES.  Options:
//   screw_d / head_d   wall: wood-screw clearance hole and countersunk head (90°)
//   magnet = [d, h]     magnet: round magnets glued into pockets from the wall side
//   hook_gap           hook: thickness of the rod, rail, wire or door the hook goes over
//   stand_reach        stand: distance from the plate centre down to the host's bottom edge (+ = below)
//   stand_angle        stand: how far the host leans back from vertical
//   stand_depth        stand: how far behind the host the foot rests
//   roof_reach         roof: plate centre up to the ceiling (must clear the host's top edge)
//   roof_angle         roof: angle between the host and the ceiling (90 = hangs straight down)
//   roof_depth         roof: ceiling flange depth (front to back)
//   clamp_gap          clamp: opening between the jaws = thickest desk top, shelf or bar it grips
//   clamp_reach        clamp: from the clamp's back (spine) to the edge of the screw hole = how far it grips in
//   clamp_screw        clamp: printed screw size (THREAD_SIZES in thread.scad; M10..M20 are sensible)
//   pipe_d             pipe: outer diameter of the pipe, tube, rail or conduit the claw snaps onto
//   pipe_axis          pipe: the pipe runs "horizontal" (along the plate's width) or "vertical"
module attach_plate(type="wall", size="M", screw_d=4.5, head_d=8.5, magnet=[8, 2], magnet_clr=0.15,
                    hook_gap=6, stand_reach=40, stand_angle=15, stand_depth=40, skadis_t=5,
                    roof_reach=60, roof_angle=90, roof_depth=40, slide_axis="horizontal",
                    clamp_gap=40, clamp_reach=25, clamp_screw="M16", pipe_d=20, pipe_axis="horizontal") {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; c = ATTACH_CLR;
    if (type == "slide" || type == "fin") slide_plate(size, type == "fin" ? "horizontal" : slide_axis);
    else if (type == "clamp") { attach_core(size); clamp_frame(size, clamp_gap, clamp_reach, clamp_screw); }
    else if (type == "pipe") { attach_core(size); pipe_claw(size, pipe_d, pipe_axis); }
    else difference() {
        union() {
            attach_core(size);
            if (type == "skadis") for (x=skadis_x(w)) translate([x, 0, 0]) skadis_hook(skadis_t);
            if (type == "hook") translate([0, l/2 - attach_strip(), 0]) rail_hook(w - 2*c, hook_gap);
            if (type == "stand") for (s=[-1,1]) translate([s*(w/2 - c - 1.6), 0, 0])        // in the solid corners
                stand_fin(l - 2*c, stand_reach, stand_angle, stand_depth);
            if (type == "roof") roof_bracket(w - 2*c, l, roof_reach, roof_angle, roof_depth, screw_d, head_d);
        }
        if (type == "wall") for (y=[-l/4, l/4]) translate([0, y, 0]) {
            translate([0,0,-1]) cylinder(d=screw_d, h=ATTACH_T + 2, $fn=32);
            translate([0,0,ATTACH_T - c - (head_d - screw_d)/2]) cylinder(d1=screw_d, d2=head_d + 0.4, h=(head_d - screw_d)/2 + 0.2 + 0.01, $fn=48);
            translate([0,0,ATTACH_T - c - 0.01]) cylinder(d=head_d + 0.4, h=1, $fn=48);
        }
        if (type == "keyhole") translate([0, -min(8, l/4), 0])
            keyhole_cut(head_d=9, neck_d=4.5, travel=min(10, l/2 - 4), neck_t=1.6, depth=ATTACH_T - c - 0.6);
        if (type == "magnet") for (p=magnet_xy(w, l, magnet[0])) translate([p[0], p[1], -1])
            cylinder(d=magnet[0] + 2*magnet_clr, h=magnet[1] + 1, $fn=48);
        if (type == "flat") for (i=[-3:3]) {
            translate([i*w/7 - 0.4, -l/2, -1]) cube([0.8, l, 1.5]);
            translate([-w/2, i*l/7 - 0.4, -1]) cube([w, 0.8, 1.5]);
        }
    }
}

// ---------- host helpers (use these in a project instead of placing sockets by hand) ----------
// per-type options as one list, so hosts can pass them on: build it with attach_opts(...)
function attach_opts(screw_d=4.5, head_d=8.5, magnet=[8, 2], hook_gap=6, stand_angle=15, stand_depth=40,
                     roof_gap=10, roof_angle=90, roof_depth=40,
                     slide_axis="horizontal", track_len=0, fin_len=120, fin_w=80, fin_t=4, ball_d=16,
                     clamp_gap=40, clamp_reach=25, clamp_screw="M16", pipe_d=20, pipe_axis="horizontal",
                     angle=30, angle_axis="tilt") =
    [screw_d, head_d, magnet, hook_gap, stand_angle, stand_depth, roof_gap, roof_angle, roof_depth,
     slide_axis, track_len, fin_len, fin_w, fin_t, ball_d, clamp_gap, clamp_reach, clamp_screw, pipe_d, pipe_axis,
     angle, angle_axis];
// which face of the host a type mounts on: the fin hangs under the host, everything else is on its back
function attach_face(type) = type == "fin" ? "bottom" : "back";
// x positions for up to `count` sockets spread over 60% of `span` around `centre`. Skådis plates stay on the 40 mm
// grid. With `size` given, sockets keep 6 mm between them and the count drops to what fits the span, so use
// len(attach_xs(...)) as the real count. avoid = [x, half width]: shift the row so no socket centre lies in that zone.
function attach_xs(count, span, type="wall", centre=0, avoid=undef, size=undef) = let(
    pitch = is_undef(size) ? 0 : attach_socket_w(size) + 6,
    n   = is_undef(size) ? count : max(1, min(count, floor((span - 6)/pitch))),
    sp0 = n > 1 ? max(pitch, 0.6*span/(n - 1)) : 0,
    sp1 = type == "skadis" ? max(40, round(sp0/40)*40) : sp0,
    sp  = n > 1 && !is_undef(size) ? min(sp1, (span - pitch)/(n - 1)) : sp1,
    x0  = [for (i=[0:1:n-1]) centre + (i - (n - 1)/2)*sp],
    sh  = is_undef(avoid) ? [] : [for (x=x0) if (abs(x - avoid[0]) < avoid[1]) (x >= avoid[0] ? 1 : -1)*(avoid[1] - abs(x - avoid[0]))])
    [for (x=x0) x + (len(sh) > 0 ? sh[0] : 0)];
// plate centre y that centres socket + pry notch on a host whose middle is y_mid
function attach_y(y_mid) = y_mid + ATTACH_NOTCH/2;
// does a socket of this size fit a host `height` tall?
// thickness (optional) = host thickness behind the socket: needs the socket depth plus ATTACH_BACK of closed wall
function attach_fits(size, height, margin=3, thickness=undef) =
    attach_socket_len(size) <= height - margin + 0.001 && (is_undef(thickness) || thickness >= attach_host_t() - 0.001);
// What actually fits: the type and size asked for if the host is large enough, otherwise the next smaller plate
// size, otherwise no attachment at all. Returns [type, size, note]; note is "" or a sentence saying what was
// changed. Use the returned type and size everywhere, and show the note with attach_note(). A host should never
// stop with an error because an attachment does not fit.
function attach_smaller(size) = size == "L" ? "M" : size == "M" ? "S" : "";
function attach_fit(type, size, height, margin=3, thickness=undef) =
    type == "none" ? ["none", size, ""] :
    !is_undef(thickness) && thickness < attach_host_t() - 0.001 ?
        ["none", size, str("attachment left out: sockets need a host at least ", attach_host_t(), " mm thick, this one is ", thickness, " mm")] :
    attach_fits(size, height, margin) ? [type, size, ""] :
    attach_smaller(size) == "" ?
        ["none", size, str("attachment left out: even the smallest plate (S) needs ", attach_socket_len("S") + margin, " mm of height, this host has ", height, " mm")] :
    let(r = attach_fit(type, attach_smaller(size), height, margin, thickness))
        [r[0], r[1], r[0] == "none" ? r[2] : str("attachment plate size reduced from ", size, " to ", r[1], " to fit a height of ", height, " mm")];
// prints a note as a warning in the render log (nothing if the note is empty)
module attach_note(note) { if (note != "") echo(str("WARNING: ", note)); }
function attach_fit_msg(size, height, thickness=undef) =
    !is_undef(thickness) && thickness < attach_host_t()
        ? str("attachment sockets need a host at least ", attach_host_t(), " mm thick; this one is ", thickness, " mm. Make it thicker or set attach_type to none.")
        : str("attach_size ", size, " needs ", attach_socket_len(size), " mm of height; this host has ", height, " mm. Choose a smaller size.");
// row for the project's `parts` table
// cutter: all sockets of a host (subtract from the host; back face z=0)
module attach_sockets(type, size, xs, y) { if (type != "none") for (x=xs) translate([x, y, 0]) attach_socket(size); }
// all plates of a host, seated. y_bottom / y_top = the host's lowest / highest edge (for stand and roof plates)
module attach_plates(type, size, xs, y, opts=undef, y_bottom=undef, y_top=undef) {
    o = is_undef(opts) ? attach_opts() : opts;
    if (type != "none") for (x=xs) translate([x, y, 0])
        attach_plate(type, size, screw_d=o[0], head_d=o[1], magnet=o[2], hook_gap=o[3],
                     stand_reach=is_undef(y_bottom) ? 40 : y - y_bottom, stand_angle=o[4], stand_depth=o[5],
                     roof_reach=is_undef(y_top) ? 60 : y_top - y + o[6], roof_angle=o[7], roof_depth=o[8], slide_axis=o[9],
                     clamp_gap=o[15], clamp_reach=o[16], clamp_screw=o[17], pipe_d=o[18], pipe_axis=o[19]);
}

// ---------- everything that hangs on the sockets, in one call ----------
// Part ids (all optional except "attach"): "attach" plates, "attach_track" slide track or fin, and with a ball
// joint "attach_ball" ball plates, "attach_joint" cup adapters, "attach_ring" lock rings; with an angle joint
// "attach_angle" angle adapters (opts angle, angle_axis).
// attach_rows() gives their rows for the `parts` table: use  parts = concat([... your rows ...], attach_rows(...));
// Rows of parts that only exist with some settings (track, fin, ball joint) are left out when they are not used;
// the build tools set $all_parts = true to get every row, so the configurators can offer and draw them.
// frame = "flat" for a host modelled lying on its back (plaques; also a socket under a floor), "back" for a host
// modelled upright with the sockets in a vertical back wall (containers; `pull` points away from that wall): it only
// sets the print orientation.
// Orientation: a tag first turns the part back into the host frame (and undoes the angle joint's tilt), then:
//   x180 = wall side up, for every plate that can: the snap arms lie flat on the bed and bend along their layers;
//   y90  = on its side, for shapes drawn along x (clamp, pipe claw, roof bracket, fin): the load stays in the layers.
function attach_rows(type, count, joint="none", pull=[0, 0, -50], colour="#4d6170", frame="flat", opts=undef) = let(
    o = is_undef(opts) ? attach_opts() : opts,
    turn = 90 - atan2(pull[1], pull[0]),                                // a back wall that does not face +y: `pull` points away from it
    host = str("print=", frame != "back" ? "" : str(abs(turn) < 0.01 ? "" : str("z", turn, ","), "x-90,")),       // back into the host frame
    seat = joint == "angle" && type != "none" ? str(host, o[21] == "turn" ? "y" : "x", -angle_used(o[20]), ",") : host,   // what sits on an angle adapter is drawn tilted
    plate_tag = str(seat, type == "pipe" && o[19] == "vertical" ? "x90" : type == "clamp" || type == "pipe" || type == "roof" ? "y90" : "x180"),
    n_track = type == "fin" || (type == "slide" && o[9] == "horizontal" && joint != "angle") ? 1 : count,
    all = !is_undef($all_parts) && $all_parts)          // the tools ask for every part a model can have
    concat(
        [["attach", "Attachment plate", "PETG", pull, colour, str("pieces=", count), plate_tag]],
        type == "slide" || (all && type != "fin") ? [["attach_track", type == "slide" ? "Slide track" : "Slide track / fin", "PETG", pull*1.5, "#6f8494", str("pieces=", n_track), str(seat, "x0")]] : [],
        type == "fin" ? [["attach_track", "Fin with slide track", "PETG", pull*1.5, "#6f8494", "pieces=1", str(seat, "y90")]] : [],
        type == "clamp" || all ? [["attach_screw", "Clamp screw", "PETG", pull*1.2, "#2f3a44", str("pieces=", count), str(seat, "x90")]] : [],
        (type != "none" && joint == "ball") || all ? [
            ["attach_ball", "Ball plate", "PETG", pull*0.3, "#8fa3b0", str("pieces=", count), str(host, "x180")],
            ["attach_joint", "Ball joint adapter", "PETG", pull*0.6, "#5b7282", str("pieces=", count), str(host, "x0")],
            ["attach_ring", "Ball joint lock ring", "PETG", pull*0.45, "#c9a13b", str("pieces=", count), str(host, "x0")]] : [],
        (type != "none" && joint == "angle") || all ? [
            ["attach_angle", "Angle adapter", "PETG", pull*0.5, "#a9b6bf", str("pieces=", count), str(host, "x180")]] : []);
// Print settings of these parts for the `print_settings` table (docs/printing.md): print_settings = [ ...,
// each attach_print(a_type, attach_joint, a_opts) ];  `colour`: one filament colour for all of them, so the plates,
// tracks and joints (hidden behind the host) share one print plate.
function attach_print(type, joint="none", opts=undef, colour="#4d6170") = let(
    o = is_undef(opts) ? attach_opts() : opts,
    all = !is_undef($all_parts) && $all_parts,
    base = [str("color=", colour), "wall_loops=5", "sparse_infill_density=40%"],              // small loaded parts: nearly solid
    under = ["enable_support=1", "support_type=normal(auto)", "support_top_z_distance=0.2"],   // straight up, low and flat; trees spread into the neighbours on the plate
    bed = concat(under, ["support_on_build_plate_only=1"]))
    concat(
    [concat(["attach"], base,
        type == "skadis" || type == "hook" || (type == "pipe" && o[19] == "vertical") ? under :         // latch and lip: stands on the plate itself
        type == "clamp" || type == "roof" || type == "pipe" || type == "stand" ? bed : [])],            // upper snap arms, screw boss, bracket; never in the thread or a screw hole
    type == "slide" || type == "fin" || all ? [concat(["attach_track"], base, ["brim_type=outer_only", "brim_width=5"])] : [],     // long and narrow, or a tall blade
    type == "clamp" || all ? [concat(["attach_screw"], base, ["wall_loops=6"])] : [],         // upright: the thread needs no support
    (type != "none" && joint == "ball") || all ? [
        concat(["attach_ball"], base, ["sparse_infill_density=100%"]),                        // the neck carries everything across its layers
        concat(["attach_joint"], base, bed),                                                  // the socket's ceiling: 40 mm and more, 4 mm above the bed
        concat(["attach_ring"], base)] : [],
    (type != "none" && joint == "angle") || all ? [concat(["attach_angle"], base, bed, ["support_object_xy_distance=0.6"])] : []);  // the wedge's rim round the snap core, 4 mm above the bed; the distance keeps supports out of the arms' 1 mm slots
// Print settings of the host's sockets (host part `id`, back face z = 0): a solid box round each one, which carries the
// weight in its snap grooves, and support under the ceilings only: 30-60 mm bridges, too long for PETG, that lift out of
// the open socket. down = false: the host prints with its sockets open upwards (no support). host_t = its thickness.
//   print_settings = [ ["plaque", ...], each attach_socket_print("plaque", a_type, a_size, a_x, a_y, thickness), ... ];
function attach_socket_print(id, type, size, xs, y, host_t=undef, down=true) = type == "none" || is_undef(xs) ? [] : let(
    d = attach_dims(size), t = is_undef(host_t) ? attach_host_t() : host_t) concat(
    down ? [[id, "enable_support=1", "support_type=normal(manual)", "support_top_z_distance=0.2", "support_on_build_plate_only=1"]] : [],
    [for (x=xs) [id, "modify", [x - d[0]/2 - 5, y - d[1]/2 - ATTACH_NOTCH - 5, 0], [d[0] + 10, d[1] + ATTACH_NOTCH + 10, t], "sparse_infill_density=100%"]],
    down ? [for (x=xs) [id, "enforce", [x - d[0]/2 + 2, y - d[1]/2 + 2, attach_depth() - 0.2], [d[0] - 4, d[1] - 4, 0.6]]] : []);
// Draws all of it, seated on a host whose back face is z = 0 (sockets at xs, y). `part` = the project's part
// variable ("all" or one id): only that part is drawn, so a project needs just this one line.
module attach_all(part, type, size, xs, y, opts=undef, y_bottom=undef, y_top=undef, joint="none", skip_plates=false) {
    o = is_undef(opts) ? attach_opts() : opts;
    ball = joint == "ball" && type != "none";
    ang = joint == "angle" && type != "none";
    zj = ball ? ball_joint_back(size, o[14]) : 0;                       // the plates sit on the adapters instead of the host
    a = ang ? angle_used(o[20]) : 0;
    module sel(id, col) { if ((part == "all" && _attach_shown(id)) || part == id) color(col) children(); }
    // the frame a plate sits in at socket x: on the host, on a ball adapter, or on the tilted face of an angle adapter
    module seat(x) { translate([x, y, 0]) if (ang) angle_frame(size, a, o[21]) children(); else translate([0, 0, zj]) children(); }
    if (type != "none") {
        if (!skip_plates) sel("attach", "#4d6170") for (x=xs) seat(x)
            attach_plates(type, size, [0], 0, o, is_undef(y_bottom) ? undef : y_bottom - y, is_undef(y_top) ? undef : y_top - y);
        if (type == "clamp") sel("attach_screw", "#2f3a44") for (x=xs) seat(x) clamp_screw_seated(size, o[15], o[16], o[17]);
        if (type == "slide") sel("attach_track", "#6f8494") {
            if (ang) for (x=xs) seat(x) slide_tracks(size, [0], 0, o[9], o[10], o[0], o[1]);      // each plate faces its own way
            else translate([0, 0, zj]) slide_tracks(size, xs, y, o[9], o[10], o[0], o[1]);
        }
        if (type == "fin") sel("attach_track", "#6f8494") seat((min(xs) + max(xs))/2) slide_fin(o[12], o[11], o[13]);
        if (ball) for (x=xs) translate([x, y, 0]) {
            sel("attach_ball", "#8fa3b0") ball_plate(size, o[14]);
            sel("attach_joint", "#5b7282") ball_adapter(size, o[14]);
            sel("attach_ring", "#c9a13b") ball_ring(size, o[14]);
        }
        if (ang) for (x=xs) translate([x, y, 0]) sel("attach_angle", "#a9b6bf") angle_adapter(size, a, o[21]);
    }
}

// part switched off by the web configurator's "Show parts" checkboxes? (see part_shown() in core.scad)
function _attach_shown(n) = is_undef($shown) ? true : let(r = [for (s=$shown) if (s[0] == n) s[1]]) len(r) == 0 || r[0];

// a box with all its edges chamfered by c (parts that stand out from a host: no sharp corners, easier to print)
module attach_chamfer_box(size, c=1) {
    hull() {
        translate([c, c, 0]) cube(size - [2*c, 2*c, 0]);
        translate([c, 0, c]) cube(size - [2*c, 0, 2*c]);
        translate([0, c, c]) cube(size - [0, 2*c, 2*c]);
    }
}

// ---------- slide track ----------
// A dovetail track with rounded edges is screwed to the wall; the plate has the matching channel and the host
// slides onto the track. horizontal: the channel runs through the plate from side to side, one long track carries
// all plates and the host can be slid along it. vertical: the channel is open at the bottom and closed at the top,
// the host is dropped onto a short track per plate and hangs on its upper end.
// The same plate rides on the fin (type "fin"): a track with a long blade, for a host that is anchored from below
// (the blade goes between two sofa cushions, into a slot, into the ground).
SLIDE_W   = 16;      // track width on the host side (the wide side of the dovetail)
SLIDE_N   = 10;      // track width on the wall
SLIDE_H   = 4.5;     // track height
SLIDE_R   = 0.8;     // rounding of the track's edges
SLIDE_CLR = 0.25;    // play between track and channel, per side
SLIDE_GAP = 0.5;     // air between the plate and the wall
function slide_standoff() = SLIDE_H + SLIDE_GAP;                         // wall plane below the host's back face
// cross-section, wall on y = 0, track up to y = SLIDE_H; grow = play (for the channel)
module slide_profile_2d(grow=0) {
    offset(r=SLIDE_R, $fn=24) offset(delta=-SLIDE_R + grow)
        polygon([[-SLIDE_N/2, 0], [SLIDE_N/2, 0], [SLIDE_W/2, SLIDE_H], [-SLIDE_W/2, SLIDE_H]]);
}
module slide_plate(size="M", axis="horizontal") {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; c = ATTACH_CLR; sp = attach_strip();
    zw = -slide_standoff();                                              // wall plane
    bw = w - 2*c; bl = l - 2*sp - 1;                                     // carriage block, clear of the snap arms
    assert(axis == "horizontal" ? bl >= SLIDE_W + 2*SLIDE_CLR + 5 : bw >= SLIDE_W + 2*SLIDE_CLR + 5, "slide plate: this plate size is too small for the track");
    attach_core(size);
    difference() {
        translate([-bw/2, -bl/2, zw + 0.2]) attach_chamfer_box([bw, bl, -zw - 0.2 + 1.2], 1);        // chamfered; its top is inside the core
        if (axis == "horizontal") translate([0, 0, zw]) rotate([90, 0, 90]) linear_extrude(w + 2, center=true) union() {
            slide_profile_2d(SLIDE_CLR); translate([-SLIDE_N/2 - SLIDE_CLR, -1]) square([SLIDE_N + 2*SLIDE_CLR, 1 + SLIDE_R]);
        }
        else translate([0, slide_stop_y(size), zw]) rotate([90, 0, 0]) linear_extrude(l) union() {     // open at the bottom, closed at the top
            slide_profile_2d(SLIDE_CLR); translate([-SLIDE_N/2 - SLIDE_CLR, -1]) square([SLIDE_N + 2*SLIDE_CLR, 1 + SLIDE_R]);
        }
    }
}
function slide_stop_y(size) = attach_dims(size)[1]/2 - attach_strip() - 4;        // upper end of a vertical channel
// a track of length L along X, wall face on z = 0, with countersunk screw holes
module slide_track(L, screw_d=4.5, head_d=8.5) {
    n = max(2, floor(L/60) + 1); e = min(12, L/4);
    difference() {
        intersection() {
            rotate([90, 0, 90]) linear_extrude(L, center=true) slide_profile_2d();
            linear_extrude(SLIDE_H + 1) offset(r=2.5, $fn=24) square([L - 5, SLIDE_W - 5], center=true);     // rounded ends
        }
        for (i=[0:n-1]) translate([-L/2 + e + i*(L - 2*e)/(n - 1), 0, 0]) {
            translate([0, 0, -1]) cylinder(d=screw_d, h=SLIDE_H + 2, $fn=32);
            translate([0, 0, SLIDE_H - (head_d - screw_d)/2]) cylinder(d1=screw_d, d2=head_d + 0.4, h=(head_d - screw_d)/2 + 0.01, $fn=48);
        }
    }
}
function slide_track_len(size, xs, axis, track_len) = track_len > 0 ? track_len :
    axis == "horizontal" ? max(xs) - min(xs) + attach_dims(size)[0] + 60 : attach_dims(size)[1] + 20;
// the track(s) of a host, seated in its plates (host back face z = 0)
module slide_tracks(size, xs, y, axis="horizontal", track_len=0, screw_d=4.5, head_d=8.5) {
    L = slide_track_len(size, xs, axis, track_len);
    if (axis == "horizontal") translate([(min(xs) + max(xs))/2, y, -slide_standoff()]) slide_track(L, screw_d, head_d);
    else for (x=xs) translate([x, y + slide_stop_y(size) - SLIDE_CLR - L/2, -slide_standoff()]) rotate(90) slide_track(L, screw_d, head_d);
}
// fin: a track of length w with a blade `len` long and t thick standing on its wall side. Drawn seated: the
// track's wall plane at z = -slide_standoff(), the blade pointing to -z (away from the host).
module slide_fin(w=80, len=120, t=4, base=3) {
    z0 = -slide_standoff();
    translate([0, 0, z0]) slide_track_plain(w);
    translate([-w/2, -(SLIDE_N + 8)/2, z0 - base]) attach_chamfer_box([w, SLIDE_N + 8, base + 0.01], 0.8);   // the host rests on this
    hull() {                                                                                          // blade with rounded lower corners
        translate([-w/2, -t/2, z0 - base - 1]) cube([w, t, 1]);
        for (s=[-1, 1]) translate([s*(w/2 - 8), 0, z0 - base - len + 8]) rotate([90, 0, 0]) cylinder(r=8, h=t, center=true, $fn=32);
    }
    for (s=[-1, 1]) hull() {                                                                          // fillets blade / base
        translate([-w/2, s*(SLIDE_N + 8)/2 - (s > 0 ? 0.5 : 0), z0 - base]) cube([w, 0.5, 0.01]);
        translate([-w/2, -0.25, z0 - base - (SLIDE_N + 8)/2 + t/2]) cube([w, 0.5, 0.01]);
    }
}
module slide_track_plain(L) {
    intersection() {
        rotate([90, 0, 90]) linear_extrude(L, center=true) slide_profile_2d();
        linear_extrude(SLIDE_H + 1) offset(r=2.5, $fn=24) square([L - 5, SLIDE_W - 5], center=true);
    }
}

// ---------- configurable slide rail (projects/attachment_slide_rail) ----------
// The slide track with options: closed ends, puzzle joints between pieces, countersunk or pan-head screw holes,
// wall spacers, snap points and sliding stoppers. Same dovetail (slide_profile_2d), so every slide plate rides on it.
// Frame: the rail runs along +X from x = 0 to L, its back on z = 0, its top at z = SLIDE_H, centred on y = 0
// (spacers reach down to z = -spacer_h, where the wall is).
// Snap points: at each one a short spring in both flanks (cut free by a slot, parallel to the flank) carries a
// ramped bump just outside each end of the plate's carriage, so the plate clicks into place between them and a
// soft push takes it over. Stoppers: low jaws that clip into grooves in the rail's back (see slide_stopper).
SLIDE_JOINT  = [5, 4.5, 6.5, 0.15];   // puzzle tab: length, neck width, head width, play per side
SLIDE_DET    = [16, 2.0, 0.6, 6, 0.6];   // snap spring: length, thickness (across, horizontal), slot width, bump length, air under it on a runner
SLIDE_STOP_T = 3;                     // stopper jaw beside the rail's top edge
SLIDE_END    = [6, 24];               // closed end block: length, width
function slide_dims() = [SLIDE_W, SLIDE_N, SLIDE_H, SLIDE_CLR, SLIDE_GAP];   // for projects that `use` this file
function slide_end_len() = SLIDE_END[0];
function slide_joint_len() = SLIDE_JOINT[0];
function slide_carriage_len(size) = attach_dims(size)[0] - 2*ATTACH_CLR;  // a horizontal slide plate's length along the rail
function slide_flank_angle() = atan((SLIDE_W - SLIDE_N)/2/SLIDE_H);       // flank from vertical (33.7 degrees)
// x ranges a snap point at plate centre d takes (its two springs with their end slots)
function slide_detent_zones(d, size) = let(e = slide_carriage_len(size)/2)
    [[d - e - SLIDE_DET[0], d - e + SLIDE_DET[2]], [d + e - SLIDE_DET[2], d + e + SLIDE_DET[0]]];
// bending strain of a snap spring when the plate goes over its bump (depth = bump height across the rail)
function slide_detent_strain(depth, fit=0) = let(c = cos(slide_flank_angle()),
    dn = max(0, depth - (SLIDE_CLR + fit)/c)*c, tn = SLIDE_DET[1]*c, L = SLIDE_DET[0] - 0.2 - SLIDE_DET[3]/2)
    3*dn*(tn/2)/(L*L);
function _slide_det_in(d, side, size, L) = let(z = slide_detent_zones(d, size)[side < 0 ? 0 : 1]) z[0] >= -0.01 && z[1] <= L + 0.01;             // stopper height above the rail's back

// sloped band parallel to the right flank, offsets a..b across (horizontal; + = outward), z -1..SLIDE_H+1
module _slide_flank_band_2d(a, b, z0=-1, z1=SLIDE_H + 1, fit=0) {
    k = (SLIDE_W - SLIDE_N)/2/SLIDE_H; sh = -fit/cos(slide_flank_angle());   // the flank of a rail made `fit` smaller
    polygon([[SLIDE_N/2 + k*z0 + a + sh, z0], [SLIDE_N/2 + k*z0 + b + sh, z0], [SLIDE_N/2 + k*z1 + b + sh, z1], [SLIDE_N/2 + k*z1 + a + sh, z1]]);
}
module _slide_along(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }   // 2D (y, z) along x
module _slide_tab_2d(grow=0, j=SLIDE_JOINT) {
    offset(delta=grow) polygon([[-1, -j[1]/2], [0, -j[1]/2], [j[0], -j[2]/2], [j[0], j[2]/2], [0, j[1]/2], [-1, j[1]/2]]);
}
// L: length; holes: x positions; head "countersunk" | "pan" (head_h = counterbore depth); ends = [start, end]
// closed; joints = [start, end] "none" | "tab" | "socket" (puzzle joint, at either end: a tab fits any socket); detents: plate centres of snap points (for a plate of
// `size`; each side is drawn where its springs lie within 0..L, so pass a piece every snap point whose springs
// reach it), depth = bump height; fit: extra play per side (+ = the rail is made smaller); stops: x of the
// stopper grooves across the back (for slide_stopper's snap plug; keep them off screw holes and snap springs);
// under: air under the snap springs, for a rail whose back is fused to a body (the runner) instead of lying on a wall
module slide_rail(L, holes=[], screw_d=4.5, head_d=8.5, head="countersunk", head_h=2.6, ends=[false, false],
                  joints=["none", "none"], detents=[], size="M", depth=0.7, spacer_h=0, spacer_d=14, fit=0, stops=[], latch=undef, under=0) {
    r = 2.5; H = SLIDE_H; D = SLIDE_DET; e = slide_carriage_len(size)/2;
    sq = [for (i=[0, 1]) ends[i] || joints[i] != "none"];             // square end (closed or joined), else rounded
    difference() {
        union() {
            intersection() {
                _slide_along(0, L) slide_profile_2d(-fit);
                linear_extrude(H + 1) hull() for (i=[0, 1], s=[-1, 1]) translate([i*L, s*(SLIDE_W/2 + 0.5 - r)])
                    if (sq[i]) translate([-i*2*r, -r]) square(2*r); else translate([(1 - 2*i)*r, 0]) circle(r=r, $fn=24);
            }
            for (i=[0, 1]) if (ends[i]) translate([i*(L - SLIDE_END[0]), -SLIDE_END[1]/2, 0]) attach_chamfer_box([SLIDE_END[0], SLIDE_END[1], H], 0.8);
            for (i=[0, 1]) if (joints[i] == "tab") translate([i*L, 0, 0]) mirror([1 - i, 0, 0]) linear_extrude(H - SLIDE_R) _slide_tab_2d();
            for (d=detents, side=[-1, 1], s=[-1, 1]) if (_slide_det_in(d, side, size, L)) let(x0 = d + side*(e + 0.2), xm = x0 + side*D[3]/2, x1 = x0 + side*D[3])
                mirror([0, s < 0 ? 1 : 0, 0]) hull() for (x=[x0, xm, x1])                       // ramped bumps
                    _slide_along(x - 0.005, x + 0.005) _slide_flank_band_2d(-0.3, x == xm ? depth : 0.01, 0.4, H - 0.6, fit);
            if (!is_undef(latch)) translate([latch[0], 0, 0]) mirror([latch[1] < 0 ? 1 : 0, 0, 0]) _slide_latch_tooth(fit);
            if (spacer_h > 0) for (x=holes) translate([x, 0, -spacer_h]) {
                cylinder(d=spacer_d, h=max(0.01, spacer_h - (spacer_d - SLIDE_N)/2) + 0.01, $fn=48);
                translate([0, 0, max(0, spacer_h - (spacer_d - SLIDE_N)/2)]) cylinder(d1=spacer_d, d2=SLIDE_N, h=min(spacer_h, (spacer_d - SLIDE_N)/2) + 0.01, $fn=48);
            }
        }
        for (x=holes) translate([x, 0, 0]) {
            translate([0, 0, -spacer_h - 1]) cylinder(d=screw_d, h=spacer_h + H + 2, $fn=32);
            if (head == "pan") translate([0, 0, H - head_h]) cylinder(d=head_d + 0.4, h=head_h + 1, $fn=48);
            else translate([0, 0, H - (head_d - screw_d)/2]) cylinder(d1=screw_d, d2=head_d + 0.4, h=(head_d - screw_d)/2 + 0.01, $fn=48);
        }
        for (i=[0, 1]) if (joints[i] == "socket") translate([i*L, 0, -1]) mirror([i, 0, 0]) linear_extrude(H + 2) _slide_tab_2d(SLIDE_JOINT[3]);
        for (x=stops) translate([x, 0, 0]) _slide_clip_groove();   // stopper grooves in the back
        if (!is_undef(latch)) translate([latch[0], 0, 0]) mirror([latch[1] < 0 ? 1 : 0, 0, 0]) _slide_latch_cut(fit);   // spring tongue of the runner's end stop
        for (d=detents, side=[-1, 1], s=[-1, 1]) if (_slide_det_in(d, side, size, L)) mirror([0, s < 0 ? 1 : 0, 0]) {   // springs: slot + end cut
            xa = d + side*(e - D[2]); xb = d + side*(e + D[0]);
            _slide_along(min(xa, xb), max(xa, xb)) _slide_flank_band_2d(-D[1] - D[2], -D[1], fit=fit);
            _slide_along(min(xa, d + side*e), max(xa, d + side*e)) _slide_flank_band_2d(-D[1] - 0.01, 2, fit=fit);
            if (under > 0) _slide_along(min(xa, xb), max(xa, xb)) _slide_flank_band_2d(-D[1] - D[2], 2, -1, under, fit);
        }
    }
}
// stopper, centred on x = 0 on the rail's +Y flank (rail frame; rotate 180 degrees for the other flank): a low jaw
// that hooks under the dovetail's overhang, 0.3 mm lower than the rail top (so it stays under the host), with a split
// snap plug on its wall side. The rail has a groove across its back at each stopper position (slide_rail's stops):
// push the jaw on from the side, the plug runs through the groove and its barbs click behind the step at the far
// side. Pull firmly to take it off (45 degree catch). No drilling, no screws, no tools; the plug lies on the bed, so
// its legs bend along the layers. The plate's carriage runs into the jaw, not the host.
SLIDE_CLIP = [2.4, 2.0, 0.6, 0.35, 3.0];   // plug: width, height, slot, barb per side, catch step from the rail's centre
function slide_stop_out() = SLIDE_W/2 + SLIDE_STOP_T + 0.5;               // outer face (y)
function slide_clip_strain() = let(c=SLIDE_CLIP, t=(c[0] - c[2])/2, L=SLIDE_N/2 + 5)
    1.5*t*(c[3] - 0.1)/(L*L);                                             // legs squeezed through the groove (0.1 play per side)
// the groove across the rail's back: narrow in the middle, wider beyond the catch steps
module _slide_clip_groove() {
    c = SLIDE_CLIP; g = c[0] + 0.2; h = c[1] + 0.2;   // 0.1 play per side, whatever the dovetail's fit (the barbs need it)
    translate([-g/2, -SLIDE_W, -1]) cube([g, 2*SLIDE_W, h + 1]);
    for (s=[-1, 1]) translate([-(c[0] + 2*c[3] + 0.4)/2, s < 0 ? -SLIDE_W : c[4], -1]) cube([c[0] + 2*c[3] + 0.4, SLIDE_W - c[4], h + 1]);
}
module slide_stopper(len=14, fit=0) {
    o = slide_stop_out(); c = SLIDE_CLIP; tip = -SLIDE_N/2; root = SLIDE_N/2 + 5;
    difference() {
        translate([-len/2, 2, 0]) attach_chamfer_box([len, o - 2, SLIDE_H - 0.3], 0.8);   // 0.3 below the rail top
        _slide_along(-len/2 - 1, len/2 + 1) union() {
            slide_profile_2d(SLIDE_CLR - min(0, fit)); translate([-SLIDE_N/2 - 1, -1]) square([SLIDE_N + 2, 1 + SLIDE_R]);
        }
    }
    difference() {                                                       // the plug, flat on the wall side
        linear_extrude(c[1]) polygon([[-c[0]/2, o - 1], [-c[0]/2, -c[4] - 0.1], [-c[0]/2 - c[3], -c[4] - 0.1 - c[3]],
            [-c[0]/2 + 0.2, tip], [c[0]/2 - 0.2, tip], [c[0]/2 + c[3], -c[4] - 0.1 - c[3]], [c[0]/2, -c[4] - 0.1], [c[0]/2, o - 1]]);
        translate([-c[2]/2, tip - 1, -1]) cube([c[2], root - tip + 1, c[1] + 2]);   // split: two legs
    }
}

// ---------- runner: a rail that slides on a rail (telescopic, for drawers) ----------
// The runner has the slide channel on its wall side (it rides on a slide_rail like a plate does) and a slide_rail
// on its other side, so plates, stoppers and further runners ride on it. Frame: as slide_rail (the rail it rides on
// has its back on z = 0); the runner runs from x = 0 (back end) to L, its own rail's back is at z = slide_runner_h().
// End stop: the rail it rides on gets a spring tongue with a tooth in its top face (slide_rail's latch = x of the
// tooth's stop face; latch = [x, 1] or [x, -1] when the runner pulls out towards -x). The runner's channel roof has a groove from x = SLIDE_LATCH[0] to its front end: the runner
// slides on from the rail's front end (the tooth's ramp lets the solid back of the roof over it), the tooth springs
// into the groove and stops the runner at the groove's back wall when it is pulled out. To take the runner off,
// push the tooth down through the release hole (2-3 mm pin or hex key) and pull. The back stop is a closed end of the
// rail below. Soft stops: pockets in the channel flanks at x = q - e - 3.2 and q + e + 3.2 (q = slide_runner_q(size),
// e = half a carriage) take the spring bumps of the rail's snap points, so the runner clicks in at each snap point
// d where its back end is at d - q (the same bumps hold a plate, so the rail's snap points work for both).
// clicks = true (pockets centred on q), false, or a list of pocket-pair centres: give the snap points the runner
// covers when pushed in their own pockets (x = d - back end), so it rests with no bump pressed.
// Pieces: joints = [back, front] "none" | "tab" | "socket" join runner pieces end to end (a tab fits any socket). The
// tabs sit in the channel's side walls, full height from the print bed, so they print without support; the runner's
// own rail meets its neighbour square. x0 = where the piece starts in the runner (the end stop's groove and the
// release hole are placed from the runner's back end; clicks stay piece-local).
SLIDE_RUN_H = 7.5;                       // runner height: channel 4.75 + 2.75 web
SLIDE_RUN_JOINT = [5, 2.6, 4.0, 0.15, 9.2];   // runner puzzle tabs (one in each side wall): length, neck, head, play, centre off the middle
SLIDE_LATCH = [12, 19, 2.0, 1.25, 2.5];  // groove back wall in the runner, tongue length, tongue thickness, tooth height, tooth length
function slide_runner_h() = SLIDE_RUN_H;
function slide_runner_q(size) = slide_carriage_len(size)/2 + SLIDE_DET[0] + 3;   // soft-stop pockets centre, from the back end
function slide_latch_offset() = SLIDE_LATCH[0];                                   // runner back end = latch - this, fully out
function slide_latch_zone() = [-SLIDE_LATCH[1], SLIDE_LATCH[4] + 1.1];           // x range of the tongue, from the latch
function slide_latch_strain(fit=0) = let(L = SLIDE_LATCH[1] + SLIDE_LATCH[4]/2, h = SLIDE_LATCH[3] - SLIDE_CLR - max(0, fit))
    1.5*SLIDE_LATCH[2]*h/(L*L);
module _slide_latch_cut(fit=0) {         // tongue cut free: sides, free end, and open to the rail's back, so its print support comes out there
    w = 2.5; s = 0.6; z0 = -1;
    translate([-SLIDE_LATCH[1], -w - s, z0]) cube([SLIDE_LATCH[1] + SLIDE_LATCH[4] + 0.5 + s, 2*(w + s), SLIDE_H - fit - SLIDE_LATCH[2] - z0]);
    for (y=[-1, 1]) translate([-SLIDE_LATCH[1], y > 0 ? w : -w - s, z0]) cube([SLIDE_LATCH[1] + SLIDE_LATCH[4] + 0.5 + s, s, SLIDE_H + 2]);
    translate([SLIDE_LATCH[4] + 0.5, -w - s, z0]) cube([s, 2*(w + s), SLIDE_H + 2]);
}
module _slide_latch_tooth(fit=0) {       // vertical stop face at x = 0, ramp towards +x
    t = SLIDE_H - fit; h = SLIDE_LATCH[3]; l = SLIDE_LATCH[4];
    rotate([90, 0, 0]) linear_extrude(4, center=true) polygon([[0, t - 0.01], [0, t + h], [l - h, t + h], [l, t - 0.01]]);
}
module slide_runner(L, size="M", depth=0.7, ends=[true, false], detents=[], fit=0, clicks=true, joints=["none", "none"], x0=0) {
    e = slide_carriage_len(size)/2; q = slide_runner_q(size); c = cos(slide_flank_angle()); J = SLIDE_RUN_JOINT;
    module tabs(grow=0, z0=0.2, z1=SLIDE_RUN_H) for (s=[-1, 1]) translate([0, s*J[4], z0]) linear_extrude(z1 - z0) _slide_tab_2d(grow, J);
    difference() {
        union() {
            translate([0, -SLIDE_END[1]/2, 0.2]) attach_chamfer_box([L, SLIDE_END[1], SLIDE_RUN_H - 0.2], 0.8);
            translate([0, 0, SLIDE_RUN_H]) slide_rail(L, [], ends=ends, joints=[for (j=joints) j == "none" ? "none" : "butt"], detents=detents, size=size, depth=depth, fit=fit, under=SLIDE_DET[4]);
            for (i=[0, 1]) if (joints[i] == "tab") translate([i*L, 0, 0]) mirror([1 - i, 0, 0]) tabs();
        }
        _slide_along(-J[0] - 1, L + J[0] + 1) union() { slide_profile_2d(SLIDE_CLR); translate([-SLIDE_N/2 - SLIDE_CLR, -1]) square([SLIDE_N + 2*SLIDE_CLR, 1 + SLIDE_R]); }
        for (i=[0, 1]) if (joints[i] == "socket") translate([i*L, 0, 0]) mirror([i, 0, 0]) tabs(J[3], -1, SLIDE_RUN_H);
        for (s=[-1, 1]) mirror([0, s < 0 ? 1 : 0, 0]) for (i=[0, 1]) if (joints[i] == "none") let(x = i*L) hull() {   // lead-in at the free ends: they push the bumps in
            _slide_along(x - 0.01, x + 0.01) _slide_flank_band_2d(0, depth + 0.6, 0.2, SLIDE_H - 0.3);
            _slide_along(x - 2, x + 2) _slide_flank_band_2d(0, SLIDE_CLR/c, 0.2, SLIDE_H - 0.3);
        }
        gx = max(-J[0] - 1, SLIDE_LATCH[0] - x0);                                                          // groove for the tooth, all along
        if (gx < L) translate([gx, -2.6, SLIDE_H + SLIDE_CLR - 0.01]) cube([L + J[0] + 1 - gx, 5.2, SLIDE_LATCH[3] + 0.3]);
        translate([SLIDE_LATCH[0] + 1.5 - x0, 0, SLIDE_H]) cylinder(d=3, h=SLIDE_RUN_H + 1, $fn=24);  // release hole (in whichever piece holds it)
        pk = is_list(clicks) ? clicks : clicks ? [q] : [];   // centres between the two pockets of a pair
        for (c=pk, xc=[c - e - 3.2, c + e + 3.2], s=[-1, 1]) if (xc > -4.5 && xc < L + 4.5) mirror([0, s < 0 ? 1 : 0, 0]) hull() for (x=[xc - 4.5, xc - 3.5, xc + 3.5, xc + 4.5])
            _slide_along(x - 0.005, x + 0.005) _slide_flank_band_2d(0, abs(x - xc) > 4 ? SLIDE_CLR/c : depth + 0.35, 0.3, SLIDE_H - 0.4);
    }
}

// ---------- ball joint ----------
// For any attachment type: the host carries a ball (a plate with a ball on a neck in its socket), the plate of
// the chosen type snaps into an adapter that grips the ball with a slotted cup. The host can be turned and tilted
// freely; pushing the lock ring down the tapered cup clamps it in place.
// Assembly: ring over the ball onto the neck, press the ball into the cup, push the ring towards the adapter.
BALL_LAT    = 20;      // the cup closes this many degrees past the ball's equator (what holds the ball)
BALL_WALL   = 1.5;     // cup wall at the equator
BALL_PETALS = 6;       // slots in the cup
BALL_SLOT   = 1.2;     // slot width
BALL_TAPER  = 0.6;     // the cup's outside grows by this much from its mouth to its foot (the ring wedges on it)
BALL_MAX_STRAIN = 0.02;
function ball_neck_d(d) = d*0.5;
function ball_centre_z(d) = -(d/2 + 6);                                   // ball centre below the host's back face
function ball_cup_foot_z(d) = ball_centre_z(d) - d/2 - 1.5;               // top of the adapter block (z)
function ball_joint_back(size, d) = ball_cup_foot_z(d) - (ATTACH_T + 1.5); // the adapter's back face = new mounting plane
// how far the petals bend when the ball is pressed in, their length and the strain that causes (must stay under 2%)
function ball_petal_bend(d) = d/2*(1 - cos(BALL_LAT));
function ball_petal_len(d) = d/2*(sin(BALL_LAT) + 0.85);                  // from the mouth down to the end of the slots
function ball_strain(d) = 1.5*(BALL_WALL + 0.25)*ball_petal_bend(d)/pow(ball_petal_len(d), 2);
// largest tilt from straight before the neck touches the cup's mouth
function ball_tilt(d) = 90 - BALL_LAT - asin(ball_neck_d(d)/d) - 3;
module ball_plate(size="M", d=16) {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; nd = ball_neck_d(d); zc = ball_centre_z(d);
    root = min(w, l) - 2*attach_strip() - 6;                              // foot of the neck, clear of the snap arms
    attach_core(size);
    hull() { translate([0, 0, -0.6]) cylinder(d=root, h=0.61, $fn=48); translate([0, 0, -3]) cylinder(d=nd, h=0.1, $fn=48); }
    translate([0, 0, zc]) cylinder(d=nd, h=-zc - 2.9, $fn=48);
    translate([0, 0, zc]) sphere(d=d, $fn=64);
    translate([0, 0, zc]) cylinder(d1=d*cos(45), d2=nd, h=d/2*sin(45) + (d*cos(45) - nd)/2, $fn=48);   // 45 degree shoulder: prints ball-up
}
function _ball_cup_r(d, z) = let(zm = ball_centre_z(d) + d/2*sin(BALL_LAT), zf = ball_cup_foot_z(d))          // outside radius of the cup at z
    d/2 + BALL_WALL + 0.4 + BALL_TAPER*(zm - z)/(zm - zf);
module ball_adapter(size="M", d=16) {
    assert(ball_strain(d) <= BALL_MAX_STRAIN, str("ball joint: a ", d, " mm ball would bend the cup by ", ball_strain(d)*100, "% (limit 2%)"));
    w = attach_dims(size)[0]; l = attach_dims(size)[1];
    zc = ball_centre_z(d); zf = ball_cup_foot_z(d); zm = zc + d/2*sin(BALL_LAT); zb = ball_joint_back(size, d);
    difference() {
        union() {
            translate([-w/2 - 4, -l/2 - ATTACH_NOTCH - 4, zb]) attach_chamfer_box([w + 8, l + ATTACH_NOTCH + 8, zf - zb], 1);    // block with the socket
            translate([0, 0, zf - 0.01]) cylinder(r1=_ball_cup_r(d, zf), r2=_ball_cup_r(d, zm), h=zm - zf + 0.01, $fn=72);
        }
        translate([0, 0, zc]) sphere(d=d + 0.1, $fn=64);
        for (i=[0:BALL_PETALS-1]) rotate(i*360/BALL_PETALS + 30) translate([0, -BALL_SLOT/2, zc - 0.85*d/2]) cube([d, BALL_SLOT, d]);
        translate([0, 0, zb]) attach_socket(size);
    }
}
// lock ring, drawn resting on the cup near its mouth, where it just touches: pushing it towards the adapter
// wedges it onto the taper and squeezes the cup (about 0.05 mm per mm of travel)
module ball_ring(size="M", d=16, h=5) {
    zc = ball_centre_z(d); zm = zc + d/2*sin(BALL_LAT); z1 = zm - 1; z0 = z1 - h;
    translate([0, 0, z0]) difference() {
        cylinder(r=_ball_cup_r(d, z0) + 2.4, h=h, $fn=72);
        translate([0, 0, -0.01]) cylinder(r1=_ball_cup_r(d, z0 - 0.01) + 0.02, r2=_ball_cup_r(d, z1 + 0.01) + 0.02, h=h + 0.02, $fn=72);
        for (i=[0:11]) rotate(i*30) translate([_ball_cup_r(d, z0) + 2.4, 0, -1]) cylinder(d=2, h=h + 2, $fn=16);   // grip
    }
}

// ---------- angle joint ----------
// For any attachment type: a wedge that snaps into the host's socket like a plate (its core) and carries a socket
// of its own on a face tilted by `angle` degrees, so any plate snaps on at that angle: a box that leans out of the
// wall, a holder turned towards you, a pegboard bin tilted for a better view. axis = "tilt" (about the host's x
// axis): + = the host's bottom edge stands further off the wall than its top, so the host leans back and faces up
// (look into a bin from above), - = it leans forward and faces down. axis = "turn" (about y): + = the host's right
// side stands further off, so it faces left; - = it faces right.
// The wedge keeps the full socket depth plus its closed back (attach_host_t()) at its thinnest edge and stands on
// the host's back face; all its outer edges are chamfered. Angles are limited to +/- ANGLE_MAX.
ANGLE_MAX = 75;
function angle_used(a) = max(-ANGLE_MAX, min(ANGLE_MAX, a));
function _angle_rot(a, axis) = axis == "turn" ? [0, a, 0] : [a, 0, 0];
// half size of the wedge's faces around the socket (socket + pry notch + 4 mm rim); centred on y = -ATTACH_NOTCH/2
function angle_foot(size) = [attach_dims(size)[0]/2 + 4, (attach_dims(size)[1] + ATTACH_NOTCH)/2 + 4];
// how far the middle of the tilted face lies behind the host's back face
function angle_offset(size, a, axis) = let(f = angle_foot(size), h = axis == "turn" ? f[0] : f[1], aa = abs(angle_used(a)))
    h*sin(aa) + attach_host_t()*cos(aa) + 1.2;
// thickness of the wedge (host face to tilted face) at its thin and its thick end, along the host's z
function angle_span(size, a, axis) = let(f = angle_foot(size), h = axis == "turn" ? f[0] : f[1], aa = abs(angle_used(a)), d = angle_offset(size, a, axis))
    [d - h*sin(aa), d + h*sin(aa)];
// the frame of the tilted socket: a plate drawn in it (host frame: back face z = 0, plate towards -z) sits on the wedge
module angle_frame(size, a, axis="tilt") {
    translate([0, -ATTACH_NOTCH/2, -angle_offset(size, a, axis)]) rotate(_angle_rot(angle_used(a), axis)) translate([0, ATTACH_NOTCH/2, 0]) children();
}
module angle_adapter(size="M", a=30, axis="tilt") {
    f = angle_foot(size); t = attach_host_t();
    union() {
        attach_core(size);                                                       // snaps into the host's socket
        difference() {
            hull() {
                translate([-f[0], -ATTACH_NOTCH/2 - f[1], -1.2]) attach_chamfer_box([2*f[0], 2*f[1], 1.2], 0.6);         // on the host
                angle_frame(size, a, axis) translate([-f[0], -ATTACH_NOTCH/2 - f[1], 0]) attach_chamfer_box([2*f[0], 2*f[1], t], 1);   // tilted face
            }
            angle_frame(size, a, axis) attach_socket(size);
            translate([-3*f[0], -3*f[1], 0]) cube([6*f[0], 6*f[1], 50]);        // nothing into the host's side
            translate([0, 0, 0.01]) attach_arm_room(size, SNAP_UNDER + 0.01, 0.4);   // the snap arms bend free of the wedge
        }
    }
}

// ---------- curved host walls ----------
// A socket needs a flat face. On a curved host wall (a round pot, an oval box, a dome) the host gets a pad: the
// same flat face as on a flat wall, at the wall's highest point plus what the socket still needs, and below it a
// skirt that runs down to the curved wall at 45 degrees all round, filling the gap between the face and the curve.
// The skirt meets the wall further out where the wall falls away more, so the pad's footprint follows the curve.
// It prints without support in any direction the host is printed (45 degree faces only) and every plate fits it,
// because the socket in it is the usual one. Works on any convex wall that falls away by less than 45 degrees
// under the skirt (the fit functions say when it does not); concave walls are not supported.
// Host frame as everywhere: face plane z = 0, host body z > 0, +Y up when the host hangs.
// drop = function(x, y): how far the host's outer surface lies behind the face plane at face point (x, y) (>= 0).
ATTACH_CURVES = ["flat", "cylinder_vertical", "cylinder_horizontal", "sphere"];   // vertical = the axis runs along +Y
// drop of a wall with radius R whose highest point lies `gap` behind the face (curve: see ATTACH_CURVES)
function attach_curve_drop(curve, R, gap=0) = function(x, y) let(
    u2 = curve == "cylinder_vertical" ? x*x : curve == "cylinder_horizontal" ? y*y : curve == "sphere" ? x*x + y*y : 0)
    curve == "flat" ? gap : u2 >= R*R ? 1e4 : gap + R - sqrt(R*R - u2);
// gap between the face and the wall's highest point so that the socket keeps ATTACH_BACK of closed wall in front
// of the host's inside, for a wall t thick (the inside of a convex wall only falls away from there)
function attach_curve_gap(t) = max(0, attach_host_t() - t);
// distance s at which a 45 degree line from face point p in direction n meets the wall: s = drop(p + s n)
function _attach_pad_s(drop, p, n, s=0, k=0) = k >= 80 ? s : let(s1 = min(1e4, drop(p[0] + s*n[0], p[1] + s*n[1])))
    abs(s1 - s) < 0.001 ? s1 : _attach_pad_s(drop, p, n, s1, k + 1);
// the line where the skirt meets the wall: [[x, y, depth], ...] round the face lo..hi (corners [x, y]).
// flat_bottom = the pad stands on the host's floor: no skirt below the face, its underside is the plane y = lo.y.
// side = the skirt's angle to the face on the left and right (45 .. 85 degrees): steeper sides fit a tighter curve,
// for hosts whose curve axis is upright when printed (a round pot), where those sides are vertical in print anyway.
function attach_pad_ring(lo, hi, drop, flat_bottom=false, step=3, side=45) = let(
    cx = 1/tan(max(45, min(85, side))),                                 // offset per mm of depth on the left and right
    nx = max(1, ceil((hi[0] - lo[0])/step)), ny = max(1, ceil((hi[1] - lo[1])/step)),
    base = concat(
        [for (i=[0:nx]) [[lo[0] + (hi[0] - lo[0])*i/nx, hi[1]], [0, 1]]],
        flat_bottom ? [for (i=[0:nx]) [[lo[0] + (hi[0] - lo[0])*i/nx, lo[1]], [0, 0]]]
                    : [for (i=[0:nx]) [[lo[0] + (hi[0] - lo[0])*i/nx, lo[1]], [0, -1]]],
        [for (j=[0:ny], sx=[-1, 1]) [[sx < 0 ? lo[0] : hi[0], lo[1] + (hi[1] - lo[1])*j/ny], [sx, 0]]],
        [for (k=[1:5], c=[[hi[0], hi[1], 0], [lo[0], hi[1], 90], [lo[0], lo[1], 180], [hi[0], lo[1], 270]])
            if (!flat_bottom || c[2] < 180) [[c[0], c[1]], [cos(c[2] + 15*k), sin(c[2] + 15*k)]]]))
    [for (b=base) let(n = [b[1][0]*cx, b[1][1]], s = _attach_pad_s(drop, b[0], n), q = b[0] + s*n) [q[0], q[1], drop(q[0], q[1])]];
// how far the skirt reaches (the largest depth on the ring; >= 1e3 = the wall falls away too fast: no pad possible)
function attach_pad_reach(lo, hi, drop, flat_bottom=false, side=45) = max([for (q=attach_pad_ring(lo, hi, drop, flat_bottom, side=side)) q[2]]);
// the pad: face lo..hi on z = 0, skirt down to the wall and on `deep` mm into it, so it joins the wall's solid.
// Subtract the host's inside afterwards (the pad's back may reach through a strongly curved wall) and cut the
// sockets from the pad and the wall together.
module attach_pad(lo, hi, drop, deep=1, flat_bottom=false, side=45) {
    ring = attach_pad_ring(lo, hi, drop, flat_bottom, side=side);
    hull() {
        translate([lo[0], lo[1], 0]) cube([hi[0] - lo[0], hi[1] - lo[1], 0.01]);
        for (q=ring) for (z=[q[2], q[2] + deep]) translate([q[0], q[1], z]) cube(0.01, center=true);
    }
}

// ---------- plate features ----------
// ceiling bracket: a stem rises behind the host from the plate to a ceiling flange (4 countersunk screws, room
// side). The stem joins only the plate's middle, with 0.6 mm clearance over the snap arms so they can flex.
// The flange top (ceiling contact) is at y = reach; `angle` is between the host and the ceiling.
module roof_bracket(w, l, reach=60, angle=90, depth=40, screw_d=4.5, head_d=8.5, st=5, ft=5, tab=10) {
    sp = attach_strip();
    jz = -0.6 - st/2;                                            // stem centre line (z)
    module at_joint() { translate([0, reach, jz]) rotate([90 - angle, 0, 0]) children(); }   // flange frame
    FW = w + 2*tab;
    translate([-w/2, -l/2 + sp + 0.5, -0.61]) cube([w, l - 2*sp - 1, 0.62]);                // pad onto the core
    translate([-w/2, -l/2 + sp + 0.5, -0.6 - st]) cube([w, reach - ft + l/2 - sp - 0.5 + 0.01, st]);  // stem
    difference() {
        at_joint() translate([-FW/2, -ft, -depth/2]) cube([FW, ft, depth]);                  // flange
        for (x=[-1,1], z=[-1,1]) at_joint() translate([x*(w/2 + tab/2), 0, z*(depth/2 - 6)]) rotate([90,0,0]) {
            translate([0,0,-1]) cylinder(d=screw_d, h=ft + 2, $fn=32);
            translate([0,0,ft - (head_d - screw_d)/2 - 0.01]) cylinder(d1=screw_d, d2=head_d + 0.4, h=(head_d - screw_d)/2 + 0.02, $fn=48);
        }
    }
    for (x=[-w/2, w/2 - 3]) hull() {                             // gussets, behind the stem only
        translate([x, reach - ft - 18, -0.6 - st]) cube([3, 18, st]);
        at_joint() translate([x, -ft, -depth/2 + 1]) cube([3, 0.01, depth/2 - 1 - st/2]);
    }
}

function skadis_x(w) = w >= 44 ? [-20, 20] : [0];          // hook columns 40 mm apart (same row)
function magnet_xy(w, l, d) = let(dx = w/2 - d/2 - 3, dy = l/2 - attach_strip() - d/2 - 1.5)
    (w >= 2*d + 10 && dy >= d/2 + 1) ? [[-dx,-dy],[dx,-dy],[-dx,dy],[dx,dy]] : [[-dx,0],[dx,0]];

// IKEA Skådis hook: 4.6 wide tab through a 5 x 15 slot, latch drops behind the 5 mm board
module skadis_hook(board_t=5) {
    g = board_t + 0.3;                                       // board + play
    translate([-2.3, 0, 0]) rotate([90,0,90]) linear_extrude(4.6)
        polygon([[-2, 0.01], [5, 0.01], [5, -g], [5 - 1.5, -g - 3], [-8, -g - 3], [-8, -g], [-2, -g]]);
}
// hook over a rod / rail / door of thickness `gap`: an arm runs out from the plate's top strip, and a lip
// drops down behind the rod. Profile in (y, z); y=0 is the plate's top edge.
module rail_hook(w, gap=6, t=4, lip=10) {
    translate([-w/2, 0, 0]) rotate([90,0,90]) linear_extrude(w)
        polygon([[0, 0.01], [0, -gap - t], [-lip, -gap - t], [-lip, -gap], [-t, -gap], [-t, 0.01]]);
}
// kickstand fin: from the plate down to a foot resting on the floor behind the host
module stand_fin(l, reach, angle, depth, t=3.2) {
    fy = -reach + depth*tan(angle);                          // foot height (y) in the host frame
    translate([-t/2, 0, 0]) rotate([90,0,90]) linear_extrude(t)
        hull() { translate([-l/2, -0.01]) square([l, 0.02]); translate([fy, -depth]) circle(r=2.5, $fn=24); }
}
// keyhole cut from the wall side (z=0) into a plate
module keyhole_cut(head_d=9, neck_d=4.5, travel=10, neck_t=2, depth=4) {
    translate([0,0,-1]) cylinder(d=head_d, h=depth + 1, $fn=48);
    translate([0,0,-1]) hull() { cylinder(d=neck_d, h=neck_t + 1, $fn=32); translate([0,travel,0]) cylinder(d=neck_d, h=neck_t + 1, $fn=32); }
    translate([0,0,neck_t]) hull() { cylinder(d=head_d, h=depth - neck_t, $fn=48); translate([0,travel,0]) cylinder(d=head_d, h=depth - neck_t, $fn=48); }
}

// ---------- clamp ----------
// A C-clamp behind the plate for desk tops, shelves, table edges and flat bars. The spine runs down from the plate's
// top edge; the upper jaw rests on the desk, the lower jaw carries a threaded boss with a printed screw (part
// attach_screw: grip knob below, pressure pad with a 45 degree underside on top). The spine joins only the plate's
// middle, 0.6 mm clear of the snap arms, like the roof bracket. All outer edges are chamfered.
// gap = opening between the jaws, reach = from the spine's inner face to the edge of the screw hole.
function clamp_jaw_t(screw) = max(7, 0.55*thread_d(screw));          // jaw thickness
function clamp_boss_h(screw) = max(clamp_jaw_t(screw), 1.3*thread_d(screw));   // threaded length in the lower jaw
function clamp_spine_t(size) = size == "S" ? 6 : size == "M" ? 7 : 8;
function clamp_axis_z(size, reach, screw) = -0.6 - clamp_spine_t(size) - reach - thread_d(screw)/2 - thread_clr();
function clamp_top_y(size) = attach_dims(size)[1]/2 - ATTACH_CLR;
function clamp_low_y(size, gap, screw) = clamp_top_y(size) - 2*clamp_jaw_t(screw) - gap;     // underside of the lower jaw
function clamp_pad_h(screw) = 3 + (thread_d(screw)/2 + 5 - (thread_d(screw)/2 - thread_depth(thread_pitch(screw))));   // pad: 45 degree cone + 3 mm disc
module clamp_frame(size="M", gap=40, reach=25, screw="M16") {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; c = ATTACH_CLR; sp = attach_strip();
    d = thread_d(screw); jt = clamp_jaw_t(screw); bh = clamp_boss_h(screw); st = clamp_spine_t(size);
    W = max(w - 2*c, d + 10);                                   // jaw width (at least the boss)
    zt = -0.6 - st;                                             // the spine's inner face (the clamped object stops here)
    za = clamp_axis_z(size, reach, screw);
    J = -za + d/2 + 6;                                          // jaw length from z = 0
    yt = clamp_top_y(size); yl = clamp_low_y(size, gap, screw);
    g = min(8, gap/4);                                          // 45 degree gusset in the inner corners
    assert(gap >= clamp_pad_h(screw) + 4, str("clamp: the opening must be at least ", clamp_pad_h(screw) + 4, " mm for the screw's pad"));
    translate([-w/2 + c, -l/2 + sp + 0.5, -0.61]) cube([w - 2*c, l - 2*sp - 1, 0.62]);              // joins the core's middle
    difference() {
        union() {
            translate([-W/2, yl, -0.6 - st]) attach_chamfer_box([W, yt - yl, st], 1);                    // spine
            for (y0=[yt - jt, yl]) translate([-W/2, y0, -J]) attach_chamfer_box([W, jt, J - 0.6 + 0.01 - 0.01], 1);   // jaws
            for (s=[1, -1]) let(y = s > 0 ? yt - jt : yl + jt)                                         // gussets
                translate([-W/2 + 1, y, zt + 0.01]) rotate([0, 90, 0]) linear_extrude(W - 2)
                    polygon([[0, 0], [g, 0], [0, -s*g]]);
            translate([0, yl + jt + 0.01, za]) rotate([90, 0, 0]) cylinder(r=d/2 + 5, h=bh, $fn=64);  // threaded boss
            translate([0, yl + jt + 0.01 - bh, za]) rotate([90, 0, 0]) cylinder(r1=d/2 + 5, r2=d/2 + 4, h=1, $fn=64);
        }
        translate([0, clamp_thread_y0(size, gap, screw), za]) rotate([-90, 0, 0]) thread_cutter(screw, bh + 1.05);   // same direction as the screw
    }
}
function clamp_thread_y0(size, gap, screw) = clamp_low_y(size, gap, screw) + clamp_jaw_t(screw) - clamp_boss_h(screw) - 1.03;   // start of the threaded hole
// the screw in its own frame: axis +Z, knob from z = 0, thread above it, pad on top
module clamp_screw(gap=40, screw="M16") {
    d = thread_d(screw); h = thread_depth(thread_pitch(screw)); bh = clamp_boss_h(screw);
    kh = 12; tl = gap + bh - clamp_pad_h(screw) + 2;            // the pad can close the full opening
    thread_knob(d + 16, kh, "wave");
    translate([0, 0, kh - 0.01]) thread_rod(screw, tl + 0.02);
    translate([0, 0, kh + tl]) {                                // pad: 45 degree cone (prints without support), then a disc
        cylinder(r1=d/2 - h, r2=d/2 + 5, h=d/2 + 5 - (d/2 - h), $fn=64);
        translate([0, 0, d/2 + 5 - (d/2 - h) - 0.01]) cylinder(r=d/2 + 5, h=3, $fn=64);
    }
}
// seated in the frame (host frame), half open
module clamp_screw_seated(size="M", gap=40, reach=25, screw="M16") {
    yl = clamp_low_y(size, gap, screw); bh = clamp_boss_h(screw);
    p = thread_pitch(screw);
    y_want = clamp_top_y(size) - clamp_jaw_t(screw) - gap/2 - clamp_pad_h(screw) - (gap + bh - clamp_pad_h(screw) + 2) - 12;   // pad half way up
    yh = clamp_thread_y0(size, gap, screw);                     // seat the thread a whole number of turns from the hole's
    y0 = yh + round((y_want + 12 - 0.01 - yh)/p)*p - 12 + 0.01;   // start, so screw and hole are in phase (as when screwed in)
    translate([0, y0, clamp_axis_z(size, reach, screw)]) rotate([-90, 0, 0]) clamp_screw(gap, screw);
}

// ---------- pipe claw ----------
// A rounded claw that snaps onto a pipe, tube, round bar or conduit of diameter d (like electrical conduit clips).
// The claw wraps the pipe; its opening is chosen so the claw bends by about 1.5% when it is pushed on (asserted
// under 2%: split-ring bending, strain = opening change * wall / (3 pi R^2)). The tips flare out at 45 degrees as a
// lead-in. axis "horizontal": the pipe runs along the plate's width; "vertical": along its length.
function pipe_wall(d) = max(2.2, 0.12*d);
function pipe_open(d) = min(0.88, max(0.72, clip_open_for(d, pipe_wall(d), 0.015)/d));   // opening / d (lib/clip.scad)
function pipe_strain(d) = clip_strain(d, pipe_open(d)*d, pipe_wall(d));
PIPE_CLR = 0.2;
module pipe_claw_2d(d=20, base=4, base_w=20) {
    t = pipe_wall(d); ri = d/2 + PIPE_CLR; ro = ri + t; vc = 0.6 + base + ro;      // v = distance behind the plate
    a = pipe_open(d)*d/2; yc = sqrt(max(0, ri*ri - a*a));                         // opening half width, chord position
    offset(r=0.6, $fn=16) offset(delta=-0.6) difference() {
        union() {
            translate([0, vc]) circle(r=ro, $fn=96);
            translate([-base_w/2, 0.6 - 0.01]) square([base_w, vc - 0.6]);
        }
        translate([0, vc]) circle(r=ri, $fn=96);
        translate([0, vc]) polygon([[-a, yc], [a, yc], [a + 3*ro, yc + 3*ro], [-a - 3*ro, yc + 3*ro]]);   // opening + 45 degree lead-in
    }
}
module pipe_claw(size="M", d=20, axis="horizontal") {
    w = attach_dims(size)[0]; l = attach_dims(size)[1]; c = ATTACH_CLR; sp = attach_strip();
    assert(pipe_strain(d) <= 0.02, str("pipe claw: ", d, " mm would bend the claw by ", pipe_strain(d)*100, "% (limit 2%)"));
    mid = l - 2*sp - 1;                                          // the plate's middle, clear of the snap arms
    translate([-w/2 + c, -mid/2, -0.61]) cube([w - 2*c, mid, 0.62]);                // joins the core's middle
    if (axis == "vertical") translate([0, mid/2, 0]) rotate([90, 0, 0]) linear_extrude(mid)
        mirror([0, 1]) pipe_claw_2d(d, 4, min(w - 2*c, 0.8*d));
    else translate([-(w - 2*c)/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(w - 2*c)
        mirror([0, 1]) pipe_claw_2d(d, 4, min(mid, 0.8*d));
}


// ======================= tape_mount.scad: the rest =======================
/* [Hidden] */
$fn = 96;
// [width, core inner diameter, outer diameter] of a roll; outer diameters estimated from length x thickness
function preset_roll(n, custom) =
    n == "duct tape 50 mm x 50 m" ? [50, 76, 160] : n == "duct tape 50 mm x 25 m" ? [50, 76, 120] :
    n == "painter's tape 50 mm x 50 m" ? [50, 76, 119] : n == "painter's tape 38 mm x 50 m" ? [38, 76, 119] :
    n == "painter's tape 30 mm x 50 m" ? [30, 76, 119] : n == "painter's tape 25 mm x 50 m" ? [25, 76, 119] :
    n == "painter's tape 19 mm x 50 m" ? [19, 76, 119] : n == "FrogTape 36 mm x 41 m" ? [36, 76, 114] :
    n == "packing tape 48 mm x 66 m" ? [48, 76, 100] : n == "double-sided tape 50 mm x 25 m" ? [50, 76, 135] :
    n == "electrical tape 19 mm x 20 m" ? [19, 38, 73] : n == "electrical tape 15 mm x 10 m" ? [15, 38, 58] :
    n == "office tape 19 mm x 33 m" ? [19, 25, 52] : n == "office tape 15 mm x 10 m" ? [15, 25, 36] :
    n == "washi tape 15 mm x 10 m" ? [15, 25, 41] : [custom[0], custom[1], max(custom[2], custom[1] + 2)];
roll = preset_roll(preset, [custom_width, custom_core_d, custom_outer_d]);
tape_w = roll[0]; core_d = roll[1]; outer_d = roll[2];
R = core_d/2 - hook_clearance;                                  // hook's outer radius (the core rests on its top)
function moon_depth(r) = min(hook_depth > 0 ? hook_depth : max(5, min(20, 0.4*r)), 0.8*r);   // half-moon depth at the middle
hd = moon_depth(R);
// how far a roll can be lifted before its core (diameter cd) hits the half moon's horns or belly: the lip may stand
// that high (the lip stays inside the hook circle lifted by its height, which the lifted core always clears)
function moon_pts(r, h) = let(rb = 1.3*r, yb = r - h - rb, yh = (r*r - rb*rb + yb*yb)/(2*yb), a0 = asin(yh/r), b0 = atan2(yh - yb, sqrt(r*r - yh*yh)))
    concat([for (i=[0:20]) let(a=a0 + (90 - a0)*i/20) r*[cos(a), sin(a)]],
           [for (i=[0:20]) let(a=b0 + (90 - b0)*i/20) [0, yb] + rb*[cos(a), sin(a)]]);
function lift_max(r, h, cd, d=0) = let(pts = moon_pts(r, h))
    d > 40 || max([for (p=pts) norm(p - [0, d + 0.1 - hook_clearance])]) > cd/2 - 0.05 ? d : lift_max(r, h, cd, d + 0.1);
lip = min(lip_h, lift_max(R, hd, core_d));
lip_note = lip < lip_h - 0.01 ? str("lip lowered from ", lip_h, " to ", lip, " mm: lifted higher, the core would hit the half moon's horns") : "";
flare = root_flare;
t = plate_t;
z_roll = t + flare;                                            // the roll's back face
z_lip = z_roll + tape_w + width_clearance;                     // lip starts here
z_end = hook_end(z_lip, lip);                                  // main hook's front end
roll_y = -hook_clearance;                                      // roll axis when it hangs on the hook
// inner roll: hangs on its own half moon from the plate, inside the main core, its top just under the main moon
// (room to lift it over its lip); it must stay inside the main core with 2 mm to spare even when the main roll
// is lifted over its lip, so the main roll slides on and off over it
inner_on = inner_preset != "none";
roll2 = preset_roll(inner_preset, [inner_custom_width, inner_custom_core_d, inner_custom_outer_d]);
tape_w2 = roll2[0]; core_d2 = roll2[1]; outer_d2 = roll2[2];
R2 = core_d2/2 - hook_clearance;
hd2 = moon_depth(R2);
lip2 = min(lip_h, lift_max(R2, hd2, core_d2));
gap2 = 2;                                                      // margin round the inner roll
r2_min = 4;                                                    // smaller inner hook would snap off
belly = R - hd;                                                // main moon's belly (y), the inner roll hangs under it
top2 = belly - gap2 - lip2;                                    // highest top of the inner roll (room to lift it over its lip)
// lifted main roll: its core bottom is at -core_d/2 - hook_clearance + lip; the inner roll keeps gap2 above it
outer_d2_max = top2 - gap2 - (-core_d/2 - hook_clearance + lip);   // largest inner roll that fits
has2 = inner_on && outer_d2 <= outer_d2_max + 0.01 && R2 >= r2_min - 0.01;
inner_note = !inner_on || has2 ? ""
    : R2 < r2_min - 0.01 ? str("inner roll left out: its core of ", core_d2, " mm leaves an inner hook of only ", 2*R2, " mm (", 2*r2_min, " mm at least; lower hook_clearance)")
    : str("inner roll left out: a roll of ", outer_d2, " mm does not fit inside this core (", max(0, outer_d2_max), " mm at most)");
roll2_y = (R - hd) - gap2 - lip2 - outer_d2/2;                 // inner roll axis when it hangs
hook2_y = roll2_y + hook_clearance;                            // centre of the inner hook circle
// stop rib: the inner roll's back face rests on it at z_stop (wall: no rib, the roll goes back to z_roll)
off2 = min(inner_offset, tape_w);                               // further out the inner roll would stand clear of the main one
off2_note = has2 && inner_align == "offset" && off2 < inner_offset - 0.01 ? str("inner_offset lowered from ", inner_offset, " to ", off2, " mm (the main roll's width)") : "";
z_seat = z_roll + max(0, inner_align == "front" ? tape_w - tape_w2 : inner_align == "offset" ? off2 : 0);
// the hanging core rests on the hook top, so the rib reaches hook_clearance + stop_h past the core's inside there;
// keep its top 1 mm inside the inner roll's outer diameter, so the main roll passes it
stop_h = max(0, min(inner_stop_h, (outer_d2 - core_d2)/2 - 1 - hook_clearance));
rib_w = 1.2;                                                   // flat part of the rib (its front face is the seat)
has_stop = has2 && z_seat > z_roll + 0.01;                     // rib only where the roll must stand forward
z_stop = has_stop ? z_seat : z_roll;                           // the 45° back slope is cut off at the plate face
z_lip2 = z_stop + tape_w2 + width_clearance;
z_end2 = hook_end(z_lip2, lip2);
// mounting
face = mount_face;
sq_need = max(attach_socket_len(attach_size) + 4, attach_count*attach_socket_w(attach_size) + (attach_count - 1)*6 + 4);   // square the sockets need
pd_min = max(2*R, has2 ? 2*(abs(hook2_y) + R2 + max(0, has_stop ? hook_clearance + stop_h - flare : 0)) : 0) + 2*flare + 4;   // the plate must carry the whole hook roots
pd_ask = plate_d > 0 ? plate_d : face == "back" && attach_type != "none" ? max(2*R + 12, sq_need*sqrt(2)) : 2*R + 12;
pd = max(pd_ask, pd_min);
pd_note = plate_d > 0 && pd > pd_ask + 0.01 ? str("plate enlarged from ", pd_ask, " to ", pd, " mm: it must carry the whole hook") : "";
sq = pd/sqrt(2);                                               // square inside the round plate (sockets go there)
gap = face == "top" ? max(roll_gap, lip + 1) : roll_gap;          // over the roll: room to lift it over the lip
gap_note = gap > roll_gap + 0.01 ? str("roll_gap raised from ", roll_gap, " to ", gap, " mm: the roll is lifted ", lip, " mm over the lip") : "";
y_fl = face == "top" ? roll_y + outer_d/2 + gap : roll_y - outer_d/2 - gap;   // flange face next to the roll
fl_w = max(pd, face == "back" ? 0 : sq_need);                  // flange width (x)
fl_d = max(z_end, has2 ? z_end2 : 0);                         // flange depth (z): over the whole roll and hooks
a_fit = face == "back" ? attach_fit(attach_type, attach_size, sq, thickness=t) : attach_fit(attach_type, attach_size, fl_d, thickness=flange_t);
a_type = a_fit[0]; a_size = a_fit[1];
a_x = attach_xs(attach_count, face == "back" ? sq : fl_w, a_type, size=a_size);
a_y = attach_y(face == "back" ? 0 : fl_d/2);
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
// flange frame: the attach frame (sockets in its z = 0 face, body z > 0, +y along the hook) placed on the flange
function fl_frame() = face == "top"
    ? [[1, 0, 0, 0], [0, 0, -1, y_fl + flange_t], [0, 1, 0, 0], [0, 0, 0, 1]]
    : [[-1, 0, 0, 0], [0, 0, 1, y_fl - flange_t], [0, 1, 0, 0], [0, 0, 0, 1]];
gus = min(8, gap - 1, fl_d - t - 1);                      // 45° gusset between web and flange

parts = [
  ["mount", "Tape mount", "PETG, printed on its back (plate on the bed)", [0,0,0], COL_GREY_DARK],
  each attach_rows(a_type, len(a_x), attach_joint, pull=face == "back" ? [0, 0, -50] : [0, face == "top" ? 50 : -50, 0],   // away from the sockets' face; "back" = that face is upright, so the plates are turned flat
                   frame=face == "back" ? "flat" : "back", opts=a_opts),
  ["hw_roll", "Tape roll (reference)", "your tape", [0,0,60], COL_SAGE],
  ["hw_lift", "Roll lifted over the lip (check only, not a part)", "-", [0,0,0], COL_CLEAR, "flex=hw_roll"],
  each has2 ? [["hw_roll2", "Inner tape roll (reference)", "your tape", [0,0,60], COL_PETAL],
               ["hw_lift2", "Inner roll lifted over its lip (check only, not a part)", "-", [0,0,0], COL_CLEAR, "flex=hw_roll2"]] : []
];
checks = concat([["hw_roll", "mount", ">=", 0], ["hw_lift", "mount", ">=", 0]],
    has2 ? [["hw_roll2", "mount", ">=", 0], ["hw_lift2", "mount", ">=", 0]] : [], a_type == "none" ? [] : [["attach", "mount", "clear"]]);
report = [["tape width", tape_w], ["core diameter", core_d], ["roll diameter", outer_d], ["hook radius", R],
          ["hook depth", hd], ["lip height", lip], ["hook length", z_end - t], ["plate diameter", pd],
          ["plate hidden behind the roll", pd <= outer_d - 2*hook_clearance ? 1 : 0],
          ["mounting plates fitted", a_type == "none" ? 0 : len(a_x)], ["mounting as asked", a_fit[2] == "" ? 1 : 0], ["plate as asked", pd_note == "" ? 1 : 0], ["roll gap as asked", gap_note == "" ? 1 : 0],
          ["inner roll fitted", has2 ? 1 : 0], ["largest inner roll", outer_d2_max], ["inner lip height", has2 ? lip2 : 0],
          ["inner roll from the plate", has2 ? z_stop - z_roll : 0], ["inner stop rib height", has_stop ? stop_h : 0]];
// how to print the parts (docs/printing.md); calculated, starting values
print_settings = [
  // upright on its plate, no supports outside the sockets: flare, lip, stop rib and gusset are 45 degrees.
  // Hooks and flange bend across their layers: 6 walls (2.7 mm) make small hooks and the 6 mm flange nearly solid
  ["mount", "wall_loops=6"],
  if (fl_d > 2*pd) ["mount", "brim_type=outer_only", "brim_width=5"],                             // long hook on a small plate
  if (face == "back") each attach_socket_print("mount", a_type, a_size, a_x, a_y, t),             // denser round the sockets, support under their ceilings
  if (face != "back" && a_type != "none") each [
      ["mount", "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
      for (x=a_x) ["mount", "enforce", [x - attach_dims(a_size)[0]/2, face == "top" ? y_fl + flange_t - attach_depth() : y_fl - flange_t, a_y + attach_dims(a_size)[1]/2 - 1],
                   [attach_dims(a_size)[0], attach_depth(), 1.5]]],                               // only under the socket's upper end, a 30-60 mm bridge; pulls out of the open side
  each attach_print(a_type, attach_joint, a_opts, COL_GREY_DARK)                                  // hidden behind the mount: its filament, its plate
];

// ---------- 2D shapes ----------
// half moon: the top of a circle of radius r minus a larger circle below, horn tips rounded, top flat by 0.4 mm
module moon_2d(r=R, h=hd) {
    rb = 1.3*r;
    offset(r=1.2) offset(delta=-1.2) difference() {
        circle(r=r);
        translate([0, r - h - rb]) circle(r=rb, $fn=144);
    }
}
// the lip: the half moon grown by d, but only inside the hook circle lifted by d (the lifted core clears it) and above the belly
// (shared by the main hook, the inner hook and the stop rib: a change here changes all three)
module lip_2d(d, r=R, h=hd) {
    union() {
        moon_2d(r, h);
        intersection() {                                       // never below the belly: the inner roll passes there
            offset(delta=d) moon_2d(r, h);
            translate([0, d]) circle(r=r);
            translate([-r - d, r - h]) square([2*r + 2*d, h + 2*d]);
        }
    }
}
module web_2d() {
    hull() {
        circle(d=pd);
        if (face != "back") translate([-fl_w/2, face == "top" ? y_fl : y_fl - 0.01]) square([fl_w, 0.01]);
    }
}

// ---------- solids ----------
st = 0.4;                                                       // step height of the 45° slopes (a print layer or two)
// a half moon of radius r and depth h from the plate, lip lp high from z = zl on
function hook_end(zl, lp) = zl + (lp > 0 ? lp + lip_len + lp : 1);
module hook(r, h, lp, zl) {
    ze = hook_end(zl, lp);
    nf = max(1, ceil(flare/st));
    for (i=[0:1:nf-1]) slab(t - 0.01 + i*flare/nf, t + (i + 1)*flare/nf) offset(delta=flare*(1 - (i + 0.5)/nf)) moon_2d(r, h);
    slab(z_roll - 0.01, zl + 0.01) moon_2d(r, h);
    if (lp > 0) {
        nl = max(1, ceil(lp/st));
        for (i=[0:1:nl-1]) slab(zl + i*lp/nl, zl + (i + 1)*lp/nl + 0.01) lip_2d(lp*(i + 0.5)/nl, r, h);                // back slope
        slab(zl + lp, zl + lp + lip_len + 0.01) lip_2d(lp, r, h);
        for (i=[0:1:nl-1]) slab(zl + lp + lip_len + i*lp/nl, zl + lp + lip_len + (i + 1)*lp/nl + (i < nl - 1 ? 0.01 : 0))
            lip_2d(lp*(1 - (i + 0.5)/nl), r, h);                                                                         // front chamfer
    } else {
        slab(zl, ze - 0.5) moon_2d(r, h);
        slab(ze - 0.51, ze) offset(delta=-0.5) moon_2d(r, h);
    }
}
// stop rib for the inner roll: a thin wall on the inner hook whose front face (z_stop) is the seat for the roll's
// side; it stands stop_h past the core's inside (+ the play), 1.2 mm flat, its back sloped 45° (prints without support)
// stop rib on a hook of radius r / depth h: flat w wide ending at zs, outline grown by d, 45° back slope in st steps,
// cut off at the plate face (where it does not fit, it stands on the plate: no overhang)
module stop_rib(zs, r, h, d, w=rib_w) {
    n = max(1, ceil(d/st));
    for (i=[0:1:n-1]) {
        lo = max(t - 0.01, zs - w - d + i*d/n - 0.01); hi = zs - w - d + (i + 1)*d/n;
        if (hi > lo) slab(lo, hi) lip_2d(d*(i + 0.5)/n, r, h);
    }
    slab(max(t - 0.01, zs - w - 0.01), zs) lip_2d(d, r, h);
}
// plate (web) with its front edge chamfered by 1 mm
module web() {
    c = 1;
    hull() { slab(0, t - c) web_2d(); slab(t - c - 0.01, t) offset(delta=-c) web_2d(); }
}
// flange (top / bottom) with its sockets, and a 45° gusset to the web
module flange() {
    multmatrix(fl_frame()) difference() {
        translate([-fl_w/2, 0, 0]) attach_chamfer_box([fl_w, fl_d, flange_t], 1);
        attach_sockets(a_type, a_size, a_x, a_y);
    }
    s = face == "top" ? 1 : -1;
    if (gus > 0) hull() {
        translate([-fl_w/2 + 1, y_fl - (s > 0 ? gus : 0), 0]) cube([fl_w - 2, gus, t]);
        translate([-fl_w/2 + 1, y_fl - (s > 0 ? 0.01 : 0), 0]) cube([fl_w - 2, 0.01, t + gus]);
    }
}

pick("mount") {
    difference() {
        web();
        if (face == "back") attach_sockets(a_type, a_size, a_x, a_y);
    }
    hook(R, hd, lip, z_lip);
    if (has2) translate([0, hook2_y]) hook(R2, hd2, lip2, z_lip2);
    if (has_stop) translate([0, hook2_y]) stop_rib(z_stop, R2, hd2, hook_clearance + stop_h);
    if (face != "back") flange();
}
pick("hw_roll") translate([0, roll_y, z_roll + width_clearance/2]) difference() {
    cylinder(d=outer_d, h=tape_w);
    translate([0, 0, -1]) cylinder(d=core_d, h=tape_w + 2);
}
// the roll lifted by the lip height, swept along the hooks: it must clear them (and the flange), or it cannot be put on or taken off
if (part == "hw_lift") translate([0, roll_y + lip, z_roll]) difference() {
    cylinder(d=outer_d, h=fl_d - z_roll + 1);                     // the whole way off, past the inner hook too
    translate([0, 0, -1]) cylinder(d=core_d, h=fl_d - z_roll + 3);
}
pick("hw_roll2") if (has2) translate([0, roll2_y, z_stop + width_clearance/2]) difference() {
    cylinder(d=outer_d2, h=tape_w2);
    translate([0, 0, -1]) cylinder(d=core_d2, h=tape_w2 + 2);
}
if (part == "hw_lift2" && has2) translate([0, roll2_y + lip2, z_stop + 0.5]) difference() {
    cylinder(d=outer_d2, h=z_end2 - z_stop + 1);
    translate([0, 0, -1]) cylinder(d=core_d2, h=z_end2 - z_roll + 3);
}
attach_note(a_fit[2]);
for (n=[lip_note, pd_note, gap_note, inner_note, off2_note]) if (n != "") echo(str("WARNING: ", n));
if (face == "back") attach_all(part, a_type, a_size, a_x, a_y, a_opts, -pd/2, pd/2, attach_joint);
else multmatrix(fl_frame()) attach_all(part, a_type, a_size, a_x, a_y, a_opts, 0, fl_d, attach_joint);

