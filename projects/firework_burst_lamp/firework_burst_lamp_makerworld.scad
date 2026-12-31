// firework_burst_lamp.scad with its library inlined into one file (tools/flatten_scad.py); do not edit:
// change projects/firework_burst_lamp/firework_burst_lamp.scad and lib/ in https://github.com/tamaygz/tg_3d_modelling and regenerate.
// Licence: CC BY-NC-SA 4.0 (see LICENSE in the repository).
// Firework burst lamp: a lamp screwed to a wall (or standing by itself: mounting) made of rectangular cable tubes with LED strips. A stem rises from an electronics
// box on the floor to a radial joint, from which the arms fan out in one plane like an exploding firework.
// This file is a generator: pick a preset, or set the arms, angles, lengths and tube sizes. The tubes are bought and
// cut to length (the CUT LIST is printed in the render log); every joint, box, cap, clip and sparkle is printed.
// Frame: the burst lies in the XZ plane, its front looks to -Y, z = 0 is the floor, the stem stands at x = y = 0.
// Inside, the burst is drawn in its own frame (burst()): X right, Y up, front +Z, the joint's centre at the origin.

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Design] */
// ready-made fireworks (compact: 5 short arms; large: 9 arms, mixed lengths, symmetrical; organic: 11 arms, irregular lengths and angles), or custom = the settings of the Burst section
burst_preset = "custom"; // [custom, compact, large, organic]
// wall = the tubes are screwed to a wall through holes you drill in them, the stem stands at the back edge of the box; stand = the lamp stands by itself, the stem in the middle of a weighted box
mounting = "wall"; // [wall, stand]
// what the preview shows (a single part is always drawn in its place in the lamp)
view = "assembly"; // [assembly, exploded, connectors, cables, kit]

/* [Burst] */
// number of arms
radial_arm_count = 7; // [1:1:25]
// angle the arms are spread over (degrees; 180 = half circle)
radial_burst_angle = 180; // [20:5:280]
// spacing of the arms: 1 = even, below 1 = closer together at the sides, above 1 = closer together at the top
radial_arm_spacing = 1; // [0.5:0.05:2]
// tube length of each arm in mm, from the right (0 degrees) over the top to the left; a shorter list repeats
radial_arm_lengths = "300, 220, 340, 260, 340, 220, 300";
// your own angle for each arm in degrees (0 = right, 90 = up, 180 = left; empty = spread evenly). Sets the number of arms
radial_arm_angles = "";
// tube length of the stem (mm)
vertical_stem_length = 800; // [100:10:2000]
// tubes the stem is made of, joined by straight connectors
stem_pieces = 1; // [1:1:4]

/* [Tubes] */
// outside width of the tube across the arm (mm): measure your tube
tube_width = 12; // [6:0.1:40]
// outside height of the tube, front to back (mm): measure your tube
tube_height = 12; // [6:0.1:40]
// wall thickness of the tube (mm)
tube_wall_thickness = 1; // [0.5:0.1:5]
// play between tube and socket on each side (mm): print the fit test first
tube_clearance = 0.2; // [0:0.05:1]
// what the tubes are made of (only for the strength and weight report)
tube_material = "PVC"; // [PVC, acrylic, polycarbonate, aluminium]
// other width for the stem tube (mm; 0 = the same as the arms)
stem_tube_width = 0; // [0:0.1:40]
// other height for the stem tube (mm; 0 = the same as the arms)
stem_tube_height = 0; // [0:0.1:40]
// mounting = stand: round rod inside the stem beside the strip that keeps it from swaying (mm; 0 = none; left out if it does not fit)
stem_rod_d = 6; // [0:0.5:20]
// what the rod is made of
stem_rod_material = "steel"; // [steel, aluminium, carbon, fibreglass]

/* [Wall screws] */
// mounting = wall: longest distance between two screws along a tube (mm)
tube_screw_spacing = 300; // [80:10:1000]
// mounting = wall: shank diameter of the screws into the wall (mm)
wall_screw_d = 3.5; // [2:0.5:6]
// mounting = wall: head diameter of these screws (mm); the head lies inside the tube
wall_screw_head_d = 7; // [4:0.5:12]
// mounting = wall: thickness of a skirting board the box stands in front of (mm; 0 = none); the whole lamp then stands off the wall by this much, on longer spacers
skirting_t = 0; // [0:1:40]

/* [Joint] */
// diameter of the radial joint over the socket ends (mm; 0 = as compact as the arms allow; raised if too small)
joint_diameter = 0; // [0:1:300]
// wall round the sockets (mm)
joint_wall_thickness = 3; // [2:0.2:8]
// how deep the arms sit in the joint (mm)
insertion_depth = 26; // [10:1:60]
// how deep the stem sits in the joint (mm)
stem_insertion_depth = 35; // [10:1:80]
// solid = one faceted plate round all sockets, star = every socket stands out by itself
joint_style = "solid"; // [solid, star]
// smallest radius of the wiring space in the middle (mm): room for connectors and gentle bends
joint_space = 25; // [15:1:60]
// zip-tie anchor in the joint that takes the pull off the main cable
joint_tie = true;
// widest part your printer can make (mm); arms that would need a bigger joint are left out
bed_size = 250; // [120:5:400]

/* [Screws] */
// how the tubes are held: clamp screw = a screw cuts its thread in the printed wall and presses on the tube; through screw = a countersunk screw goes into a hole you drill in the tube; none = friction only
tube_retention = "clamp screw"; // [clamp screw, through screw, none]
// screw thread diameter for the tubes (mm; 3 = M3)
screw_d = 3; // [2:0.5:5]
// screw head diameter (mm, countersunk)
screw_head_d = 6; // [3:0.1:12]
// screw thread diameter for the covers of the joint and the box (mm; 3 = M3)
mounting_hole_diameter = 3; // [2:0.5:4]

/* [LEDs and cables] */
// LED strip; IP65 = in silicone, wider and thicker
strip_type = "8mm"; // [5mm, 8mm, 10mm, 12mm, 8mm IP65, 10mm IP65, custom]
// custom strip: width (mm)
strip_custom_w = 8; // [2:0.5:30]
// custom strip: thickness (mm)
strip_custom_t = 2; // [0.5:0.1:10]
// where the strip lies: inside a light-passing tube, or on the front of it
strip_side = "inside"; // [inside, outside]
// LEDs per metre (for the LED count in the report)
leds_per_m = 60; // [30:1:240]
// way up for power and data: inside the stem, or in a clip-on channel behind it
cable_route = "inside"; // [inside, channel]
// number of wires going up (plus, minus, data ...)
main_wires = 3; // [2:1:8]
// outside diameter of one wire (mm)
wire_d = 2.2; // [1:0.1:6]
// diameter of the wire bundle into each arm (mm)
arm_cable_d = 3; // [1:0.1:10]
// space for the connector block that splits power and data in the joint: length (mm)
splice_length = 20; // [5:1:60]
// connector block: width (mm)
splice_width = 18; // [5:1:60]
// connector block: height (mm)
splice_height = 8; // [3:0.5:20]
// cable channel behind the stem: inside width (mm)
cable_guide_width = 10; // [4:0.5:30]
// cable channel behind the stem: inside depth (mm)
cable_guide_depth = 5; // [2:0.5:20]
// cable channel: distance between its clips (mm)
cable_guide_pitch = 150; // [40:10:500]

/* [Electronics box] */
// inside length, left to right (mm)
enclosure_length = 200; // [80:1:400]
// inside width, front to back (mm)
enclosure_width = 140; // [70:1:400]
// inside height (mm)
enclosure_height = 45; // [25:1:150]
// wall thickness (mm)
enclosure_wall = 2.4; // [1.6:0.2:6]
// corner radius outside (mm)
enclosure_corner_r = 14; // [2:1:60]
// how the box's lid is held: clip = four tabs under the lid click into the box, screw = four screws in the corners
lid_fixing = "clip"; // [clip, screw]
// how deep the stem sits in the box's tower (mm)
base_insertion_depth = 45; // [20:1:120]
// wall of the tower round the stem (mm)
tower_wall = 4; // [3:0.5:10]
// controller board: distance between its screw holes, left to right (mm; 0 = no posts)
board_hole_dx = 40; // [0:0.5:200]
// controller board: distance between its screw holes, front to back (mm; 0 = no posts)
board_hole_dy = 60; // [0:0.5:200]
// controller board: height of the posts (mm)
board_standoff = 5; // [2:0.5:20]
// holes for the power cable (stand: in the back wall, wall: in the left wall)
cable_entry_count = 1; // [0:1:3]
// diameter of these holes (mm; a printed grommet fits in)
cable_entry_d = 10; // [4:0.5:25]
// diameter of the power cable (mm)
power_cable_d = 6; // [3:0.5:20]
// ventilation slots (stand: left and back wall, wall: left and right wall)
vent_slots = true;
// mounting = stand: what fills the weight chamber on the right (in a bag; steel = shot, nuts or washers)
ballast = "steel"; // [none, sand, steel]
// diameter of the stick-on rubber feet (mm; 0 = no recesses)
foot_d = 12; // [0:0.5:30]

/* [Sparkles] */
// where sparkles sit on the arms, in % of the visible tube from the joint to the tip; "/" starts the list of the next arm, then it repeats; b after a number = the second kind. Empty = none
sparkle_layout = "97, 55b / 97 / 97, 65b";
// sparkles on the stem, in % from the box up to the joint (empty = none)
stem_sparkle_layout = "";
// first kind: shape
sparkle_style = "star"; // [star, burst, glint, petal, crackle]
// first kind: size from tip to tip (mm)
sparkle_d = 46; // [18:1:120]
// first kind: number of rays
sparkle_points = 8; // [3:1:16]
// first kind: how far it stands off the tube on a light guide (mm; at least so much that the rays pass the end caps)
sparkle_rise = 0; // [0:1:40]
// second kind: shape
sparkle_b_style = "burst"; // [star, burst, glint, petal, crackle]
// second kind: size from tip to tip (mm)
sparkle_b_d = 34; // [18:1:120]
// second kind: number of rays
sparkle_b_points = 7; // [3:1:16]
// second kind: how far it stands off the tube (mm)
sparkle_b_rise = 6; // [0:1:40]
// waist between the rays (0.2 = needles, 0.8 = nearly round)
sparkle_waist = 0.4; // [0.2:0.05:0.8]
// thickness of the sparkle (mm); the back of the rays is bevelled
sparkle_t = 5; // [3:0.5:12]
// length of the clip along the tube (mm)
sparkle_clip_len = 12; // [6:1:30]

/* [Caps and covers] */
// caps on the ends of the arms
end_cap_style = "flat"; // [none, flat, point]
// clip-on diffuser cover over the front of the tubes (for a strip on the outside, or trunking without its lid)
diffuser = false;
// room between the strip and the diffuser cover (mm)
diffuser_gap = 5; // [0:0.5:20]
// longest diffuser piece (mm)
diffuser_len = 200; // [40:5:380]

/* [Wall support] */
// mounting = stand: optional plate on the back of the joint, so the lamp leans on a wall or hangs there
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:3]
// ball or angle joint between the lamp and the plate
attach_joint = "none"; // [none, ball, angle]
// angle joint: angle (degrees)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = up or down, turn = left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally or vertically
slide_axis = "horizontal"; // [horizontal, vertical]
// plates: wood screw shank diameter (mm)
attach_screw_d = 4.5; // [2.5:0.5:6]
// plates: wood screw head diameter (mm)
attach_screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door (mm)
hook_gap = 6; // [2:0.5:40]
// stand: how far it leans back (degrees)
stand_angle = 15; // [5:1:30]
// stand: how far behind the host the foot rests (mm)
stand_depth = 40; // [20:5:120]
// roof: gap between the joint and the ceiling (mm)
roof_gap = 10; // [0:1:100]
// roof: angle between the host and the ceiling (degrees)
roof_angle = 90; // [45:5:135]
// roof: depth of the ceiling flange (mm)
roof_depth = 40; // [20:5:80]
// slide: length of the track (mm; 0 = automatic)
track_len = 0; // [0:5:250]
// ball joint: ball diameter (mm)
ball_d = 16; // [12:1:24]
// clamp: opening between the jaws (mm)
clamp_gap = 40; // [10:1:120]
// clamp: reach (mm)
clamp_reach = 25; // [5:1:120]
// clamp: printed screw size
clamp_screw = "M16"; // [M10, M12, M16, M20]
// pipe: outer diameter of the pipe the claw snaps onto (mm)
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


// ----------------------- lib/fits.scad -----------------------
// GENERATED by scripts/hardware.py gen from fits.json - do not edit; sources are listed there
// ISO 286 limit deviations: [class, over mm, up to mm, upper um, lower um]
FITS = [
  ["C11",0,3,120,60],
  ["C11",3,6,145,70],
  ["C11",6,10,170,80],
  ["C11",10,18,205,95],
  ["C11",18,24,240,110],
  ["C11",24,30,240,110],
  ["C11",30,40,280,120],
  ["C11",40,50,290,130],
  ["C11",50,65,330,140],
  ["C11",65,80,340,150],
  ["C11",80,100,390,170],
  ["C11",100,120,400,180],
  ["D9",0,3,45,20],
  ["D9",3,6,60,30],
  ["D9",6,10,76,40],
  ["D9",10,18,93,50],
  ["D9",18,24,117,65],
  ["D9",24,30,117,65],
  ["D9",30,40,142,80],
  ["D9",40,50,142,80],
  ["D9",50,65,174,100],
  ["D9",65,80,174,100],
  ["D9",80,100,207,120],
  ["D9",100,120,207,120],
  ["F8",0,3,20,6],
  ["F8",3,6,28,10],
  ["F8",6,10,35,13],
  ["F8",10,18,43,16],
  ["F8",18,24,53,20],
  ["F8",24,30,53,20],
  ["F8",30,40,64,25],
  ["F8",40,50,64,25],
  ["F8",50,65,76,30],
  ["F8",65,80,76,30],
  ["F8",80,100,90,36],
  ["F8",100,120,90,36],
  ["G7",0,3,12,2],
  ["G7",3,6,16,4],
  ["G7",6,10,20,5],
  ["G7",10,18,24,6],
  ["G7",18,24,28,7],
  ["G7",24,30,28,7],
  ["G7",30,40,34,9],
  ["G7",40,50,34,9],
  ["G7",50,65,40,10],
  ["G7",65,80,40,10],
  ["G7",80,100,47,12],
  ["G7",100,120,47,12],
  ["H10",0,3,40,0],
  ["H10",3,6,48,0],
  ["H10",6,10,58,0],
  ["H10",10,18,70,0],
  ["H10",18,30,84,0],
  ["H10",30,50,100,0],
  ["H10",50,80,120,0],
  ["H10",80,120,140,0],
  ["H10",120,180,160,0],
  ["H10",180,250,185,0],
  ["H10",250,315,210,0],
  ["H10",315,400,230,0],
  ["H10",400,500,250,0],
  ["H11",0,3,60,0],
  ["H11",3,6,75,0],
  ["H11",6,10,90,0],
  ["H11",10,18,110,0],
  ["H11",18,24,130,0],
  ["H11",24,30,130,0],
  ["H11",30,40,160,0],
  ["H11",40,50,160,0],
  ["H11",50,65,190,0],
  ["H11",65,80,190,0],
  ["H11",80,100,220,0],
  ["H11",100,120,220,0],
  ["H11",120,180,250,0],
  ["H11",180,250,290,0],
  ["H11",250,315,320,0],
  ["H11",315,400,360,0],
  ["H11",400,500,400,0],
  ["H6",0,3,6,0],
  ["H6",3,6,8,0],
  ["H6",6,10,9,0],
  ["H6",10,18,11,0],
  ["H6",18,30,13,0],
  ["H6",30,50,16,0],
  ["H6",50,80,19,0],
  ["H6",80,120,22,0],
  ["H6",120,180,25,0],
  ["H6",180,250,29,0],
  ["H6",250,315,32,0],
  ["H6",315,400,36,0],
  ["H6",400,500,40,0],
  ["H7",0,3,10,0],
  ["H7",3,6,12,0],
  ["H7",6,10,15,0],
  ["H7",10,18,18,0],
  ["H7",18,24,21,0],
  ["H7",24,30,21,0],
  ["H7",30,40,25,0],
  ["H7",40,50,25,0],
  ["H7",50,65,30,0],
  ["H7",65,80,30,0],
  ["H7",80,100,35,0],
  ["H7",100,120,35,0],
  ["H7",120,180,40,0],
  ["H7",180,250,46,0],
  ["H7",250,315,52,0],
  ["H7",315,400,57,0],
  ["H7",400,500,63,0],
  ["H8",0,3,14,0],
  ["H8",3,6,18,0],
  ["H8",6,10,22,0],
  ["H8",10,18,27,0],
  ["H8",18,24,33,0],
  ["H8",24,30,33,0],
  ["H8",30,40,39,0],
  ["H8",40,50,39,0],
  ["H8",50,65,46,0],
  ["H8",65,80,46,0],
  ["H8",80,100,54,0],
  ["H8",100,120,54,0],
  ["H8",120,180,63,0],
  ["H8",180,250,72,0],
  ["H8",250,315,81,0],
  ["H8",315,400,89,0],
  ["H8",400,500,97,0],
  ["H9",0,3,25,0],
  ["H9",3,6,30,0],
  ["H9",6,10,36,0],
  ["H9",10,18,43,0],
  ["H9",18,24,52,0],
  ["H9",24,30,52,0],
  ["H9",30,40,62,0],
  ["H9",40,50,62,0],
  ["H9",50,65,74,0],
  ["H9",65,80,74,0],
  ["H9",80,100,87,0],
  ["H9",100,120,87,0],
  ["H9",120,180,100,0],
  ["H9",180,250,115,0],
  ["H9",250,315,130,0],
  ["H9",315,400,140,0],
  ["H9",400,500,155,0],
  ["JS6",0,3,3,-3],
  ["JS6",3,6,4,-4],
  ["JS6",6,10,4.5,-4.5],
  ["JS6",10,18,5.5,-5.5],
  ["JS6",18,30,6.5,-6.5],
  ["JS6",30,50,8,-8],
  ["JS6",50,80,9.5,-9.5],
  ["JS6",80,120,11,-11],
  ["JS6",120,180,12.5,-12.5],
  ["JS6",180,250,14.5,-14.5],
  ["JS6",250,315,16,-16],
  ["JS6",315,400,18,-18],
  ["JS6",400,500,20,-20],
  ["JS7",0,3,5,-5],
  ["JS7",3,6,6,-6],
  ["JS7",6,10,7.5,-7.5],
  ["JS7",10,18,9,-9],
  ["JS7",18,30,10.5,-10.5],
  ["JS7",30,50,12.5,-12.5],
  ["JS7",50,80,15,-15],
  ["JS7",80,120,17.5,-17.5],
  ["JS7",120,180,20,-20],
  ["JS7",180,250,23,-23],
  ["JS7",250,315,26,-26],
  ["JS7",315,400,28.5,-28.5],
  ["JS7",400,500,31.5,-31.5],
  ["JS8",0,3,7,-7],
  ["JS8",3,6,9,-9],
  ["JS8",6,10,11,-11],
  ["JS8",10,18,13.5,-13.5],
  ["JS8",18,30,16.5,-16.5],
  ["JS8",30,50,19.5,-19.5],
  ["JS8",50,80,23,-23],
  ["JS8",80,120,27,-27],
  ["JS8",120,180,31.5,-31.5],
  ["JS8",180,250,36,-36],
  ["JS8",250,315,40.5,-40.5],
  ["JS8",315,400,44.5,-44.5],
  ["JS8",400,500,48.5,-48.5],
  ["K7",0,3,0,-10],
  ["K7",3,6,3,-9],
  ["K7",6,10,5,-10],
  ["K7",10,18,6,-12],
  ["K7",18,24,6,-15],
  ["K7",24,30,6,-15],
  ["K7",30,40,7,-18],
  ["K7",40,50,7,-18],
  ["K7",50,65,9,-21],
  ["K7",65,80,9,-21],
  ["K7",80,100,10,-25],
  ["K7",100,120,10,-25],
  ["K7",120,180,12,-28],
  ["K7",180,250,13,-33],
  ["K7",250,315,16,-36],
  ["K7",315,400,17,-40],
  ["M7",3,6,0,-12],
  ["M7",6,10,0,-15],
  ["M7",10,18,0,-18],
  ["M7",18,30,0,-21],
  ["M7",30,50,0,-25],
  ["M7",50,80,0,-30],
  ["M7",80,120,0,-35],
  ["M7",120,180,0,-40],
  ["M7",180,250,0,-46],
  ["M7",250,315,0,-52],
  ["M7",315,400,0,-57],
  ["N7",0,3,-4,-14],
  ["N7",3,6,-4,-16],
  ["N7",6,10,-4,-19],
  ["N7",10,18,-5,-23],
  ["N7",18,24,-7,-28],
  ["N7",24,30,-7,-28],
  ["N7",30,40,-8,-33],
  ["N7",40,50,-8,-33],
  ["N7",50,65,-9,-39],
  ["N7",65,80,-9,-39],
  ["N7",80,100,-10,-45],
  ["N7",100,120,-10,-45],
  ["N7",120,180,-12,-52],
  ["N7",180,250,-14,-60],
  ["N7",250,315,-14,-66],
  ["N7",315,400,-16,-73],
  ["P7",0,3,-6,-16],
  ["P7",3,6,-8,-20],
  ["P7",6,10,-9,-24],
  ["P7",10,18,-11,-29],
  ["P7",18,24,-14,-35],
  ["P7",24,30,-14,-35],
  ["P7",30,40,-17,-42],
  ["P7",40,50,-17,-42],
  ["P7",50,65,-21,-51],
  ["P7",65,80,-21,-51],
  ["P7",80,100,-24,-59],
  ["P7",100,120,-24,-59],
  ["P7",120,180,-28,-68],
  ["P7",180,250,-33,-79],
  ["P7",250,315,-36,-88],
  ["P7",315,400,-41,-98],
  ["S7",0,3,-14,-24],
  ["S7",3,6,-15,-27],
  ["S7",6,10,-17,-32],
  ["S7",10,18,-21,-39],
  ["S7",18,24,-27,-48],
  ["S7",24,30,-27,-48],
  ["S7",30,40,-34,-59],
  ["S7",40,50,-34,-59],
  ["S7",50,65,-42,-72],
  ["S7",65,80,-48,-78],
  ["S7",80,100,-58,-93],
  ["S7",100,120,-66,-101],
  ["U7",0,3,-18,-28],
  ["U7",3,6,-19,-31],
  ["U7",6,10,-22,-37],
  ["U7",10,18,-26,-44],
  ["U7",18,24,-33,-54],
  ["U7",24,30,-40,-61],
  ["U7",30,40,-51,-76],
  ["U7",40,50,-61,-86],
  ["U7",50,65,-76,-106],
  ["U7",65,80,-91,-121],
  ["U7",80,100,-111,-146],
  ["U7",100,120,-131,-166],
  ["c11",0,3,-60,-120],
  ["c11",3,6,-70,-145],
  ["c11",6,10,-80,-170],
  ["c11",10,18,-95,-205],
  ["c11",18,24,-110,-240],
  ["c11",24,30,-110,-240],
  ["c11",30,40,-120,-280],
  ["c11",40,50,-130,-290],
  ["c11",50,65,-140,-330],
  ["c11",65,80,-150,-340],
  ["c11",80,100,-170,-390],
  ["c11",100,120,-180,-400],
  ["d9",0,3,-20,-45],
  ["d9",3,6,-30,-60],
  ["d9",6,10,-40,-76],
  ["d9",10,18,-50,-93],
  ["d9",18,24,-65,-117],
  ["d9",24,30,-65,-117],
  ["d9",30,40,-80,-142],
  ["d9",40,50,-80,-142],
  ["d9",50,65,-100,-174],
  ["d9",65,80,-100,-174],
  ["d9",80,100,-120,-207],
  ["d9",100,120,-120,-207],
  ["f7",0,3,-6,-16],
  ["f7",3,6,-10,-22],
  ["f7",6,10,-13,-28],
  ["f7",10,18,-16,-34],
  ["f7",18,24,-20,-41],
  ["f7",24,30,-20,-41],
  ["f7",30,40,-25,-50],
  ["f7",40,50,-25,-50],
  ["f7",50,65,-30,-60],
  ["f7",65,80,-30,-60],
  ["f7",80,100,-36,-71],
  ["f7",100,120,-36,-71],
  ["g6",0,3,-2,-8],
  ["g6",3,6,-4,-12],
  ["g6",6,10,-5,-14],
  ["g6",10,18,-6,-17],
  ["g6",18,24,-7,-20],
  ["g6",24,30,-7,-20],
  ["g6",30,40,-9,-25],
  ["g6",40,50,-9,-25],
  ["g6",50,65,-10,-29],
  ["g6",65,80,-10,-29],
  ["g6",80,100,-12,-34],
  ["g6",100,120,-12,-34],
  ["h10",0,3,0,-40],
  ["h10",3,6,0,-48],
  ["h10",6,10,0,-58],
  ["h10",10,18,0,-70],
  ["h10",18,30,0,-84],
  ["h10",30,50,0,-100],
  ["h10",50,80,0,-120],
  ["h10",80,120,0,-140],
  ["h10",120,180,0,-160],
  ["h10",180,250,0,-185],
  ["h10",250,315,0,-210],
  ["h10",315,400,0,-230],
  ["h10",400,500,0,-250],
  ["h11",0,3,0,-60],
  ["h11",3,6,0,-75],
  ["h11",6,10,0,-90],
  ["h11",10,18,0,-110],
  ["h11",18,24,0,-130],
  ["h11",24,30,0,-130],
  ["h11",30,40,0,-160],
  ["h11",40,50,0,-160],
  ["h11",50,65,0,-190],
  ["h11",65,80,0,-190],
  ["h11",80,100,0,-220],
  ["h11",100,120,0,-220],
  ["h11",120,180,0,-250],
  ["h11",180,250,0,-290],
  ["h11",250,315,0,-320],
  ["h11",315,400,0,-360],
  ["h11",400,500,0,-400],
  ["h5",0,3,0,-4],
  ["h5",3,6,0,-5],
  ["h5",6,10,0,-6],
  ["h5",10,18,0,-8],
  ["h5",18,30,0,-9],
  ["h5",30,50,0,-11],
  ["h5",50,80,0,-13],
  ["h5",80,120,0,-15],
  ["h5",120,180,0,-18],
  ["h5",180,250,0,-20],
  ["h5",250,315,0,-23],
  ["h5",315,400,0,-25],
  ["h5",400,500,0,-27],
  ["h6",0,3,0,-6],
  ["h6",3,6,0,-8],
  ["h6",6,10,0,-9],
  ["h6",10,18,0,-11],
  ["h6",18,24,0,-13],
  ["h6",24,30,0,-13],
  ["h6",30,40,0,-16],
  ["h6",40,50,0,-16],
  ["h6",50,65,0,-19],
  ["h6",65,80,0,-19],
  ["h6",80,100,0,-22],
  ["h6",100,120,0,-22],
  ["h6",120,180,0,-25],
  ["h6",180,250,0,-29],
  ["h6",250,315,0,-32],
  ["h6",315,400,0,-36],
  ["h6",400,500,0,-40],
  ["h7",0,3,0,-10],
  ["h7",3,6,0,-12],
  ["h7",6,10,0,-15],
  ["h7",10,18,0,-18],
  ["h7",18,24,0,-21],
  ["h7",24,30,0,-21],
  ["h7",30,40,0,-25],
  ["h7",40,50,0,-25],
  ["h7",50,65,0,-30],
  ["h7",65,80,0,-30],
  ["h7",80,100,0,-35],
  ["h7",100,120,0,-35],
  ["h7",120,180,0,-40],
  ["h7",180,250,0,-46],
  ["h7",250,315,0,-52],
  ["h7",315,400,0,-57],
  ["h7",400,500,0,-63],
  ["h8",0,3,0,-14],
  ["h8",3,6,0,-18],
  ["h8",6,10,0,-22],
  ["h8",10,18,0,-27],
  ["h8",18,30,0,-33],
  ["h8",30,50,0,-39],
  ["h8",50,80,0,-46],
  ["h8",80,120,0,-54],
  ["h8",120,180,0,-63],
  ["h8",180,250,0,-72],
  ["h8",250,315,0,-81],
  ["h8",315,400,0,-89],
  ["h8",400,500,0,-97],
  ["h9",0,3,0,-25],
  ["h9",3,6,0,-30],
  ["h9",6,10,0,-36],
  ["h9",10,18,0,-43],
  ["h9",18,24,0,-52],
  ["h9",24,30,0,-52],
  ["h9",30,40,0,-62],
  ["h9",40,50,0,-62],
  ["h9",50,65,0,-74],
  ["h9",65,80,0,-74],
  ["h9",80,100,0,-87],
  ["h9",100,120,0,-87],
  ["h9",120,180,0,-100],
  ["h9",180,250,0,-115],
  ["h9",250,315,0,-130],
  ["h9",315,400,0,-140],
  ["h9",400,500,0,-155],
  ["js6",0,3,3,-3],
  ["js6",3,6,4,-4],
  ["js6",6,10,4.5,-4.5],
  ["js6",10,18,5.5,-5.5],
  ["js6",18,30,6.5,-6.5],
  ["js6",30,50,8,-8],
  ["js6",50,80,9.5,-9.5],
  ["js6",80,120,11,-11],
  ["js6",120,180,12.5,-12.5],
  ["js6",180,250,14.5,-14.5],
  ["js6",250,315,16,-16],
  ["js6",315,400,18,-18],
  ["js6",400,500,20,-20],
  ["js7",0,3,5,-5],
  ["js7",3,6,6,-6],
  ["js7",6,10,7.5,-7.5],
  ["js7",10,18,9,-9],
  ["js7",18,30,10.5,-10.5],
  ["js7",30,50,12.5,-12.5],
  ["js7",50,80,15,-15],
  ["js7",80,120,17.5,-17.5],
  ["js7",120,180,20,-20],
  ["js7",180,250,23,-23],
  ["js7",250,315,26,-26],
  ["js7",315,400,28.5,-28.5],
  ["js7",400,500,31.5,-31.5],
  ["js8",0,3,7,-7],
  ["js8",3,6,9,-9],
  ["js8",6,10,11,-11],
  ["js8",10,18,13.5,-13.5],
  ["js8",18,30,16.5,-16.5],
  ["js8",30,50,19.5,-19.5],
  ["js8",50,80,23,-23],
  ["js8",80,120,27,-27],
  ["js8",120,180,31.5,-31.5],
  ["js8",180,250,36,-36],
  ["js8",250,315,40.5,-40.5],
  ["js8",315,400,44.5,-44.5],
  ["js8",400,500,48.5,-48.5],
  ["k6",0,3,6,0],
  ["k6",3,6,9,1],
  ["k6",6,10,10,1],
  ["k6",10,18,12,1],
  ["k6",18,24,15,2],
  ["k6",24,30,15,2],
  ["k6",30,40,18,2],
  ["k6",40,50,18,2],
  ["k6",50,65,21,2],
  ["k6",65,80,21,2],
  ["k6",80,100,25,3],
  ["k6",100,120,25,3],
  ["n6",0,3,10,4],
  ["n6",3,6,16,8],
  ["n6",6,10,19,10],
  ["n6",10,18,23,12],
  ["n6",18,24,28,15],
  ["n6",24,30,28,15],
  ["n6",30,40,33,17],
  ["n6",40,50,33,17],
  ["n6",50,65,39,20],
  ["n6",65,80,39,20],
  ["n6",80,100,45,23],
  ["n6",100,120,45,23],
  ["p6",0,3,12,6],
  ["p6",3,6,20,12],
  ["p6",6,10,24,15],
  ["p6",10,18,29,18],
  ["p6",18,24,35,22],
  ["p6",24,30,35,22],
  ["p6",30,40,42,26],
  ["p6",40,50,42,26],
  ["p6",50,65,51,32],
  ["p6",65,80,51,32],
  ["p6",80,100,59,37],
  ["p6",100,120,59,37],
  ["s6",0,3,20,14],
  ["s6",3,6,27,19],
  ["s6",6,10,32,23],
  ["s6",10,18,39,28],
  ["s6",18,24,48,35],
  ["s6",24,30,48,35],
  ["s6",30,40,59,43],
  ["s6",40,50,59,43],
  ["s6",50,65,72,53],
  ["s6",65,80,78,59],
  ["s6",80,100,93,71],
  ["s6",100,120,101,79],
  ["u6",0,3,24,18],
  ["u6",3,6,31,23],
  ["u6",6,10,37,28],
  ["u6",10,18,44,33],
  ["u6",18,24,54,41],
  ["u6",24,30,61,48],
  ["u6",30,40,76,60],
  ["u6",40,50,86,70],
  ["u6",50,65,106,87],
  ["u6",65,80,121,102],
  ["u6",80,100,146,124],
  ["u6",100,120,166,144]
];

// [upper, lower] deviation in mm for a class at a size, e.g. fit_dev("H7", 22) = [0.021, 0]; undef if not tabulated
function fit_dev(cls, size) = let(r = [for (x = FITS) if (x[0] == cls && ((x[1] < size && size <= x[2]) || (size == 0 && x[1] == 0))) x])
  len(r) ? [r[0][3] / 1000, r[0][4] / 1000] : undef;
// size at the middle of the tolerance band: model a fitted bore or shaft at this
function fit_mid(cls, size) = let(d = fit_dev(cls, size)) assert(!is_undef(d), str("no ISO 286 data for ", cls, " at ", size, " mm")) size + (d[0] + d[1]) / 2;
function fit_min(cls, size) = size + fit_dev(cls, size)[1];
function fit_max(cls, size) = size + fit_dev(cls, size)[0];


// ----------------------- lib/pins.scad -----------------------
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


// ----------------------- lib/tube.scad -----------------------
// Rectangular tubes (cable tubes, trunking, aluminium box section) joined by printed parts: sockets, retaining
// screws, straight sleeves, end caps, snap-on clips, and how stiff the tube is.
// Use:  use <../../lib/tube.scad>
// Frame: a tube runs along +X from x = 0, centred on y = 0 and z = 0; its width lies along Y, its height along Z,
// its front (the face that shows, or lights up) is +Z. Cutters are subtracted from a host drawn round that frame.
//   T = tube_spec(w, h, wall, clr)    w, h = the tube's MEASURED outside size, clr = play per side in a socket

TUBE_RETAIN = ["clamp screw", "through screw", "none"];   // screw taps the printed wall and presses the tube / countersunk screw into a hole drilled in the tube
TUBE_CAPS = ["flat", "point"];
TUBE_MATERIALS = ["PVC", "acrylic", "polycarbonate", "aluminium", "steel", "carbon", "fibreglass"];

function tube_spec(w=12, h=12, wall=1, clr=0.2) = [w, h, wall, clr];
function tube_pocket_size(T) = [T[0] + 2*T[3], T[1] + 2*T[3]];
function tube_bore(T) = [max(0.1, T[0] - 2*T[2]), max(0.1, T[1] - 2*T[2])];

// 2D (u = across Y, v = up Z) children swept along +X, from x = 0 to len
module tube_along(len) { rotate([90, 0, 90]) linear_extrude(len) children(); }
module _tube_rect(size, r=0) { if (r > 0) offset(r=r, $fn=24) square([size[0] - 2*r, size[1] - 2*r], center=true); else square(size, center=true); }
// the tube itself (drawings, fit checks)
module tube_solid(T, len) { tube_along(len) difference() { square([T[0], T[1]], center=true); square(tube_bore(T), center=true); } }
module _tube_hull(x0, s0, x1, s1) {
    hull() { translate([x0, 0, 0]) tube_along(0.01) square(s0, center=true); translate([x1, 0, 0]) tube_along(0.01) square(s1, center=true); }
}

// ---------- sockets ----------
// cutter: a socket whose stop face is x = 0 and whose mouth (with a lead-in chamfer) is x = depth; it runs on past the
// mouth. Behind the stop a window as wide as the tube's bore leads the wires on, flared so nothing rubs an edge.
module tube_pocket(T, depth, stop=2.4, lead=0.6, flare=1, past=4) {
    p = tube_pocket_size(T); b = tube_bore(T); e = [1, 1];
    tube_along(depth + past) square(p, center=true);
    _tube_hull(depth - lead, p, depth, p + 2*lead*e);
    translate([depth, 0, 0]) tube_along(past) square(p + 2*lead*e, center=true);
    if (stop > 0) {
        translate([-stop - 1, 0, 0]) tube_along(stop + 1.01) square(b, center=true);
        _tube_hull(-stop + flare, b, -stop, b + 2*flare*e);
        translate([-stop - 1, 0, 0]) tube_along(1.01) square(b + 2*flare*e, center=true);
    }
}
// cutter: the retaining screw at x through the wall (thickness `wall`) behind the tube (-Z side)
module tube_retain_cut(T, mode="clamp screw", x=10, wall=3, d=3, head_d=6.6) {
    translate([x, 0, -tube_pocket_size(T)[1]/2]) mirror([0, 0, 1]) {
        if (mode == "clamp screw") translate([0, 0, -1]) cylinder(d=pin_hole_d(d, "tap"), h=wall + 2, $fn=24);
        else if (mode == "through screw") csk_hole(wall, pin_hole_d(d, "clear"), head_d, (head_d - d)/2);
    }
}

// ---------- parts ----------
// straight connector: two sockets back to back, the stop is centred on x = 0
module tube_sleeve(T, depth=25, wall=3, stop=2.4, mode="clamp screw", d=3, head_d=6.6) {
    p = tube_pocket_size(T); L = 2*depth + stop;
    difference() {
        translate([-L/2, 0, 0]) tube_along(L) _tube_rect(p + 2*wall*[1, 1], 1.5);
        for (s=[0, 1]) mirror([s, 0, 0]) translate([stop/2, 0, 0]) {
            tube_pocket(T, depth, stop/2, flare=0.01);
            tube_retain_cut(T, mode, depth*0.6, wall, d, head_d);
        }
    }
}
// end cap over a tube that ends at x = 0 (tube at x < 0); style "point" adds a pyramid
module tube_cap(T, depth=10, wall=1.6, style="flat", t=1.6) {
    p = tube_pocket_size(T); o = p + 2*wall*[1, 1];
    difference() {
        union() {
            translate([-depth, 0, 0]) tube_along(depth + t) _tube_rect(o, 1);
            if (style == "point") _tube_hull(t - 0.01, o - [1, 1], t + min(o)*0.6, o*0.12);
        }
        mirror([1, 0, 0]) tube_pocket(T, depth, 0);
    }
}

// ---------- snap-on clips ----------
// A clip slips over the front (+Z) of an envelope E = [width, height] (the tube, or the tube with a strip on it),
// centred like the tube; two legs reach round the sides and a bead on each hooks behind the back edge.
// The legs bend like cantilevers: strain = 1.5 * wall * deflection / length^2, kept at `strain` or less by the bead.
TUBE_CLIP_CLR = 0.15;
function tube_clip_clr() = TUBE_CLIP_CLR;
function tube_clip_bead(E, wall=1.6, strain=0.015) = TUBE_CLIP_CLR + min(1, strain*E[1]*E[1]/(1.5*wall));
function tube_clip_strain(E, wall=1.6, strain=0.015) = 1.5*wall*(tube_clip_bead(E, wall, strain) - TUBE_CLIP_CLR)/(E[1]*E[1]);
function tube_clip_w(E, wall=1.6) = E[0] + 2*(TUBE_CLIP_CLR + wall);
function tube_clip_back(E, wall=1.6) = let(b = tube_clip_bead(E, wall)) E[1]/2 - TUBE_CLIP_CLR + 0.05 + 2.2*b + 0.4;   // how far the legs reach behind the centre
// cross-section (u across, v towards the front); front = thickness of the front plate
module tube_clip_2d(E, wall=1.6, front=1.6) {
    c = TUBE_CLIP_CLR; b = tube_clip_bead(E, wall); yi = E[0]/2 + c; za = -E[1]/2 + c - 0.05; zf = E[1]/2 + c;
    translate([-yi - wall, zf]) square([2*(yi + wall), front]);
    for (s=[0, 1]) mirror([s, 0]) polygon([[yi, zf + 0.01], [yi, za], [yi - b, za - b], [yi - b, za - b - 0.4], [yi, za - 2.2*b - 0.4],
        [yi + wall, za - 2.2*b - 0.4], [yi + wall, zf + 0.01]]);
}
// clip `len` long, centred on x = 0
module tube_clip(E, len=8, wall=1.6, front=1.6) { translate([-len/2, 0, 0]) tube_along(len) tube_clip_2d(E, wall, front); }
// clip with an open cable channel `ch` = [width, depth] behind its plate: the plate sits against the tube's BACK, the
// channel (with lips that keep the cables in) faces away from the tube. Prints standing on its end.
module tube_cable_clip(E, ch=[10, 5], len=12, wall=1.6, front=1.6) {
    z0 = E[1]/2 + TUBE_CLIP_CLR + front - 0.01; w = ch[0]; lip = min(1.5, w*0.2);
    mirror([0, 0, 1]) translate([-len/2, 0, 0]) tube_along(len) {
        tube_clip_2d(E, wall, front);
        translate([-w/2 - wall, z0 - front + 0.01]) square([w + 2*wall, front]);
        for (s=[0, 1]) mirror([s, 0]) polygon([[w/2, z0 - 0.01], [w/2, z0 + ch[1]], [w/2 - lip, z0 + ch[1] + lip],
            [w/2 - lip, z0 + ch[1] + lip + 0.6], [w/2 + wall, z0 + ch[1] + lip + 0.6], [w/2 + wall, z0 - 0.01]]);
    }
}
function tube_cable_clip_z(E, ch, front=1.6) = -(E[1]/2 + TUBE_CLIP_CLR + front + ch[1]/2);   // middle of the channel

// ---------- stiffness (N, mm, MPa; typical values) ----------
function tube_material(m) =      // [Young's modulus MPa, density g/cm3]
    m == "aluminium" ? [69000, 2.7] : m == "steel" ? [200000, 7.85] : m == "carbon" ? [120000, 1.6] : m == "fibreglass" ? [38000, 1.9] :
    m == "acrylic" ? [3000, 1.19] : m == "polycarbonate" ? [2300, 1.2] : [2700, 1.4];
function tube_area(T) = T[0]*T[1] - tube_bore(T)[0]*tube_bore(T)[1];
// bending stiffness EI of the tube about its weaker axis, and of a round rod
function tube_ei(T, m="PVC") = let(b = tube_bore(T)) tube_material(m)[0]*min(T[0]*pow(T[1], 3) - b[0]*pow(b[1], 3), T[1]*pow(T[0], 3) - b[1]*pow(b[0], 3))/12;
function tube_rod_ei(d, m="steel") = tube_material(m)[0]*PI*pow(d, 4)/64;
function tube_kg_m(T, m="PVC") = tube_area(T)*tube_material(m)[1]/1000;
function tube_rod_kg_m(d, m="steel") = PI*d*d/4*tube_material(m)[1]/1000;
// load on top (N) at which an upright pole of length L, held only at its foot, buckles (Euler)
function tube_pole_load(ei, L) = PI*PI*ei/(4*L*L);


// ----------------------- lib/spark.scad -----------------------
// Sparkles: small clear or translucent shapes that sit on a light (an LED strip behind a tube, a track) and throw its
// light out sideways into rays and forwards from their tips. No electronics of their own.
// Use:  use <../../lib/spark.scad>
// Frame: the light enters through the flat face z = 0 round the origin, the sparkle's front looks to +Z.
// How it works (clear PETG, n = 1.57, total reflection above 39.6 degrees from the normal):
//   1. a 45 degree pit in the front face above the light turns the light sideways into the rays (one facet per ray),
//   2. the back of every ray is a 45 degree bevel that turns it forwards again, strongest at the edge and the tips.
// Printed layers blur the mirrors, so part of the light scatters and the whole shape glows. Print it front face down:
// pit, bevels and seat are all 45 degrees or steeper, no support.

SPARK_STYLES = ["star", "burst", "glint", "petal", "crackle"];   // pointed star / long and short rays / thin curved rays / flower / uneven rays

function _spark_rays(style, n) = style == "burst" ? 2*n : n;
function _spark_reach(style, k) = style == "burst" ? (k%2 == 0 ? 1 : 0.62) : style == "crackle" ? [1, 0.66, 0.88, 0.55, 0.95, 0.72, 0.82][k%7] : 1;
// outline, first ray along +Y; d = tip to tip, n = rays, inner = waist (part of the radius), tips rounded by `tip`
module spark_2d(style="star", d=40, n=8, inner=0.4, tip=0.6) {
    R = d/2; m = _spark_rays(style, n); s = 360/m; ri = R*inner*(style == "burst" ? 0.8 : 1);
    if (style == "petal") polygon([for (a=[0:3:359]) polar(R*(1 - (1 - inner)*(1 - cos(n*a))/2), a + 90)]);
    else if (style == "glint") offset(r=tip, $fn=16) offset(delta=-tip)     // the hair-thin ends are cut: a little under d
        polygon([for (k=[0:m - 1]) each let(p = qbez(polar(R, 90 + k*s), polar(ri*0.6, 90 + (k + 0.5)*s), polar(R, 90 + (k + 1)*s), 12)) [for (i=[0:11]) p[i]]]);
    else for (k=[0:m - 1]) hull() {
        translate(polar(R*_spark_reach(style, k) - tip, 90 + k*s)) circle(r=tip, $fn=16);
        polygon([[0, 0], polar(ri, 90 + (k - 0.5)*s), polar(ri, 90 + (k + 0.5)*s)]);
    }
}
// height of the front face above the light
function spark_front(t=5, rise=0) = rise + t;
// the pit's radius that fits: at least 0.8 mm of material stays under its tip
function spark_pit_r(pit_d, t=5, rise=0) = max(0, min(pit_d/2, spark_front(t, rise) - 0.8));
// the whole sparkle: slab t thick with bevelled back, `rise` mm in front of the light on a light guide that starts as
// `seat` = [x, y] at z = 0; pit_d = diameter of the pit
module spark(style="star", d=40, n=8, inner=0.4, t=5, rise=0, seat=[10, 14], pit_d=9, rim=0.8, step=0.2) {
    zf = spark_front(t, rise); c = t - rim; m = _spark_rays(style, n); r = spark_pit_r(pit_d, t, rise);
    col = min(seat[0], seat[1], max(pit_d, 6));                         // light guide's width on a stem
    k = min(zf - 1, (max(seat) - col)/2);                               // 45 degrees from the seat to the guide
    difference() {
        union() {
            translate([0, 0, zf - rim]) linear_extrude(rim) spark_2d(style, d, n, inner);
            for (i=[1:1:round(c/step)]) translate([0, 0, zf - rim - i*step]) linear_extrude(step + 0.01) offset(delta=-i*step) spark_2d(style, d, n, inner);
            if (rise > 0) {
                hull() {
                    linear_extrude(0.6) square(seat, center=true);
                    translate([0, 0, 0.6 + k - 0.01]) linear_extrude(0.01) square([min(seat[0], col), min(seat[1], col)], center=true);
                }
                translate([0, 0, 0.3]) linear_extrude(zf - 0.31) square([min(seat[0], col), min(seat[1], col)], center=true);
            } else hull() {
                linear_extrude(max(0.6, t - 1.5)) square(seat, center=true);
                linear_extrude(t - 0.01) square([max(1, seat[0] - 3), max(1, seat[1] - 3)], center=true);
            }
        }
        if (r > 0) translate([0, 0, zf - r]) rotate(90 + 180/m) cylinder(r1=0, r2=r + 0.02, h=r + 0.02, $fn=m);
    }
}


// ----------------------- lib/snap.scad -----------------------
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


// ----------------------- lib/led.scad -----------------------
// LED strip system: tracks (channels), snap-in diffusers, joiner keys, end caps, corners, host recesses.
// Use:  use <../../lib/led.scad>
//
// Everything is built from ONE cross-section, so tracks, corners, diffusers and keys always match.
//   spec = led_spec(strip, style)      strip = [width, thickness] (led_strip_dims("10mm") etc.)
// Conventions: a straight track runs along +X from x=0, centred on y=0, its back (mounting face) on z=0,
// open to +z. The strip lies on the floor; a diffuser snaps into grooves at the top of the walls.
// Underneath runs a T-slot: a joiner key pushed half into each piece lines two pieces up.
// Corners start at x=0 heading +X like a track, so a corner placed at a track's end continues it.

LED_STRIPS  = ["5mm", "8mm", "10mm", "12mm", "8mm IP65", "10mm IP65", "custom"];
LED_STYLES  = ["shallow", "deep"];                 // light distance to the diffuser: compact or smoother light
LED_DIFFUSERS = ["flat", "dome", "none"];
LED_CORNERS = ["inward", "outward", "flat"];       // inside edge, outside edge, turn in the mounting plane
LED_MOUNTS  = ["glue", "screw"];

LED_FLOOR = 3.0;    // floor thickness (holds the key slot)
LED_WALL  = 1.6;    // side walls
LED_CLR   = 0.3;    // strip width play per side
G_TOP = 0.8; G_H = 1.2; G_D = 0.7;                 // diffuser groove: below the wall top, height, depth
KEY_W1 = 3.2; KEY_W2 = 5.4; KEY_V1 = 0.8; KEY_V2 = 1.8;   // T-slot: mouth width, head width, mouth top, head top
LED_KEY_L = 20;     // joiner key length
D_CLR = 0.15;       // diffuser / key / cap clearance

// typical sizes; check your strip's datasheet (IP65 = silicone coated: wider and thicker)
function led_strip_dims(name, custom=[10, 2.5]) =
    name == "5mm" ? [5, 2] : name == "8mm" ? [8, 2] : name == "10mm" ? [10, 2.5] : name == "12mm" ? [12, 2.5] :
    name == "8mm IP65" ? [10, 4.5] : name == "10mm IP65" ? [12, 4.8] : custom;
// spec = [seat width, cavity depth above the floor, strip thickness]
function led_spec(strip, style="shallow") = [strip[0] + 2*LED_CLR, strip[1] + (style == "deep" ? 8 : 3.5), strip[1]];
function led_W(spec) = spec[0] + 2*LED_WALL;           // track width
function led_H(spec) = LED_FLOOR + spec[1];            // track height (without diffuser)
// diffuser snap. On the way in each leg's bump must pass the wall above the groove, d = bump - D_CLR; the leg (cantilever
// from the cover) and the track's wall (cantilever from the floor) share d by their stiffness t^3/L^3. Worst strain
// 1.5 t d/L^2 of both, over the contact points from the first touch to the click. A shallow track has short, stiff walls:
// the bump is as high as LED_LEG[1] or as LED_STRAIN allows, whichever is less.
LED_LEG    = [0.8, 0.4];                           // leg thickness, highest bump
LED_STRAIN = 0.018;
function led_snap_strain(spec, b=undef) = let(h = is_undef(b) ? led_snap_bump(spec) : b, d = h - D_CLR, t = LED_LEG[0], w = LED_WALL)
    max([for (L=[G_TOP + D_CLR, G_TOP + G_H - D_CLR - h], M=[spec[1] - G_TOP, spec[1]]) let(kl = pow(t/L, 3), kw = pow(w/M, 3))
        max(1.5*t*d*kw/(kl + kw)/(L*L), 1.5*w*d*kl/(kl + kw)/(M*M))]);
function led_snap_bump(spec) = D_CLR + (LED_LEG[1] - D_CLR)*min(1, LED_STRAIN/led_snap_strain(spec, LED_LEG[1]));

// ---------- 2D cross-sections (u = across, v = up) ----------
module led_track_2d(spec) {
    sw = spec[0]; W = led_W(spec); H = led_H(spec);
    difference() {
        translate([-W/2, 0]) square([W, H]);
        translate([-sw/2, LED_FLOOR]) square([sw, H]);
        for (s=[-1,1]) translate([s > 0 ? sw/2 - 0.01 : -sw/2 - G_D, H - G_TOP - G_H]) square([G_D + 0.01, G_H]);
        translate([-KEY_W1/2, -1]) square([KEY_W1, KEY_V1 + 1.01]);
        translate([-KEY_W2/2, KEY_V1]) square([KEY_W2, KEY_V2 - KEY_V1]);
    }
}
module led_diffuser_2d(spec, style="flat", t=1.0) {
    sw = spec[0]; W = led_W(spec); H = led_H(spec); c = D_CLR;
    gb = H - G_TOP - G_H; gt = H - G_TOP;              // groove bottom / top
    leg_bot = max(LED_FLOOR + spec[2] + 0.3, gb - 1.2); // legs stop above the strip
    b = led_snap_bump(spec); lt = LED_LEG[0];          // bump height, leg thickness
    if (style == "dome") {
        translate([0, H]) intersection() {
            difference() { scale([W/2, W*0.35]) circle(r=1, $fn=72); scale([W/2 - t, W*0.35 - t]) circle(r=1, $fn=72); }
            translate([-W, 0]) square([2*W, W]);
        }
        for (s=[-1,1]) mirror([s > 0 ? 0 : 1, 0]) translate([sw/2 - c - lt, H]) square([W/2 - (sw/2 - c - lt), t*0.8]);  // ledges: legs to dome, rest on the walls
    }
    else translate([-W/2, H]) square([W, t]);
    for (s=[-1,1]) mirror([s > 0 ? 0 : 1, 0]) {
        translate([sw/2 - c - lt, leg_bot]) square([lt, H - leg_bot + 0.01]);
        polygon([[sw/2 - c - 0.01, gb + c], [sw/2 - c + b, gb + c + b], [sw/2 - c + b, gt - c], [sw/2 - c - 0.01, gt - c]]);
    }
}
module led_key_2d() {
    c = D_CLR;
    translate([-KEY_W1/2 + c, 0]) square([KEY_W1 - 2*c, KEY_V1 + 0.01]);
    translate([-KEY_W2/2 + c, KEY_V1]) square([KEY_W2 - 2*c, KEY_V2 - KEY_V1 - c]);
}

// ---------- sweeps ----------
module led_straight(len) { rotate([90,0,90]) linear_extrude(len) children(); }   // 2D (u,v) -> along +X
// sweep a cross-section through a 90° corner with straight ends of length ext.
//   flat:    turns left (+Y) in the mounting plane, inner radius r
//   outward: wraps over an outside edge, then runs down (-Z), opening facing +X; r = radius of the back
//   inward:  turns up (+Z) into an inside corner, opening facing -X; r = radius of the open face.
//            fill=true fills behind the bend so the piece sits flush in a sharp corner.
module led_corner_sweep(kind, spec, r=6, ext=12, fill=false) {
    H = led_H(spec); W = led_W(spec);
    led_straight(ext) children();
    if (kind == "flat") {
        Rc = r + W/2;
        translate([ext, Rc, 0]) rotate([0,0,-90]) rotate_extrude(angle=90, $fn=96) translate([Rc, 0]) children();
        translate([ext + Rc, Rc - 0.01, 0]) rotate([0,0,90]) led_straight(ext) children();
    } else if (kind == "outward") {
        translate([ext, 0, -r]) multmatrix([[0,1,0,0],[0,0,1,0],[1,0,0,0],[0,0,0,1]])
            rotate_extrude(angle=90, $fn=96) translate([r, 0]) rotate(-90) children();
        translate([ext + r, 0, -r + 0.01]) rotate([0,90,0]) led_straight(ext) children();
    } else {
        Rb = r + H;
        translate([ext, 0, Rb]) multmatrix([[0,1,0,0],[0,0,-1,0],[-1,0,0,0],[0,0,0,1]])
            rotate_extrude(angle=90, $fn=96) translate([Rb, 0]) mirror([1,0]) rotate(-90) children();
        translate([ext + Rb, 0, Rb - 0.01]) rotate([0,-90,0]) led_straight(ext) children();
        if (fill) difference() {
            translate([ext, -W/2, 0]) cube([Rb, W, Rb]);
            translate([ext, 0, Rb]) rotate([90,0,0]) cylinder(r=Rb - 0.01, h=W + 2, center=true, $fn=96);
        }
    }
}

// ---------- parts ----------
// straight track; mount "screw" adds countersunk M3 holes every `pitch`; wire_exit cuts a side exit near x=0
module led_track(len, spec, mount="glue", pitch=100, wire_exit=false) {
    difference() {
        led_straight(len) led_track_2d(spec);
        if (mount == "screw") for (x=[LED_KEY_L/2 + 6 : pitch : len - LED_KEY_L/2 - 6]) translate([x, 0, 0]) {
            csk_hole(LED_FLOOR);
        }
        if (wire_exit) translate([6, -led_W(spec)/2 - 1, LED_FLOOR]) cube([4, led_W(spec)/2 + 1, 3]);
    }
}
module led_diffuser(len, spec, style="flat", t=1.0) { if (style != "none") led_straight(len) led_diffuser_2d(spec, style, t); }
// joiner key, centred on x=0: push half into each track's T-slot
module led_key(l=LED_KEY_L) {
    translate([-l/2, 0, 0]) difference() {
        led_straight(l) led_key_2d();
        for (x=[0, l]) translate([x, 0, KEY_V2]) rotate([0,45,0]) cube([1, 10, 1], center=true);   // end chamfers
    }
}
// end cap for x=0 (plate at x<0) with a short key into the slot; cable_d > 0 adds a hole for the wires
module led_end_cap(spec, cable_d=4, t=1.6) {
    H = led_H(spec);
    difference() {
        translate([-t, 0, 0]) led_straight(t) hull() led_track_2d(spec);
        if (cable_d > 0) translate([-t - 1, 0, LED_FLOOR + cable_d/2 + 0.2]) rotate([0,90,0]) cylinder(d=cable_d, h=t + 2, $fn=32);
    }
    translate([-0.01, 0, 0]) led_straight(6) led_key_2d();
}
module led_corner(kind, spec, r=6, ext=12) { led_corner_sweep(kind, spec, r, ext, fill=true) led_track_2d(spec); }
module led_corner_diffuser(kind, spec, r=6, ext=12, style="flat") {
    if (style != "none") led_corner_sweep(kind, spec, r, ext) led_diffuser_2d(spec, style);
}
// cutter: sink a track flush into a host surface (host face at z = led_H(spec), track back at z=0)
module led_recess(len, spec, clr=0.2) {
    translate([-clr, 0, 0]) led_straight(len + 2*clr) offset(delta=clr) hull() led_track_2d(spec);
}


// ----------------------- lib/cable.scad -----------------------
// Cable mounting and routing: clips, flat-cable hooks, zip-tie mounts, duct with snap lid, grommets,
// and cutters that route cables through a host.
// Use:  use <../../lib/cable.scad>
// Conventions: mounting parts sit on z=0 (glue face or screw face) with the cable running along +X.
// Cutters are subtracted from a host whose face is z=0 and whose body is z>0 (like attach_socket()).

CABLE_MOUNTS = ["adhesive", "screw"];   // adhesive pad (glue / tape) or a countersunk M3 screw tab

// round cable (diameter d) snapped into a C-clamp
module cable_clip(d=5, mount="adhesive", len=10, wall=1.6, base_t=2) {
    R = d/2 + wall; zc = base_t + d/2 + 0.15;
    difference() {
        union() {
            translate([-len/2, -R, 0]) cube([len, 2*R + (mount == "screw" ? 9 : 0), base_t]);
            translate([-len/2, 0, zc]) rotate([0,90,0]) cylinder(r=R, h=len, $fn=48);
            translate([-len/2, -R, 0]) cube([len, 2*R, zc]);
        }
        translate([-len, 0, zc]) rotate([0,90,0]) cylinder(d=d + 0.3, h=2*len, $fn=48);
        translate([-len, -0.375*d, zc + d*0.3]) cube([2*len, 0.75*d, d]);          // snap-in mouth (75% of d)
        if (mount == "screw") translate([0, R + 4.5, 0]) csk_hole(base_t);
    }
}
// flat cable or LED-strip lead (width w, thickness t): slide it in under the lip from the open side
module flat_cable_clip(w=8, t=2.5, mount="adhesive", len=10, base_t=2) {
    lip_z = base_t + t + 0.3;
    difference() {
        union() {
            translate([-len/2, -2, 0]) cube([len, w + 4.4 + (mount == "screw" ? 9 : 0), base_t]);
            translate([-len/2, w + 0.4, 0]) cube([len, 2, lip_z + 1.4]);                // post
            translate([-len/2, w*0.35, lip_z]) cube([len, w*0.65 + 2.4, 1.4]);          // lip
            translate([-len/2, w*0.35, lip_z - 0.5]) cube([len, 0.8, 0.51]);           // catch at the lip tip
        }
        if (mount == "screw") translate([0, w + 2.4 + 4.5, 0]) csk_hole(base_t);
    }
}
// zip-tie anchor: the tie (width tie_w) threads through the tunnel along Y
module tie_mount(tie_w=4.8, mount="adhesive", base_t=2) {
    L = mount == "screw" ? 28 : 16; tw = tie_w + 0.6; th = 1.8;
    difference() {
        union() {
            translate([-L/2, -8, 0]) cube([L, 16, base_t]);
            translate([-(tw/2 + 2.5), -8, 0]) cube([tw + 5, 16, base_t + th + 1.6]);
        }
        translate([-tw/2, -9, base_t]) cube([tw, 18, th]);
        if (mount == "screw") for (x=[-10, 10]) translate([x, 0, 0]) rotate([0,0,90]) csk_hole(base_t);
    }
}
// cable duct (raceway): inner w x h (h >= 6), snap lid; screw holes every `pitch` when mount == "screw".
// Profile (y, z) extruded along +X. Ramped beads on the outside of the walls catch the lid's hooks.
module cable_duct(len=100, w=12, h=8, wall=1.4, base_t=1.6, mount="adhesive", pitch=60) {
    assert(h >= 6, "cable_duct: h must be at least 6 mm for the lid snap");
    W = w + 2*wall; z0 = base_t + h;
    difference() {
        rotate([90,0,90]) linear_extrude(len) {
            translate([-W/2, 0]) square([W, z0]);
            for (s=[-1,1]) mirror([s > 0 ? 0 : 1, 0])
                polygon([[W/2 - 0.01, z0 - 4.0], [W/2 + 0.45, z0 - 4.0], [W/2 + 0.45, z0 - 3.7], [W/2 - 0.01, z0 - 2.8]]);   // bead with lead-in
        }
        translate([-1, -w/2, base_t]) cube([len + 2, w, h + 1]);
        if (mount == "screw") for (x=[pitch/2 : pitch : len]) translate([x, 0, 0]) csk_hole(base_t);
    }
}
module cable_duct_lid(len=100, w=12, h=8, wall=1.4, base_t=1.6, t=1.2, c=0.2) {
    W = w + 2*wall; z0 = base_t + h; lt = 0.9; li = W/2 + 0.45 + c;     // leg inner face clears the bead
    rotate([90,0,90]) linear_extrude(len) {
        translate([-li - lt, z0 + c]) square([2*(li + lt), t]);
        for (s=[-1,1]) mirror([s > 0 ? 0 : 1, 0]) {
            translate([li, z0 - 5]) square([lt, 5 + c + 0.01]);                                       // flexing leg
            polygon([[li + 0.01, z0 - 4.2], [W/2 + c, z0 - 4.2], [W/2 + c, z0 - 4.5], [li + 0.01, z0 - 5]]);   // hook under the bead, chamfered
        }
    }
}

// split grommet for a hole of hole_d through a panel of panel_t: push it in, lay the cable in through the slit
module cable_grommet(hole_d=10, cable_d=5, panel_t=12, flange=3, flange_t=1.2) {
    difference() {
        union() { cylinder(d=hole_d + 2*flange, h=flange_t, $fn=64); cylinder(d=hole_d - 0.2, h=flange_t + panel_t, $fn=64); }
        translate([0,0,-1]) cylinder(d=cable_d + 0.5, h=panel_t + flange_t + 2, $fn=48);
        translate([0, -0.6, -1]) cube([hole_d + 2*flange, 1.2, panel_t + flange_t + 2]);           // slit
    }
}

// ---------- cutters for hosts ----------
// groove along a 2D polyline `pts` ([[x,y],...]), width w, depth d into the host face (z=0)
module cable_route(pts, w=6, d=4) {
    for (i=[0:1:len(pts)-2]) hull() for (p=[pts[i], pts[i+1]]) translate([p[0], p[1], -1]) cylinder(d=w, h=d + 1, $fn=32);
}
// notch through a host edge so a cable can leave the back; centred on x=0 at the edge y=0, opening to -Y
module cable_notch(w=6, d=4, reach=8) {
    translate([-w/2, -1, -1]) cube([w, reach + 1, d + 1]);
}
// round hole for a grommet or a cable straight through the host
module cable_hole(d=10, depth=50) { translate([0,0,-1]) cylinder(d=d, h=depth + 2, $fn=48); }

// ---------- drawings ----------
// a cable of diameter d along the 3D points `pts` (to show or check a route, not a part)
module cable_path(pts, d=3, fn=12) {
    for (i=[0:1:len(pts) - 2]) hull() for (p=[pts[i], pts[i+1]]) translate(p) sphere(d=d, $fn=fn);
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


// ----------------------- lib/strings.scad -----------------------
// Reading numbers and lists out of text settings, so a Customizer field can hold a whole layout.
// Use:  use <../../lib/strings.scad>
//
// OpenSCAD has no string slicing or number parsing; these work with ord()/chr() and plain list comprehensions,
// the same in OpenSCAD 2021.01 and in the browser engine.
//
//   str_nums("33, 33 ,33")                 -> [33, 33, 33]       (spaces, commas, semicolons and % are separators)
//   str_groups("33,33,33 / 50,50 / 100")   -> [[33, 33, 33], [50, 50], [100]]     ("/" or "|" between groups)
//   str_num("-12.5")                       -> -12.5              (undef if it is not a number)

// the part of s from index a up to (not including) b
function str_sub(s, a, b) = b <= a ? "" : chr([for (i=[max(0, a):1:min(len(s), b) - 1]) ord(s[i])]);
// s cut at every character that appears in seps (empty pieces are kept)
function str_split(s, seps=",") = let(
    cut = [for (i=[0:1:len(s) - 1]) if (len(search(s[i], seps)) > 0) i],
    b = concat([-1], cut, [len(s)]))
    [for (k=[0:1:len(b) - 2]) str_sub(s, b[k] + 1, b[k + 1])];
// s without leading and trailing spaces
function str_trim(s) = let(k = [for (i=[0:1:len(s) - 1]) if (s[i] != " " && s[i] != "\t") i])
    len(k) == 0 ? "" : str_sub(s, k[0], k[len(k) - 1] + 1);
function _str_digit(c) = let(o = ord(c)) o >= 48 && o <= 57 ? o - 48 : undef;
// a decimal number ("12", "-3.5", "+0.25", "40%"), or undef
function str_num(s) = let(
    t = str_trim(s), c = [for (ch=t) if (ch != "%") ch],
    neg = len(c) > 0 && c[0] == "-", sg = len(c) > 0 && (c[0] == "-" || c[0] == "+") ? 1 : 0,
    d = [for (i=[sg:1:len(c) - 1]) c[i]],
    dots = [for (i=[0:1:len(d) - 1]) if (d[i] == ".") i],
    p = len(dots) > 0 ? dots[0] : len(d),
    v = [for (ch=d) if (ch != ".") _str_digit(ch)],
    ok = len(v) > 0 && len(dots) <= 1 && len([for (x=v) if (is_undef(x)) 1]) == 0)
    !ok ? undef : (neg ? -1 : 1)*(
        (p == 0 ? 0 : [for (i=[0:1:p - 1]) v[i]*pow(10, p - 1 - i)]*[for (i=[0:1:p - 1]) 1]) +
        (len(v) - p <= 0 ? 0 : [for (j=[p:1:len(v) - 1]) v[j]*pow(10, p - 1 - j)]*[for (j=[p:1:len(v) - 1]) 1]));
// all numbers in s (anything that is not a number is skipped)
function str_nums(s, seps=", ;\t") = [for (w=str_split(s, seps)) let(x = str_num(w)) if (!is_undef(x)) x];
// groups of numbers: "33,33,33 / 50,50 / 100"; empty groups are skipped
function str_groups(s, gseps="/|", seps=", ;\t") = [for (g=str_split(s, gseps)) let(n = str_nums(g, seps)) if (len(n) > 0) n];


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


// ======================= firework_burst_lamp.scad: the rest =======================
/* [Hidden] */
$fn = 64;
all = !is_undef($all_parts) && $all_parts;      // the build tools ask for every part a model can have
STOP = 2.4;                                     // wall between a socket and the wiring space
CAP_DEPTH = 10; CAP_WALL = 1.6;
CLIP_WALL = 1.6;
SLEEVE_STOP = 1.6;                              // the wall between two stem pieces in a straight connector
MINW = 2.4;                                     // thinnest wall between two neighbouring sockets

// ---------- presets: [arms, burst angle, spacing, lengths, angles, stem length, sparkle layout] ----------
PRESETS = [
  ["compact", [5, 180, 1, "200", "", 600, "97 / 97b"]],
  ["large",   [9, 180, 1, "420, 270, 360, 270, 460, 270, 360, 270, 420", "", 1000, "97, 50b / 97b / 97, 60b / 97b"]],
  ["organic", [11, 180, 1, "260, 390, 190, 420, 290, 460, 220, 350, 400, 200, 320", "2, 17, 33, 49, 64, 82, 97, 112, 130, 146, 172", 800,
               "97, 55b / 97, 60 / 97b / 97, 60b / 90b / 97, 50b"]]
];
function preset(n) = [for (p=PRESETS) if (p[0] == n) p[1]][0];
design = burst_preset == "custom" ? [radial_arm_count, radial_burst_angle, radial_arm_spacing, radial_arm_lengths, radial_arm_angles, vertical_stem_length, sparkle_layout] : preset(burst_preset);
function nums(v) = is_string(v) ? str_nums(v) : v;          // lists may be typed as text or as [a, b, c]
stem_len = design[5];

// ---------- tubes ----------
T = tube_spec(tube_width, tube_height, tube_wall_thickness, tube_clearance);
S = tube_spec(stem_tube_width > 0 ? stem_tube_width : tube_width, stem_tube_height > 0 ? stem_tube_height : tube_height, tube_wall_thickness, tube_clearance);
pT = tube_pocket_size(T); pS = tube_pocket_size(S); bT = tube_bore(T); bS = tube_bore(S);
jw = joint_wall_thickness;
half = max(pT[1], pS[1])/2;                                 // half the depth of the wiring space
on_wall = mounting == "wall";

// ---------- arms: which angles fit ----------
R_max = bed_size/2 - 2;                                     // sockets end here at most
// radius where the sockets of two arms `da` degrees apart leave MINW between them
function r_need(da, w=pT[0]) = da >= 179 ? 0 : (w/2*cos(da/2) + MINW/2)/sin(da/2);
function da_min(lo=1, hi=179, k=24) = k == 0 ? hi : let(m = (lo + hi)/2) r_need(m) > R_max - insertion_depth ? da_min(m, hi, k - 1) : da_min(lo, m, k - 1);
DA = da_min();                                              // closest two arms can be on this printer
DS = max(DA, 2*atan2(max(pT[0], pS[0])/2 + MINW, max(1, R_max - insertion_depth)));    // ... and an arm to the stem
function spread(t) = (t < 0 ? -1 : 1)*pow(abs(t), design[2]);
ang_in = nums(design[4]);
n_in = len(ang_in) > 0 ? len(ang_in) : max(1, design[0]);
len_in = let(l = nums(design[3])) len(l) > 0 ? l : [300];
function lst(v, i) = v[i % len(v)];
function norm_a(a) = let(b = (a + 90)%360) (b < 0 ? b + 360 : b) - 90;            // -90 .. 270, the stem is at -90
arms_raw = [for (i=[0:n_in - 1]) [norm_a(len(ang_in) > 0 ? ang_in[i] : n_in == 1 ? 90 : 90 + design[1]/2*spread(2*i/(n_in - 1) - 1)), max(insertion_depth + 20, lst(len_in, i))]];
function sort_a(v) = len(v) <= 1 ? v : let(p = v[floor(len(v)/2)][0])
    concat(sort_a([for (x=v) if (x[0] < p) x]), [for (x=v) if (x[0] == p) x], sort_a([for (x=v) if (x[0] > p) x]));
arms_all = sort_a(arms_raw);
// drop arms too close to the one before (or to the stem)
function thin(v, i=0, last=-90, dmin=DS) = i >= len(v) ? [] : v[i][0] - last >= dmin - 0.01 && 270 - v[i][0] >= DS - 0.01
    ? concat([v[i]], thin(v, i + 1, v[i][0], DA)) : thin(v, i + 1, last, dmin);
arms_fit = thin(arms_all);
arms = len(arms_fit) > 0 ? arms_fit : [[90, arms_all[0][1]]];
n_arms = len(arms);
arm_note = n_arms < n_in ? str(n_in - n_arms, " of ", n_in, " arms left out: closer than ", ceil(DA), " degrees to the next arm or the stem, the joint would not fit a ", bed_size, " mm bed") : "";
all_a = concat([-90], [for (a=arms) a[0]], [270]);          // stem, arms, stem again
gaps = [for (i=[0:len(all_a) - 2]) [(all_a[i] + all_a[i + 1])/2, all_a[i + 1] - all_a[i], i == 0 || i == len(all_a) - 2]];   // [middle, width, beside the stem]

// ---------- joint ----------
r0_min = max(joint_space + STOP, max([for (g=gaps) r_need(g[1], g[2] ? max(pT[0], pS[0]) : pT[0])]));
r0 = min(max(r0_min, joint_diameter/2 - insertion_depth), max(r0_min, R_max - insertion_depth));   // sockets start (stop face)
R = r0 + insertion_depth;                                   // arms' sockets end
R_s = r0 + stem_insertion_depth;                            // the stem's socket ends
r_ch = r0 - STOP;                                           // wiring space
jd_note = joint_diameter > 0 && abs(2*R - joint_diameter) > 0.01 ? str("joint_diameter changed from ", joint_diameter, " to ", 2*R, " mm: ", 2*R > joint_diameter ? "the sockets need this much" : "the printer bed") : "";
// cover screws in the solid wedges between the sockets: the gaps nearest to these directions
function scr_r(g) = max(r_ch + 3, ((g[2] ? max(pT[0], pS[0]) : pT[0])/2 + 2.8)/sin(min(g[1], 180)/2));
gaps_ok = [for (g=gaps) if (scr_r(g) <= R - 5) g];
function adiff(a, b) = let(d = abs(a - b)%360) min(d, 360 - d);
function nearest(t, v) = let(m = min([for (g=v) adiff(g[0], t)])) [for (g=v) if (adiff(g[0], t) <= m + 1e-6) g][0];
cover_pick = [for (t=[-45, 225, 135, 45]) nearest(t, gaps_ok)];
cover_scr = [for (i=[0:3]) if (len([for (j=[0:1:i - 1]) if (cover_pick[j][0] == cover_pick[i][0]) 1]) == 0) [cover_pick[i][0], scr_r(cover_pick[i])]];
r_cov = r_ch + 3.2;
cv = max([for (s=cover_scr) s[1]]);

// ---------- wall support plate on the joint's cover ----------
a_fit = attach_fit(on_wall ? "none" : attach_type, attach_size, r_cov*sqrt(2));
plate_note = on_wall && attach_type != "none" ? "attach_type is for mounting = stand: the plate is left out, the lamp is screwed to the wall" : "";
a_type = a_fit[0]; a_size = a_fit[1];
cov_t = a_type == "none" ? 3 : attach_host_t();
a_x = attach_xs(attach_count, r_cov*sqrt(2), a_type, size=a_size);
a_y = attach_y(0);
a_opts = attach_opts(screw_d=attach_screw_d, head_d=attach_screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
channel = cable_route == "channel" && a_type == "none" && !on_wall;     // the wall (or its plate) is where the channel would run
channel_note = cable_route == "channel" && !channel ? "cable_route = channel changed to inside: the lamp lies against the wall there" : "";

// ---------- strip, wires, rod ----------
strip = led_strip_dims(strip_type, [strip_custom_w, strip_custom_t]);
inside = strip_side == "inside";
strip_ok = !inside || (strip[0] <= min(bT[0], bS[0]) + 0.01 && strip[1] <= min(bT[1], bS[1])/2);
strip_note = strip_ok ? "" : str("the ", strip[0], " x ", strip[1], " mm strip does not fit inside the tube (", min(bT[0], bS[0]), " mm wide inside): use a narrower strip, or strip_side = outside");
st_in = inside ? strip[1] : 0;                              // depth the strip takes up inside a tube
// what the clips on the front of a tube go round: the tube, an outside strip, the diffuser cover
df_t = 1.0; df_wall = 1.2;
df_gap = (inside ? 0 : strip[1]) + diffuser_gap;
E_strip = [T[0], T[1] + strip[1]];
E_df = [T[0], T[1] + df_gap];
E_t = diffuser ? [tube_clip_w(E_df, df_wall), df_t + TCC() + E_df[1]/2 + tube_clip_back(E_df, df_wall)] : inside ? [T[0], T[1]] : E_strip;
function TCC() = tube_clip_clr();
e_front = diffuser ? T[1]/2 + df_gap + TCC() + df_t : inside ? T[1]/2 : T[1]/2 + strip[1];     // front of that envelope
e_mid = e_front - E_t[1]/2;
// The joint is drawn with its cover at the back (its own frame: back face zb, front face zf). On a wall it is mirrored:
// the closed face lies on the wall, cover and clamp screws look to the front. That face is thick enough for the clips
// and caps to pass between tube and wall.
back_need = max(tube_clip_back(E_t, CLIP_WALL) - e_mid, tube_clip_back(E_strip, CLIP_WALL) - strip[1]/2, diffuser ? tube_clip_back(E_df, df_wall) - df_gap/2 : 0, T[1]/2 + T[3] + CAP_WALL) + 0.3;
zb = -half - jw; zf = on_wall ? max(half + jw, back_need, half + (wall_screw_head_d - wall_screw_d)/2 + 1.2) : half + jw;
z_back = zf;                                                // mounting = wall: from the tubes' middle to the back of joint and box
z_wall = z_back + (on_wall ? max(0, skirting_t) : 0);       // ... and to the wall, behind the skirting board
z_front = on_wall ? half + jw + cov_t : zf;                 // front of the joint in the lamp
W_G = 0.2;                                                  // air round the wires and the rod
rod_ok = !on_wall && stem_rod_d > 0 && stem_rod_d + W_G*2 + (channel ? 0 : wire_d + W_G) <= bS[0] + 0.01 && stem_rod_d + 2*W_G + st_in <= bS[1] + 0.01;
rod = rod_ok ? stem_rod_d : 0;
rod_note = !on_wall && stem_rod_d > 0 && !rod_ok ? str("stem rod left out: ", stem_rod_d, " mm does not fit beside the strip and the wires in the stem (", bS[0], " x ", bS[1], " mm inside)") : "";
wp = wire_d + 0.05;
w_rows = channel ? floor((cable_guide_depth - W_G)/wp) : floor((bS[1] - st_in - 2*W_G)/wp);
w_cols = channel ? floor((cable_guide_width - W_G)/wp) : floor((bS[0] - rod - (rod > 0 ? 2 : 1)*W_G - W_G)/wp);
wires = max(0, min(main_wires, max(0, w_rows)*max(0, w_cols)));
wire_note = wires < main_wires ? str("only ", wires, " of ", main_wires, " wires of ", wire_d, " mm fit ", channel ? "in the cable channel" : on_wall ? "in the stem beside the strip: thinner wires or a bigger stem tube" : "in the stem beside the strip and the rod: thinner wires, no rod, a bigger stem tube or cable_route = channel") : "";
E_S = [S[0], S[1] + (inside ? 0 : strip[1])];               // stem with an outside strip: what a clip goes round
guide_ch = [cable_guide_width, cable_guide_depth];
guide_z = tube_cable_clip_z([S[0], S[1]], guide_ch);        // channel's middle, behind the stem
// wire k's place in the stem's cross-section [across, front]; inside: against the back wall, away from the rod
function wire_pos(k) = channel ? let(r = floor(k/w_cols), c = k%w_cols, nc = min(w_cols, wires)) [(c - (nc - 1)/2)*wp, guide_z + cable_guide_depth/2 - W_G/2 - wire_d/2 - r*wp]
    : let(r = k%w_rows, c = floor(k/w_rows)) [-bS[0]/2 + W_G + wire_d/2 + c*wp, -bS[1]/2 + W_G + wire_d/2 + r*wp];
rod_pos = [bS[0]/2 - W_G - rod/2, -bS[1]/2 + W_G + rod/2];
port_w = cable_guide_width; port_h = cable_guide_depth + 3; // opening for the channel's cables in the joint's cover and the box's lid
arm_d = min(arm_cable_d, bT[0] - 0.4, bT[1] - st_in - 0.4); // bundle in an arm
arm_z = -bT[1]/2 + 0.2 + arm_d/2;
splice = [splice_length, splice_width, splice_height];
splice_ok = norm([splice[0], splice[1]])/2 + 2 <= r_ch && splice[2] + 1 <= 2*half;
splice_note = splice_ok ? "" : str("the ", splice[0], " x ", splice[1], " x ", splice[2], " mm connector block does not fit in the joint's wiring space (", 2*r_ch, " mm wide, ", 2*half, " mm deep): raise joint_space");
splice_z = -half + 0.3 + splice[2]/2;
splice_y = r_ch - norm([splice[0], splice[1]])/2 - 1 > 5 ? (on_wall ? 5 : 3) : 0;
tie_h = 5.4;                                                // zip-tie anchor (lib/cable.scad), 16 x 16 mm
tie_y = -r_ch + 11;
tie_room = 2*half - tie_h - wire_d;                         // the wires pass behind it
tie_on = joint_tie && r_ch >= 20 && tie_room >= 0.5 && splice_y - splice[1]/2 - (tie_y + 8) >= (on_wall || splice_z + splice[2]/2 > half - tie_h ? 0.5 : -100);     // on a wall both sit on the same face

// ---------- electronics box (floor at z = 0) ----------
ef = 3; ew = enclosure_wall; EL = enclosure_length; EW = enclosure_width; EH = enclosure_height;
lid_t = 3; box_top = ef + EH; lid_top = box_top + lid_t;
L_o = EL + 2*ew; W_o = EW + 2*ew;
er = min(enclosure_corner_r, L_o/2 - 1, W_o/2 - 1);
by = on_wall ? z_back - W_o/2 : 0;                          // middle of the box, front to back: on a wall its back touches the wall or the skirting board
cz = max(14, 2*wire_d + 8);                                 // height of the cable space under the stem
z_p = ef + cz + STOP;                                       // the stem stands here
z_t = max(z_p + base_insertion_depth, lid_top + 12);        // top of the tower: a collar above the lid
tw = [pS[0] + 2*tower_wall, pS[1] + 2*tower_wall];
rib = max(0, min(18, EL/2 - tw[0]/2 - 2, EW/2 - tw[1]/2 - 2));
x_div = tw[0]/2 + rib + 2;                                  // the weight chamber starts here
bay = [EL/2 - x_div - ew, EW];                              // its inside size
bay_on = !on_wall && ballast != "none" && bay[0] >= 15;
bay_note = !on_wall && ballast != "none" && !bay_on ? "weight chamber left out: the box is too short beside the stem" : "";
post_in = 5.5; post_r = 4.5;                                // lid screw posts: distance from the inner walls, radius
z_c = ef + max(12, cable_entry_d/2 + 5);                    // power cable's height
el_x = [-EL/2, -tw[0]/2 - rib - 2];                         // room for the electronics: left of the stem
// power cable holes: along the back wall, or on a wall along the left wall from the back corner
entry_p = cable_entry_d + 12;
entry_room = on_wall ? EW - 2*(post_in + post_r + 3) : el_x[1] - el_x[0] - 22;
entry_n = max(0, min(cable_entry_count, floor((entry_room + (on_wall ? 12 : 0))/entry_p)));
entry_x = on_wall ? [for (i=[0:1:entry_n - 1]) EW/2 - post_in - post_r - 3 - max(cable_entry_d/2, 8) - i*entry_p]      // distance in front of the box's middle: along Y
    : [for (i=[0:1:entry_n - 1]) (el_x[0] + 11 + el_x[1])/2 + (i - (entry_n - 1)/2)*entry_p];
module entry_at(e) { translate(on_wall ? [-EL/2, by + e, 0] : [e, EW/2, 0]) rotate(on_wall ? 90 : 0) children(); }     // +Y = out through the wall, y = 0 = the wall's inside
// controller posts: in the middle of the free floor in front of the cable anchors
el_y = on_wall ? (entry_n > 0 ? min(entry_x) - 10 : EW/2 - 4) : EW/2 - 24;
bd_mid = [(el_x[0] + el_x[1])/2, by + (-EW/2 + el_y)/2];
bd_max = [el_x[1] - el_x[0] - 10, el_y + EW/2 - 10];
bd = [board_hole_dx, board_hole_dy];
bd_ask = min(bd) > 0;
bd_ok = bd_ask && bd[0] <= bd_max[0] + 0.01 && bd[1] <= bd_max[1] + 0.01;
bd_note = bd_ask && !bd_ok ? str("controller posts left out: ", bd[0], " x ", bd[1], " mm between the holes, the box has room for ", floor(bd_max[0]), " x ", floor(bd_max[1]), " mm") : "";
entry_note = entry_n < cable_entry_count ? str("only ", entry_n, " of ", cable_entry_count, " cable holes fit in the box's wall") : "";
foot_x = L_o/2 - max(er*0.3, 3) - foot_d/2 - 2; foot_y = W_o/2 - max(er*0.3, 3) - foot_d/2 - 2;

// ---------- where things are ----------
z_joint = z_p + stem_len + r0;                              // height of the burst's centre
rod_len = z_p + stem_len - ef;
burst_lift = view == "exploded" && part == "all" ? 150 : 0;
module burst(dz=0) { translate([0, 0, z_joint + dz]) rotate([90, 0, 0]) children(); }    // burst frame -> lamp
module arm_at(a) { rotate(a) translate([r0, 0, 0]) children(); }                     // tube frame of an arm (starts at the socket's stop)
module stem_at() { rotate(-90) translate([r0, 0, 0]) children(); }                   // tube frame of the stem, running down from the joint
module stem_up() { translate([0, 0, z_p]) rotate([0, -90, 0]) rotate([90, 0, 0]) children(); }   // tube frame of the stem from the box up: +X up, front -Y

sp_seat = [sparkle_clip_len, tube_clip_w(E_t, CLIP_WALL)];
sp_pit = min(T[0], 12);
rise_min = end_cap_style == "none" ? 0 : max(0, pT[1]/2 + CAP_WALL + 0.2 - e_front - TCC());     // the rays pass in front of the end caps
function sp_kind(k) = k == 0 ? [sparkle_style, sparkle_d, sparkle_points, max(rise_min, sparkle_rise)] : [sparkle_b_style, sparkle_b_d, sparkle_b_points, max(rise_min, sparkle_b_rise)];
function sp_reach(k) = max(sparkle_clip_len, e_front + TCC() + sp_kind(k)[3] < z_front + 0.3 ? sp_kind(k)[1] : 0)/2 + 1;   // distance to the joint: a low sparkle stays off it with its rays

// ---------- sparkles: [arm angle, distance from the burst's centre, kind]; the stem is arm -90 ----------
function ends_b(s) = len(s) > 0 && (s[len(s) - 1] == "b" || s[len(s) - 1] == "B");
function sp_parse(s) = [for (g=str_split(s, "/|")) [for (w=str_split(g, ",;")) let(t = str_trim(w), b = ends_b(t), v = str_num(b ? str_sub(t, 0, len(t) - 1) : t)) if (!is_undef(v)) [v, b ? 1 : 0]]];
sp_lay = sp_parse(design[6]);
sp_lay2 = sp_parse(stem_sparkle_layout)[0];
cap_in = end_cap_style == "none" ? 0 : CAP_DEPTH;
function on_range(v, a, b) = max(a, min(b, a + (b - a)*v/100));
sp_want = concat(
    [for (i=[0:n_arms - 1]) for (s=sp_lay[i%len(sp_lay)]) let(lo = R + sp_reach(s[1]), hi = r0 + arms[i][1] - cap_in - sparkle_clip_len/2 - 1)
        if (hi >= lo) [arms[i][0], on_range(s[0], lo, hi), s[1]]],
    [for (s=sp_lay2) let(lo = R_s + sp_reach(s[1]), hi = r0 + stem_len - (z_t - z_p) - sparkle_clip_len/2 - 1) if (hi >= lo) [-90, on_range(100 - s[0], lo, hi), s[1]]]);
function sp_xy(s) = polar(s[1], s[0]);
function sp_clear(s, kept) = len([for (k=kept) if (norm(sp_xy(s) - sp_xy(k)) < (sp_kind(s[2])[1] + sp_kind(k[2])[1])/2 + 1) 1]) == 0
    && len([for (a=arms) if (abs(a[0] - s[0]) > 0.01 && adiff(a[0], s[0]) < 90 && s[1]*cos(adiff(a[0], s[0])) < r0 + a[1] + 5
        && s[1]*sin(adiff(a[0], s[0])) < sp_seat[1]/2 + (sp_kind(s[2])[3] > 6 ? 0 : tube_clip_w(E_t, CLIP_WALL)/2) + 1) 1]) == 0;
function sp_filter(v, i=0, kept=[]) = i >= len(v) ? kept : sp_filter(v, i + 1, sp_clear(v[i], kept) ? concat(kept, [v[i]]) : kept);
sparks = sp_filter(sp_want);
spark_note = len(sparks) < len(sp_want) ? str(len(sp_want) - len(sparks), " of ", len(sp_want), " sparkles left out: they would touch another sparkle or arm (smaller sparkles, or further out)") : "";
sp_n = [for (k=[0, 1]) len([for (s=sparks) if (s[2] == k) 1])];
sp_a = [for (s=sparks) if (s[2] == 0) s]; sp_b = [for (s=sparks) if (s[2] == 1) s];

// ---------- screws into the wall (mounting = wall) ----------
// In every tube: a hole for the screw in the back, a bigger one in front of it for the head and the screwdriver.
W_HEAD = wall_screw_head_d + 0.4;
stem_free = [on_wall && wires > 0 ? wire_pos(wires - 1)[0] + wire_d/2 + W_G : -bS[0]/2, bS[0]/2];     // room beside the wires
hole_y = max(0, (stem_free[0] + stem_free[1])/2);           // the stem's holes stand off the middle, beside the wires
arm_scr_ok = on_wall && W_HEAD <= bT[0]; stem_scr_ok = on_wall && W_HEAD <= stem_free[1] - max(stem_free[0], hole_y*2 - stem_free[1]) + 0.01;
scr_note = on_wall && !(arm_scr_ok && stem_scr_ok) ? str("no screw holes in ", arm_scr_ok ? "" : "the arms", !arm_scr_ok && !stem_scr_ok ? " and " : "", stem_scr_ok ? "" : "the stem", ": a ", wall_screw_head_d, " mm screw head does not fit in the tube", stem_scr_ok ? "" : " beside the wires") : "";
SPC_D = 9;                                                  // spacer between tube and wall
spc_d = max(wall_screw_d + 2.8, min(SPC_D + 4, T[0] - 2.9));     // between the hooks of the clips
function arm_scr(a) = !arm_scr_ok ? [] : let(hi = a[1] - cap_in - 8, lo = insertion_depth + 16, n = max(1, ceil(hi/tube_screw_spacing))) [for (i=[1:n]) if (hi*i/n >= lo) hi*i/n];
// stem: evenly between box and joint, moved down past connectors and sparkles
stem_keep = concat([for (k=[1:1:stem_pieces - 1]) [k*(stem_len + SLEEVE_STOP)/stem_pieces - SLEEVE_STOP/2, stem_insertion_depth + 1 + spc_d/2]],
    [for (s=sparks) if (s[0] == -90) [r0 + stem_len - s[1], (sparkle_clip_len + spc_d)/2 + 1]]);
function keep_off(x, n=0) = let(c = [for (k=stem_keep) if (abs(k[0] - x) < k[1]) k[0] - k[1] - 0.1]) len(c) == 0 || n > 9 ? x : keep_off(min(c), n + 1);
stem_scr = !stem_scr_ok ? [] : let(lo = z_t - z_p, hi = stem_len - stem_insertion_depth, n = ceil((hi - lo)/tube_screw_spacing)) [for (i=[1:1:n - 1]) let(x = keep_off(lo + (hi - lo)*i/n)) if (x >= lo + 12) x];
// joint: through its back, two free places in the wiring space
jr = r_ch - W_HEAD/2 - 1.5;
function j_free(p) = (!splice_ok || max(abs(p[0]) - splice[0]/2, abs(p[1] - splice_y) - splice[1]/2) > W_HEAD/2 + 0.3) && (!tie_on || max(abs(p[0]) - 8, abs(p[1] - tie_y) - 8) > W_HEAD/2 + 0.3);
j_all = [for (a=[0, 180, 20, 160, 45, 135, 90, -30, 210]) let(p = polar(jr, a)) if (j_free(p)) p];
// the first two that do not touch each other
j_two = len(j_all) == 0 ? [] : concat([j_all[0]], [for (p=j_all) if (norm(p - j_all[0]) > W_HEAD + 1) p]);
joint_scr = on_wall ? [for (i=[0:1:min(1, len(j_two) - 1)]) j_two[i]] : [];
j_note = on_wall && len(joint_scr) < 2 ? str("only ", len(joint_scr), " of 2 wall screw holes fit in the joint: raise joint_space, or a smaller connector block or wall_screw_head_d") : "";
// box: two holes in its back wall, just under the lid so a screwdriver reaches them over the front wall
box_scr = on_wall ? let(x = EL/2 - 2*post_in - post_r - W_HEAD/2 - 5) (x > tw[0]/2 + W_HEAD/2 + 5 ? [-x, x] : []) : [];
box_note = on_wall && len(box_scr) == 0 ? "no wall screw holes in the box: too narrow, raise enclosure_length" : "";
box_scr_z = box_top - W_HEAD/2 - 8.5;
spc_n = sum(concat([0], [for (a=arms) len(arm_scr(a))]));
spc_same = abs(S[1] - T[1]) < 0.01;                         // the stem's spacers are as thick as the arms'
scr_n = spc_n + len(stem_scr) + len(joint_scr) + len(box_scr);
WALL_GRIP = 25;                                             // depth of the screws in the wall
wall_scr_len = 5*ceil((z_wall + max(-bT[1]/2, -bS[1]/2, -half, ew + 3 - z_back) + WALL_GRIP - 0.01)/5);     // to buy: next 5 mm

// ---------- clips of the box's lid: two in the front wall, two in the back wall, as far out as there is room ----------
SNP = [12, 10, 1.4, 0.6, 0.3];                               // lib/snap.scad: width, length, thickness, grip, gap
snp_hi = EL/2 - max(0.5, er - ew) - SNP[0]/2 - 1.5;         // on the straight part of the wall
snp_div = bay_on ? [[x_div + ew/2, ew/2]] : [];             // what is in the way: [middle, half width]
snp_back = concat(snp_div, on_wall ? concat([[0, tw[0]/2 + rib]], [for (x=box_scr) [x, W_HEAD/2 + 5]]) : [for (e=entry_x) [e, cable_entry_d/2 + 3]]);
function snp_find(sd, avoid) = let(v = [for (x=[snp_hi:-1:SNP[0]/2 + 4]) if (len([for (o=avoid) if (abs(sd*x - o[0]) < o[1] + SNP[0]/2 + 1.5) 1]) == 0) sd*x]) len(v) > 0 ? [v[0]] : [];
snp_f = concat(snp_find(-1, snp_div), snp_find(1, snp_div)); snp_b = concat(snp_find(-1, snp_back), snp_find(1, snp_back));
clip_on = lid_fixing == "clip" && len(snp_f) + len(snp_b) == 4 && ew - snap_groove_d(SNP) > 0.79;
clip_note = lid_fixing == "clip" && !clip_on ? "lid_fixing changed to screw: no room for four clips in the box's walls (longer box, smaller corner radius or fewer cable holes)" : "";
module at_snaps() {
    for (x=snp_b) translate([x, by + EW/2, box_top]) children();
    for (x=snp_f) translate([x, by - EW/2, box_top]) mirror([0, 1, 0]) children();
}

// ---------- screws that hold the tubes ----------
arm_scr_x = insertion_depth*0.62;                           // from the socket's stop
stem_scr_x = [0.35*stem_insertion_depth, 0.8*stem_insertion_depth];
tower_scr_x = [for (x=[z_t - z_p - 6, if (!on_wall) min((z_t - z_p)/3, z_t - z_p - 14)]) if (x > 0) x];     // from the box's stop; on a wall only above the lid
// length for a printed wall w: clamp (grub screw) = across the play and 1 mm more, through (countersunk) = 0.5 mm past the tube's wall
function tube_scr_len(w) = let(need = tube_retention == "through screw" ? w + T[3] + T[2] + 0.5 : w + 2*T[3] + 1, v = [for (l=[4, 5, 6, 8, 10, 12, 16, 20]) if (l >= need - 0.01) l]) len(v) > 0 ? v[0] : 20;
tube_scr_n = [n_arms + len(stem_scr_x) + (on_wall ? 0 : 2*(stem_pieces - 1)), len(tower_scr_x)];              // in joint and connectors, in the box
tube_scr_txt = str(tube_scr_n[0], " x M", screw_d, " x ", tube_scr_len(jw), " (joint", stem_pieces > 1 && !on_wall ? ", connectors" : "", "), ", tube_scr_n[1], " x M", screw_d, " x ", tube_scr_len(tower_wall), " (box)");

// ---------- weight, balance, stiffness (estimates) ----------
PETG = 1.27e-6; G = 9.81;                                   // kg/mm3
m_strip = 0.020;                                            // kg per metre of strip
m_arms = sum([for (a=arms) a[1]])/1000*(tube_kg_m(T, tube_material) + m_strip);
z_arms = z_joint + sum([for (a=arms) a[1]*(r0 + a[1]/2)*sin(a[0])])/max(1, sum([for (a=arms) a[1]]));
x_arms = sum([for (a=arms) a[1]*(r0 + a[1]/2)*cos(a[0])])/max(1, sum([for (a=arms) a[1]]));
m_joint = 0.62*PI*R*R*(zf - zb)*0.5*PETG + 0.05;            // with the wiring
m_spark = sum([for (s=sparks) 0.0045*pow(sp_kind(s[2])[1]/40, 2) + 0.002]);
m_head = m_arms + m_joint + m_spark;
m_stem = stem_len/1000*(tube_kg_m(S, tube_material) + m_strip + (rod > 0 ? tube_rod_kg_m(rod, stem_rod_material) : 0) + 0.02);
m_box = (2*L_o*W_o*3 + 2*(L_o + W_o)*EH*ew + 20000)*PETG*0.85 + 0.15;      // with the electronics
m_ballast = bay_on ? bay[0]*bay[1]*(EH - 6)*0.85*(ballast == "steel" ? 4.6e-6 : 1.6e-6) : 0;
m_all = m_head + m_stem + m_box + m_ballast;
z_com = (m_head*z_arms + m_stem*(z_p + stem_len/2) + (m_box + m_ballast)*(ef + EH*0.4))/m_all;
x_com = (m_arms*x_arms + m_ballast*(x_div + ew + bay[0]/2))/m_all;
tip_angle = atan(min(foot_y, foot_x - abs(x_com))/z_com);   // the lamp falls when the floor tilts by this much
tip_note = !on_wall && tip_angle < 10 ? str("the lamp tips over at ", round(tip_angle*10)/10, " degrees (aim for 10 or more): bigger box, steel ballast, shorter stem or a wall support") : "";
stem_ei = tube_ei(S, tube_material) + (rod > 0 ? tube_rod_ei(rod, stem_rod_material) : 0);
L_free = stem_len - (z_t - z_p) + R_s;
stem_safety = tube_pole_load(stem_ei, L_free)/((m_head + m_stem/3)*G);
stem_note = !on_wall && stem_safety < 4 && a_type == "none" ? str("the stem is too soft: it carries only ", round(stem_safety*10)/10, " x the weight on it before it buckles (aim for 4 or more), and it will sway. Use a stem rod, a bigger or aluminium stem tube, or a shorter stem") : "";
droop = max([for (a=arms) let(L = a[1] - insertion_depth, q = (tube_kg_m(T, tube_material) + m_strip)*G/1000, P = 0.01*G) (q*pow(L, 4)/8 + P*pow(L, 3)/3)*abs(cos(a[0]))/tube_ei(T, tube_material)]);
led_n = floor((stem_len + sum([for (a=arms) a[1]]) - (on_wall ? n_arms*insertion_depth + z_t - z_p + stem_insertion_depth : 0))/1000*leds_per_m);

// ---------- tables ----------
all_caps = end_cap_style == "none" ? 0 : n_arms;
connector_n = stem_pieces - 1;
guide_n = channel ? max(1, floor((stem_len - (z_t - z_p) - stem_insertion_depth - 60)/cable_guide_pitch) + 1) : 0;
df_arms = [for (a=arms) if (diffuser && df_piece(a[1]) >= 20) a];
df_n = len(df_arms);
a0 = arms[0][0];
spc_more = on_wall ? (skirting_t > 0 ? max(0, len(joint_scr) - 1) : 0) + max(0, spc_n - 1) + max(0, len(stem_scr) - (spc_same && spc_n > 0 ? 0 : 1)) : 0;
more_n = spc_more + max(0, all_caps - 1) + max(0, connector_n - 1) + max(0, guide_n - 1) + max(0, df_n - 1);    // copies drawn beside the first one
parts = [
  ["enclosure", "Electronics box", "PETG", [0, 0, -60], COL_GREY_DARK, "print=x0"],
  ["enclosure_lid", "Box lid", "PETG", [0, 0, 40], COL_GREY, "print=x180"],
  ["joint", "Radial joint", "PETG, closed face down; solid walls (4 perimeters)", [0, -40, 60], COL_GREY_DARK, on_wall ? "print=x270" : "print=x90"],
  ["joint_cover", "Joint cover", "PETG", [0, on_wall ? -70 : 70, 60], COL_GREY, on_wall ? "print=x90" : "print=x270"],
  ["sparkle_a", "Sparkle, first kind", "clear or translucent PETG, 100 % infill, front face down", [0, -90, 60], COL_PETAL, "print=x90", str("qty=", max(1, sp_n[0]))],
  ["sparkle_b", "Sparkle, second kind", "clear or translucent PETG, 100 % infill, front face down", [0, -90, 60], COL_GOLD, "print=x90", str("qty=", max(1, sp_n[1]))],
  ["end_cap", "Arm end cap", "translucent PETG", [60, 0, 60], COL_CLEAR, str("print=y", all_caps == 0 ? 90 : end_cap_style == "point" ? a0 + 270 : a0 + 90), str("qty=", max(1, all_caps))],
  ["connector", "Straight tube connector", "PETG", [0, 0, 0], COL_GREY_DARK, connector_n > 0 ? "print=x90" : "print=x0", str("qty=", max(1, connector_n))],
  ["cable_guide", "Cable channel clip", "PETG, standing on its end", [0, 0, 0], COL_BRASS, channel ? "print=x0" : "print=y90", str("qty=", max(1, guide_n))],
  ["strip_clip", "LED strip clip", "translucent PETG", [0, 0, 0], COL_CLEAR, "print=y90"],
  ["diffuser_cover", "Diffuser cover", "translucent PETG, front face down", [0, 0, 0], COL_CLEAR, df_n > 0 ? "print=x90" : "print=x180", str("qty=", max(1, df_n))],
  ["grommet", "Power cable grommet", "TPU (soft: it opens at its slit to let the cable in)", [0, 40, -60], COL_INK, entry_n > 0 ? (on_wall ? "print=y270" : "print=x270") : "print=x0", str("qty=", max(1, entry_n))],
  if (on_wall || all) ["wall_spacer", "Wall spacer", "PETG", [0, 60, 60], COL_BRASS, on_wall ? "print=x270" : "print=x0", str("qty=", max(1, spc_n + (spc_same ? len(stem_scr) : 0)))],
  if (on_wall && !spc_same || all) ["wall_spacer_stem", "Wall spacer for a stem of another size", "PETG", [0, 60, 60], COL_BRASS, on_wall && !spc_same ? "print=x270" : "print=x0", str("qty=", max(1, len(stem_scr)))],
  ["fit_test", "Tube fit test", "PETG: print this first", [0, 0, 0], COL_SAGE, "print=x0"],
  each a_type == "none" && !all ? [] : attach_rows(a_type, len(a_x), attach_joint, pull=[0, 90, 60], frame="back", opts=a_opts),
  ["hw_tubes", "Tubes, cut to length (see the CUT LIST in the render log)", "bought", [0, 0, 60], COL_WHITE, str("pieces=", n_arms + stem_pieces)],
  ["hw_strip", "LED strips", "bought", [0, -60, 60], COL_PETAL, str("pieces=", n_arms + 1)],
  if (on_wall && skirting_t > 0 || all) ["wall_spacer_joint", "Wall spacer behind the joint (skirting board)", "PETG", [0, 60, 60], COL_BRASS, on_wall && skirting_t > 0 && len(joint_scr) > 0 ? "print=x270" : "print=x0", str("qty=", max(1, len(joint_scr)))],
  if (on_wall && tube_retention != "none" || all) ["hw_clamps", str(tube_retention == "through screw" ? "Tube screws, countersunk: " : "Tube screws, grub: ", tube_scr_txt), "bought", [0, 0, 0], COL_SILVER, str("pieces=", on_wall ? tube_scr_n[0] + tube_scr_n[1] : 0)],
  if (on_wall || all) ["hw_screws", str("Wall screws ", wall_screw_d, " x ", wall_scr_len, " mm, countersunk"), "bought", [0, 0, 0], COL_SILVER, str("pieces=", scr_n)],
  if (rod > 0 || all) ["hw_rod", str("Stem rod ", rod, " x ", round(rod_len), " mm, ", stem_rod_material), "bought", [0, 0, 20], COL_SILVER],
  ["hw_cable", "Wires and connector block (route)", "bought", [0, 0, 60], "#d0452b"],
  if (sp_n[0] > 1 || all) ["hw_more_a", "Further sparkles, first kind (preview: print the part more often)", "printed", [0, -90, 60], COL_PETAL, str("pieces=", sp_n[0] - 1)],
  if (sp_n[1] > 1 || all) ["hw_more_b", "Further sparkles, second kind (preview)", "printed", [0, -90, 60], COL_GOLD, str("pieces=", sp_n[1] - 1)],
  if (more_n > 0 || all) ["hw_more", "Further caps, covers, connectors and cable clips (preview)", "printed", [0, -90, 60], COL_CLEAR, str("pieces=", more_n)]
];
checks = concat(
  [["hw_tubes", "joint", ">=", 0], ["hw_tubes", "enclosure", ">=", 0], ["hw_tubes", "enclosure_lid", ">=", 0.1], ["hw_tubes", "joint_cover", ">=", 0.5],
   ["enclosure_lid", "enclosure", ">=", 0], ["joint_cover", "joint", ">=", 0], ["hw_cable", "enclosure", ">=", 0], ["hw_cable", "enclosure_lid", ">=", 0],
   ["hw_cable", "joint_cover", ">=", 0], ["hw_cable", "joint", ">=", 0], ["hw_cable", "hw_tubes", ">=", 0], ["hw_cable", "hw_strip", ">=", 0]],
  rod > 0 ? [["hw_rod", "hw_tubes", ">=", 0.1], ["hw_rod", "enclosure", ">=", 0], ["hw_rod", "hw_cable", ">=", 0], ["hw_rod", "hw_strip", ">=", 0]] : [],
  sp_n[0] > 0 ? [["sparkle_a", "hw_tubes", ">=", 0], ["sparkle_a", "joint", ">=", 0.5]] : [],
  sp_n[1] > 0 ? [["sparkle_b", "hw_tubes", ">=", 0], ["sparkle_b", "joint", ">=", 0.5]] : [],
  all_caps > 0 ? [["end_cap", "hw_tubes", ">=", 0]] : [],
  on_wall && tube_retention != "none" ? [["hw_clamps", "hw_strip", ">=", 0]] : [],
  scr_n > 0 ? [for (p=["hw_cable", "hw_strip", "hw_tubes", "joint", "enclosure", "joint_cover"]) ["hw_screws", p, ">=", 0]] : [],
  a_type == "none" ? [] : [["attach", "joint_cover", "clear"]]);
report = [["arms", n_arms], ["arms asked for", n_in], ["smallest angle between arms", n_arms > 1 ? min([for (i=[1:1:n_arms - 1]) arms[i][0] - arms[i - 1][0]]) : 0],
  ["joint diameter", 2*R], ["wiring space diameter", 2*r_ch], ["joint thickness", zf - zb],
  ["lamp height", max(z_joint + R, max([for (a=arms) z_joint + (r0 + a[1])*sin(a[0])]))], ["burst width", max([for (a=arms) (r0 + a[1])*cos(a[0])]) - min([for (a=arms) (r0 + a[1])*cos(a[0])])],
  ["box outside length", L_o], ["box outside width", W_o], ["stem socket depth in the box", z_t - z_p],
  ["LEDs", led_n], ["wires that fit", wires], ["strip fits", strip_ok ? 1 : 0], ["stem rod", rod],
  ["head weight kg", m_head], ["lamp weight kg", m_all], ["ballast kg", m_ballast], if (!on_wall) ["tips over at degrees", tip_angle], if (!on_wall) ["stem buckling safety", stem_safety], if (!on_wall) ["droop at the arm tips", droop],
  ["lid clips", clip_on ? 4 : 0], ["lid clip strain %", 100*snap_strain(SNP)], ["wall screws", scr_n], ["tube middle to the wall", on_wall ? z_wall : 0],
  ["sparkles fitted", len(sparks)], ["sparkles asked for", len(sp_want)], ["sparkle clip strain %", 100*tube_clip_strain(E_t, CLIP_WALL)], ["wall plates", a_type == "none" ? 0 : len(a_x)]];

// print settings (docs/printing.md); boxes in the lamp's frame. Calculated starting values, nothing printed yet
wide = max(pT[0], pS[0]) > 20.5;                            // sockets lie flat: their ceilings bridge up to 20 mm on their own
stem_box = [pS[0]/2 + jw, z_joint - R_s];
print_settings = [
  ["fit_test", "group=Fit test"],                                                                // print first, in the joint's filament
  ["fit_test joint connector", str("color=", COL_GREY_DARK), "wall_loops=4"],                    // 3 mm walls become solid, the clamp screws cut into lines
  ["cable_guide wall_spacer wall_spacer_stem wall_spacer_joint", str("color=", COL_GREY_DARK), "wall_loops=4"],    // hidden behind the tubes: the joint's filament and plate
  if (skirting_t > 20) ["wall_spacer wall_spacer_stem wall_spacer_joint", "brim_type=outer_only", "brim_width=5"],     // tall pins on a 9 mm foot
  // clear: solid, lines all one way (fewer air gaps that scatter), slow; 2 loops fill the clip legs. One filament, one plate
  ["sparkle_a sparkle_b", str("color=", COL_CLEAR), "wall_loops=2", "sparse_infill_density=100%", "sparse_infill_pattern=alignedrectilinear", "outer_wall_speed=50", "inner_wall_speed=50", "sparse_infill_speed=50", "internal_solid_infill_speed=50", "top_surface_speed=50"],
  ["grommet", "filament=TPU", "wall_loops=4"],                                                   // 5 % strain when the cable goes in: too much for PETG
  ["enclosure", "modify", [-tw[0]/2, -tw[1]/2, ef], [tw[0], tw[1] + (on_wall ? max(0, z_back - tw[1]/2) : 0), z_t - ef], "sparse_infill_density=100%"],    // the stem's tower: solid
  for (x=box_scr) ["enclosure", "modify", [x - W_HEAD/2 - 5, z_back - ew - 3, box_scr_z - W_HEAD/2 - 5], [W_HEAD + 10, ew + 3, W_HEAD + 10], "sparse_infill_density=100%"],     // wall screws
  ["joint", "modify", [-stem_box[0], zb, stem_box[1]], [2*stem_box[0], zf - zb, R_s - r_ch], "sparse_infill_density=100%"],       // the stem's socket holds the whole burst
  for (p=joint_scr) ["joint", "modify", [p[0] - W_HEAD, half, z_joint + p[1] - W_HEAD], [2*W_HEAD, zf - half, 2*W_HEAD], "sparse_infill_density=100%"],        // wall screws
  if (wide) [str("joint connector fit_test", end_cap_style == "point" ? " end_cap" : ""), "enable_support=1", "support_type=normal(auto)", "support_top_z_distance=0.2"],    // pulls out of the open sockets
  if (wide && tie_on) ["joint", "block", [-9, on_wall ? half - tie_h - 1 : -half, z_joint + tie_y - 9], [18, tie_h + 1, 18]],                   // ... but not under the zip-tie anchor
  if (bS[0] > 20) ["enclosure", "enable_support=1", "support_type=normal(manual)", "support_top_z_distance=0.2"],                               // same for the wire openings under a wide stem
  if (bS[0] > 20) ["enclosure", "enforce", [-tw[0]/2, -tw[1]/2, ef + cz - 1.3], [tw[0], tw[1], 0.6]],
  // a plate on the joint's cover: solid round the sockets, support under their 30 to 60 mm ceilings only
  if (a_type != "none") ["joint_cover", "wall_loops=6", "sparse_infill_density=40%", "enable_support=1", "support_type=normal(manual)", "support_top_z_distance=0.2", "support_on_build_plate_only=1"],
  if (a_type != "none") for (x=a_x) let(d = attach_dims(a_size)) ["joint_cover", "enforce", [x - d[0]/2 + 2, cov_t - zb - attach_depth() - 0.4, z_joint + a_y - d[1]/2 + 2], [d[0] - 4, 0.6, d[1] - 4]],
  each attach_print(a_type, attach_joint, a_opts, colour=COL_GREY_DARK),
  // parts these settings do not need
  for (p=[[inside, "strip_clip"], [!channel, "cable_guide"], [connector_n < 1, "connector"], [df_n < 1, "diffuser_cover"], [entry_n < 1, "grommet"],
          [all_caps < 1, "end_cap"], [sp_n[0] < 1, "sparkle_a"], [sp_n[1] < 1, "sparkle_b"]]) if (p[0]) [p[1], "skip=1"]
];

// settings cheatsheet (tools/make_cheatsheet.py)
cheatsheet_views = [["front", "From the front", "front", ""], ["cut", "Joint", "front", "part = 'joint'"], ["box", "Electronics box from above, lid off", "top", "part = 'enclosure'"]];
cheatsheet = [
  ["front", "radial_arm_lengths (tube)", polar(r0, a0) + [0, z_joint], polar(r0 + arms[0][1], a0) + [0, z_joint], [0, -18]],
  ["front", "radial_burst_angle / radial_arm_angles", polar(R + 60, a0) + [0, z_joint], polar(R + 60, arms[n_arms - 1][0]) + [0, z_joint], [0, 90]],
  ["front", "vertical_stem_length", [-40, z_p], [-40, z_p + stem_len]],
  ["front", "sparkle_d", len(sp_a) > 0 ? sp_xy(sp_a[0]) + [0, z_joint] : [0, z_joint], len(sp_a) > 0 ? sp_xy(sp_a[0]) + [0, z_joint] : [0, z_joint], [-10, -40]],
  ["front", "enclosure_length", [-EL/2, -12], [EL/2, -12]],
  ["cut", "joint_diameter", [-R, z_joint - pT[0]/2 - jw - 4], [R, z_joint - pT[0]/2 - jw - 4], [90, -14]],
  ["cut", "insertion_depth", polar(r0, a0) + [0, z_joint], polar(R, a0) + [0, z_joint]],
  ["cut", "stem_insertion_depth", [0, z_joint - R_s], [0, z_joint - r0]],
  ["cut", "joint_wall_thickness", [R - 4, z_joint - pT[0]/2 - jw/2], [R - 4, z_joint - pT[0]/2 - jw/2], [30, -30]],
  ["box", "enclosure_width", [-EL/2 - 12, by - EW/2], [-EL/2 - 12, by + EW/2]],
  ["box", "enclosure_length", [-EL/2, by - EW/2 - 12], [EL/2, by - EW/2 - 12]],
  ["box", "board_hole_dx", bd_mid + [-bd[0]/2, -bd[1]/2], bd_mid + [bd[0]/2, -bd[1]/2], [0, -14]],
  ["box", "board_hole_dy", bd_mid + [-bd[0]/2, -bd[1]/2], bd_mid + [-bd[0]/2, bd[1]/2]],
  ["box", "tower_wall", [tw[0]/2 - 2, 0], [tw[0]/2 - 2, 0], [40, 40]],
  if (bay_on) ["box", "ballast (weight chamber)", [x_div + bay[0]/2, 0], [x_div + bay[0]/2, 0], [0, -60]],
  if (entry_n > 0) let(p = on_wall ? [-EL/2, by + entry_x[0]] : [entry_x[0], EW/2]) ["box", "cable_entry_d", p, p, [0, 24]],
  if (len(stem_scr) > 1) ["front", "tube_screw_spacing", [40, z_p + stem_scr[0]], [40, z_p + stem_scr[1]]]
];

// ---------- radial joint (burst frame) ----------
module finger_2d(a, len, w) { rotate(a) translate([0, -w/2]) square([len, w]); }
module joint_2d() {
    wf = pT[0] + 2*jw;
    offset(r=1.5, $fn=32) offset(delta=-1.5) offset(r=-4) offset(r=4) {       // hollows filled with r = 4, corners rounded
        circle(r=r0 + jw, $fn=128);
        if (joint_style == "star") circle(r=r0 + insertion_depth*0.35, $fn=128);
        for (i=[0:n_arms - 1]) {
            finger_2d(arms[i][0], R, wf);
            if (joint_style == "solid" && i > 0 && arms[i][0] - arms[i - 1][0] <= 100) hull() { finger_2d(arms[i - 1][0], R, wf); finger_2d(arms[i][0], R, wf); }
        }
        finger_2d(-90, R_s, pS[0] + 2*jw);
        for (s=cover_scr) hull() { rotate(s[0]) translate([s[1], 0]) circle(r=4.6); circle(r=5); }
    }
}
// the wiring space is round: a wide tube's window needs this much more to clear the wall at its corners
module window_through(b) {
    w = b[0] + 2; l = r_ch - sqrt(max(0, r_ch*r_ch - w*w/4)) + 0.5;
    translate([-STOP - l, 0, 0]) tube_along(l + 0.01) square([w, b[1] + 2], center=true);
}
module joint() { if (on_wall) mirror([0, 0, 1]) joint_raw(); else joint_raw(); }
module joint_cover() { if (on_wall) mirror([0, 0, 1]) joint_cover_raw(); else joint_cover_raw(); }
module joint_raw() {
    difference() {
        translate([0, 0, zb]) chamfer_extrude_steps(zf - zb, 1) joint_2d();
        translate([0, 0, zb - 1]) cylinder(r=r_ch, h=jw + 2*half + 1, $fn=128);                  // wiring space, open at the back
        for (a=arms) arm_at(a[0]) { tube_pocket(T, insertion_depth, STOP); window_through(bT); retain(T, arm_scr_x, half + jw - pT[1]/2); }
        stem_at() { tube_pocket(S, stem_insertion_depth, STOP); window_through(bS); for (x=stem_scr_x) retain(S, x, half + jw - pS[1]/2); }
        for (s=cover_scr) rotate(s[0]) translate([s[1], 0, zb - 1]) cylinder(d=pin_hole_d(mounting_hole_diameter, "tap"), h=min(12, zf - zb - 2) + 1, $fn=24);
        for (p=joint_scr) translate([p[0], p[1], half]) mirror([0, 0, 1]) translate([0, 0, -(zf - half)]) csk_hole(zf - half, wall_screw_d + 0.5, W_HEAD, min(zf - half - 1, (W_HEAD - wall_screw_d - 0.5)/2));
    }
    if (tie_on) translate([0, tie_y, half + 0.01]) rotate([180, 0, 90]) tie_mount(3.6);
}
module retain(TT, x, wall) { tube_retain_cut(TT, tube_retention, x, wall, screw_d, screw_head_d + 0.4); }
port_y = -(r_ch - port_h/2 - 2);                            // the channel's cables enter the joint here
module joint_cover_raw() {
    translate([0, 0, zb - cov_t]) difference() {
        union() {
            // outer face (the wall side) chamfered, flat towards the joint
            intersection() {
                chamfer_extrude_steps(cov_t + 1, 0.8) cover_2d();
                translate([-R - 5, -R - 5, 0]) cube([2*R + 10, 2*R + 10, cov_t]);
            }
            translate([0, 0, cov_t - 0.01]) difference() {                      // rim that centres it
                cylinder(r=r_ch - 0.3, h=2, $fn=128);
                translate([0, 0, -1]) cylinder(r=r_ch - 2.3, h=4, $fn=128);
                if (channel) translate([-port_w/2 - 1, -r_ch - 1, 0]) cube([port_w + 2, port_h + 4, 3]);
            }
        }
        for (s=cover_scr) rotate(s[0]) translate([s[1], 0, cov_t]) mirror([0, 0, 1]) csk_hole(cov_t, mounting_hole_diameter + 0.4, 2*mounting_hole_diameter + 0.6, mounting_hole_diameter/2 + 0.1);
        attach_sockets(a_type, a_size, a_x, a_y);
        if (channel) port_cut(port_y, cov_t);
    }
}
module cover_2d() {
    offset(r=-3) offset(r=3) {
        circle(r=r_cov, $fn=128);
        for (s=cover_scr) rotate(s[0]) { translate([s[1], 0]) circle(r=4.4); translate([0, -3.5]) square([s[1], 7]); }
    }
}
// rounded opening for the channel's cables through a plate from z = 0 to t, edges flared
module port_cut(y, t) {
    module o(g) { translate([0, y]) offset(r=1.5 + g, $fn=24) square([port_w - 3, port_h - 3], center=true); }
    translate([0, 0, -1]) linear_extrude(t + 2) o(0);
    for (z=[0, t]) hull() { translate([0, 0, z - 0.02]) linear_extrude(0.04) o(0.8); translate([0, 0, z == 0 ? 0.8 : t - 0.8]) linear_extrude(0.01) o(0); }
}

// ---------- electronics box ----------
module box_2d(g=0) { translate([0, by]) offset(r=er - g) square([L_o - 2*er, W_o - 2*er], center=true); }
module box_in_2d() { translate([0, by]) offset(r=max(0.5, er - ew)) square([EL - 2*max(0.5, er - ew), EW - 2*max(0.5, er - ew)], center=true); }
post_xy = [for (sx=[-1, 1], sy=[-1, 1]) [sx*(EL/2 - post_in), by + sy*(EW/2 - post_in)]];
module tower_ribs() {
    h = min(EH - 6, z_p + 8);
    if (rib > 3) for (sx=[-1, 1], sy=[-1, 1]) {
        translate([sx*(tw[0]/2 - 0.5), sy*(tw[1]/2 - 1.5), 0]) rotate([90, 0, 0]) translate([0, 0, -1.5]) linear_extrude(3) scale([sx, 1]) polygon([[0, 1], [rib, 1], [rib, ef + 2], [0, ef + h]]);
        translate([sx*(tw[0]/2 - 1.5), sy*(tw[1]/2 - 0.5), 0]) rotate([90, 0, 90]) translate([0, 0, -1.5]) linear_extrude(3) scale([sy, 1]) polygon([[0, 1], [rib, 1], [rib, ef + 2], [0, ef + h]]);
    }
}
module enclosure() {
    difference() {
        union() {
            difference() {
                chamfer_extrude(box_top, 0.8, 0) box_2d();
                translate([0, 0, ef]) linear_extrude(EH + 1) box_in_2d();
            }
            intersection() {                                                         // posts, ribs, divider: inside the walls
                union() {
                    if (!clip_on) for (p=post_xy) translate([p[0], p[1], 1]) cylinder(r=post_r, h=box_top - 1);
                    tower_ribs();
                    if (bay_on) translate([x_div, by - EW/2 - 1, 1]) cube([ew, EW + 2, box_top - 5]);
                }
                translate([0, 0, 0.9]) linear_extrude(box_top) offset(delta=ew/2) box_in_2d();
            }
            translate([0, 0, 1]) linear_extrude(z_t - 2) tower_2d();
            translate([0, 0, z_t - 1.01]) hull() { linear_extrude(0.01) tower_2d(); translate([0, 0, 1]) linear_extrude(0.01) offset(delta=-1) tower_2d(); }
            if (bd_ok) for (sx=[-1, 1], sy=[-1, 1]) translate([bd_mid[0] + sx*bd[0]/2, bd_mid[1] + sy*bd[1]/2, 1]) cylinder(d=8, h=ef - 1 + board_standoff);
            for (e=entry_x) entry_at(e) translate([0, -14, ef - 0.01]) rotate(90) tie_mount(3.6);
            for (x=box_scr) translate([x, z_back - ew + 0.01, box_scr_z]) rotate([90, 0, 0]) cylinder(r1=W_HEAD/2 + 5, r2=W_HEAD/2 + 2, h=3);
        }
        // stem: socket, wire space under it, windows to all four sides
        translate([0, 0, z_p]) stem_frame() {
            tube_pocket(S, z_t - z_p, STOP, past=2);
            for (x=tower_scr_x) mirror([0, 0, on_wall ? 1 : 0]) retain(S, x, tower_wall);     // on a wall: from the front, above the lid
        }
        translate([-bS[0]/2, -bS[1]/2, ef]) cube([bS[0], bS[1], cz + 0.5]);
        translate([-tw[0], -bS[1]/2, ef]) cube([2*tw[0], bS[1], cz - 1]);
        translate([-bS[0]/2, -tw[1], ef]) cube([bS[0], on_wall ? tw[1] + bS[1]/2 : 2*tw[1], cz - 1]);
        if (clip_on) {
            at_snaps() snap_groove(SNP);
            translate([-7, by - W_o/2 - 1, box_top - 1.6]) cube([14, 1 + ew*0.6, 3]);      // notch to lever the lid open
        } else for (p=post_xy) translate([p[0], p[1], box_top - 12]) cylinder(d=pin_hole_d(mounting_hole_diameter, "tap"), h=13, $fn=24);
        if (bd_ok) for (sx=[-1, 1], sy=[-1, 1]) translate([bd_mid[0] + sx*bd[0]/2, bd_mid[1] + sy*bd[1]/2, 1.2]) cylinder(d=pin_hole_d(3, "tap"), h=ef + board_standoff, $fn=24);
        for (e=entry_x) entry_at(e) translate([0, -1, z_c]) rotate([-90, 0, 0]) cylinder(d=cable_entry_d, h=ew + 2);
        for (x=box_scr) translate([x, z_back, box_scr_z]) rotate([90, 0, 0]) csk_hole(ew + 3, wall_screw_d + 0.5, W_HEAD, min(ew + 2, (W_HEAD - wall_screw_d - 0.5)/2));
        if (vent_slots) vents();
        if (foot_d > 0) for (sx=[-1, 1], sy=[-1, 1]) translate([sx*foot_x, by + sy*foot_y, -1]) cylinder(d=foot_d + 0.6, h=2);
    }
    if (rod > 0) translate([rod_pos[0], -rod_pos[1], 0]) difference() {              // cup that holds the foot of the stem rod
        intersection() {
            translate([0, 0, 1]) cylinder(d=rod + 3.6, h=ef + 1.5);
            translate([-rod_pos[0] - bS[0]/2 - 1, rod_pos[1] - bS[1]/2 - 1, 0]) cube([bS[0] + 2, bS[1] + 2, 20]);
        }
        translate([0, 0, ef]) cylinder(d=rod + 0.3, h=10);
    }
}
module tower_2d() {
    intersection() {
        union() { offset(r=2, $fn=32) square(tw - [4, 4], center=true); if (on_wall) translate([-tw[0]/2, 0]) square([tw[0], z_back - 0.05]); }     // a hair inside the back face: faces exactly in line leave open edges
        if (on_wall) translate([-tw[0], -tw[1]]) square([2*tw[0], tw[1] + z_back - 0.05]); else square(3*tw, center=true);
    }
}
module stem_frame() { rotate([0, -90, 0]) rotate([90, 0, 0]) children(); }           // tube frame standing up: +X up, front -Y, back +Y
module vents() {
    z0 = ef + 8; h = EH - 18; sw = 2.4; sp = 6;
    if (h >= 6) {
        ny = floor((EW - 2*(post_in + post_r + 4))/sp);
        for (sx=on_wall ? [-1, 1] : [-1], i=[0:1:ny - 1]) let(y = (i - (ny - 1)/2)*sp)
            if (!on_wall || sx > 0 || len([for (e=entry_x) if (abs(e - y) < cable_entry_d/2 + 5) 1]) == 0) translate([sx*(L_o/2 - ew/2) - ew/2 - 1, by + y - sw/2, z0]) cube([ew + 2, sw, h]);
        xa = -EL/2 + post_in + post_r + 4; xb = -tw[0]/2 - rib; nx = floor((xb - xa)/sp);
        if (!on_wall) for (i=[0:1:nx - 1]) let(x = xa + (i + 0.5)*sp) if (len([for (e=entry_x) if (abs(e - x) < cable_entry_d/2 + 5) 1]) == 0 && (!clip_on || min([for (b=snp_b) abs(b - x)]) > SNP[0]/2 + 3))
            translate([x - sw/2, W_o/2 - ew - 1, z0]) cube([sw, ew + 2, h]);
    }
}
lid_port_y = tw[1]/2 + port_h/2 + 3;
module enclosure_lid() {
    translate([0, 0, box_top]) difference() {
        union() {
            chamfer_extrude(lid_t, 0, 1) box_2d();
            difference() {                                                           // lip inside the walls
                translate([0, 0, -3]) linear_extrude(3.01) difference() { offset(delta=-0.3) box_in_2d(); offset(delta=-1.9) box_in_2d(); }
                if (clip_on) translate([0, 0, -box_top]) at_snaps() translate([-SNP[0]/2 - 1, -5, -4]) cube([SNP[0] + 2, 5, 4]);
                else for (p=post_xy) translate([p[0], p[1], -4]) cylinder(r=post_r + 0.4, h=4);
            }
            if (clip_on) translate([0, 0, -box_top]) at_snaps() snap_tab(SNP);
        }
        translate([0, 0, -5]) linear_extrude(lid_t + 10) { offset(delta=0.4) tower_2d(); if (on_wall) translate([-tw[0]/2 - 0.4, 0]) square([tw[0] + 0.8, z_back + 1]); }     // on a wall: a slot, so the lid lifts off with the stem in place
        if (!clip_on) for (p=post_xy) translate([p[0], p[1], 0]) csk_hole(lid_t, mounting_hole_diameter + 0.4, 2*mounting_hole_diameter + 0.6, mounting_hole_diameter/2 + 0.1);
        if (channel) port_cut(lid_port_y, lid_t);
    }
}

// ---------- clip-on parts (tube frame: on a tube along +X, front +Z) ----------
module sparkle(kind) {
    k = sp_kind(kind);
    translate([0, 0, e_mid]) tube_clip(E_t, sparkle_clip_len, CLIP_WALL, 1);
    translate([0, 0, e_front + TCC()]) rotate(-90) spark(k[0], k[1], k[2], sparkle_waist, sparkle_t, k[3], [sp_seat[1], sp_seat[0]], sp_pit);
}
module spark_at(s) { rotate(s[0]) translate([s[1], 0, 0]) sparkle(s[2]); }
module diffuser_piece(len) { translate([0, 0, df_gap/2]) tube_along(len) tube_clip_2d(E_df, df_wall, df_t); }
function df_piece(L) = min(diffuser_len, L - insertion_depth - cap_in - 2);
module cap_at(a) { arm_at(a[0]) translate([a[1], 0, 0]) tube_cap(T, CAP_DEPTH, CAP_WALL, end_cap_style == "none" ? "flat" : end_cap_style); }
module sleeve_at(k) { translate([0, 0, z_p + k*(stem_len + SLEEVE_STOP)/stem_pieces - SLEEVE_STOP/2]) stem_frame() sleeve(); }
module sleeve() { tube_sleeve(S, stem_insertion_depth, jw, SLEEVE_STOP, on_wall ? "none" : tube_retention, screw_d, screw_head_d + 0.4); }
module guide() { tube_cable_clip([S[0], S[1]], guide_ch, 12, CLIP_WALL); }
module guide_at(k) { translate([0, 0, z_t + 30 + k*cable_guide_pitch]) stem_frame() guide(); }
// a row of sockets with the play in steps of 0.1 mm, marked with 1 to 4 dots
fit_clr = [for (k=[-1:2]) max(0, tube_clearance + 0.1*k)];
module fit_test() {
    q = pT[0] + 0.6 + 2*MINW; h = pT[1] + 0.4 + 2*2;
    difference() {
        translate([-2*q, 0, 0]) cube([4*q, 14, h]);
        for (i=[0:3]) translate([(i - 1.5)*q, 2, h/2]) rotate(90) {
            tube_pocket(tube_spec(T[0], T[1], T[2], fit_clr[i]), 12, 0);
            for (d=[0:i]) translate([5, (d - i/2)*2.4, h/2 - 0.6]) cylinder(d=1.4, h=2, $fn=16);
        }
    }
}
// parts the chosen lamp does not use stand in a row in front of the box (never drawn with the lamp)
module spare(i) { translate([-150 + i*60, by - W_o/2 - 90, 15]) children(); }
// spacer between a tube of spec TT and the wall (tube frame, its hole in the middle)
module wall_spacer(TT) { spacer(z_wall - TT[1]/2 - 0.1); }
module joint_spacer(p) { translate([p[0], p[1], 0]) spacer(skirting_t - 0.1); }
module spacer(h) {
    translate([0, 0, -z_wall]) difference() { cylinder(d=spc_d, h=h); translate([0, 0, -1]) cylinder(d=wall_screw_d + 0.5, h=h + 2, $fn=24); }
}
// countersunk screw: head's top at z = 0, tip at -len
module wall_screw(len) { k = (wall_screw_head_d - wall_screw_d)/2; translate([0, 0, -k]) cylinder(d1=wall_screw_d, d2=wall_screw_head_d, h=k, $fn=32); translate([0, 0, -len]) cylinder(d=wall_screw_d, h=len - k + 0.01, $fn=24); }
module arm_holes() { for (a=arms) arm_at(a[0]) for (x=arm_scr(a)) translate([x, 0, 0]) children(); }
module stem_holes() { translate([0, 0, z_p]) stem_frame() for (x=stem_scr) translate([x, -hole_y, 0]) children(); }
module hole_cut(TT) {                                       // what to drill
    translate([0, 0, -TT[1]]) cylinder(d=wall_screw_d + 0.5, h=TT[1], $fn=24);
    cylinder(d=W_HEAD + 0.6, h=TT[1], $fn=32);
}
module wall_screws() {
    seat = (wall_screw_head_d - wall_screw_d)/2 + 0.05;     // the heads stand on the tubes' back wall
    burst() { arm_holes() translate([0, 0, -bT[1]/2 + seat]) wall_screw(z_wall - bT[1]/2 + WALL_GRIP);
        for (p=joint_scr) translate([p[0], p[1], -half - 0.1]) wall_screw(z_wall - half + WALL_GRIP); }
    stem_holes() translate([0, 0, -bS[1]/2 + seat]) wall_screw(z_wall - bS[1]/2 + WALL_GRIP);
    for (x=box_scr) translate([x, z_back - ew - 3 + 0.1, box_scr_z]) rotate([90, 0, 0]) wall_screw(ew + 3 + z_wall - z_back + WALL_GRIP);
}

// ---------- bought parts ----------
module tubes() {
    burst(burst_lift) for (a=arms) arm_at(a[0]) translate([part == "all" && view == "exploded" ? 60 : 0.05, 0, 0]) render(convexity=6) difference() { tube_solid(T, a[1] - 0.05); for (x=arm_scr(a)) translate([x, 0, 0]) hole_cut(T); }
    gap = SLEEVE_STOP; pl = (stem_len - (stem_pieces - 1)*gap)/stem_pieces;
    render(convexity=6) difference() {                      // render(): the quick preview shows drilled tubes with holes in their faces
        for (k=[0:stem_pieces - 1]) translate([0, 0, z_p + 0.05 + k*(pl + gap) + burst_lift*0.5]) stem_frame() tube_solid(S, pl - 0.1);
        translate([0, 0, burst_lift*0.5]) stem_holes() hole_cut(S);
    }
}
strip_w = inside ? min(strip[0], bT[0] - 0.2, bS[0] - 0.2) : strip[0];
module strips() {
    zi = inside ? bT[1]/2 - strip[1] - 0.05 : T[1]/2 + 0.05;
    zs = inside ? bS[1]/2 - strip[1] - 0.05 : S[1]/2 + 0.05;
    // on a wall the clamp screws come from the front, where the strip lies: it starts after the socket (which hides it anyway)
    in_socket = inside && !on_wall;
    burst() for (a=arms) arm_at(a[0]) translate([in_socket ? 4 : insertion_depth + 2, -strip_w/2, zi]) cube([a[1] - (in_socket ? 5 : insertion_depth + 3 + (inside ? 0 : cap_in)), strip_w, strip[1]]);
    x0 = z_t - z_p + (inside ? 0 : 2);
    translate([0, 0, z_p]) stem_frame() translate([x0, -strip_w/2, zs]) cube([stem_len - x0 - (in_socket ? 4 : stem_insertion_depth + 2), strip_w, strip[1]]);
}
// tips of the tube screws, had they gone through the tube's wall: none may reach the strip or a wire
module clamp_screws() {
    module cs(TT, x, w) { translate([x, 0, -TT[1]/2 + TT[2] + 0.03]) cylinder(d=screw_d, h=max(0.5, tube_scr_len(w) - w - TT[3] - TT[2]), $fn=24); }
    burst() mirror([0, 0, 1]) { for (a=arms) arm_at(a[0]) cs(T, arm_scr_x, jw); stem_at() for (x=stem_scr_x) cs(S, x, jw); }
    translate([0, 0, z_p]) stem_frame() mirror([0, 0, 1]) for (x=tower_scr_x) cs(S, x, tower_wall);
}
tie_z = -half + tie_h + wire_d/2 + 0.6;                      // on a wall the wires pass in front of the anchor
hub_in = [0, splice_y - (splice_ok ? splice[1]/2 : 0) + 1, on_wall && tie_on ? max(splice_z, tie_z) : splice_z];                // the wires meet here (burst frame)
function mix(a, b, t) = a + (b - a)*t;
function bez3(p0, c, p1, n=10) = [for (i=[0:n]) let(t=i/n) (1-t)*(1-t)*p0 + 2*(1-t)*t*c + t*t*p1];
module wire_route(k) {
    w = wire_pos(k); x = w[0]; z = w[1];
    zh = tie_on && on_wall ? min(max(z, tie_z), bS[1]/2 - st_in - W_G - wire_d/2) : tie_on ? max(min(z, half - tie_h - wire_d/2 - 0.6), -bS[1]/2 + W_G + wire_d/2) : z;       // behind the zip-tie anchor
    // up the stem and into the joint (lamp frame; y = -front)
    if (!channel) {
        top = [x, -zh, z_joint - r_ch];
        cable_path(concat([[x, -z, z_p]], bez3(top, [x, -zh, z_joint - r_ch + 6], [hub_in[0] + mix(0, x, 0.3), -hub_in[2], z_joint + hub_in[1]], 6)), wire_d);
        low = [x, -z, z_p - STOP];
        cable_path(concat([[x, -z, z_p]], bez3(low, [x, -z, ef + cz*0.42], [-tw[0]/2 - 8, -z, ef + cz*0.42 + 0.01]), [[on_wall ? min(-tw[0]/2 - 8.1, max(-tw[0]/2 - rib - 6, -EL/2 + post_in + post_r + wire_d)) : -tw[0]/2 - rib - 6, -z, ef + cz*0.42]]), wire_d);
    } else {
        yo = -(zb - cov_t) + wire_d/2 + 1.5 + (guide_z + cable_guide_depth/2 - z - wire_d/2);     // clear of the cover's back
        yb = tw[1]/2 + 3 + wire_d/2 + 1.5 + (guide_z + cable_guide_depth/2 - z - wire_d/2);       // clear of the tower
        zc = z_joint + port_y;
        cable_path([[x, yb, z_t], [x, -z, z_t + 24], [x, -z, z_joint - R_s - 24], [x, yo, z_joint - R_s], [x, yo, zc - 3], [x, yo - 4, zc], [x*0.8, -hub_in[2], zc + 2], [x*0.3, -hub_in[2], z_joint + hub_in[1]]], wire_d);
        cable_path([[x, yb, z_t], [x, yb, box_top - 6], [-tw[0]/2 - rib - 8, yb, box_top - 6], [-tw[0]/2 - rib - 8, yb, ef + board_standoff + 4]], wire_d);
    }
}
module cables() {
    for (k=[0:1:wires - 1]) wire_route(k);
    burst() {
        if (splice_ok) translate([0, splice_y, splice_z]) cube(splice, center=true); else translate(hub_in) sphere(d=5);
        if (wires > 0) translate(hub_in) cube([min(8, 2*r_ch - 10), 1.5, wire_d], center=true);
        for (a=arms) let(d = [cos(a[0]), sin(a[0]), 0], e = d*(r0 - STOP - 1) + [0, 0, arm_z])
            cable_path(concat(bez3(splice_ok ? [0, splice_y, splice_z] : hub_in, d*r_ch*0.55 + [0, 0, arm_z], e, 6), [d*(r0 + 14) + [0, 0, arm_z]]), arm_d);
    }
}
module stem_rod() { if (rod > 0) translate([rod_pos[0], -rod_pos[1], ef + 0.05]) cylinder(d=rod, h=rod_len - 0.1, $fn=32); }
scr_arms = [for (a=arms) if (len(arm_scr(a)) > 0) a];
module arm_first() { arm_at(scr_arms[0][0]) translate([arm_scr(scr_arms[0])[0], 0, 0]) children(); }
module stem_holes_one(i) { translate([0, 0, z_p]) stem_frame() translate([stem_scr[i], -hole_y, 0]) children(); }
function stem_scr_first() = spc_same && len(stem_scr) > 0;
module more() {
    if (on_wall) {
        if (skirting_t > 0) burst(burst_lift) for (i=[1:1:len(joint_scr) - 1]) joint_spacer(joint_scr[i]);
        burst(burst_lift) for (i=[0:1:len(scr_arms) - 1]) let(v = arm_scr(scr_arms[i])) for (k=[i == 0 ? 1 : 0:1:len(v) - 1]) arm_at(scr_arms[i][0]) translate([v[k], 0, 0]) wall_spacer(T);
        for (i=[spc_same && spc_n > 0 ? 0 : 1:1:len(stem_scr) - 1]) stem_holes_one(i) wall_spacer(S);
    }
    burst(burst_lift) {
        for (i=[1:1:all_caps - 1]) cap_at(arms[i]);
        for (i=[1:1:df_n - 1]) df_at(df_arms[i]);
    }
    for (k=[2:1:connector_n]) sleeve_at(k);
    for (k=[1:1:guide_n - 1]) guide_at(k);
}
module df_at(a) { arm_at(a[0]) translate([insertion_depth + 1, 0, 0]) diffuser_piece(df_piece(a[1])); }

// ---------- the lamp ----------
lone = part != "all";                                       // one part asked for: also the ones this lamp does not use
x_on = !lone && view == "exploded";
module ex(v) { translate(x_on ? v : [0, 0, 0]) children(); }
module lamp() {
    pick("enclosure") enclosure();
    pick("enclosure_lid") ex([0, 0, 45]) enclosure_lid();
    pick("joint") ex([0, 0, burst_lift]) burst() joint();
    pick("joint_cover") ex([0, on_wall ? -60 : 60, burst_lift]) burst() joint_cover();
    pick("sparkle_a") if (len(sp_a) > 0) ex([0, -60, 0]) burst(burst_lift) spark_at(sp_a[0]); else if (lone) spare(0) rotate(90) sparkle_flat(0);
    pick("sparkle_b") if (len(sp_b) > 0) ex([0, -60, 0]) burst(burst_lift) spark_at(sp_b[0]); else if (lone) spare(1) rotate(90) sparkle_flat(1);
    pick("end_cap") if (all_caps > 0) ex(100*[cos(a0), 0, sin(a0)]) burst(burst_lift) cap_at(arms[0]); else if (lone) spare(6) tube_cap(T, CAP_DEPTH, CAP_WALL);
    pick("connector") if (connector_n > 0) sleeve_at(1); else if (lone) spare(2) sleeve();
    pick("cable_guide") if (channel) guide_at(0); else if (lone) spare(3) guide();
    pick("strip_clip") if (lone) spare(4) tube_clip(E_strip, 6, CLIP_WALL, 1);
    pick("diffuser_cover") if (df_n > 0) ex([0, -30, 0]) burst(burst_lift) df_at(df_arms[0]); else if (lone) spare(1) translate([0, -40, 0]) diffuser_piece(diffuser_len);
    pick("grommet") if (entry_n > 0) ex([0, 40, 0]) entry_at(entry_x[0]) translate([0, ew + 1.2, z_c]) rotate([90, 0, 0]) cable_grommet(cable_entry_d, min(power_cable_d, cable_entry_d - 2.5), ew); else if (lone) spare(5) cable_grommet(cable_entry_d, min(power_cable_d, cable_entry_d - 2.5), ew);
    pick("fit_test") if (lone) translate([0, by - W_o/2 - 40, 0]) fit_test();
    pick("wall_spacer") if (spc_n > 0) ex([0, 60, burst_lift]) burst() arm_first() wall_spacer(T); else if (stem_scr_first()) stem_holes_one(0) wall_spacer(S); else if (lone) spare(0) translate([0, 0, z_wall]) wall_spacer(T);
    pick("wall_spacer_stem") if (on_wall && !spc_same && len(stem_scr) > 0) ex([0, 60, 0]) stem_holes_one(0) wall_spacer(S); else if (lone) spare(1) translate([0, 0, z_wall]) wall_spacer(S);
    pick("wall_spacer_joint") if (on_wall && skirting_t > 0 && len(joint_scr) > 0) ex([0, 60, burst_lift]) burst() joint_spacer(joint_scr[0]); else if (lone) spare(2) translate([0, 0, z_wall]) spacer(max(3, skirting_t));
    if (!x_on) pick("hw_screws") wall_screws();
    if (!x_on) pick("hw_clamps") if (on_wall) clamp_screws();
    pick("hw_tubes") tubes();
    pick("hw_strip") ex([0, -30, burst_lift]) strips();
    pick("hw_rod") stem_rod();
    if (!x_on) pick("hw_cable") cables();
    pick("hw_more_a") ex([0, -60, 0]) burst(burst_lift) for (i=[1:1:len(sp_a) - 1]) spark_at(sp_a[i]);
    pick("hw_more_b") ex([0, -60, 0]) burst(burst_lift) for (i=[1:1:len(sp_b) - 1]) spark_at(sp_b[i]);
    pick("hw_more") ex([0, -60, 0]) more();
    if (a_type != "none") ex([0, 110, burst_lift]) burst() translate([0, 0, zb - cov_t]) attach_all(part, a_type, a_size, a_x, a_y, a_opts, -r_cov, r_cov, attach_joint);
}
module sparkle_flat(k) { rotate([90, 0, 0]) sparkle(k); }
// sections through the joints: tubes in their sockets, screws, clips
module cut_front() { difference() { children(); translate([-500, -500, 0]) cube([1000, 1000, 500]); } }
module stub(TT, len) { color(COL_WHITE) tube_solid(TT, len); }
module screws(TT, x, wall) { if (tube_retention != "none") color(COL_BRASS) translate([x, 0, -tube_pocket_size(TT)[1]/2 - wall]) cylinder(d=screw_d, h=wall + TT[3], $fn=24); }
module connectors_view() {
    cut_front() { color(COL_GREY_DARK) joint(); color(COL_GREY) joint_cover();
        for (a=arms) arm_at(a[0]) { stub(T, insertion_depth + 25); screws(T, arm_scr_x, half + jw - pT[1]/2); }
        stem_at() { stub(S, stem_insertion_depth + 25); for (x=stem_scr_x) screws(S, x, half + jw - pS[1]/2); } }
    y = -R_s - 60; g = 70;
    translate([-g*1.4, y, 0]) cut_front() rotate([-90, 0, 0]) {             // cut through the clamp screws
        color(COL_GREY_DARK) sleeve();
        for (s=[0, 1]) mirror([s, 0, 0]) translate([SLEEVE_STOP/2, 0, 0]) stub(S, stem_insertion_depth + 12);
    }
    if (!on_wall) translate([-g*1.4, y, 0]) rotate([-90, 0, 0]) for (s=[0, 1]) mirror([s, 0, 0]) translate([SLEEVE_STOP/2, 0, 0]) screws(S, stem_insertion_depth*0.6, jw + 6);   // uncut, so they stand out
    translate([g*0.2, y, 0]) { cut_front() translate([-30, 0, 0]) stub(T, 30); cut_front() color(COL_CLEAR) tube_cap(T, CAP_DEPTH, CAP_WALL, "point"); }
    translate([g*1.1, y, 0]) { translate([-25, 0, 0]) stub(T, 50); color(COL_PETAL) sparkle(0); }
    if (on_wall) translate([g*2, y, 0]) rotate([-90, 0, 0]) {                             // a tube on the wall, cut through its screw
        rotate([90, 0, 0]) cut_front() rotate([-90, 0, 0]) { color(COL_WHITE) difference() { translate([-25, 0, 0]) tube_solid(T, 50); hole_cut(T); } color(COL_BRASS) wall_spacer(T); }
        color(COL_SILVER) translate([0, 0, -bT[1]/2 + (wall_screw_head_d - wall_screw_d)/2 + 0.05]) wall_screw(z_wall + 15);
    }
    else translate([g*2, y, 0]) { translate([-25, 0, 0]) stub(S, 50); color(COL_BRASS) guide(); }
    xw = tw[0]/2 + rib + 6;
    translate([0, y - 55 - (z_t - z_p), 0]) intersection() {                             // the stem in the box's tower
        rotate([-90, 0, 0]) translate([0, 0, -z_p]) { color(COL_GREY_DARK) enclosure(); color(COL_GREY) enclosure_lid(); translate([0, 0, z_p]) stem_frame() stub(S, z_t - z_p + 25); stem_rod(); }
        translate([-xw, -z_p - 1, -W_o]) cube([2*xw, z_t + 30, W_o]);
    }
}
// the way of the wires: printed parts see-through, wires and connector block solid
module cables_view() {
    color("#d0452b") cables();
    color(COL_PETAL) strips();
    color(COL_GREY_DARK, 0.35) { enclosure(); burst() joint(); }
    color(COL_WHITE, 0.25) tubes();
}
// every printed part once, laid out
module kit_view() {
    module at(x, y) { translate([x, y, 0]) children(); }
    color(COL_GREY_DARK) at(0, 0) enclosure();
    color(COL_GREY) at(0, 2*by - W_o - 20) translate([0, 0, lid_top]) rotate([180, 0, 0]) enclosure_lid();
    x1 = L_o/2 + R + 25;
    color(COL_GREY_DARK) at(x1, 0) translate([0, 0, zf]) rotate([on_wall ? 0 : 180, 0, 0]) joint();
    color(COL_GREY) at(x1, -W_o - 20) translate([0, 0, -zb + cov_t]) rotate([on_wall ? 180 : 0, 0, 0]) joint_cover();
    if (on_wall) color(COL_BRASS) at(x1 + R - 5, -W_o) translate([0, 0, z_wall]) wall_spacer(T);
    x2 = x1 + R + 45; k = max(sparkle_d, sparkle_b_d) + 8;
    module lie(z) { translate([0, 0, z]) rotate([180, 0, 0]) children(); }
    color(COL_PETAL) at(x2, 0) lie(e_front + TCC() + spark_front(sparkle_t, sp_kind(0)[3])) sparkle(0);
    color(COL_GOLD) at(x2, -k) lie(e_front + TCC() + spark_front(sparkle_t, sp_kind(1)[3])) sparkle(1);
    color(COL_CLEAR) at(x2, -2*k) translate([0, 0, 1.6]) rotate([0, 90, 0]) tube_cap(T, CAP_DEPTH, CAP_WALL, "flat");
    color(COL_CLEAR) at(x2 + 25, -2*k) translate([0, 0, 3]) rotate([0, 90, 0]) tube_clip(E_strip, 6, CLIP_WALL, 1);
    color(COL_BRASS) at(x2 + 55, 0) translate([0, 0, 6]) rotate([0, 90, 0]) guide();
    color(COL_INK) at(x2 + 55, -40) cable_grommet(cable_entry_d, min(power_cable_d, cable_entry_d - 2.5), ew);
    color(COL_GREY_DARK) at(x2 + 60, -90) translate([0, 0, pS[1]/2 + jw]) rotate(90) sleeve();
    color(COL_SAGE) at(x2 + 10, -3*k - 10) fit_test();
    color(COL_CLEAR) at(-L_o/2, by + 1.5*W_o/2 + 20) lie(T[1]/2 + df_gap + TCC() + df_t) diffuser_piece(diffuser_len);
}

if (lone || view == "assembly" || view == "exploded") lamp();
else if (view == "connectors") rotate([90, 0, 0]) connectors_view();
else if (view == "cables") cables_view();
else kit_view();

attach_note(a_fit[2]);
for (n=[arm_note, jd_note, strip_note, rod_note, wire_note, splice_note, channel_note, bay_note, bd_note, entry_note, spark_note, tip_note, stem_note, plate_note, scr_note, j_note, box_note, clip_note]) if (n != "") echo(str("WARNING: ", n));
for (i=[0:n_arms - 1]) echo(str("CUT LIST: arm ", i + 1, " at ", round(arms[i][0]*10)/10, " degrees: tube ", arms[i][1], " mm"));
if (on_wall) for (i=[0:n_arms - 1]) if (len(arm_scr(arms[i])) > 0) echo(str("DRILL LIST: arm ", i + 1, ": ", [for (x=arm_scr(arms[i])) round(x)], " mm from the joint's end"));
stem_pl = (stem_len - (stem_pieces - 1)*SLEEVE_STOP)/stem_pieces;
stem_drill = [for (k=[0:1:stem_pieces - 1]) [for (x=stem_scr) let(l = x - k*(stem_pl + SLEEVE_STOP)) if (l > 0 && l < stem_pl) round(l)]];
assert(sum([for (v=stem_drill) len(v)]) == len(stem_scr), "DRILL LIST: a stem hole of the model is missing from the list");
for (k=[0:1:stem_pieces - 1]) if (len(stem_drill[k]) > 0)
    echo(str("DRILL LIST: stem", stem_pieces > 1 ? str(" piece ", k + 1, " from below") : "", ": ", stem_drill[k], " mm from its lower end, ", round(hole_y*10)/10, " mm beside the middle, away from the wires"));
if (tube_retention != "none") echo(str("SCREW LIST: tubes, ", tube_retention == "through screw" ? "countersunk: " : "grub screws: ", tube_scr_txt));
if (on_wall) echo(str("SCREW LIST: wall, countersunk: ", scr_n, " x ", wall_screw_d, " x ", wall_scr_len, " mm (at least ", WALL_GRIP, " mm of it in the wall)"));
echo(str("CUT LIST: stem: ", stem_pieces, " x tube ", round((stem_len - (stem_pieces - 1)*SLEEVE_STOP)/stem_pieces*10)/10, " mm", rod > 0 ? str(", rod ", rod, " x ", round(rod_len), " mm") : ""));

