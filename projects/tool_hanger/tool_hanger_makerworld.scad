// tool_hanger.scad with its library inlined into one file (tools/flatten_scad.py); do not edit:
// change projects/tool_hanger/tool_hanger.scad and lib/ in https://github.com/tamaygz/tg_3d_modelling and regenerate.
// Licence: CC BY-NC-SA 4.0 (see LICENSE in the repository).
// Undershelf tool hanger: a bracket screwed under a shelf that a power tool or hand tool slides into from the front.
// Shapes: channel (two lips, the grip hangs through the slot: drills, heat guns), hook (one lip through a closed
// handle: jigsaws, staple guns), pocket (closed floor: staplers) and rack (comb of slots: screwdrivers).
// Mounted with countersunk wood screws from below through ears beside the walls (no snap-in plates: the
// attachment system is not made for heavy tools). Optional cord hook on the side and a separate coil clip.
// Frame: X across, Y front (-) to back (+), Z up; the shelf's underside is the top face of the plate.

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Tool] */
// tool the hanger is shaped for (sets every size below that is 0; measure your tool and type your own)
preset = "drill"; // [drill, drill 18V, heat gun, jigsaw, sander, staple gun, stapler, screwdriver rack]
// inside width between the walls = the tool's head + a few mm (mm; 0 = preset). Hook: how far the lip reaches through the handle
width = 0; // [0:1:400]
// clear height from the lip to the plate = the tool's head height + room to lift it in (mm; 0 = preset)
height = 0; // [0:1:300]
// depth front to back (mm; 0 = preset)
depth = 0; // [0:1:400]
// channel: gap between the two lips for the grip; rack: width of each slot for the shanks (mm; 0 = preset)
slot = 0; // [0:0.5:150]
// raised edge on the lips' inner ends that keeps the tool on (mm; -1 = preset, 0 = none)
lip_h = -1; // [-1:0.5:30]

/* [Screwdriver rack] */
// number of slots
rack_count = 6; // [1:1:20]
// distance between slots = the widest handle + a few mm (mm)
rack_pitch = 32; // [10:1:80]

/* [Strength and stops] */
// thickness of the plate, walls and lips (mm; 6 or more for heavy tools)
wall = 6; // [3:0.5:12]
// wall at the back so the tool cannot slide through
back_stop = true;
// small ridge across the lips near the front: the tool clicks over it and cannot slide out (mm high; 0 = none)
front_bump = 1.5; // [0:0.5:5]

/* [Mounting] */
// screws per side (front to back; fewer are used if they do not fit)
screws_per_side = 2; // [1:1:4]
// wood screw shank diameter (mm; 4.5-5 for heavy tools)
screw_d = 4.5; // [3:0.5:6]
// countersunk head diameter (mm)
screw_head_d = 9; // [6:0.5:12]

/* [Cord storage] */
// cord hook beside the hanger: the cord hangs in loose loops next to the tool (auto = on for corded presets)
cord_hook = "auto"; // [auto, none, left, right, both]
// how far the cord hook reaches out (mm; the space for the loops)
cord_reach = 45; // [20:1:120]
// height of the raised tip at the end of the cord hook (mm)
cord_tip = 14; // [5:1:40]
// coil clip (separate part): diameter of the coiled cord bundle it holds (mm)
coil_d = 50; // [20:1:150]
// coil clip: width of the band (mm)
clip_w = 16; // [8:1:40]

/* [Preview] */
// grey stand-ins for the shelf and the tool (preview only, never exported)
ghosts = "shelf"; // [none, shelf, shelf and tool]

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


// ======================= tool_hanger.scad: the rest =======================
/* [Hidden] */
$fn = 48;
// presets: name, shape, width, height, depth, slot, lip_h, cord hook. Sizes are starting points from the tools in
// the photos (Makita-style 10.8 V drill, Steinel HL 1500 S, corded jigsaws, Rapid-style staple gun): measure yours
PRESETS = [
  ["drill",            "channel", 66, 72,  60, 40, 0, "none"],    // compact 10.8 / 12 V drill, head on the lips
  ["drill 18V",        "channel", 82, 85,  70, 48, 0, "none"],    // 18 V drill / impact driver
  ["heat gun",         "channel", 80, 80,  70, 44, 0, "right"],   // pistol heat gun (Steinel HL 1500 S): barrel on the lips
  ["jigsaw",           "hook",    30, 45,  90, 0,  6, "left"],    // closed D-handle: the lip goes through the handle
  ["sander",           "hook",    28, 45,  80, 0,  6, "left"],    // jigsaw / sander with an open loop handle
  ["staple gun",       "hook",    24, 32,  70, 0,  5, "none"],    // hand staple gun, hangs by its handle
  ["stapler",          "pocket",  48, 62,  80, 0,  0, "none"],    // desk stapler lying in a closed pocket
  ["screwdriver rack", "rack",    0,  105, 45, 9,  0, "none"]     // handles rest on the comb, shanks through the slots
];
P = [for (p=PRESETS) if (p[0] == preset) p][0];
shape = P[1];                                                       // channel, hook, pocket or rack
t = wall;                                                           // plate, wall and lip thickness
W0 = shape == "rack" ? rack_count*rack_pitch : (width > 0 ? width : P[2]);   // asked inside width
H = height > 0 ? height : P[3];                                     // clear height lip -> plate
D0 = depth > 0 ? depth : P[4];                                      // asked depth
D = max(D0, screw_head_d + 6);                                      // at least one screw head + 3 mm each side
sl0 = slot > 0 ? slot : P[5];                                       // asked slot
lh0 = shape == "channel" || shape == "hook" ? (lip_h >= 0 ? lip_h : P[6]) : 0;   // asked raised lip edge (channel and hook)
lh = min(lh0, max(0, H - 2));                                       // stays 2 mm below the plate
W = max(W0, shape == "hook" ? 10 : 20);                             // a hanger needs some inside width
min_lip = 6;                                                        // narrowest lip that still carries a tool
sl = shape == "channel" ? min(sl0, W - 2*min_lip) : shape == "rack" ? min(sl0, rack_pitch - 4) : 0;   // fitted slot
lip = shape == "channel" ? (W - sl)/2 : shape == "hook" ? W : W/2;  // lip width (channel: each side)
tip_w = min(4, lip/2);                                              // width of the raised lip edge
two = shape != "hook";                                              // walls on both sides (hook: left only)
Ht = H + 2*t;                                                       // overall height of the hanger
cg = min(t, H/4);                                                   // 45° gusset in the inside corners
ch = 1;                                                             // rounding of the outer corners
// mounting ears: one row of screws outside each wall (hook: right ear beyond the lip's tip)
eg = min(t, H/4);                                                   // gusset under the ears (the screwdriver passes beside it)
hole_l = -(W/2 + t + eg + screw_head_d/2 + 1);                      // left screw row x
hole_r = two ? -hole_l : W/2 + screw_head_d/2 + 2;                  // right screw row x
ear_l = W/2 + t + eg + screw_head_d + 3;                            // plate reaches this far to the left
ear_r = two ? ear_l : hole_r + screw_head_d/2 + 2;                  // and to the right
csk = (screw_head_d - screw_d)/2;                                   // countersink depth (90°)
m_end = screw_head_d/2 + 4;                                         // screw centre from the front / back face
n_fit = max(1, min(screws_per_side, floor((D - 2*m_end)/(screw_head_d + 4)) + 1));   // screws that fit per side
hole_ys = n_fit == 1 ? [0] : [for (i=[0:1:n_fit-1]) -D/2 + m_end + i*(D - 2*m_end)/(n_fit - 1)];
// cord hook: an arm at lip level on the chosen sides, with a raised tip
ck = cord_hook == "auto" ? P[7] : cord_hook;
cord_sides = ck == "both" ? [-1, 1] : ck == "left" ? [-1] : ck == "right" ? [1] : [];
cord_x0 = function(s) s < 0 ? W/2 + t : (two ? W/2 + t : W/2);    // where the arm starts on side s (distance from x = 0)
ct = min(cord_tip, H + t - 1);                                     // cord hook tip stays below the shelf
reach = function(s, ear) max(ear, len([for (c=cord_sides) if (c == s) c]) > 0 ? cord_x0(s) + cord_reach : 0);
x_left = reach(-1, ear_l); x_right = reach(1, ear_r);              // extent of the hanger left / right of x = 0
bed = 250;                                                          // printer bed (and build height) the hanger should fit
foot = [x_left + x_right, Ht];                                      // footprint on the bed (printed on its back); D is the print height
notes = concat(
  sl < sl0 - 0.01 ? [str("slot reduced from ", sl0, " to ", sl, " mm to leave lips of ", min_lip, " mm")] : [],
  W > W0 + 0.01 ? [str("inside width raised from ", W0, " to ", W, " mm")] : [],
  n_fit < screws_per_side ? [str(n_fit, " screws per side fit into ", D, " mm depth (", screws_per_side, " asked)")] : [],
  t < csk + 1.5 ? [str("wall ", t, " mm is thin for a ", screw_head_d, " mm screw head: use ", csk + 1.5, " mm or more")] : [],
  D > D0 + 0.01 ? [str("depth raised from ", D0, " to ", D, " mm to hold a screw")] : [],
  lh < lh0 - 0.01 ? [str("raised lip reduced from ", lh0, " to ", lh, " mm to fit under the plate")] : [],
  ct < cord_tip - 0.01 ? [str("cord hook tip reduced from ", cord_tip, " to ", ct, " mm to stay below the shelf")] : [],
  foot[0] > bed || foot[1] > bed ? [str("the hanger's footprint ", round(foot[0]), " x ", round(foot[1]), " mm is larger than a ", bed, " mm bed")] : [],
  D > bed ? [str("the hanger is ", D, " mm deep: taller than a ", bed, " mm build height when printed on its back")] : []);
for (n=notes) echo(str("WARNING: ", n));

// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
parts = [
  ["hanger", "Hanger", "PETG (ASA for a heat gun), printed on its back (load runs along the layers); 4.5-5 mm countersunk wood screws", [0,0,0], COL_FIXTURE, "print=x-90", "mat=PETG"],
  ["coil_clip", "Coil clip", "PETG; snaps round a loose cord coil", [0,0,0], COL_GREY, "mat=PETG"]
];
checks = [];
report = concat([["shape", shape], ["inside width", W], ["clear height", H], ["depth", D], ["slot", sl], ["lip width", lip],
  ["screws", 2*n_fit], ["cord hooks", len(cord_sides)], ["overall width", round(foot[0])], ["overall height", Ht]],
  [for (n=notes) ["note", n]]);
print_settings = [
  // calculated: walls, lips and arms bend along the layers; 5 walls nearly fill the 6 mm sections, so the infill matters little
  ["hanger", "wall_loops=5", "sparse_infill_density=25%"],
  // the countersunk heads wedge the layers apart: solid ears round every screw, out to the hanger's wall
  // (infill only: another wall count in a box would cut the ear's wall lines at the box)
  for (xx=[hole_l, hole_r]) let(e=screw_head_d/2 + 3 + eg) for (y=hole_ys)
    ["hanger", "modify", [xx - e, y - m_end, Ht - t - eg], [2*e, 2*m_end, t + eg], "sparse_infill_density=100%"],
  // the comb's teeth stand up from the back, so their load pulls on the layers: solid roots
  if (shape == "rack") ["hanger", "modify", [-W/2, D/2 - (back_stop ? t : 0) - 8 - sl, 0], [W, (back_stop ? t : 0) + 8 + sl, t], "sparse_infill_density=100%"],
  // tall, thin strips on the bed: no back wall, a cord arm sticking out, or a deep hanger
  if (!back_stop || len(cord_sides) > 0 || D > 120) ["hanger", "brim_type=outer_only", "brim_width=5"],
  // 4 walls fill the 3 mm band, every line runs round the ring and flexes along the layers; the hanger's colour saves a plate
  ["coil_clip", "wall_loops=4", str("color=", COL_FIXTURE)]
];

// ---------- 2D: the profile across the hanger (X, Z) ----------
module gusset_2d(p, sx, sz, g) { polygon([p, p + [sx*g, 0], p + [0, sz*g]]); }   // 45° triangle in a corner
module side_2d() {                                                  // left wall, lip, ear (mirrored for the right)
  translate([-W/2 - t, 0]) square([t, Ht]);                         // wall
  translate([-W/2 - t, 0]) square([t + lip, t]);                    // lip
  translate([-W/2 + lip - tip_w, 0]) square([tip_w, t + lh]);       // raised lip edge
  gusset_2d([-W/2, Ht - t], 1, -1, cg);                             // wall to plate
  gusset_2d([-W/2, t], 1, 1, min(cg, max(0, (lip - tip_w)/2)));     // wall to lip
  gusset_2d([-W/2 - t, Ht - t], -1, -1, eg);                        // under the ear
}
module profile_2d() {
  offset(r=ch) offset(delta=-ch) union() {
    translate([-ear_l, Ht - t]) square([ear_l + ear_r, t]);         // plate with the ears
    side_2d();
    if (two) mirror([1, 0]) side_2d();
    for (s=cord_sides) let(x0=cord_x0(s)) mirror([s < 0 ? 1 : 0, 0]) {
      translate([x0 - 0.01, 0]) square([cord_reach + 0.01, t]);     // cord arm
      translate([x0 + cord_reach - t, 0]) square([t, t + ct]);   // its raised tip
      if (two || s < 0) gusset_2d([x0, t], 1, 1, min(cg, cord_reach/4));   // (hook, right: the arm continues the lip)
    }
  }
}
// screw hole seen from below (X, Y): a teardrop pointing to the front, so it prints as a horizontal hole
module teardrop_2d(d) { hull() { circle(d=d); translate([0, -d/2*sqrt(2)]) square(0.02, center=true); } }

// ---------- solids ----------
module back_wall() {                                                // closes the back between the walls
  x0 = -W/2 - t; x1 = two ? W/2 + t : W/2;
  translate([x0, D/2 - t, 0]) cube([x1 - x0, t, Ht]);
}
module bump() {                                                     // 45° ridge across the lips near the front
  ys = -D/2 + 4 + front_bump;
  segs = shape == "channel" ? [[-W/2, -sl/2 - tip_w], [sl/2 + tip_w, W/2]] : [[-W/2, W/2 - tip_w]];
  for (s=segs) translate([s[0], ys, t - 0.01]) rotate([90, 0, 90]) linear_extrude(s[1] - s[0])
    polygon([[-front_bump - 0.01, 0], [0, front_bump], [front_bump + 0.01, 0]]);
}
module rack_slots() {                                               // comb: slots open to the front
  len_s = D - (back_stop ? t : 0) - 8;
  for (i=[0:1:rack_count-1]) translate([-W/2 + rack_pitch*(i + 0.5), 0, -1]) linear_extrude(t + lh + 2) {
    translate([-sl/2, -D/2 - 1]) square([sl, len_s - sl/2 + 1]);
    translate([0, -D/2 + len_s - sl/2]) circle(d=sl);
    translate([0, -D/2]) rotate(45) square(sl/sqrt(2) + 2, center=true);   // lead-in at the front
  }
}
module screw_holes() {
  for (xx=[hole_l, hole_r]) for (y=hole_ys) {
    translate([xx, y, Ht - t - 1]) linear_extrude(t + 2) teardrop_2d(screw_d);
    translate([xx, y, Ht - t - 0.01]) cylinder(d1=screw_head_d + 0.02, d2=screw_d, h=csk + 0.01);   // countersink from below
    // a cord arm under the ear: hole for the screwdriver and the screw head
    translate([xx, y, -1]) linear_extrude(Ht - t + 1 - 0.5) teardrop_2d(screw_head_d + 1.5);
  }
}
module hanger() {
  difference() {
    union() {
      translate([0, D/2, 0]) rotate([90, 0, 0]) linear_extrude(D) profile_2d();
      if (back_stop) back_wall();
      if (front_bump > 0 && shape != "rack" && shape != "pocket") bump();
    }
    screw_holes();
    if (shape == "rack") rack_slots();
    if (shape != "rack") translate([-W/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(W + 0.01)   // lead-in: 45° on the lips' front edge
      polygon([[-D/2 - 0.01, t - 1.5], [-D/2 - 0.01, t + lh + 1], [-D/2 + lh + 2.5, t + lh + 1]]);
  }
}
// coil clip: an open ring the coiled cord is pressed into, with flared ends
module coil_clip() {
  r = coil_d/2; ct = 3;
  linear_extrude(clip_w) difference() {
    union() {
      circle(r=r + ct, $fn=96);
      for (s=[-1, 1]) rotate(-90 + s*35) translate([r + ct/2, 0]) rotate(-s*30) translate([0, -ct/2]) square([12, ct]);   // flared ends
    }
    circle(r=r, $fn=96);
    rotate(-90) polygon([[0, 0], [2*r, -r*tan(35)*2], [2*r, r*tan(35)*2]]);   // opening (70°)
  }
}

// ---------- ghosts (preview only) ----------
module ghosts() {
  %translate([-max(ear_l, 150), -D/2 - 20, Ht]) cube([2*max(ear_l, 150), D + 60, 18]);   // shelf
  if (ghosts == "shelf and tool") tool_ghost();
}
module tool_ghost() {
  if (shape == "channel") %union() {
    translate([-W/2 + 3, -D/2 - 60, t + lh + 1]) cube([W - 6, D + 40, H - lh - 6]);    // tool head
    translate([-sl/2 + 3, -D/2 + 5, -110]) cube([sl - 6, D/2, 110 + t + 1]);          // grip
  }
  if (shape == "hook") %union() {
    translate([-W/2 + 2, -D/2 - 10, t + 1]) cube([W - tip_w - 4, D, H*0.6]);         // handle bar
    translate([-W/2 - t - 15, -D/2 - 30, -90]) cube([W + t + 30, D + 40, 90 - 3]);    // tool body
  }
  if (shape == "pocket") %translate([-W/2 + 3, -D/2 - 40, t + 1]) cube([W - 6, D + 30, H*0.8]);
  if (shape == "rack") %for (i=[0:2:rack_count-1]) translate([-W/2 + rack_pitch*(i + 0.5), 0, 0]) {
    translate([0, 0, t]) cylinder(d=rack_pitch - 6, h=H*0.85);
    translate([0, 0, -120]) cylinder(d=sl - 3, h=120 + t);
  }
}

// ---------- assembly ----------
pick("hanger") hanger();
pick("coil_clip") translate([x_right + coil_d/2 + 20, 0, 0]) coil_clip();
if (ghosts != "none" && part == "all" && $preview) ghosts();

