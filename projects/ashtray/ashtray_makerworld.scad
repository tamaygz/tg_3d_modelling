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
// thread: number of starts (twist-off / lug jars: the number of separate thread pieces round the neck, often 4 or 6)
thread_starts = 1; // [1:1:8]
// thread: share of a turn each thread piece covers (1 = continuous; twist-off / lug jars: short pieces, about 0.3)
thread_segment = 1; // [0.1:0.05:1]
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
// tray and lip: two parts (the tray lifts off the lip) or one piece with the connector (prints upside down; the tray's outline, edges and pattern are then the whole visible top)
tray_lip = "separate"; // [separate, one_piece]
// diameter of the hole in the tabletop (mm)
hole_d = 90; // [30:0.5:300]
// thickness of the tabletop (mm). With mounting plates: the tube's length below the lip (made as long as the pad needs)
table_t = 25; // [5:1:120]
// play between the mount's tube and the hole, per side (mm)
hole_clr = 0.5; // [0:0.1:3]
// mounting lip: how far it reaches past the hole onto the table (mm; this is the visible rim; one piece: how far the automatic tray reaches past the hole)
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

/* [Tray style] */
// outline of the tray (the bowl stays round)
tray_shape = "round"; // [round, polygon, wavy]
// polygon: number of sides
tray_sides = 8; // [3:1:16]
// wavy: how far the outline swings in and out (mm)
tray_wave = 2; // [0.5:0.25:8]
// wavy: number of waves round the tray
tray_wave_count = 12; // [3:1:40]
// pattern on the outer wall of the tray (none = plain)
tray_pattern = "none"; // [none, hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// where the pattern goes: the outer wall, also over the rim's top, or also down the rim's inner wall into the bowl
tray_pattern_area = "wall"; // [wall, wall_top, wall_top_inner]
// how the pattern is applied (the wall is solid behind it: nothing is cut through)
tray_mode = "raised"; // [raised, recessed]
// pattern repeat size (mm; 0 = automatic, sized for the low wall)
tray_cell = 0; // [0:0.5:40]
// pattern rib / line width (mm; 0 = automatic)
tray_strut = 0; // [0:0.1:6]
// rotation of the pattern (degrees)
tray_angle = 0; // [-90:5:90]
// relief height (raised) or engraving depth (recessed) (mm)
tray_relief = 0.8; // [0.3:0.1:2.5]
// plain band above the lip and below the rim's edge (mm)
tray_band = 2.5; // [0.5:0.5:10]
// seed for Voronoi, sandy and Truchet
tray_seed = 1; // [1:1:999]
// sandy: chance of a medium pit in each cell (0..1)
sandy_holes = 0.85; // [0:0.05:1]
// sandy: smallest medium pit, as a share of the pattern size
sandy_hole_min = 0.2; // [0.05:0.05:1]
// sandy: largest medium pit, as a share of the pattern size
sandy_hole_max = 0.9; // [0.1:0.05:1.5]
// sandy: chance of a big cavity in each 3 x 3 cells (0 = none)
sandy_cavities = 0.6; // [0:0.05:1]
// sandy: size of the big cavities (share of their 3-cell square)
sandy_cavity_size = 0.55; // [0.2:0.05:0.9]
// sandy: chance of a small pinhole in each half cell (0 = none)
sandy_pores = 0.5; // [0:0.05:1]
// sandy: how lumpy and uneven the hole outlines are (0 = round)
sandy_rough = 0.3; // [0:0.05:0.6]
// sandy: chance of a wide shallow dent in each 4 x 4 cells, so the surface is uneven (relief and recessed)
sandy_basins = 0.6; // [0:0.05:1]
// sandy: shallowest medium pit, as a share of the relief depth (relief and recessed)
sandy_depth_min = 0.3; // [0:0.05:1]
// sandy: grain dimples per cell on top (relief and recessed; 0 = smooth stone)
sandy_grain = 4; // [0:1:20]
// sandy: size of a grain dimple (mm)
sandy_grain_size = 1.2; // [1:0.1:4]
// sandy: depth steps (holes are bowls in this many steps; dents and grain are one step deep)
sandy_steps = 4; // [1:1:8]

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

/* [Mounting] */
// instead of a table hole: snap-in plates on a pad on the tube below the lip, so the ashtray hangs on a wall, a
// railing (pipe), a desk edge (clamp) or a pegboard; none = it hangs in the table hole
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, flat, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:2]
// direction the plates face (degrees; 90 = back)
attach_dir = 90; // [-180:15:180]
// solid face round the sockets (mm)
mount_margin = 4; // [1:0.5:30]
// ball joint between the ashtray and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the ashtray is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 0; // [-75:5:75]
// angle joint: tilt = it faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the ashtray along it) or vertically (drop it onto the track)
slide_axis = "horizontal"; // [horizontal, vertical]
// wall, keyhole, slide track: screw shank diameter (mm)
screw_d = 4.5; // [2.5:0.5:6]
// wall, slide track: countersunk screw head diameter (mm)
screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height of the round magnets glued into the plate (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door the hook goes over (mm)
hook_gap = 6; // [2:0.5:40]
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
// pipe: outer diameter of the railing, pipe or tube the claw snaps onto (mm)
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


// ----------------------- lib/patterns/tiling.scad -----------------------
// Shared helpers for the pattern generators: deterministic random numbers, tiling ranges, polygon clipping.
// Use:  use <tiling.scad>   (from the other files in lib/patterns/)
// Frame: every generator works in the XY plane with the pattern anchored at the origin (a cell centre or a
// strand sits on [0, 0]) and covers at least the rectangle `size` centred on the origin. Generators do not
// clip; lib/patterns.scad rotates, shifts and clips them.

// number or [x, y] -> [x, y]
function pat_xy(v) = is_list(v) ? v : [v, v];

// deterministic pseudo-random number in [0, 1) from two integer indices, a seed and a channel k.
// Plain arithmetic (no rands()), so every OpenSCAD version and the browser engine give the same pattern.
function _pat_lcg(x) = (x*48271) % 2147483647;          // MINSTD; every product stays exact in double precision
function pat_hash(i, j, seed=0, k=0) =
    let(a = ((i*73856093 + j*19349663 + seed*83492791 + k*2654435) % 2147483647 + 2147483647) % 2147483647 + 1)
    _pat_lcg(_pat_lcg(_pat_lcg(_pat_lcg(a))))/2147483647;

// Every generator takes `center` = the point (in the pattern's own axes) around which it must cover `size`.
// The pattern itself stays anchored at the origin: a window somewhere else shows exactly that part of it.
// first and last index of the cells of `pitch` needed to cover `extent` around coordinate c
function pat_i0(extent, pitch, c=0, extra=1) = round(c/pitch) - pat_n(extent, pitch, extra);
function pat_i1(extent, pitch, c=0, extra=1) = round(c/pitch) + pat_n(extent, pitch, extra);
function pat_rot(p, a) = [p[0]*cos(a) - p[1]*sin(a), p[0]*sin(a) + p[1]*cos(a)];

// index range that covers `extent` (centred on 0) with cells of `pitch`, plus `extra` cells on both sides
function pat_n(extent, pitch, extra=1) = ceil(extent/2/pitch) + extra;

// regular polygon points: n corners on radius r, first corner at angle a0, centred on c
function pat_ngon_pts(n, r, a0=0, c=[0, 0]) = [for (i=[0:n-1]) c + r*[cos(a0 + i*360/n), sin(a0 + i*360/n)]];

// polygon area (signed, counter-clockwise positive)
function pat_area(p) = let(n = len(p)) n < 3 ? 0 : sum([for (i=[0:n-1]) p[i][0]*p[(i+1)%n][1] - p[(i+1)%n][0]*p[i][1]])/2;
function sum(v, i=0) = i >= len(v) ? 0 : v[i] + sum(v, i + 1);

// clip a convex polygon to the half-plane (x - m)·n <= 0 (Sutherland-Hodgman); n need not be unit length
function pat_clip_halfplane(poly, m, n) = let(c = len(poly)) c < 3 ? [] : [
    for (i=[0:c-1]) let(a = poly[i], b = poly[(i+1)%c], da = (a - m)*n, db = (b - m)*n)
        for (p = da <= 0 ? (db <= 0 ? [b] : [a + (b - a)*da/(da - db)])
                         : (db <= 0 ? [a + (b - a)*da/(da - db), b] : [])) p];

// a triangle moved in by d on every side (scaled about its incentre; [] if nothing is left)
function pat_inset_tri(p, d) = let(
    a = norm(p[1] - p[2]), b = norm(p[0] - p[2]), c = norm(p[0] - p[1]), per = a + b + c,
    I = (a*p[0] + b*p[1] + c*p[2])/per,
    r = abs((p[1][0] - p[0][0])*(p[2][1] - p[0][1]) - (p[2][0] - p[0][0])*(p[1][1] - p[0][1]))/per)
    r <= d ? [] : [for (q=p) I + (q - I)*(r - d)/r];
// a rhombus (or any polygon with an incircle around centre c of radius r) moved in by d
function pat_inset_about(p, c, r, d) = r <= d ? [] : [for (q=p) c + (q - c)*(r - d)/r];

// a plate covering `size` (centred) with the listed polygons cut out: the body of every lattice pattern.
// Cutting holes from one plate gives a connected network with the same rib width everywhere.
module pat_plate_with_holes(size, holes, center=[0, 0]) {
    difference() {
        translate(center) square(size, center=true);
        for (h=holes) if (len(h) >= 3) polygon(h);
    }
}


// ----------------------- lib/patterns/geometric.scad -----------------------
// Geometric lattices: hex honeycomb, square grid, diamond lattice, triangular lattice, cube rosette.
// Use:  use <../../lib/patterns.scad> and pattern_2d("hex_honeycomb", ...), or use this file for the single generators.
// Frame: XY plane, a cell centre on the origin, covers `size` (centred) and a little more; not clipped.
// Each generator returns the MATERIAL (the ribs) as one connected 2D shape: a plate with the cells cut out.
// `cell` is the repeat pitch (centre to centre), `strut` the rib width, so an opening is cell - strut wide.

HEX_ORIENTS = ["pointy", "flat"];
TRI_ORIENTS = ["up", "side"];
CUBE_DENSITIES = ["sparse", "dense", "all", "none"];

// ---------- hex honeycomb ----------
// cell = distance between the centres of neighbouring cells (= hexagon across flats + strut).
// orient: "pointy" = corners up (rows staggered), "flat" = flats up (columns staggered).
function hex_honeycomb_holes(size, cell=12, strut=1.5, center=[0, 0]) = let(
    r = (cell - strut)/sqrt(3),                    // corner radius of an opening
    dy = cell*sqrt(3)/2)
    [for (j=[pat_i0(size[1], dy, center[1]):pat_i1(size[1], dy, center[1])])
     for (i=[pat_i0(size[0], cell, center[0]):pat_i1(size[0], cell, center[0])]) pat_ngon_pts(6, r, 30, [(i + (abs(j)%2)/2)*cell, j*dy])];
module hex_honeycomb_2d(size, cell=12, strut=1.5, orient="pointy", center=[0, 0]) {
    flat = orient == "flat";
    s = flat ? [size[1], size[0]] : size;
    c = flat ? pat_rot(center, -90) : center;
    rotate(flat ? 90 : 0) pat_plate_with_holes(s + [2*cell, 2*cell], hex_honeycomb_holes(s, cell, strut, c), c);
}

// ---------- square grid ----------
// cell = [pitch x, pitch y] (or one number), strut = [vertical rib width, horizontal rib width] (or one number).
// stagger = 0..0.5 shifts every other row by that share of a cell (0.5 = brick pattern).
function square_grid_holes(size, cell=10, strut=1.5, stagger=0, center=[0, 0]) = let(
    c = pat_xy(cell), s = pat_xy(strut), w = c[0] - s[0], h = c[1] - s[1])
    [for (j=[pat_i0(size[1], c[1], center[1]):pat_i1(size[1], c[1], center[1])])
     for (i=[pat_i0(size[0], c[0], center[0]):pat_i1(size[0], c[0], center[0])]) let(x = (i + (abs(j)%2)*stagger)*c[0], y = j*c[1])
        [[x - w/2, y - h/2], [x + w/2, y - h/2], [x + w/2, y + h/2], [x - w/2, y + h/2]]];
module square_grid_2d(size, cell=10, strut=1.5, stagger=0, center=[0, 0]) {
    c = pat_xy(cell);
    pat_plate_with_holes(size + 2*c, square_grid_holes(size, cell, strut, stagger, center), center);
}

// ---------- diamond lattice ----------
// cell = [diamond width, diamond height] between rib centre lines (or one number for squares on their corner).
// The ribs run diagonally and all have the width `strut`.
function diamond_inset(cell, strut) = let(c = pat_xy(cell), d0 = c[0]*c[1]/4/norm(c/2)) (d0 - strut/2)/d0;   // scale of the opening
function diamond_lattice_holes(size, cell=[12, 18], strut=1.5, center=[0, 0]) = let(
    c = pat_xy(cell), k = diamond_inset(cell, strut), a = k*c[0]/2, b = k*c[1]/2)
    [for (j=[pat_i0(size[1], c[1], center[1]):pat_i1(size[1], c[1], center[1])])
     for (i=[pat_i0(size[0], c[0], center[0]):pat_i1(size[0], c[0], center[0])]) for (o=[0, 0.5]) let(x = (i + o)*c[0], y = (j + o)*c[1])
        [[x + a, y], [x, y + b], [x - a, y], [x, y - b]]];
module diamond_lattice_2d(size, cell=[12, 18], strut=1.5, center=[0, 0]) {
    c = pat_xy(cell);
    pat_plate_with_holes(size + 2*c, diamond_lattice_holes(size, cell, strut, center), center);
}

// ---------- triangular lattice ----------
// cell = triangle side between rib centre lines. alternate=true opens the triangles pointing both ways (the full
// lattice); false opens only every other one, leaving solid triangles in between (stiffer, a staggered look).
// orient: "up" = a rib family along X, "side" = along Y.
function triangular_lattice_holes(size, cell=14, strut=1.5, alternate=true, center=[0, 0]) = let(
    H = cell*sqrt(3)/2, rho = cell/(2*sqrt(3)), k = (rho - strut/2)/rho, r = k*cell/sqrt(3))
    [for (j=[pat_i0(size[1], H, center[1]):pat_i1(size[1], H, center[1])])
     for (i=[pat_i0(size[0], cell, center[0], 2):pat_i1(size[0], cell, center[0], 2)]) let(x0 = (i + (abs(j)%2)/2)*cell, y0 = j*H)
        for (t = alternate ? [0, 1] : [0])
            t == 0 ? pat_ngon_pts(3, r, 90, [x0 + cell/2, y0 + H/3])
                   : pat_ngon_pts(3, r, -90, [x0 + cell, y0 + 2*H/3])];
module triangular_lattice_2d(size, cell=14, strut=1.5, alternate=true, orient="up", center=[0, 0]) {
    side = orient == "side";
    s = side ? [size[1], size[0]] : size;
    c = side ? pat_rot(center, -90) : center;
    rotate(side ? 90 : 0) pat_plate_with_holes(s + [3*cell, 2*cell], triangular_lattice_holes(s, cell, strut, alternate, c), c);
}

// ---------- cube rosette ----------
// A kumiko-style lattice on a triangular grid (ribs vertical and at +-30 degrees). The grid's hexagons are either
// "cubes" (three rhombi: the isometric cube, top face wide) or "rosettes" (six small triangles around a point).
// cell = side of the small triangles = rhombus side. cubes: "sparse" = one hexagon in three is a cube, each
// surrounded by rosettes (the classic look); "dense" = two in three; "all" = tumbling blocks (rhombille), no
// triangles; "none" = only rosettes (a plain triangular grid).
function _cube_v(c, R, k) = c + R*[cos(90 + 60*k), sin(90 + 60*k)];
function cube_rosette_is_cube(i, j, cubes) = let(col = ((i - j)%3 + 3)%3)
    cubes == "all" ? true : cubes == "none" ? false : cubes == "dense" ? col != 0 : col == 0;
function cube_rosette_holes(size, cell=10, strut=2, cubes="sparse", center=[0, 0]) = let(
    R = cell, D = sqrt(3)*R, dy = D*sqrt(3)/2, ri = R*sin(60)/2)
    [for (j=[pat_i0(size[1], dy, center[1], 2):pat_i1(size[1], dy, center[1], 2)])
     for (i=[pat_i0(size[0], D, center[0] - j*D/2, 2):pat_i1(size[0], D, center[0] - j*D/2, 2)])
        let(c = [i*D + j*D/2, j*dy])
        each (cube_rosette_is_cube(i, j, cubes)
            ? [for (k=[0:2]) let(q = [c, _cube_v(c, R, 2*k + 1), _cube_v(c, R, 2*k + 2), _cube_v(c, R, 2*k + 3)])
                  pat_inset_about(q, (q[0] + q[2])/2, ri, strut/2)]
            : [for (k=[0:5]) pat_inset_tri([c, _cube_v(c, R, k), _cube_v(c, R, k + 1)], strut/2)])];
module cube_rosette_2d(size, cell=10, strut=2, cubes="sparse", center=[0, 0]) {
    pat_plate_with_holes(size + [3*cell, 3*cell], cube_rosette_holes(size, cell, strut, cubes, center), center);
}


// ----------------------- lib/patterns/woven.scad -----------------------
// Woven patterns with real over-under geometry: basket weave (two directions) and tri-weave (three directions).
// Use:  use <../../lib/patterns.scad> and pattern_3d("basket_weave", ...), or use this file for the single generators.
// Frame: XY plane, a crossing on the origin, covers `size` (centred) and a little more; not clipped.
// Z: the weave stands on z = 0 and is `h` high in total. A strand is h - lift thick; where it passes under it
// lies flat on z = 0, where it passes over it climbs by `lift`. Because lift is less than the strand thickness,
// the two strands of a crossing share material and the weave is one solid. Printed flat it needs no supports:
// every raised stretch rests on the strand below it.
// The *_2d modules give the footprint (all strands seen from above) for cut-outs and engraving.

STRAND_STYLES = ["flat", "rounded"];

// share of a strand's thickness that crossing strands must have in common (the fused part of a crossing)
WEAVE_MIN_FUSE = 0.15;

function weave_lift(h, lift) = is_undef(lift) ? 0.375*h : lift;          // default: 0.6 x the strand thickness
function weave_ok(h, lift) = let(l = weave_lift(h, lift)) l > 0 && l <= (h - l)*(1 - WEAVE_MIN_FUSE);
function weave_msg(h, lift) = str("weave: lift ", weave_lift(h, lift), " must be above 0 and at most ",
    (1 - WEAVE_MIN_FUSE)*100, "% of the strand thickness (h - lift = ", h - weave_lift(h, lift), "), or crossing strands do not fuse");

// cross-section of a strand in (y, z), base on z = 0: flat = rectangle, rounded = rounded top edges
function strand_section(w, t, style="flat") = style == "rounded"
    ? let(r = min(t*0.8, w/2), n = 5) concat([[-w/2, 0], [w/2, 0]],
        [for (i=[0:n]) let(a = i*90/n) [w/2 - r + r*cos(a), t - r + r*sin(a)]],
        [for (i=[0:n]) let(a = 90 + i*90/n) [-w/2 + r + r*cos(a), t - r + r*sin(a)]])
    : [[-w/2, 0], [w/2, 0], [w/2, t], [-w/2, t]];

// height profile of a strand, 0 (under) .. 1 (over): period P, over at x0; flat on top of and under the
// crossing strand for the share `flat` of each half period, smooth ramps between
function weave_wave(x, P, x0=0, flat=0.25) = let(f = abs((((x - x0)/P)%1 + 1.5)%1 - 0.5)*2)
    f <= flat ? 1 : f >= 1 - flat ? 0 : (1 + cos(180*(f - flat)/(1 - 2*flat)))/2;

// one strand along +X, centred on the origin: length L, width w, thickness t, climbing by `lift` at every
// "over" crossing (period P along the strand, an over crossing at x0)
module weave_strand(L, w, t, lift, P, x0=0, style="flat", flat=0.25) {
    k = max(2, ceil(L/(P/12))) + 1;
    sc = strand_section(w, t, style); m = len(sc);
    pts = [for (i=[0:k-1]) let(x = -L/2 + i*L/(k-1)) for (p=sc) [x, p[0], p[1] + lift*weave_wave(x, P, x0, flat)]];
    faces = concat(
        [[for (j=[0:m-1]) j]], [[for (j=[m-1:-1:0]) (k-1)*m + j]],
        [for (i=[0:k-2]) for (j=[0:m-1]) each [[i*m + j, (i+1)*m + j, (i+1)*m + (j+1)%m],
                                                [i*m + j, (i+1)*m + (j+1)%m, i*m + (j+1)%m]]]);
    polyhedron(pts, faces, convexity=4);
}

// ---------- basket weave (plain weave, strips along X and Y) ----------
// cell = strip pitch (centre to centre), strip = strip width (cell - strip is the open gap; 0 = closed weave)
module basket_weave_3d(size, h=2.4, cell=10, strip=7, lift, style="flat", center=[0, 0]) {
    assert(weave_ok(h, lift), weave_msg(h, lift));
    l = weave_lift(h, lift); t = h - l;
    nx = pat_n(size[0], cell); ny = pat_n(size[1], cell);
    Lx = (2*nx + 1)*cell; Ly = (2*ny + 1)*cell;
    ic = round(center[0]/cell); jc = round(center[1]/cell);      // the strands are built around this crossing
    for (j=[jc-ny:jc+ny]) translate([ic*cell, j*cell, 0]) weave_strand(Lx, strip, t, l, 2*cell, (abs(j)%2 - ic)*cell, style);
    for (i=[ic-nx:ic+nx]) translate([i*cell, jc*cell, 0]) rotate(90) weave_strand(Ly, strip, t, l, 2*cell, (1 - abs(i)%2 - jc)*cell, style);
}
module basket_weave_2d(size, cell=10, strip=7, center=[0, 0]) {
    nx = pat_n(size[0], cell); ny = pat_n(size[1], cell);
    ic = round(center[0]/cell); jc = round(center[1]/cell);
    for (j=[jc-ny:jc+ny]) translate([ic*cell, j*cell]) square([(2*nx + 1)*cell, strip], center=true);
    for (i=[ic-nx:ic+nx]) translate([i*cell, jc*cell]) square([strip, (2*ny + 1)*cell], center=true);
}

// ---------- tri-weave (kagome: strands at 0, 60 and 120 degrees) ----------
// cell = distance between parallel strands, strand = strand width (must stay below cell/3 to leave the small
// triangles open). Every strand passes over the next family and under the one after: 0 over 60, 60 over 120,
// 120 over 0, which is the classic triaxial cane weave with hexagonal and triangular openings.
TRI_ANGLES = [0, 60, 120];
TRI_SHIFT  = [0, 0, 0.5];          // the third family is shifted half a cell, so only two strands meet at a point
function tri_weave_opening(cell, strand) = cell/3 - strand;     // width left of the small triangular openings
// position along strand m of family a where it crosses line 0 of family b
function _tri_cross(cell, a, m, b) = cell*(TRI_SHIFT[b] - (m + TRI_SHIFT[a])*cos(TRI_ANGLES[b] - TRI_ANGLES[a]))/sin(TRI_ANGLES[a] - TRI_ANGLES[b]);
module tri_weave_3d(size, h=2.4, cell=24, strand=3, lift, style="flat", center=[0, 0]) {
    assert(weave_ok(h, lift), weave_msg(h, lift));
    l = weave_lift(h, lift); t = h - l;
    R = norm(size)/2 + cell; n = ceil(R/cell) + 1; P = cell/sin(60);
    for (a=[0:2]) let(c = pat_rot(center, -TRI_ANGLES[a]), mc = round(c[1]/cell)) for (m=[mc-n:mc+n])
        rotate(TRI_ANGLES[a]) translate([c[0], (m + TRI_SHIFT[a])*cell, 0])
            weave_strand(2*R, strand, t, l, P, _tri_cross(cell, a, m, (a + 1)%3) - c[0], style, 0.2);
}
module tri_weave_2d(size, cell=24, strand=3, center=[0, 0]) {
    R = norm(size)/2 + cell; n = ceil(R/cell) + 1;
    for (a=[0:2]) let(c = pat_rot(center, -TRI_ANGLES[a]), mc = round(c[1]/cell)) for (m=[mc-n:mc+n])
        rotate(TRI_ANGLES[a]) translate([c[0], (m + TRI_SHIFT[a])*cell]) square([2*R, strand], center=true);
}


// ----------------------- lib/patterns/organic.scad -----------------------
// Organic patterns: Voronoi cell network, sandy (porous stone with pits and grain).
// Use:  use <../../lib/patterns.scad> and pattern_2d("voronoi", ...), or use this file for the single generator.
// Frame: XY plane, covers `size` (centred) and a little more; not clipped. Returns the MATERIAL (the cell walls).
//
// Method (deterministic and bounded): one site per square of a grid with pitch `cell`, moved by up to half a
// cell (`irregularity` 0 = square grid .. 1 = fully irregular). A site's Voronoi cell is cut from a square by the
// bisector to each of the 24 sites around it, which is exact for this kind of site set. Shifting every bisector
// by strut/2 gives all walls the same width, and cutting the cells out of one plate keeps the network connected.
// The pattern depends only on the grid indices and the seed: the same seed always gives the same geometry, and a
// larger `size` only adds cells around the same centre.
// Limits: cell sizes vary around `cell` (about 0.5x to 1.5x); there is no relaxation step, so high irregularity
// gives some small or slim cells. `min_cell` fills in cells that would be smaller (their area stays solid).

// wrap = n > 0 makes the pattern repeat every n cells along X (the random numbers are taken from column i mod n),
// so it closes without a seam on a wall that is n cells round.
function voronoi_site(i, j, cell, seed=1, irregularity=1, wrap=0) = let(k = wrap > 0 ? (i%wrap + wrap)%wrap : i)
    cell*[i + 0.5 + irregularity*(pat_hash(k, j, seed, 0) - 0.5), j + 0.5 + irregularity*(pat_hash(k, j, seed, 1) - 0.5)];
function _vor_clip(poly, s, nb, inset, k=0) = k >= len(nb) || len(poly) < 3 ? poly :
    let(d = nb[k] - s, n = d/norm(d)) _vor_clip(pat_clip_halfplane(poly, (s + nb[k])/2 - n*inset, n), s, nb, inset, k + 1);
// opening of cell (i, j): its Voronoi polygon moved in by strut/2 on every side ([] if nothing is left)
function voronoi_cell_pts(i, j, cell, strut, seed=1, irregularity=1, wrap=0) = let(
    s = voronoi_site(i, j, cell, seed, irregularity, wrap), q = 2.5*cell,
    nb = [for (dj=[-2:2]) for (di=[-2:2]) if (di != 0 || dj != 0) voronoi_site(i + di, j + dj, cell, seed, irregularity, wrap)])
    _vor_clip([s + [-q, -q], s + [q, -q], s + [q, q], s + [-q, q]], s, nb, strut/2);
function voronoi_holes(size, cell=14, strut=1.5, seed=1, irregularity=1, min_cell=0, center=[0, 0], wrap=0) = let(
    nx = pat_n(size[0], cell), ny = pat_n(size[1], cell), ic = floor(center[0]/cell), jc = floor(center[1]/cell))
    [for (j=[jc-ny:jc+ny]) for (i=[ic-nx:ic+nx]) let(p = voronoi_cell_pts(i, j, cell, strut, seed, irregularity, wrap))
        if (len(p) >= 3 && sqrt(abs(pat_area(p))) >= min_cell) p];
// round = corner radius of the openings (0 = sharp polygons)
module voronoi_2d(size, cell=14, strut=1.5, seed=1, irregularity=1, min_cell=0, round=0, center=[0, 0], wrap=0) {
    difference() {
        translate(center) square(size + [2*cell, 2*cell], center=true);
        for (h = voronoi_holes(size, cell, strut, seed, irregularity, min_cell, center, wrap))
            if (round > 0) offset(r=round, $fn=16) offset(delta=-round) polygon(h); else polygon(h);
    }
}

// ---------- sandy: porous sandstone / reef rock ----------
// The look of a weathered reef rock or sandstone: holes of every size scattered without a visible grid, with
// lumpy, uneven outlines, some deep, some shallow, on a surface that is itself uneven and grainy.
// Returns the MATERIAL (the stone with its holes cut out). Built from four kinds of holes, each on its own
// grid with the point anywhere in its square (so no rows show), and each with a wobbly outline (`rough`):
//   cavities  big holes, pitch 3 x cell, the deepest                (chance `cavities`, size `cavity_size`)
//   pits      medium holes, pitch cell, bowls of mixed depth        (chance `holes`, size hole_min..hole_max)
//   pores     small pinholes, pitch cell / 2, full depth             (chance `pores`)
//   basins    wide, shallow dents (one level), pitch 4 x cell: the surface is lumpy, not flat   (`basins`)
// plus the grain: `grain` small dimples per cell, one level deep.
// A cavity, pit or pore shrinks (or is left out) where it would come closer than `strut` to a bigger hole (or to one
// of its own kind that wins a coin toss), so the stone between holes is never thinner than strut and stays one piece
// even when the holes are cut through; pinholes may also sit inside a cavity. Basins and grain only dent the top level, so they may overlap anything.
// Depth works in levels (sandy_level_2d, used by reliefs and by recessed walls): level k of `steps`.
// the defaults of every sandy setting (the one place they are written; patterns.scad reads them from here)
function sandy_defaults() = [["holes", 0.85], ["hole_min", 0.2], ["hole_max", 0.9], ["cavities", 0.6], ["cavity_size", 0.55],
    ["pores", 0.5], ["rough", 0.3], ["basins", 0.6], ["depth_min", 0.3], ["grain", 4], ["grain_size", 1.2], ["steps", 4]];
function sandy_default(key) = [for (e=sandy_defaults()) if (e[0] == key) e[1]][0];
// P = [cell, strut, holes, hole_min, hole_max, cavities, cavity_size, pores, rough, seed, wrap_len, basins, ...]
function sandy_params(cell=8, strut=1.2, holes=sandy_default("holes"), hole_min=sandy_default("hole_min"),
                      hole_max=sandy_default("hole_max"), cavities=sandy_default("cavities"), cavity_size=sandy_default("cavity_size"),
                      pores=sandy_default("pores"), rough=sandy_default("rough"), seed=1, wrap_len=0, basins=sandy_default("basins")) =
    let(Q = [cell, strut, holes, hole_min, hole_max, cavities, cavity_size, pores, rough, seed, wrap_len, basins],
        pit = [for (c=[0:3]) let(p = cell*[3, 1, 0.5, 4][c]) wrap_len > 0 ? wrap_len/max(1, round(wrap_len/p)) : p],
        n = [for (c=[0:3]) wrap_len > 0 ? max(1, round(wrap_len/pit[c])) : 0],
        Q2 = concat(Q, pit, n))
    concat(Q2, [for (c=[0:3]) (1 + rough)*_sd_r(Q2, c, c == 1 && hole_min > hole_max ? 0 : 1)]);   // + pitches, wrap counts, largest radii
// pitch of a kind (0 cavity, 1 pit, 2 pore, 3 basin); on a wrapped wall it divides the wall length exactly
function _sd_pitch(P, c) = P[12 + c];
function _sd_h(P, c, i, j, k) = let(n = P[16 + c], ii = n > 0 ? (i%n + n)%n : i) pat_hash(ii, j, P[9] + 977*c, k);
function _sd_r(P, c, u) = c == 0 ? P[6]*_sd_pitch(P, 0)/2*(0.55 + 0.45*u) :
    c == 1 ? P[0]*(P[3] + (P[4] - P[3])*pow(u, 1.5))/2 : c == 2 ? max(0.5, P[0]*(0.12 + 0.1*u)/2) : P[0]*(0.6 + 0.6*u);
function _sd_rmax(P, c) = P[20 + c];
// a candidate hole: [centre, radius, bounding radius, kind, depth draw, priority, i, j, oval, turn, phase 1..3, size draw]
function _sd_raw(P, c, i, j) = let(B = _sd_lite(P, c, i, j)) len(B) == 0 ? [] : _sd_full(P, B, i, j);
// the part of a candidate the neighbours' check needs: [centre, radius, bounding radius, kind, size draw, priority]
function _sd_lite(P, c, i, j) = let(chance = c == 0 ? P[5] : c == 1 ? P[2] : c == 2 ? P[7] : P[11])
    _sd_h(P, c, i, j, 0) >= chance ? [] : let(u = _sd_h(P, c, i, j, 1), r = _sd_r(P, c, u), p = _sd_pitch(P, c))
    r <= 0 ? [] : [p*[i + _sd_h(P, c, i, j, 2), j + _sd_h(P, c, i, j, 3)], r, r*(1 + P[8]), c, u, _sd_h(P, c, i, j, 5)];
// the whole candidate from its lite part (as _sd_raw)
function _sd_full(P, B, i, j) = let(c = B[3])
    [B[0], B[1], B[2], c, _sd_h(P, c, i, j, 4), B[5], i, j, 0.75 + 0.25*_sd_h(P, c, i, j, 6), 180*_sd_h(P, c, i, j, 7),
     360*_sd_h(P, c, i, j, 8), 360*_sd_h(P, c, i, j, 9), 360*_sd_h(P, c, i, j, 10), B[4], 0.2 + 0.6*_sd_h(P, c, i, j, 11)];
// Hole A shrunk so that it keeps `strut` from every bigger hole and every same-kind hole with a higher priority
// (taken at their full size, so the gap holds whatever happens to them); [] if it would get smaller than 0.5 mm.
// Pores may also sit wholly inside a cavity (a deeper hole in its floor), never across its edge: inside the cavity as
// it is after its own shrinking, and inside its bowl at the narrowest step (0.45 of its radius for up to 8 steps).
// G = the neighbours as grids, one per kind 0..A's kind (_sd_grid; for pores the cavities' grid carries their fitted radius)
function _sd_fitted_r(P, c, i, j) = let(A = _sd_raw(P, c, i, j), F = len(A) == 0 ? [] : _sd_fit(P, A, _sd_grids(P, c, A[0], A[0])))
    len(F) == 0 ? 0 : F[1];
function _sd_fit(P, A, G) = let(
    lim = [for (b=[0:A[3]]) let(g = G[b], pb = _sd_pitch(P, b), R = A[2] + _sd_rmax(P, b) + P[1])
        for (j=[floor((A[0][1] - R)/pb):floor((A[0][1] + R)/pb)]) for (i=[floor((A[0][0] - R)/pb):floor((A[0][0] + R)/pb)])
            if (!(b == A[3] && i == A[6] && j == A[7])) let(B = g[2][j - g[1]][i - g[0]])
            if (len(B) > 0 && (b < A[3] || B[5] > A[5])) let(d = norm(B[0] - A[0]))
                if (d < A[2] + B[2] + P[1] && !(A[3] == 2 && b == 0 && d + A[2] + P[1] <= 0.45*0.75*(1 - P[8])*B[6]))   // 0.75: the narrowest oval
                    (d - B[2] - P[1])/(1 + P[8])],
    r = min(concat([A[1]], lim)))
    r < 0.5 ? [] : [for (q=[0:len(A)-1]) q == 1 ? r : q == 2 ? r*(1 + P[8]) : A[q]];
// the candidates of kind b in the cells covering lo..hi, looked up by index instead of hashed again for every
// neighbour: [i0, j0, rows]; fit adds each one's fitted radius (cavities, for the pores inside them)
function _sd_grid(P, b, lo, hi, fit=false) = let(p = _sd_pitch(P, b), i0 = floor(lo[0]/p), j0 = floor(lo[1]/p))
    [i0, j0, [for (j=[j0:floor(hi[1]/p)]) [for (i=[i0:floor(hi[0]/p)]) let(B = _sd_lite(P, b, i, j))
        fit && len(B) > 0 ? concat(B, [_sd_fitted_r(P, b, i, j)]) : B]]];
// the grids _sd_fit needs for holes of kind c whose centres lie in lo..hi (it looks up to its radius + theirs + strut)
function _sd_grids(P, c, lo, hi) = [for (b=[0:c]) let(e = _sd_rmax(P, c) + _sd_rmax(P, b) + P[1] + 0.01)
    _sd_grid(P, b, lo - [e, e], hi + [e, e], c == 2 && b == 0)];
// the holes of kind c needed to cover `size` around `center`
// (only those that reach into it: on a bent wall every facet asks for its own narrow strip)
function sandy_holes(P, c, size, center=[0, 0]) = let(p = _sd_pitch(P, c), m = _sd_rmax(P, c), lo = center - size/2, hi = center + size/2,
    i0 = floor((lo[0] - m)/p), i1 = floor((hi[0] + m)/p), j0 = floor((lo[1] - m)/p), j1 = floor((hi[1] + m)/p),
    G = c == 3 ? [] : _sd_grids(P, c, lo - [m, m], hi + [m, m]))
    [for (j=[j0:j1]) for (i=[i0:i1]) let(B = c == 3 ? _sd_lite(P, c, i, j) : G[c][2][j - G[c][1]][i - G[c][0]], A = len(B) > 0 ? _sd_full(P, B, i, j) : [])
        if (len(A) > 0 && A[0][0] > lo[0] - A[2] && A[0][0] < hi[0] + A[2] && A[0][1] > lo[1] - A[2] && A[0][1] < hi[1] + A[2])
            let(F = c == 3 ? A : _sd_fit(P, A, G)) if (len(F) > 0) F];
// levels a hole reaches down (1..steps), and whether it narrows like a bowl on the way down
function sandy_hole_levels(A, steps, depth_min=0.3) =
    A[3] == 0 ? max(1, round(steps*(0.7 + 0.3*A[4]))) : A[3] == 1 ? max(1, round(steps*(depth_min + (1 - depth_min)*(0.5*A[13] + 0.5*A[4])))) :
    A[3] == 2 ? steps : 1;
// outline of a hole: a wobbly oval (three waves round it, amplitude `rough`), scaled by f
function sandy_blob_pts(A, rough, f=1) = let(n = max(10, min(28, round(A[1]*f*3.5))))
    [for (q=[0:n-1]) let(a = 360*q/n, rr = A[1]*f*(1 + rough*(A[14]*sin(2*a + A[10]) + (1 - A[14])*0.6*sin(3*a + A[11]) + (1 - A[14])*0.4*sin(5*a + A[12]))))
        A[0] + pat_rot([rr*cos(a), rr*A[8]*sin(a)], A[9])];
module sandy_2d(size, P, center=[0, 0]) {
    difference() {
        translate(center) square(size + 2*[P[0], P[0]], center=true);
        for (c=[0:2]) for (A = sandy_holes(P, c, size, center)) polygon(sandy_blob_pts(A, P[8]));
    }
}
// all four hole lists of a window, to work out once for every level (sandy_level_2d's H)
function sandy_all_holes(P, size, center=[0, 0]) = [for (c=[0:3]) sandy_holes(P, c, size, center)];
// level k of `steps` (1 = lowest): the material whose height reaches k/steps of the relief
// (H = sandy_all_holes(P, size, center), when the caller draws several levels of the same window)
module sandy_level_2d(size, k, steps, P, depth_min=0.3, grain=4, grain_size=1.2, center=[0, 0], H) {
    below = steps - k;                                           // levels between this one and the top
    HH = is_undef(H) ? sandy_all_holes(P, size, center) : H;
    difference() {
        translate(center) square(size + 2*[P[0], P[0]], center=true);
        for (c=[0:2]) for (A = HH[c]) let(m = sandy_hole_levels(A, steps, depth_min))
            if (below < m) polygon(sandy_blob_pts(A, P[8], c == 2 ? 1 : sqrt(1 - pow(below/m, 2))));
        if (k == steps) {
            for (A = HH[3]) polygon(sandy_blob_pts(A, P[8]));   // the lumpy surface
            if (grain > 0 && grain_size > 0) {
                p = _sd_pitch(P, 1);
                for (j=[floor((center[1] - size[1]/2 - grain_size)/p):floor((center[1] + size[1]/2 + grain_size)/p)])
                    for (i=[floor((center[0] - size[0]/2 - grain_size)/p):floor((center[0] + size[0]/2 + grain_size)/p)])
                        for (g=[0:1:ceil(grain) - 1]) if (g < floor(grain) || _sd_h(P, 1, i, j, 400) < grain - floor(grain))
                            translate(p*[i + _sd_h(P, 1, i, j, 100 + 2*g), j + _sd_h(P, 1, i, j, 101 + 2*g)])
                                scale([1, 0.7 + 0.3*_sd_h(P, 1, i, j, 500 + g)]) circle(d=grain_size*(0.6 + 0.8*_sd_h(P, 1, i, j, 300 + g)), $fn=7);
            }
        }
    }
}


// ----------------------- lib/patterns/decorative.scad -----------------------
// Decorative patterns: fish scales, Truchet arcs, Girih star & cross, asanoha.
// Use:  use <../../lib/patterns.scad> and pattern_2d("fish_scales", ...), or use this file for the single generators.
// Frame: XY plane, anchored on the origin, covers `size` (centred) and a little more; not clipped.
// The *_2d modules return the MATERIAL of the line pattern (scale edges, arcs, straps).

TRUCHET_VARIATIONS = ["random", "alternate", "rows", "uniform"];
FISH_STEP_GAP = 0.03;          // mm the upper shingle steps are pulled in (keeps touching rims apart)

// ---------- fish scales ----------
// cell = [scale width, scale height]. Scales hang tip-down in rows; each row covers the top of the row below
// by `overlap` (share of the height). curvature 0.2..1 = share of the height taken by the round tip (1 = no
// straight sides). stagger shifts every other row (0.5 = classic).
function fish_scale_pts(w, h, curvature=0.7, grow=0, n=20) = let(he = h*curvature)
    concat([[-w/2 - grow, grow], [-w/2 - grow, -(h - he)]],
           [for (i=[1:n-1]) let(a = 180 + i*180/n) [(w/2 + grow)*cos(a), -(h - he) + (he + grow)*sin(a)]],
           [[w/2 + grow, -(h - he)], [w/2 + grow, grow]]);
function fish_row_pitch(cell, overlap=0.4) = pat_xy(cell)[1]*(1 - overlap);
// all scales of row j (their full shapes, grown by `grow`); shift moves them up
module fish_row_2d(size, j, cell, overlap=0.4, curvature=0.7, stagger=0.5, grow=0, shift=0, center=[0, 0]) {
    c = pat_xy(cell);
    for (i=[pat_i0(size[0], c[0], center[0]):pat_i1(size[0], c[0], center[0])]) translate([(i + (abs(j)%2)*stagger)*c[0], j*fish_row_pitch(cell, overlap) + c[1]/2 + shift])
        polygon(fish_scale_pts(c[0], c[1], curvature, grow));
}
// the part of row j that shows: its scales minus the rows above, which lie on top of it
module fish_visible_2d(size, j, cell, overlap=0.4, curvature=0.7, stagger=0.5, center=[0, 0]) {
    cover = ceil(1/(1 - overlap)) - 1;                    // how many rows above reach down onto this one
    difference() {
        fish_row_2d(size, j, cell, overlap, curvature, stagger, 0, 0, center);
        for (k=[1:1:cover]) fish_row_2d(size, j + k, cell, overlap, curvature, stagger, 0, 0, center);
    }
}
// line pattern: the visible edge of every scale, `strut` wide
module fish_scales_2d(size, cell=[12, 12], strut=0.8, overlap=0.4, curvature=0.7, stagger=0.5, center=[0, 0]) {
    rp = fish_row_pitch(cell, overlap);
    cover = ceil(1/(1 - overlap)) - 1;
    // closing by a hair: where two outlines meet in a single point the gap between them would pinch to nothing
    offset(delta=-FISH_STEP_GAP) offset(delta=FISH_STEP_GAP)
    for (j=[pat_i0(size[1], rp, center[1], 2):pat_i1(size[1], rp, center[1], 2)]) difference() {
        fish_row_2d(size, j, cell, overlap, curvature, stagger, strut/2, 0, center);
        fish_row_2d(size, j, cell, overlap, curvature, stagger, -strut/2, 0, center);
        for (k=[1:1:cover]) fish_row_2d(size, j + k, cell, overlap, curvature, stagger, -strut/2, 0, center);
    }
}
// shingle relief, level k of `steps` (1 = lowest, covers everything): each scale rises towards its tip in steps.
// Extrude level k from 0 to k/steps of the relief height (lib/patterns.scad does this).
module fish_scales_level_2d(size, k, steps=3, cell=[12, 12], overlap=0.4, curvature=0.7, stagger=0.5, center=[0, 0]) {
    rp = fish_row_pitch(cell, overlap);
    d = fish_row_pitch(cell, overlap)*(steps - k + 1)/steps;      // the rim left at this level is this deep
    // the upper levels are pulled in by a hair: rims of neighbouring scales would otherwise touch in single
    // points, which is not a printable (manifold) solid
    offset(delta=k > 1 ? -FISH_STEP_GAP : 0) for (j=[pat_i0(size[1], rp, center[1], 2):pat_i1(size[1], rp, center[1], 2)]) difference() {
        fish_visible_2d(size, j, cell, overlap, curvature, stagger, center);
        if (k > 1) fish_row_2d(size, j, cell, overlap, curvature, stagger, 0, d, center);
    }
}

// ---------- Truchet arcs ----------
// Square tiles of `cell`, each with two quarter rings (width `strut`) around opposite corners. The rings end on
// the middle of the tile edges, so neighbouring tiles always join into continuous paths.
// variation: "random" (per tile from the seed; bias = share of tiles turned the other way), "alternate"
// (checkerboard: circles), "rows", "uniform" (diagonal waves).
// wrap = n > 0: the tiles repeat every n columns (for a wall that is n tiles round; use an even n)
function truchet_flip(i0, j, variation="random", seed=1, bias=0.5, wrap=0) = let(i = wrap > 0 ? (i0%wrap + wrap)%wrap : i0)
    variation == "alternate" ? (abs(i) + abs(j))%2 == 1 :
    variation == "rows" ? abs(j)%2 == 1 :
    variation == "uniform" ? false : pat_hash(i, j, seed, 2) < bias;
function _arc_band_pts(c, r, w, a0, a1, n=14) = concat(
    [for (i=[0:n]) c + (r + w/2)*[cos(a0 + (a1 - a0)*i/n), sin(a0 + (a1 - a0)*i/n)]],
    [for (i=[n:-1:0]) c + (r - w/2)*[cos(a0 + (a1 - a0)*i/n), sin(a0 + (a1 - a0)*i/n)]]);
module truchet_arcs_2d(size, cell=12, strut=1.6, variation="random", seed=1, bias=0.5, center=[0, 0], wrap=0) {
    e = 0.3;                                                            // e: degrees of overlap between tiles
    for (j=[pat_i0(size[1], cell, center[1]):pat_i1(size[1], cell, center[1])])
    for (i=[pat_i0(size[0], cell, center[0]):pat_i1(size[0], cell, center[0])]) translate([i*cell, j*cell])
        for (q = truchet_flip(i, j, variation, seed, bias, wrap) ? [[-1, 1, 270], [1, -1, 90]] : [[-1, -1, 0], [1, 1, 180]])
            polygon(_arc_band_pts([q[0], q[1]]*cell/2, cell/2, strut, q[2] - e, q[2] + 90 + e));
}

// ---------- Girih star & cross ----------
// The classic star-and-cross strapwork: eight-point stars on a square grid of pitch `cell`, touching at their
// tips; the gaps between four stars are the four-armed crosses. The straps follow the star outlines, `strut` wide.
// star = star diameter tip to tip (default = cell: stars touch). With star < cell, straight straps join the tips.
// star_ratio = inner corner radius / tip radius (default 0.765 = two overlapping squares, the true 8/2 star).
GIRIH_RATIO = cos(45)/cos(22.5);
function girih_star_pts(R, ratio=GIRIH_RATIO) = [for (i=[0:15]) (i%2 == 0 ? R : R*ratio)*[cos(i*22.5), sin(i*22.5)]];
// distance of the star's edges from its centre: growing the star by d scales it by (edge + d)/edge
function girih_edge_dist(R, ratio=GIRIH_RATIO) = let(p = girih_star_pts(R, ratio)) abs(p[0][0]*p[1][1] - p[1][0]*p[0][1])/norm(p[1] - p[0]);
module girih_star_cross_2d(size, cell=24, strut=1.6, star, star_ratio, center=[0, 0]) {
    D = is_undef(star) ? cell : star; R = D/2;
    ratio = is_undef(star_ratio) ? GIRIH_RATIO : star_ratio;
    assert(D <= cell + 0.001, str("girih_star_cross: star ", D, " is larger than the repeat spacing ", cell));
    d = girih_edge_dist(R, ratio);
    for (j=[pat_i0(size[1], cell, center[1]):pat_i1(size[1], cell, center[1])])
    for (i=[pat_i0(size[0], cell, center[0]):pat_i1(size[0], cell, center[0])]) translate([i*cell, j*cell]) {
        polygon(concat(girih_star_pts(R*(d + strut/2)/d, ratio), girih_star_pts(R*(d - strut/2)/d, ratio)),
                [[for (k=[0:15]) k], [for (k=[16:31]) k]]);
        if (cell - D > 0.001) for (a=[0, 90]) rotate(a) translate([cell/2, 0]) square([cell - D + strut, strut], center=true);
    }
}

// ---------- asanoha (hemp leaf) ----------
// The Japanese hemp-leaf pattern: a grid of equilateral triangles (side `cell`) in which every triangle is split by
// lines from its centre to its three corners, so that six-pointed stars form around every grid point.
// The openings are the 3 slim triangles of each grid triangle. orient: "up" = a family of grid lines along X,
// "side" = along Y (the stars then point up and down).
function asanoha_opening(cell, strut) = 2*(cell*(sqrt(3)/6)/(1 + 2/sqrt(3)) - strut/2);   // width of the slim triangles
function asanoha_holes(size, cell=18, strut=1.2, center=[0, 0]) = let(H = cell*sqrt(3)/2)
    [for (j=[pat_i0(size[1], H, center[1], 2):pat_i1(size[1], H, center[1], 2)])
     for (i=[pat_i0(size[0], cell, center[0] - j*cell/2, 2):pat_i1(size[0], cell, center[0] - j*cell/2, 2)])
        let(p0 = [i*cell + j*cell/2, j*H])
        for (t=[[p0, p0 + [cell, 0], p0 + [cell/2, H]], [p0 + [cell, 0], p0 + [cell*3/2, H], p0 + [cell/2, H]]])
            let(g = (t[0] + t[1] + t[2])/3)
            for (k=[0:2]) pat_inset_tri([t[k], t[(k + 1)%3], g], strut/2)];
module asanoha_2d(size, cell=18, strut=1.2, orient="up", center=[0, 0]) {
    side = orient == "side";
    s = side ? [size[1], size[0]] : size;
    c = side ? pat_rot(center, -90) : center;
    rotate(side ? 90 : 0) pat_plate_with_holes(s + [3*cell, 2*cell], asanoha_holes(s, cell, strut, c), c);
}


// ----------------------- lib/patterns/relief.scad -----------------------
// Surface relief patterns: flowing waves, concentric ripples, fluted / reeded ribs.
// Use:  use <../../lib/patterns.scad> and pattern_2d("flowing_waves", ...), or use this file for the single generators.
// Frame: XY plane, anchored on the origin, covers `size` (centred) and a little more; not clipped.
// The *_2d modules return the MATERIAL (ribs, rings).

// ---------- flowing waves ----------
// Parallel ribs along X that follow a sine wave. cell = rib pitch (centre to centre), strut = rib width
// (measured across the rib, the same everywhere), amplitude and wavelength of the wave, phase (degrees) of the
// first rib, shift (degrees) added from rib to rib (0 = ribs run parallel, 180 = neighbours mirror each other).
// The wave repeats every `wavelength`, so panels cut at multiples of it join without a visible seam.
function wave_max_slope(amplitude, wavelength) = amplitude*2*PI/wavelength;
function wave_min_radius(amplitude, wavelength) = amplitude == 0 ? 1e9 : pow(wavelength/(2*PI), 2)/amplitude;    // tightest bend of the centre line
// smallest gap between two neighbouring ribs (they come closest where the wave is steepest; exact for shift = 0)
function wave_gap(cell, strut, amplitude, wavelength, shift=0) = let(v = cell - 2*amplitude*abs(sin(shift/2)))
    v/sqrt(1 + pow(wave_max_slope(amplitude, wavelength), 2)) - strut;
function wave_rib_pts(L, y0, strut, amplitude, wavelength, phase, n, xc=0) = let(
    k = 360/wavelength,
    c = [for (i=[0:n]) let(x = xc - L/2 + i*L/n, s = amplitude*k*PI/180*cos(k*x + phase), u = [-s, 1]/norm([s, 1]))
        [[x, y0 + amplitude*sin(k*x + phase)], u*strut/2]])
    concat([for (p=c) p[0] + p[1]], [for (i=[n:-1:0]) c[i][0] - c[i][1]]);
// ties > 0 joins every rib to the next with a short bar, `ties` wavelengths apart, so the ribs form one network
// that prints and stays stiff when the pattern is cut through. The bars sit where two ribs come closest
// (shift != 0), or alternately on the crests and in the troughs (parallel ribs), like the bonds of brickwork.
function wave_tie_x(j, wavelength, phase=0, shift=0) = let(
    target = shift == 0 ? (abs(j)%2 == 0 ? 90 : 270) : (sin(shift/2) > 0 ? 180 : 0))
    (target - phase - j*shift - shift/2)*wavelength/360;
module flowing_waves_2d(size, cell=8, strut=2.4, amplitude=3, wavelength=30, phase=0, shift=0, center=[0, 0], ties=0) {
    assert(wave_min_radius(amplitude, wavelength) > strut/2, str("flowing_waves: the wave bends tighter (radius ",
        wave_min_radius(amplitude, wavelength), ") than half the rib width ", strut/2, ": lower the amplitude or raise the wavelength"));
    L = size[0] + 2*cell; n = max(8, ceil(L/wavelength*32));
    for (j=[pat_i0(size[1] + 2*amplitude, cell, center[1]):pat_i1(size[1] + 2*amplitude, cell, center[1])])
        polygon(wave_rib_pts(L, j*cell, strut, amplitude, wavelength, phase + j*shift, n, center[0]));
    if (ties > 0) for (j=[pat_i0(size[1] + 2*amplitude, cell, center[1]):pat_i1(size[1] + 2*amplitude, cell, center[1])]) {
        P = wavelength*ties; x0 = wave_tie_x(j, wavelength, phase, shift);
        for (m=[floor((center[0] - L/2 - x0)/P):ceil((center[0] + L/2 - x0)/P)]) let(x = x0 + m*P,
            ya = j*cell + amplitude*sin(360*x/wavelength + phase + j*shift),
            yb = (j + 1)*cell + amplitude*sin(360*x/wavelength + phase + (j + 1)*shift))
            translate([x - strut/2, ya]) square([strut, yb - ya]);
    }
}

// ---------- concentric ripples ----------
// Rings around one or more centres. cell = ring spacing, strut = ring width, rings = number of rings per centre
// (0 = as many as needed to fill `size`), first = radius of the first ring (default = cell), centers = list of
// [x, y]. spokes > 0 adds that many radial bars per centre, which ties the rings into one connected web (needed
// for cut-through and open-lattice use; plain rings are loose).
function ripple_count(size, cell, rings=0, first, centers=[[0, 0]]) = rings > 0 ? rings :
    ceil((norm(size)/2 + max([for (c=centers) norm(c)]) - (is_undef(first) ? cell : first))/cell) + 1;
function ripple_radius(i, cell, first) = (is_undef(first) ? cell : first) + (i - 1)*cell;      // ring i = 1..n
module ripple_rings_2d(i0, i1, cell=6, strut=2, first, centers=[[0, 0]], spokes=0) {
    for (c=centers) translate(c) {
        for (i=[i0:1:i1]) let(r = ripple_radius(i, cell, first), fn = max(32, min(180, ceil(r*2.5))))
            difference() { circle(r=r + strut/2, $fn=fn); if (r > strut/2) circle(r=r - strut/2, $fn=fn); }
        if (spokes > 0 && i1 > i0) for (a=[0:spokes-1]) rotate(a*360/spokes)
            translate([ripple_radius(i0, cell, first), -strut/2]) square([ripple_radius(i1, cell, first) - ripple_radius(i0, cell, first), strut]);
    }
}
// (rings always start at their centre, so a window far from it still needs every ring up to there)
module concentric_ripples_2d(size, cell=6, strut=2, rings=0, first, centers=[[0, 0]], spokes=0, center=[0, 0]) {
    ripple_rings_2d(1, ripple_count(size + 2*[abs(center[0]), abs(center[1])], cell, rings, first, centers), cell, strut, first, centers, spokes);
}
// relief with falloff, level k of `steps` (1 = lowest, all rings): the inner rings rise higher than the outer ones
module concentric_ripples_level_2d(size, k, steps=4, cell=6, strut=2, rings=0, first, centers=[[0, 0]], spokes=0, center=[0, 0]) {
    n = ripple_count(size + 2*[abs(center[0]), abs(center[1])], cell, rings, first, centers);
    ripple_rings_2d(1, ceil(n*(steps - k + 1)/steps), cell, strut, first, centers, spokes);
}

// ---------- fluted / reeded ribs ----------
// Parallel straight ribs, like a fluted column or a reeded vase. cell = rib pitch, strut = rib width (reeded) or
// groove width (fluted); strut = cell makes them touch, as on most reeded vases. orient: "vertical" = ribs along
// Y (upright on a wall built with lib/shell.scad), "horizontal" = along X.
// Its natural 3D form (see fluted_level_2d) has a rounded profile:
//   style "reeded"  convex half-round ribs standing on the surface
//   style "fluted"  concave half-round grooves sunk into a band of the relief height
//   style "ribbed"  flat-topped ribs (a plain extrusion)
// Cut through, the ribs are tied like flowing waves (ties every tie_pitch, staggered like brick bonds).
FLUTE_STYLES = ["reeded", "fluted", "ribbed"];
FLUTE_ORIENTS = ["vertical", "horizontal"];
FLUTE_FLOOR = 0.25;      // fluted style: groove bottoms stay this share of the relief height above the surface
module _flute_turn(orient, size, center) {
    if (orient == "vertical") rotate(90) children(); else children();
}
module fluted_2d(size, cell=6, strut=6, orient="vertical", tie_pitch=0, ties=0, center=[0, 0]) {
    v = orient == "vertical";
    s = v ? [size[1], size[0]] : size; c = v ? pat_rot(center, -90) : center;
    rotate(v ? 90 : 0) flowing_waves_2d(s, cell, min(strut, cell), 0, tie_pitch > 0 ? tie_pitch : 4*cell, 0, 0, c, ties);
}
// level k of `steps` of the rounded relief (extrude level k from 0 to k/steps of the relief height)
module fluted_level_2d(size, k, steps=6, cell=6, strut=6, style="reeded", orient="vertical", center=[0, 0]) {
    v = orient == "vertical";
    s = v ? [size[1], size[0]] : size; c = v ? pat_rot(center, -90) : center;
    t = (k - 0.5)/steps;                                          // height share this level stands for
    w = min(strut, cell);
    L = s[0] + 2*cell;
    rows = [pat_i0(s[1], cell, c[1], 2):pat_i1(s[1], cell, c[1], 2)];
    rotate(v ? 90 : 0) {
        if (style == "fluted") difference() {                     // concave grooves: the band minus each groove's
            translate(c) square([L, s[1] + 4*cell], center=true);   // width at this height; the grooves keep a floor of
            if (t > FLUTE_FLOOR) for (j=rows)                       // FLUTE_FLOOR x the relief height, so the band is one piece
                translate([c[0], j*cell]) square([L + 1, w*sqrt(1 - pow(1 - (t - FLUTE_FLOOR)/(1 - FLUTE_FLOOR), 2))], center=true);
        }
        else for (j=rows) translate([c[0], j*cell])                // convex ribs: narrower towards the top
            square([L, style == "ribbed" ? w : w*sqrt(1 - t*t)], center=true);
    }
}


// ----------------------- lib/patterns.scad -----------------------
// Parametric patterns for any flat surface: walls, floors, roofs, lids, panels, inserts.
// Use:  use <../../lib/patterns.scad>
//
// Three layers, so a project only picks a pattern by name and says how to apply it:
//   1. pattern engine      pattern_2d() / pattern_3d(): the bare pattern (generators in lib/patterns/*.scad)
//   2. surface application pattern_cutout_2d(), pattern_panel_2d(), pattern_relief(), pattern_cutter(),
//                          pattern_lining(), and pattern_panel(mode, ...) which builds a whole decorated panel
//   3. project geometry    the project places the result with ordinary translate() / rotate()
//
// Frame (every module here): the pattern lies in the XY plane, centred on the origin, inside the rectangle
// `size` = [x, y]. The decorated surface is the plane z = 0 with its outside towards +Z:
//   pattern_3d / pattern_relief   stand on z = 0 and rise to z = h
//   pattern_cutter                reaches from z = 0 down to z = -depth (subtract it from the host)
//   pattern_lining                lies on z = 0, t thick
//   pattern_panel                 is a slab from z = 0 to z = t with the decorated face on top (relief above t)
// To decorate a vertical wall, a sloped roof or any other flat face, build in this frame and then move it:
// e.g. rotate([90, 0, 0]) for a wall facing -Y. Nothing in here assumes a horizontal surface.
//
// Children: the modules take the surface outline as a 2D child (any shape inside `size`); without a child
// the outline is the rectangle `size`. pattern_2d / pattern_3d use the child only to clip the pattern.
//
// A pattern is described by a name or by a spec (one spec, many uses):
//   p = pattern_spec("hex_honeycomb", cell=12, strut=1.5, angle=15);
//   pattern_2d(p, [100, 80]);            pattern_2d("voronoi", [100, 80], cell=10, seed=7);

// ---------- option lists ----------
PATTERNS = ["hex_honeycomb", "square_grid", "diamond_lattice", "triangular_lattice",     // geometric lattices
            "cube_rosette",
            "basket_weave", "tri_weave",                                                  // woven (3D)
            "voronoi", "sandy",                                                           // organic
            "fish_scales", "truchet_arcs", "girih_star_cross", "asanoha",                 // decorative
            "flowing_waves", "concentric_ripples", "fluted"];                             // surface relief
PATTERN_MODES   = ["solid", "through_cut", "open_lattice", "raised", "recessed", "overlay"];   // pattern_panel(mode)
PATTERN_CUTS    = ["cells", "lines"];              // what a cut removes: the openings between the pattern, or the pattern itself
RELIEF_PROFILES = ["flat", "round"];               // top of raised elements
LINING_MODES    = ["through_cut", "raised", "recessed"];
LINING_EDGES    = ["square", "chamfer"];

// smallest printable rib and opening (mm); change them per spec with pattern_spec(min_strut=, min_opening=)
PAT_MIN_STRUT   = 0.8;
PAT_MIN_OPENING = 1.0;
PAT_EPS = 0.01;                                    // overlap between stacked layers, so they fuse

// ---------- pattern spec ----------
// [cell, strut] defaults: cell = repeat pitch, strut = rib / strip / line width (see lib/README.md for each pattern)
function pattern_default(name) =
    name == "hex_honeycomb" ? [12, 1.5] : name == "square_grid" ? [10, 1.5] :
    name == "diamond_lattice" ? [[12, 18], 1.5] : name == "triangular_lattice" ? [14, 1.5] :
    name == "basket_weave" ? [10, 7] : name == "tri_weave" ? [24, 3] :
    name == "voronoi" ? [14, 1.5] : name == "sandy" ? [8, 1.2] : name == "fish_scales" ? [[12, 12], 0.8] :
    name == "truchet_arcs" ? [12, 1.6] : name == "girih_star_cross" ? [24, 1.6] :
    name == "flowing_waves" ? [8, 2.4] : name == "concentric_ripples" ? [6, 2] :
    name == "cube_rosette" ? [10, 2] : name == "asanoha" ? [18, 1.2] : name == "fluted" ? [6, 6] : undef;
function pattern_known(name) = !is_undef(pattern_default(name));

// name      one of PATTERNS
// cell      repeat pitch, number or [x, y]          strut    rib / strip / line width, number or [a, b]
// angle     rotation of the pattern (degrees)       offset   [x, y] shift of the pattern (phase), in its own axes
// density   >1 = more, smaller cells (pitch = cell/density; strut unchanged)
// seed      for the patterns with random variation  scale    [x, y] stretch of the finished pattern (also stretches ribs)
// opts      pattern-specific settings as [["key", value], ...] (see pattern_opt_keys())
// min_strut, min_opening   printability limits checked by every module (0 = no check)
function pattern_spec(name, cell, strut, angle=0, offset=[0, 0], density=1, seed=1, scale=[1, 1], opts=[],
                      min_strut=PAT_MIN_STRUT, min_opening=PAT_MIN_OPENING) =
    assert(pattern_known(name), str("unknown pattern \"", name, "\"; choose one of ", PATTERNS))
    assert(density > 0, "pattern density must be above 0")
    [name, is_undef(cell) ? pattern_default(name)[0] : cell, is_undef(strut) ? pattern_default(name)[1] : strut,
     angle, offset, density, seed, pat_xy(scale), opts, min_strut, min_opening];
// A spec sized from the pattern's defaults, for projects that let the user leave sizes at 0 ("automatic"):
// k scales the default cell and rib together; cell > 0 sets the cell (two-size cells keep their proportion);
// strut > 0 sets the rib width, otherwise it is the scaled default but not below strut_min.
function pattern_sized(name, k=1, cell=0, strut=0, angle=0, seed=1, opts=[], strut_min=0,
                       min_strut=PAT_MIN_STRUT, min_opening=PAT_MIN_OPENING) = let(
    d = pattern_default(name), d0 = is_list(d[0]) ? d[0][0] : d[0], kc = cell > 0 ? cell/d0 : k)
    pattern_spec(name, is_list(d[0]) ? [for (x=d[0]) x*kc] : d[0]*kc,
                 strut > 0 ? strut : name == "basket_weave" ? d[1]*k : max(strut_min, d[1]*k),
                 angle, seed=seed, opts=opts, min_strut=min_strut, min_opening=min_opening);
// settings each pattern reads from opts (anything else is ignored)
function pattern_opt_keys(name) =
    name == "hex_honeycomb" ? ["orient"] : name == "square_grid" ? ["stagger"] :
    name == "triangular_lattice" ? ["alternate", "orient"] :
    name == "basket_weave" || name == "tri_weave" ? ["lift", "style"] :
    name == "voronoi" ? ["irregularity", "min_cell", "round"] :
    name == "sandy" ? ["holes", "hole_min", "hole_max", "cavities", "cavity_size", "pores", "rough", "basins", "depth_min", "grain", "grain_size", "steps"] :
    name == "fish_scales" ? ["overlap", "curvature", "stagger", "shingle", "steps"] :
    name == "truchet_arcs" ? ["variation", "bias"] : name == "girih_star_cross" ? ["star", "star_ratio"] :
    name == "flowing_waves" ? ["amplitude", "wavelength", "phase", "shift", "ties"] :
    name == "concentric_ripples" ? ["rings", "first", "centers", "spokes", "falloff", "steps"] :
    name == "cube_rosette" ? ["cubes"] : name == "asanoha" ? ["orient"] :
    name == "fluted" ? ["style", "orient", "steps", "tie_pitch", "ties"] : [];
// the sandy pattern's settings as opts (projects expose these in their Customizer, see lib/README.md)
// (defaults: sandy_defaults() in patterns/organic.scad)
function pattern_sandy_opts(holes, hole_min, hole_max, cavities, cavity_size, pores, rough, basins, depth_min, grain, grain_size, steps) =
    let(v = [holes, hole_min, hole_max, cavities, cavity_size, pores, rough, basins, depth_min, grain, grain_size, steps])
    [for (i=[0:len(v)-1]) if (!is_undef(v[i])) [sandy_defaults()[i][0], v[i]]];
function _sdo(s, key) = _po(s, key, sandy_default(key));          // a sandy setting of a spec, or its default
// the sandy generator's parameter list from a spec
function _pat_sandy_P(s) = let(c = pat_xy(_pc(s))[0]) sandy_params(c, pat_xy(s[2])[0], _sdo(s, "holes"), _sdo(s, "hole_min"),
    _sdo(s, "hole_max"), _sdo(s, "cavities"), _sdo(s, "cavity_size"), _sdo(s, "pores"), _sdo(s, "rough"), s[6],
    _po(s, "wrap", 0)*c, _sdo(s, "basins"));
function pat_opt(opts, key, default) = let(r = [for (e=opts) if (e[0] == key) e[1]]) len(r) > 0 ? r[0] : default;

// a name (plus the common settings given as arguments) or a ready spec -> spec
function _ps(p, cell, strut, angle, seed, opts) = is_string(p)
    ? pattern_spec(p, cell, strut, is_undef(angle) ? 0 : angle, seed=is_undef(seed) ? 1 : seed, opts=is_undef(opts) ? [] : opts) : p;
function _pc(s) = s[1]/s[5];                                   // effective cell
function _po(s, key, default) = pat_opt(s[8], key, default);

function pattern_is_3d(p) = let(n = is_string(p) ? p : p[0]) n == "basket_weave" || n == "tri_weave";
// true if the pattern's material forms one network that reaches the edge of any outline (so it can stand
// alone as an open lattice or stay in one piece when its cells are cut through)
function pattern_is_connected(p) = let(s = _ps(p), n = s[0])
    n == "truchet_arcs" ? false : n == "concentric_ripples" ? let(sp = _po(s, "spokes", undef)) is_undef(sp) || sp > 0 :
    n == "fluted" ? let(t = _po(s, "ties", undef)) is_undef(t) || t > 0 : true;
// Line patterns need ties when they are cut through: without them the lines only hang on the frame (they
// would print as long bridges and flex). Wherever the cells are cut out, a spec that does not say otherwise gets
// them: flowing_waves ties = 1 (a bar between neighbouring ribs every wavelength), fluted ties = 1 (every
// tie_pitch, default 4 ribs), concentric_ripples spokes = 6.
// Set opts ["ties", 0] / ["spokes", 0] to switch them off, or a number to choose. Reliefs are left as they are.
function pattern_tied(p) = let(s = _ps(p), add =
    (s[0] == "flowing_waves" || s[0] == "fluted") && is_undef(_po(s, "ties", undef)) ? [["ties", 1]] :
    s[0] == "concentric_ripples" && is_undef(_po(s, "spokes", undef)) ? [["spokes", 6]] : [])
    len(add) == 0 ? s : [for (i=[0:len(s)-1]) i == 8 ? concat(s[8], add) : s[i]];
// Wrapping a pattern round a closed wall: it only closes without a seam if it repeats after exactly the length
// of the wall. pattern_period(p) = the length along X after which a pattern repeats (0 = it does not).
// pattern_wrapped(p, L) = the same pattern, adjusted as little as possible so that L is a whole number of
// repeats: the cell size is scaled by a few percent (rib widths stay), flowing waves get a fitting wavelength,
// and the random patterns (voronoi, sandy, truchet_arcs) are made to repeat after L. Rotated or stretched patterns and
// concentric ripples are returned unchanged (they cannot be made to repeat this way).
function pattern_period(p) = let(s = _ps(p), n = s[0], c = pat_xy(_pc(s))[0])
    n == "hex_honeycomb" ? (_po(s, "orient", "pointy") == "flat" ? c*sqrt(3) : c) :
    n == "triangular_lattice" ? (_po(s, "orient", "up") == "side" ? c*sqrt(3) : c) :
    n == "basket_weave" ? 2*c : n == "tri_weave" ? c/sin(60) :
    n == "truchet_arcs" ? 2*c :
    n == "flowing_waves" ? _po(s, "wavelength", 30) : n == "concentric_ripples" ? 0 :
    n == "cube_rosette" ? 3*sqrt(3)*c :                        // the cube / rosette colouring repeats every third hexagon
    n == "asanoha" ? (_po(s, "orient", "up") == "side" ? c*sqrt(3) : c) :
    n == "fluted" ? (_po(s, "orient", "vertical") == "vertical" ? c : 0) : c;
function pattern_wrapped(p, L) = let(s = _ps(p), per = pattern_period(s))
    s[3] != 0 || s[7] != [1, 1] || per <= 0 ? s : let(
        n = max(1, round(L/per)), k = L/(n*per),
        add = s[0] == "flowing_waves" ? [["wavelength", L/n]] :
              s[0] == "voronoi" || s[0] == "sandy" ? [["wrap", n]] : s[0] == "truchet_arcs" ? [["wrap", 2*n]] : [],
        cell = s[0] == "flowing_waves" ? s[1] : is_list(s[1]) ? [for (x=s[1]) x*k] : s[1]*k,
        strut = s[0] == "fluted" && pat_xy(s[2])[0] >= pat_xy(s[1])[0] - 0.001 ? s[2]*k : s[2])   // touching ribs stay touching
        [for (i=[0:len(s)-1]) i == 1 ? cell : i == 2 ? strut : i == 8 ? concat(add, s[8]) : s[i]];
// the same pattern moved by d = [x, y] on the surface (the anchor of the pattern goes to d)
function pattern_shift(p, d) = let(s = _ps(p), q = pat_rot(d, -s[3])) [for (i=[0:len(s)-1]) i == 4 ? s[4] + q : s[i]];

// levels of an engraving that goes in at several depths (sandy), 1 for the others
function pattern_recess_levels(p) = let(s = _ps(p)) s[0] == "sandy" ? pattern_levels(s) : 1;
// what engraving ("recessed") removes: the pattern's lines, or for sandy its holes (the openings), so the stone
// keeps its surface and the holes go in
function pattern_engrave_cut(p) = (is_string(p) ? p : p[0]) == "sandy" ? "cells" : "lines";

// ---------- printability ----------
// does a wall cut out in this pattern need support when it prints upright? Openings with flat tops wider than about
// 20 mm (at most a cell less its rib, about 0.85 of it real), or ribs whose lowest points start in mid-air
function pattern_airy(p, mode) = (mode == "through_cut" || mode == "open_lattice") && (let(s = _ps(p), f = pattern_features(s))
    max(f[1], pat_xy(_pc(s))[0] - f[0]) > 25 || s[0] == "flowing_waves" || s[0] == "concentric_ripples");
// [smallest rib width, smallest opening] of a spec
function pattern_features(p) = let(s = _ps(p), n = s[0], c = pat_xy(_pc(s)), st = pat_xy(s[2]))
    n == "hex_honeycomb" ? [st[0], c[0] - st[0]] :
    n == "square_grid" ? [min(st), min(c[0] - st[0], c[1] - st[1])] :
    n == "diamond_lattice" ? [st[0], 2*(c[0]*c[1]/4/norm(c/2) - st[0]/2)] :
    n == "triangular_lattice" ? [st[0], 2*(c[0]/(2*sqrt(3)) - st[0]/2)] :
    n == "basket_weave" ? [st[0], c[0] - st[0]] :
    n == "tri_weave" ? [st[0], tri_weave_opening(c[0], st[0])] :
    n == "voronoi" ? [st[0], c[0]/2 - st[0]] :
    n == "sandy" ? [st[0], max(_sdo(s, "hole_min"), _sdo(s, "hole_max"), 3*_sdo(s, "cavity_size"))*c[0]] :   // smaller pits than min_opening simply stay closed
    n == "fish_scales" ? [st[0], min(c[0], fish_row_pitch(c, _po(s, "overlap", 0.4))) - st[0]] :
    n == "truchet_arcs" ? [st[0], c[0]/2 - st[0]] :
    n == "girih_star_cross" ? [st[0], 0.29*_po(s, "star", c[0]) - st[0]] :
    n == "flowing_waves" ? [st[0], wave_gap(c[0], st[0], _po(s, "amplitude", 3), _po(s, "wavelength", 30), _po(s, "shift", 0))] :
    n == "cube_rosette" ? [st[0], _po(s, "cubes", "sparse") == "all" ? 2*(c[0]*sin(60)/2 - st[0]/2) : 2*(c[0]/(2*sqrt(3)) - st[0]/2)] :
    n == "asanoha" ? [st[0], asanoha_opening(c[0], st[0])] :
    n == "fluted" ? [min(st[0], c[0]), c[0] - st[0]] :
    [st[0], c[0] - st[0]];
// "" if the spec is printable, otherwise what is wrong (use in an assert, or show it to the user)
function pattern_problem(p) = let(s = _ps(p), f = pattern_features(s), closed = (s[0] == "basket_weave" && f[1] < 0.001) || (s[0] == "fluted" && f[1] < s[10]))   // closed weave / touching ribs: fine
    s[9] > 0 && f[0] < s[9] - 0.001 ? str(s[0], ": rib/strip width ", f[0], " is below min_strut ", s[9]) :
    f[1] < -0.001 && !closed ? str(s[0], ": strut ", s[2], " does not fit into cell ", _pc(s), " (elements overlap)") :
    s[10] > 0 && !closed && f[1] < s[10] - 0.001 ? str(s[0], ": openings are about ", f[1], " wide, below min_opening ", s[10],
        " (larger cell, thinner strut, or lower density)") : "";

// ---------- layer 1: pattern engine ----------
// the bare 2D pattern (material), generated to cover `cover` around the origin, in the pattern's own axes
module _pat_gen_2d(s, cover, g=[0, 0]) {
    n = s[0]; c = _pc(s); st = s[2];
    if (n == "hex_honeycomb") hex_honeycomb_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "orient", "pointy"), center=g);
    else if (n == "square_grid") square_grid_2d(cover, c, st, _po(s, "stagger", 0), center=g);
    else if (n == "diamond_lattice") diamond_lattice_2d(cover, c, pat_xy(st)[0], center=g);
    else if (n == "triangular_lattice") triangular_lattice_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "alternate", true), _po(s, "orient", "up"), center=g);
    else if (n == "basket_weave") basket_weave_2d(cover, pat_xy(c)[0], pat_xy(st)[0], center=g);
    else if (n == "tri_weave") tri_weave_2d(cover, pat_xy(c)[0], pat_xy(st)[0], center=g);
    else if (n == "sandy") sandy_2d(cover, _pat_sandy_P(s), center=g);
    else if (n == "voronoi") voronoi_2d(cover, pat_xy(c)[0], pat_xy(st)[0], s[6], _po(s, "irregularity", 1), _po(s, "min_cell", 0), _po(s, "round", 0), center=g, wrap=_po(s, "wrap", 0));
    else if (n == "fish_scales") fish_scales_2d(cover, pat_xy(c), pat_xy(st)[0], _po(s, "overlap", 0.4), _po(s, "curvature", 0.7), _po(s, "stagger", 0.5), center=g);
    else if (n == "truchet_arcs") truchet_arcs_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "variation", "random"), s[6], _po(s, "bias", 0.5), center=g, wrap=_po(s, "wrap", 0));
    else if (n == "girih_star_cross") girih_star_cross_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "star", undef), _po(s, "star_ratio", undef), center=g);
    else if (n == "flowing_waves") flowing_waves_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "amplitude", 3), _po(s, "wavelength", 30), _po(s, "phase", 0), _po(s, "shift", 0), center=g, ties=_po(s, "ties", 0));
    else if (n == "cube_rosette") cube_rosette_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "cubes", "sparse"), center=g);
    else if (n == "asanoha") asanoha_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "orient", "up"), center=g);
    else if (n == "fluted") fluted_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "orient", "vertical"), _po(s, "tie_pitch", 0), _po(s, "ties", 0), center=g);
    else if (n == "concentric_ripples") concentric_ripples_2d(cover, pat_xy(c)[0], pat_xy(st)[0], _po(s, "rings", 0), _po(s, "first", undef), _po(s, "centers", [[0, 0]]), _po(s, "spokes", 0), center=g);
}
// relief levels: most patterns are one flat level; fish scales rise towards their tips, ripples fall off outwards,
// fluted / reeded ribs are round
function pattern_levels(p) = let(s = _ps(p), n = s[0])
    n == "fluted" && _po(s, "style", "reeded") != "ribbed" ? _po(s, "steps", 6) :
    n == "fish_scales" && _po(s, "shingle", true) ? _po(s, "steps", 3) :
    n == "concentric_ripples" && _po(s, "falloff", 0) > 0 ? _po(s, "steps", 4) :
    n == "sandy" ? max(1, _sdo(s, "steps")) : 1;
function _pat_level_top(s, k, K) = s[0] == "concentric_ripples" ? 1 - _po(s, "falloff", 0)*(K - k)/K : k/K;   // share of h
// sandy's holes for the window of `size`, worked out once: a module that draws several levels of one window sets
// $sd_cache = _pat_level_cache(s, size), and _pat_level_2d uses it when the pattern and window match
function _pat_level_cache(s, size) = s[0] != "sandy" || pattern_levels(s) < 2 ? undef :
    let(w = _pat_win(size), cover = _pat_cover(s, w[1]), g = _pat_gcenter(s, w[0])) [s, cover, g, sandy_all_holes(_pat_sandy_P(s), cover, g)];
module _pat_level_2d(s, cover, k, K, g=[0, 0]) {
    n = s[0]; c = _pc(s); st = s[2];
    if (K == 1) _pat_gen_2d(s, cover, g);
    else if (n == "fluted") fluted_level_2d(cover, k, K, pat_xy(c)[0], pat_xy(st)[0], _po(s, "style", "reeded"), _po(s, "orient", "vertical"), center=g);
    else if (n == "sandy") sandy_level_2d(cover, k, K, _pat_sandy_P(s), _sdo(s, "depth_min"), _sdo(s, "grain"), _sdo(s, "grain_size"), center=g,
        H=!is_undef($sd_cache) && $sd_cache[0] == s && $sd_cache[1] == cover && $sd_cache[2] == g ? $sd_cache[3] : undef);
    else if (n == "fish_scales") fish_scales_level_2d(cover, k, K, pat_xy(c), _po(s, "overlap", 0.4), _po(s, "curvature", 0.7), _po(s, "stagger", 0.5), center=g);
    else concentric_ripples_level_2d(cover, k, K, pat_xy(c)[0], pat_xy(st)[0], _po(s, "rings", 0), _po(s, "first", undef), _po(s, "centers", [[0, 0]]), _po(s, "spokes", 0), center=g);
}
module _pat_weave_3d(s, cover, h, g=[0, 0]) {
    c = pat_xy(_pc(s))[0]; w = pat_xy(s[2])[0];
    if (s[0] == "basket_weave") basket_weave_3d(cover, h, c, w, _po(s, "lift", undef), _po(s, "style", "flat"), g);
    else tri_weave_3d(cover, h, c, w, _po(s, "lift", undef), _po(s, "style", "flat"), g);
}
// Window: set the special variable $pat_window = [[cx, cy], [w, h]] around any module of this file to build only
// that part of the surface. The result is exactly the piece of the full pattern, panel or lining inside the
// window (frames and outlines are still worked out on the whole surface). lib/shell.scad uses this to bend a
// panel round corners piece by piece; use it yourself to split a large panel into printable tiles.
// A third element turns the window about its centre: [[cx, cy], [w, h], angle] (tapered walls unroll into a fan,
// whose facets lie at an angle). $pat_clip = [[x, y], ...] (optional, with a window) clips the piece further to
// that polygon, e.g. the exact trapezoid of a facet.
function _pat_win(size) = is_undef($pat_window) ? [[0, 0], size] : $pat_window;
function _pat_wa() = is_undef($pat_window) || len($pat_window) < 3 ? 0 : $pat_window[2];
// area the generator must cover (in its own axes) to fill a window of `wsize`, and the point it must cover it around
function _pat_cover(s, wsize) = let(a = s[3] - _pat_wa()) [(abs(wsize[0]*cos(a)) + abs(wsize[1]*sin(a)))/s[7][0], (abs(wsize[0]*sin(a)) + abs(wsize[1]*cos(a)))/s[7][1]];
// the window as a 2D shape (turned, and cut to $pat_clip when given)
module pat_window_2d() {
    if (is_undef($pat_clip)) translate($pat_window[0]) rotate(_pat_wa()) square($pat_window[1], center=true);
    else intersection() { translate($pat_window[0]) rotate(_pat_wa()) square($pat_window[1], center=true); polygon($pat_clip); }
}
function _pat_gcenter(s, wc) = let(q = pat_rot(wc, -s[3]) - s[4]) [q[0]/s[7][0], q[1]/s[7][1]];
module _pat_place(s) { rotate(s[3]) translate(s[4]) scale(s[7]) children(); }
// the surface rectangle, cut down to the window
module _pat_rect(size) {
    if (is_undef($pat_window)) square(size, center=true);
    else intersection() { square(size, center=true); pat_window_2d(); }
}
// clip finished 2D geometry to the window (nothing to do without one)
// $pat_shrink (optional, with a window) pulls the piece's material in by that much. Pieces that overlap at an
// angle (facets of a bent wall) get different values, so their surfaces cross cleanly instead of almost coinciding.
module _pat_w() {
    if (is_undef($pat_window)) children();
    else if (is_undef($pat_shrink) || $pat_shrink == 0) intersection() { pat_window_2d(); children(); }
    else offset(delta=-$pat_shrink) intersection() { pat_window_2d(); children(); }
}
// shrink only (for 2D that is already cut to the window)
PAT_CLOSE = 0.02;    // mm: closing of stepped relief levels (see _pattern_3d)
module _pat_close(c) { if (c > 0) offset(delta=-c) offset(delta=c) children(); else children(); }
module _pat_s() { if (is_undef($pat_window) || is_undef($pat_shrink) || $pat_shrink == 0) children(); else offset(delta=-$pat_shrink) children(); }
// clip only, no shrink: for shapes that are cut OUT of the material (their edges move with the material's)
module _pat_wc() {
    if (is_undef($pat_window)) children();
    else intersection() { pat_window_2d(); children(); }
}
// the placed pattern, generated for the window only
module _pat_field(s, size) { w = _pat_win(size); _pat_place(s) _pat_gen_2d(s, _pat_cover(s, w[1]), _pat_gcenter(s, w[0])); }
// inset of an outline: b = one distance all round, or [sides, bottom, top] / [x, y] for different frame widths
// (the list form moves the outline instead of offsetting it, so a wavy top edge keeps a band of constant height)
function _pat_b3(b) = is_list(b) ? (len(b) > 2 ? b : [b[0], b[1], b[1]]) : [b, b, b];
function _pat_badd(b, d) = is_list(b) ? [for (x=b) max(0, x + d)] : max(0, b + d);
module _pat_inset(b) {
    if (is_list(b)) { q = _pat_b3(b); intersection() { translate([q[0], 0]) children(); translate([-q[0], 0]) children(); translate([0, q[1]]) children(); translate([0, -q[2]]) children(); } }
    else if (b == 0) children();
    else offset(delta=-b) children();
}
module _pat_check(s, size) {
    assert(is_list(size) && len(size) == 2 && size[0] > 0 && size[1] > 0, "pattern: size must be [x, y]");
    assert(pattern_problem(s) == "", pattern_problem(s));
}

// 2D pattern (the material: ribs, lines, strands seen from above), clipped to `size` and to the child outline.
// Use it with linear_extrude(), difference(), intersection(), union() like any other 2D shape.
module pattern_2d(p, size, cell, strut, angle, seed, opts) {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_2d(s, size) children(); else _pattern_2d(s, size) square(size, center=true);
}
module _pattern_2d(s, size) {
    intersection() { _pat_rect(size); children(); _pat_field(s, size); }
}
module _pattern_level(s, size, k, K) {
    w = _pat_win(size);
    intersection() { _pat_rect(size); children(); _pat_place(s) _pat_level_2d(s, _pat_cover(s, w[1]), k, K, _pat_gcenter(s, w[0])); }
}

// 3D pattern in its natural form, standing on z = 0, h high in total, clipped like pattern_2d:
// woven patterns as real over-under strands, fish scales as stepped shingles, ripples with falloff, all others
// as a plain extrusion. profile "round" rounds the top of flat ribs in `steps` layers.
module pattern_3d(p, size, h=2, cell, strut, angle, seed, opts, profile="flat", steps=3) {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_3d(s, size, h, profile, steps) children();
    else _pattern_3d(s, size, h, profile, steps) square(size, center=true);
}
module _pattern_3d(s, size, h, profile="flat", steps=3) {
    K = pattern_levels(s);
    if (pattern_is_3d(s)) intersection() {
        w = _pat_win(size);
        _pat_place(s) _pat_weave_3d(s, _pat_cover(s, w[1]), h, _pat_gcenter(s, w[0]));
        translate([0, 0, -1]) linear_extrude(h + 2) intersection() { _pat_rect(size); children(); }
    }
    else if (K == 1 && profile == "round") {
        r = min(h, pat_xy(s[2])[0]/2);                                // rounding radius of the rib tops
        linear_extrude(h - r + PAT_EPS) _pat_s() _pattern_2d(s, size) children();
        for (i=[1:steps]) let(a = 90*i/steps, a0 = 90*(i - 1)/steps)
            linear_extrude(h - r + r*sin(a)) offset(delta=-r*(1 - cos(a0)) - (i == 1 ? 0 : PAT_EPS)) _pat_s() _pattern_2d(s, size) children();
    }
    // stepped levels: closed by a hair (grown and shrunk back), so shapes that meet in a single point join with a
    // tiny bridge instead of touching edge to edge (not manifold; Manifold reports it, CGAL let it through)
    else { $sd_cache = _pat_level_cache(s, size);
        for (k=[1:K]) linear_extrude(h*_pat_level_top(s, k, K)) _pat_close(K > 1 ? PAT_CLOSE : 0) _pat_s() _pattern_level(s, size, k, K) children(); }
}

// ---------- layer 2: surface application ----------
module _pat_outline(size) { intersection() { square(size, center=true); children(); } }
// remove slivers narrower than e from a 2D shape (openings cut off by the edge of the surface); cut back to the shape
// itself: growing back with sharp corners overshoots at acute ones and would eat the ribs between two openings
module _pat_open(e) { if (e > 0) intersection() { _pat_trim(e) children(); children(); } else children(); }
// the same without the cut back, for reliefs on a solid wall: it takes the child only once (half the memory)
module _pat_trim(e) { if (e > 0) offset(delta=e/2) offset(delta=-e/2) children(); else children(); }

// 2D shape to cut out of a surface so the pattern stays: the openings between the pattern ("cells") or the
// pattern itself ("lines"), kept `inset` away from the edge of the outline. Openings narrower than the spec's
// min_opening (slivers at the edge) are left closed.
module pattern_cutout_2d(p, size, cell, strut, angle, seed, opts, inset=0, cut="cells") {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_cutout_2d(s, size, inset, cut) children();
    else _pattern_cutout_2d(s, size, inset, cut) square(size, center=true);
}
module _pattern_cutout_2d(s, size, inset=0, cut="cells") {
    if (cut == "lines") _pat_wc() intersection() { _pat_inset(inset) _pat_outline(size) children(); _pat_field(s, size); }
    else _pat_wc() _pat_open(s[10]) difference() { _pat_inset(inset) _pat_outline(size) children(); _pat_field(pattern_tied(s), size); }
}
// 2D open lattice: the outline with the cells cut out, leaving the pattern and a closed frame `border` wide
module pattern_panel_2d(p, size, cell, strut, angle, seed, opts, border=2, cut="cells") {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_panel_2d(s, size, border, cut) children();
    else _pattern_panel_2d(s, size, border, cut) square(size, center=true);
}
module _pattern_panel_2d(s, size, border=2, cut="cells") {
    _pat_w() difference() { _pat_outline(size) children(); _pattern_cutout_2d(s, size, border, cut) children(); }
}

// raised pattern to add on a surface at z = 0: h high, kept `pad` away from the edge of the outline.
// It starts a hair below z = 0 so it fuses with the host.
module pattern_relief(p, size, h=0.8, cell, strut, angle, seed, opts, pad=0, profile="flat", steps=3) {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_relief(s, size, h, pad, profile, steps) children();
    else _pattern_relief(s, size, h, pad, profile, steps) square(size, center=true);
}
module _pattern_relief(s, size, h, pad=0, profile="flat", steps=3) {
    translate([0, 0, -PAT_EPS]) _pattern_3d(s, size, h + PAT_EPS, profile, steps) _pat_inset(pad) children();
}

// cutter to subtract from a host whose surface is z = 0 (body below): engraves the pattern ("lines") or cuts
// its openings ("cells") `depth` deep; for a through-cut give the wall thickness or more.
module pattern_cutter(p, size, depth=0.6, cell, strut, angle, seed, opts, pad=0, cut="lines") {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if (cut == pattern_engrave_cut(s) && pattern_recess_levels(s) > 1) {          // sandy: bowls, dents and grain
        if ($children > 0) _pattern_level_cutter(s, size, depth, pad) children();
        else _pattern_level_cutter(s, size, depth, pad) square(size, center=true);
    }
    else translate([0, 0, -depth]) linear_extrude(depth + PAT_EPS)
        if ($children > 0) _pattern_cutout_2d(s, size, pad, cut) children();
        else _pattern_cutout_2d(s, size, pad, cut) square(size, center=true);
}
// an engraving in levels below z = 0: level k's openings (the area, inset by pad, minus the material that reaches
// level k) go (K - k + 1)/K of the depth deep, so deep holes go in furthest and the top level carries dents and grain
// (the material is taken 0.1 past the area's edge: clipped to it exactly, the difference leaves slivers along the edge)
module _pattern_level_cutter(s, size, depth, pad) {
    K = pattern_recess_levels(s); $sd_cache = _pat_level_cache(s, size);
    for (k=[1:K]) let(d = depth*(K - k + 1)/K) translate([0, 0, -d]) linear_extrude(d + PAT_EPS) _pat_wc()
        difference() { _pat_inset(pad) _pat_outline(size) children(); _pattern_level(s, size, k, K) offset(delta=0.1) _pat_inset(pad) _pat_outline(size) children(); }
}

// lining / overlay: a separate decorative skin lying on a surface at z = 0.
// t = skin thickness, inset = distance from the edge of the surface to the edge of the skin, border = plain
// frame around the pattern, mode: "through_cut" = perforated skin (the cells are open, the host shows through),
// "raised" = closed skin with the pattern raised by `depth` on it, "recessed" = pattern engraved `depth` deep
// into the skin. edge "chamfer" steps the top edge in by t/2.
module pattern_lining(p, size, t=0.6, cell, strut, angle, seed, opts, mode="through_cut", depth=0.4, inset=1.5, border=1.5,
                      edge="square", profile="flat") {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_lining(s, size, t, mode, depth, inset, border, edge, profile) children();
    else _pattern_lining(s, size, t, mode, depth, inset, border, edge, profile) square(size, center=true);
}
module _pattern_lining(s, size, t, mode, depth, inset, border, edge, profile) {
    if (mode == "recessed" && pattern_recess_levels(s) > 1) {                        // sandy: engraved in levels
        assert(depth < t, str("lining: recess depth ", depth, " must be less than the lining thickness ", t));
        difference() {
        _pattern_lining(s, size, t, "plain", depth, inset, border, edge, profile) children();
            translate([0, 0, t - PAT_EPS]) _pattern_level_cutter(s, size, depth, _pat_badd(border, inset)) children();
        }
    }
    else _pattern_lining_1(s, size, t, mode, depth, inset, border, edge, profile) children();
}
module _pattern_lining_1(s, size, t, mode, depth, inset, border, edge, profile) {
    assert(mode != "through_cut" || pattern_is_connected(s), str(s[0], " leaves loose pieces when cut through: use raised or recessed", s[0] == "concentric_ripples" ? ", or add spokes" : ""));
    assert(mode != "recessed" || depth < t, str("lining: recess depth ", depth, " must be less than the lining thickness ", t));
    ch = edge == "chamfer" ? t/2 : 0;                    // chamfer height = how far the top steps in
    cut_d = mode == "through_cut" ? t : mode == "recessed" ? depth : 0;
    zc = t - cut_d; zh = t - ch;                         // where the cut and the chamfer start
    zs = [0, min(zc, zh), max(zc, zh), t];               // layers: plain / cut and / or stepped in
    translate([0, 0, -PAT_EPS]) for (i=[0:2]) if (zs[i+1] - zs[i] > 0.001)
        translate([0, 0, zs[i]]) linear_extrude(zs[i+1] - zs[i] + PAT_EPS) _pat_w() difference() {
            offset(delta=-inset - (ch > 0 && zs[i] >= zh - 0.001 ? ch : 0)) _pat_outline(size) children();
            if (cut_d > 0 && zs[i] >= zc - 0.001) _pattern_cutout_2d(s, size, _pat_badd(border, inset), mode == "through_cut" ? "cells" : pattern_engrave_cut(s)) children();
        }
    if (mode == "raised") translate([0, 0, t]) _pattern_relief(s, size, depth, _pat_badd(border, inset), profile) children();
}

// a complete flat panel from an outline: slab z = 0..t, decorated face on top.
//   "solid"         plain slab
//   "through_cut"   the pattern's cells cut through the slab, `border` + `pad` of solid edge left
//   "open_lattice"  only the pattern and a frame `border` wide, no backing (woven patterns: real strands, t high)
//   "raised"        slab plus the pattern raised by `depth`, kept `border` + `pad` from the edge
//   "recessed"      the pattern engraved `depth` deep into the slab
//   "overlay"       slab plus a lining (lining_t thick; lining_mode, depth, inset = pad, border)
module pattern_panel(mode, p, size, t=2, cell, strut, angle, seed, opts, depth=0.8, border=2, pad=0, profile="flat",
                     lining_t=0.6, lining_mode="through_cut", lining_edge="square") {
    s = _ps(p, cell, strut, angle, seed, opts);
    _pat_check(s, size);
    if ($children > 0) _pattern_panel(mode, s, size, t, depth, border, pad, profile, lining_t, lining_mode, lining_edge) children();
    else _pattern_panel(mode, s, size, t, depth, border, pad, profile, lining_t, lining_mode, lining_edge) square(size, center=true);
}
module _pattern_panel(mode, s, size, t, depth, border, pad, profile, lining_t, lining_mode, lining_edge) {
    assert(len([for (m=PATTERN_MODES) if (m == mode) m]) == 1, str("unknown pattern mode \"", mode, "\"; choose one of ", PATTERN_MODES));
    open = mode == "through_cut" || mode == "open_lattice";
    assert(!open || pattern_is_connected(s), str(s[0], " leaves loose pieces as ", mode, ": use raised, recessed or overlay", s[0] == "concentric_ripples" ? ", or add spokes" : ""));
    assert(mode != "recessed" || depth < t, str("panel: recess depth ", depth, " must be less than the thickness ", t));
    if (mode == "solid") linear_extrude(t) _pat_w() _pat_outline(size) children();
    else if (mode == "open_lattice" && pattern_is_3d(s)) {
        linear_extrude(t) _pat_w() difference() { _pat_outline(size) children(); _pat_inset(border) _pat_outline(size) children(); }
        _pattern_3d(s, size, t) _pat_inset(_pat_badd(_pat_badd(border, pad), -0.3)) children();     // strands reach 0.3 into the frame
    }
    else if (open) linear_extrude(t) _pattern_panel_2d(s, size, _pat_badd(border, pad)) children();
    else if (mode == "raised") {
        linear_extrude(t) _pat_w() _pat_outline(size) children();
        translate([0, 0, t]) _pattern_relief(s, size, depth, _pat_badd(border, pad), profile) children();
    }
    else if (mode == "recessed" && pattern_recess_levels(s) > 1) {          // sandy: holes as bowls, dents and grain
        K = pattern_recess_levels(s); $sd_cache = _pat_level_cache(s, size);
        linear_extrude(t - depth) _pat_w() _pat_outline(size) children();
        for (k=[1:K]) translate([0, 0, t - depth - PAT_EPS]) linear_extrude(depth*k/K + PAT_EPS) _pat_close(PAT_CLOSE) _pat_w()
            difference() { _pat_outline(size) children(); difference() { _pat_inset(_pat_badd(border, pad)) _pat_outline(size) children();
                _pattern_level(s, size, k, K) _pat_inset(_pat_badd(border, pad)) _pat_outline(size) children(); } }
    }
    else if (mode == "recessed") {
        linear_extrude(t - depth) _pat_w() _pat_outline(size) children();
        translate([0, 0, t - depth - PAT_EPS]) linear_extrude(depth + PAT_EPS) _pat_w()
            difference() { _pat_outline(size) children(); _pattern_cutout_2d(s, size, _pat_badd(border, pad), pattern_engrave_cut(s)) children(); }
    }
    else {
        linear_extrude(t) _pat_w() _pat_outline(size) children();
        translate([0, 0, t]) _pattern_lining(s, size, lining_t, lining_mode, depth, pad, border, lining_edge, profile) children();
    }
}


// ----------------------- lib/shell.scad -----------------------
// Shells: thin walls that follow a closed outline. Boxes, baskets, bins, trays, lamp shades.
// Use:  use <../../lib/shell.scad>
//
// An outline is a closed list of [x, y] points, counter-clockwise, in the XY plane (the floor plane, z = 0).
// It is the OUTER face of the wall; the wall body lies inside it and rises along +Z.
//
// shell_wrap() bends a flat panel round the outline. Its child builds the panel in the "strip frame":
//     x = distance along the outline, 0 at the middle of the strip
//     y = height, 0 at mid-height (y = -h/2 is the floor plane z = 0, y = +h/2 is z = h)
//     z = thickness: z = 0 is the inner face, z = t the outer face (on the outline); relief goes beyond t
// which is exactly the frame of lib/patterns.scad with size = [strip length, h], so
//     shell_wrap(pts, t, h=60) pattern_panel("through_cut", "hex_honeycomb", [shell_len(pts), 60], t=t) polygon(shell_strip_pts(pts, hf=..., h=60));
// makes a patterned wall all round. The wall is built one flat facet per outline edge: shell_wrap sets
// $pat_window for each facet, the pattern modules build just that piece, and the facets overlap where they
// meet. Straight runs of the outline should therefore be ONE long edge (fast); curves need short edges.
// Other 2D content in the child must be clipped with shell_window_2d().
//
// The top edge can follow any height function hf(p) of the position p = [x, y] (slopes, waves):
// shell_strip_pts() turns it into the outline of the unrolled strip.
//
// Tapered walls (pots, vases, lamp shades, cups): shell_wrap_taper() leans the wall in or out. The outline is
// scaled by s about the z axis between z = 0 and z = ht (s = top size / bottom size). Such a wall is a pyramid
// frustum: every facet is a flat trapezoid, and the whole wall unrolls exactly into a flat fan (it is developable),
// so patterns keep their true size on the wall. Its child is built in the "fan frame", which is the strip frame
// bent round the fan's apex: see the section "tapered walls" below.

SHELL_CORNERS = ["round", "chamfer", "square"];
SHELL_LAP    = 0.12;    // mm a facet reaches past its joint, so neighbours overlap (not a round number: 0.1 met a Voronoi
                        // cell's edge exactly and left a sheet of no thickness at a corner)
SHELL_TAPER_LAP = 0.1;  // the same for tapered walls (shell_wrap_taper), whose joints were tuned with it
SHELL_SHRINK = 0.04;    // mm every other facet is pulled in: identical cut-outs of two facets then cross cleanly
                        // at the joint instead of almost coinciding (which leaves slivers in the exported mesh)

// ---------- outlines ----------
// Box outline as named runs [[name, points], ...], counter-clockwise starting with the front side (y = -depth/2):
// "front", "corner_fr", "right", "corner_br", "back", "corner_bl", "left", "corner_fl" (no corner runs when
// square). corner: see SHELL_CORNERS, r = corner radius / chamfer size, fn = edges per round corner, side_n =
// edges per straight side (1 unless the outline is going to be waved or needs a vertex in the middle).
function shell_rect_runs(size, corner="round", r=10, fn=6, side_n=1) = let(
    W = size[0], D = size[1], rr = corner == "square" ? 0 : min(r, W/2 - 0.5, D/2 - 0.5),
    c = [[W/2 - rr, -D/2 + rr], [W/2 - rr, D/2 - rr], [-W/2 + rr, D/2 - rr], [-W/2 + rr, -D/2 + rr]],   // corner centres fr, br, bl, fl
    a0 = [-90, 0, 90, 180],
    ends = [for (k=[0:3]) [c[(k+3)%4] + rr*[cos(a0[k]), sin(a0[k])], c[k] + rr*[cos(a0[k]), sin(a0[k])]]],   // side k: start, end
    names = ["front", "right", "back", "left"], cn = ["corner_fr", "corner_br", "corner_bl", "corner_fl"],
    m = corner == "chamfer" ? 1 : fn)
    [for (k=[0:3]) each concat(
        [[names[k], [for (i=[0:side_n]) ends[k][0] + (ends[k][1] - ends[k][0])*i/side_n]]],
        rr > 0 ? [[cn[k], [for (i=[0:m]) c[k] + rr*[cos(a0[k] + 90*i/m), sin(a0[k] + 90*i/m)]]]] : [])];
// all points of a list of runs as one closed outline (shared end points once)
function shell_runs_pts(runs) = [for (r=runs) for (i=[0:len(r[1])-2]) r[1][i]];
// [[name, first edge, last edge], ...] of the runs within shell_runs_pts()
function shell_runs_edges(runs, k=0, e=0) = k >= len(runs) ? [] :
    concat([[runs[k][0], e, e + len(runs[k][1]) - 2]], shell_runs_edges(runs, k + 1, e + len(runs[k][1]) - 1));
function shell_run(edges, name) = [for (r=edges) if (r[0] == name) r][0];

// ellipse and superellipse ("squircle": e = 2 ellipse .. 4 soft box .. 8 nearly square) with n edges, starting at the back
function shell_ellipse_pts(size, n=48) = [for (i=[0:n-1]) let(a = 90 + i*360/n) [size[0]/2*cos(a), size[1]/2*sin(a)]];
function shell_squircle_pts(size, e=4, n=48) = [for (i=[0:n-1]) let(a = 90 + i*360/n, c = cos(a), s = sin(a))
    [size[0]/2*sign(c)*pow(abs(c), 2/e), size[1]/2*sign(s)*pow(abs(s), 2/e)]];

// the same outline starting at point k
function shell_start_at(pts, k) = let(n = len(pts)) [for (i=[0:n-1]) pts[(i + k)%n]];

// ---------- measuring ----------
function _sh_sum(v, n) = n <= 0 ? 0 : v[n-1] + _sh_sum(v, n - 1);
function shell_edge_lens(pts) = let(n = len(pts)) [for (i=[0:n-1]) norm(pts[(i+1)%n] - pts[i])];
// distance along the outline of every point; n + 1 values, the last is the perimeter
function shell_dists(pts) = let(l = shell_edge_lens(pts)) [for (i=[0:len(pts)]) _sh_sum(l, i)];
function shell_len(pts, e0=0, e1) = let(u = shell_dists(pts), b = is_undef(e1) ? len(pts) - 1 : e1) u[b + 1] - u[e0];
// area of the outline (shoelace), mm2
function shell_area(pts) = let(n = len(pts)) abs([for (i=[0:n-1]) pts[i][0]*pts[(i+1)%n][1] - pts[(i+1)%n][0]*pts[i][1]]*[for (i=[0:n-1]) 1])/2;
function shell_bounds(pts) = [[min([for (p=pts) p[0]]), min([for (p=pts) p[1]])], [max([for (p=pts) p[0]]), max([for (p=pts) p[1]])]];
// outward unit normal of edge i, and of point i (mean of its two edges)
function shell_edge_normal(pts, i) = let(d = pts[(i+1)%len(pts)] - pts[i]) [d[1], -d[0]]/norm(d);
function shell_point_normal(pts, i) = let(n = len(pts), v = shell_edge_normal(pts, i) + shell_edge_normal(pts, (i + n - 1)%n)) v/norm(v);

// wave the outline in plan: every point moves in or out by amp*sin(count waves round the outline).
// Needs short edges (side_n in shell_rect_runs, n in the ellipse functions).
function shell_wavy_pts(pts, amp=2, count=8, phase=0) = amp == 0 ? pts : let(u = shell_dists(pts), L = u[len(pts)])
    [for (i=[0:len(pts)-1]) pts[i] + shell_point_normal(pts, i)*amp*sin(360*count*u[i]/L + phase)];

// the outline moved in (d > 0) or out (d < 0) by d along its point normals: an approximate offset for smooth
// outlines and convex polygons (corners keep their angle: the move is d / cos(half the turn) there)
function shell_inset_pts(pts, d) = let(n = len(pts))
    [for (i=[0:n-1]) let(a = shell_edge_normal(pts, (i + n - 1)%n), b = shell_edge_normal(pts, i), m = (a + b)/norm(a + b))
        pts[i] - m*d/max(0.2, m*a)];
// the outline with runs of points closer than eps to their neighbour merged into one point (their mean): an inset
// that shrinks a small corner radius to almost nothing leaves facets far shorter than a wall's laps at the joints
// (non-manifold edges); merged, the corner is one sharp joint. Changes the point count: not for shell_loft levels.
function shell_merge_close(pts, eps=0.8) = let(n = len(pts),
    st = [for (i=[0:n-1]) if (norm(pts[i] - pts[(i + n - 1)%n]) >= eps) i], m = len(st))
    m < 3 ? pts : [for (j=[0:m-1]) let(a = st[j], b = j < m - 1 ? st[j + 1] : st[0] + n)
        [for (k=[a:1:b-1]) 1/(b - a)]*[for (k=[a:1:b-1]) pts[k%n]]];
// regular polygon with k sides and circumradius r (k >= 24 reads as a circle), one corner pointing to `angle`
function shell_ngon_pts(r, k, angle=90) = [for (i=[0:k-1]) let(a = angle + 360*i/k) [r*cos(a), r*sin(a)]];

// ---------- lofts ----------
// Solid through horizontal outlines: levels = [[pts, z], ...] from the bottom up, every outline with the same number
// of points in the same order (e.g. shell_inset_pts() of one outline, which keeps the count). Two levels at the
// same height give a flat step (a ledge, a land). For plain walls: a solid loft minus an inner one (no hull(),
// whose CGAL version fails on thin slices, and no facet-by-facet wrap).
//   shell_loft([[outer, 0], [outer_top, 80]]);
function _shl_ccw(p) = let(n = len(p)) [for (i=[0:n-1]) p[i][0]*p[(i+1)%n][1] - p[(i+1)%n][0]*p[i][1]]*[for (i=[0:n-1]) 1] >= 0;
module shell_loft(levels) {
    m = len(levels); n = len(levels[0][0]); ccw = _shl_ccw(levels[0][0]);
    P = [for (l=levels) for (i=[0:n-1]) let(q = l[0][ccw ? i : n - 1 - i]) [q[0], q[1], l[1]]];
    polyhedron(points=P, faces=concat(
        [[for (i=[0:n-1]) i]], [[for (i=[n-1:-1:0]) (m - 1)*n + i]],
        [for (k=[0:m-2]) for (i=[0:n-1]) [k*n + i, (k + 1)*n + i, (k + 1)*n + (i + 1)%n, k*n + (i + 1)%n]]), convexity=4);
}

// ---------- height field ----------
// A ready-made rim height for a box of `size`: base height at the front left, rising by rise = [to the right,
// to the back] across the box, plus cosine waves across the width and the depth:
// waves = [[amplitude, count], [amplitude, count]] (x, y), phase in degrees. (Older form of shell_rim() below.)
function shell_rim_height(p, size, base, rise=[0, 0], waves=[[0, 1], [0, 1]], phase=0) =
    shell_rim(p, size, base, [0, rise[1], 0, rise[0]], waves, phase);
// The same per side, for a box of plan `size` centred on the origin (front = -y, back = +y, left = -x, right = +x):
//   raise   = [front, back, left, right]: how much higher that wall's rim is (negative = lower). Each one slopes
//             to 0 at the opposite wall, and they add up (back 20 + right 10: the back right corner is 30 higher).
//   waves   = [[amplitude, count] along x (front and back), [amplitude, count] along y (left and right)]:
//             the rim rises and falls by `amplitude` mm, `count` waves over the width / depth
//   notches = [[side, depth, width, center], ...]: a dip in the rim of that wall (see shell_rim_dip: grip cut-outs,
//             pouring lips); `width` at half depth, `center` shifts it along the wall
function shell_rim(p, size, base, raise=[0, 0, 0, 0], waves=[[0, 1], [0, 1]], phase=0, notches=[]) =
    base + raise[0]*(0.5 - p[1]/size[1]) + raise[1]*(0.5 + p[1]/size[1])
         + raise[2]*(0.5 - p[0]/size[0]) + raise[3]*(0.5 + p[0]/size[0])
         + waves[0][0]*cos(360*waves[0][1]*p[0]/size[0] + phase) + waves[1][0]*cos(360*waves[1][1]*p[1]/size[1] + phase)
         - (len(notches) == 0 ? 0 : [for (n=notches) shell_rim_dip(p, size, n[1], n[2], is_undef(n[3]) ? 0 : n[3], n[0])]*[for (n=notches) 1]);
// [lowest, highest] the rim of shell_rim() can reach (corners of the slopes, wave amplitudes, deepest notch)
function shell_rim_range(size, base, raise=[0, 0, 0, 0], waves=[[0, 1], [0, 1]], notches=[]) = let(
    c = [for (sx=[-1, 1], sy=[-1, 1]) raise[0]*(0.5 - sy/2) + raise[1]*(0.5 + sy/2) + raise[2]*(0.5 - sx/2) + raise[3]*(0.5 + sx/2)],
    w = abs(waves[0][0]) + abs(waves[1][0]),
    d = len(notches) == 0 ? 0 : max([for (n=notches) shell_rim_dip_depth(n[1], n[2])]))
    [base + min(c) - w - d, base + max(c) + w];

// A dip in the rim (a grip cut-out, a pouring lip): subtract it from a rim height. The rim drops by `depth` in
// the middle of one side (side = "front" / "back" / "left" / "right", center = shift along that side) and fades
// out over `fade` mm away from that wall, so the other walls are not affected. `width` is the width of the dip at
// half its depth. The shoulders are never steeper than about 50 degrees (SHELL_DIP_RUN mm of run per mm of drop),
// so a rim band keeps its strength along them: a dip too narrow for its depth comes out shallower, and
// shell_rim_dip_depth() tells you how deep it really is.
SHELL_DIP_RUN = 1.2;
function _sh_ramp(x) = x <= 0 ? 1 : x >= 1 ? 0 : (1 + cos(180*x))/2;
function shell_rim_dip_depth(depth, width) = min(depth, width/SHELL_DIP_RUN);
function shell_rim_dip(p, size, depth=10, width=30, center=0, side="front", fade=8) = let(
    d = shell_rim_dip_depth(depth, width),
    along = side == "front" || side == "back" ? p[0] : p[1],
    away = side == "front" ? p[1] + size[1]/2 : side == "back" ? size[1]/2 - p[1] : side == "left" ? p[0] + size[0]/2 : size[0]/2 - p[0],
    shoulder = min(width, max(SHELL_DIP_RUN*d, 4)))
    d <= 0 ? 0 : d*_sh_ramp((abs(along - center) - (width - shoulder)/2)/shoulder)*_sh_ramp(away/fade - 0.5);

// A rim that falls towards one side, e.g. the open side of a bin (a scoop or parts-bin front): `drop` mm lower at
// that side's edge (side = "front" / "back" / "left" / "right"), starting `run` mm away from it (0 = right across the
// box, from the opposite wall). Subtract it from a rim height; several add up. style (SHELL_SLOPES): straight;
// concave = falls quickly and levels out at the low edge (a scooped bin); convex = stays high, then rounds down at
// the edge (a shoulder); s_curve = level at both ends.
SHELL_SLOPES = ["straight", "concave", "convex", "s_curve"];
function shell_rim_slope(p, size, side="front", drop=10, run=0, style="straight") = let(
    away = side == "front" ? p[1] + size[1]/2 : side == "back" ? size[1]/2 - p[1] : side == "left" ? p[0] + size[0]/2 : size[0]/2 - p[0],
    span = side == "front" || side == "back" ? size[1] : size[0],
    L = run > 0 ? min(run, span) : span,
    t = max(0, min(1, 1 - away/L)))
    drop <= 0 ? 0 : drop*(style == "concave" ? 1 - (1 - t)*(1 - t) : style == "convex" ? t*t : style == "s_curve" ? (1 - cos(180*t))/2 : t);

// Periodic line shapes for rims and decorative lines: value -1 .. 1, one period per unit of x, crest (+1) at x = 0.
//   wave = cosine, zigzag = straight flanks, scallop = round bumps meeting in sharp dips (a scalloped rim),
//   petal = the reverse: round dips and pointed tips (a crown or tulip rim)
SHELL_WAVES = ["wave", "zigzag", "scallop", "petal"];
function shell_wave(style, x) = let(f = x - floor(x), g = f > 0.5 ? f - 1 : f)       // g = -0.5 .. 0.5 round the crest
    style == "zigzag" ? 1 - 4*abs(g) :
    style == "scallop" ? 2*sqrt(max(0, 1 - 4*g*g)) - 1 :
    style == "petal" ? 1 - 2*sqrt(max(0, 1 - 4*(0.5 - abs(g))*(0.5 - abs(g)))) :
    cos(360*f);
// A rim (or any line round the wall) for round and polygonal containers, by the direction from the centre
// (angle 0 = +x, 90 = back +y, -90 = front):
//   raise = [mm, direction]: the line is `mm` higher on that side and as much lower opposite (a slanted cut)
//   waves = [amplitude, count, style, phase]: `count` waves of SHELL_WAVES `style` round the container
//   dips  = [[direction, depth, width], ...]: dips like shell_rim_dip (width at half depth, mm along the wall
//           at the point's radius): grips, cable notches, a pouring lip
function shell_rim_round(p, base, raise=[0, 90], waves=[0, 6, "wave", 0], dips=[]) = let(
    a = atan2(p[1], p[0]), r = max(1, norm(p)),
    w = waves[0] == 0 ? 0 : waves[0]*shell_wave(waves[2], waves[1]*(a - waves[3])/360))
    base + raise[0]*cos(a - raise[1]) + w
    - (len(dips) == 0 ? 0 : [for (d=dips) shell_round_dip(a, r, d[0], d[1], d[2])]*[for (d=dips) 1]);
function _sh_adiff(a, b) = let(d = (a - b)%360) d > 180 ? d - 360 : d < -180 ? d + 360 : d;
function shell_round_dip(a, r, dir, depth, width) = let(
    d = shell_rim_dip_depth(depth, width), along = abs(_sh_adiff(a, dir))*PI*r/180, shoulder = min(width, max(SHELL_DIP_RUN*d, 4)))
    d <= 0 ? 0 : d*_sh_ramp((along - (width - shoulder)/2)/shoulder);
// [lowest, highest] of shell_rim_round()
function shell_rim_round_range(base, raise=[0, 90], waves=[0, 6, "wave", 0], dips=[]) = let(
    d = len(dips) == 0 ? 0 : max([for (x=dips) shell_rim_dip_depth(x[1], x[2])]))
    [base - abs(raise[0]) - abs(waves[0]) - d, base + abs(raise[0]) + abs(waves[0])];

// distance along the outline of the point on it that is nearest to q (to place things on a wall from plan coordinates)
function shell_dist_at(pts, q) = let(u = shell_dists(pts), n = len(pts),
    c = [for (i=[0:n-1]) let(A = pts[i], d = pts[(i+1)%n] - A, t = max(0, min(1, (q - A)*d/(d*d)))) [norm(q - A - t*d), u[i] + t*norm(d)]],
    m = min([for (x=c) x[0]]))
    [for (x=c) if (x[0] == m) x[1]][0];

// ---------- unrolled strip ----------
// 2D outline of the wall strip over edges e0..e1 in the strip frame: bottom at y = -h/2, top edge at
// hf(p) - h/2, sampled every `step` mm. hf = function (p) -> height above the floor (default: h everywhere).
// h = the reference height (use the largest height of the wall); it only fixes where y = 0 is.
// The strip reaches `ext` beyond both ends, so neighbouring strips (and the two ends of a full loop) overlap
// instead of meeting face to face.
function shell_strip_pts(pts, e0=0, e1, hf, h, step=2, ext=0.3) = let(
    n = len(pts), b = is_undef(e1) ? n - 1 : e1, u = shell_dists(pts), uc = (u[e0] + u[b + 1])/2,
    top = [for (i=[e0:b]) let(A = pts[i], B = pts[(i+1)%n], m = max(1, ceil((u[i+1] - u[i])/step)))
        for (k=[0:(i == b ? m : m - 1)]) let(q = A + (B - A)*k/m) [u[i] + (u[i+1] - u[i])*k/m - uc, (is_undef(hf) ? h : hf(q)) - h/2]],
    m = len(top) - 1)
    concat([[u[e0] - uc - ext, -h/2], [u[b + 1] - uc + ext, -h/2], [top[m][0] + ext, top[m][1]]],
           [for (i=[m:-1:0]) top[i]], [[top[0][0] - ext, top[0][1]]]);

// ---------- wrapping ----------
// clip 2D content of a shell_wrap child to the facet being built (pattern modules do this themselves)
module shell_window_2d() {
    if (is_undef($pat_window)) children();
    else offset(delta=is_undef($pat_shrink) ? 0 : -$pat_shrink) intersection() { pat_window_2d(); children(); }
}
// Bend the child (a panel in the strip frame, see the top of this file) round the outline, over edges e0..e1
// (default: all the way round). t = wall thickness, h = reference height used for the strip frame.
// above = how far relief may stand out beyond t (only used to close the gaps at inward bends).
module shell_wrap(pts, t, e0=0, e1, h=50, above=0) {
    n = len(pts); b = is_undef(e1) ? n - 1 : e1;
    u = shell_dists(pts); uc = (u[e0] + u[b + 1])/2;
    for (i=[e0:b]) {
        A = pts[i]; B = pts[(i+1)%n]; d = (B - A)/norm(B - A); nr = [d[1], -d[0]];
        dp = pts[i] - pts[(i + n - 1)%n]; dn = pts[(i+2)%n] - B;
        // at an inward bend the facets part on the inside: lengthen them so they overlap; elsewhere SHELL_LAP is enough
        ta = dp[0]*d[1] - dp[1]*d[0]; tb = d[0]*dn[1] - d[1]*dn[0];                 // > 0: outward (convex) corner
        sh = SHELL_SHRINK*((i == n - 1 && n%2 == 1) ? 2 : i%2);                    // neighbouring facets differ
        ea = SHELL_LAP + sh + (ta < 0 ? (t + above)*tan(acos(max(-1, min(1, dp*d/norm(dp))))/2) : 0);
        eb = SHELL_LAP + sh + (tb < 0 ? (t + above)*tan(acos(max(-1, min(1, dn*d/norm(dn))))/2) : 0);
        xm = (u[i] + u[i+1])/2 - uc; M = (A + B)/2;
        $pat_shrink = sh;
        $pat_window = [[xm + (eb - ea)/2, 0], [u[i+1] - u[i] + ea + eb, h + 2]];
        // the pulled-in facets also sit that much further in, so faces of nearly straight neighbours do not coincide
        multmatrix([[d[0], 0, nr[0], M[0] - d[0]*xm - nr[0]*(t + sh)],
                    [d[1], 0, nr[1], M[1] - d[1]*xm - nr[1]*(t + sh)],
                    [0, 1, 0, h/2], [0, 0, 0, 1]]) children();
    }
}

// ---------- tapered walls ----------
// The outline pts (outer face at z = 0) is scaled by k(z) = 1 + (s - 1) z / ht about the z axis, so the outer
// face at height z is shell_taper_pts(pts, s, ht, z). s > 1 flares out (a flower pot), s < 1 narrows (an urn);
// s = 1 is a straight wall and everything below falls back to the strip frame of shell_wrap. Height functions
// hf(p) take the point p of the outline at z = 0 (the foot of the wall), as for straight walls.
//
// Fan frame (the child of shell_wrap_taper): the wall unrolled flat, true to size. It is the strip frame bent
// round the fan's apex: at the middle of the strip x = 0 and y = -h/2 at the floor, y grows up the wall (measured
// along the slant, so y = -h/2 + z / cos(lean) there), x runs along the wall to the right (seen from outside),
// z = 0 inner face .. t outer face. Away from the middle the floor line and the rim are arcs round the apex.
// Use shell_taper_strip_pts() for outlines in it and shell_taper_at() for single points; patterns drawn in it
// keep their size and shape on the wall.
function shell_taper_k(s, ht, z) = 1 + (s - 1)*z/ht;
function shell_taper_pts(pts, s, ht, z) = let(k = shell_taper_k(s, ht, z)) [for (p=pts) p*k];
function shell_is_tapered(s) = abs(s - 1) > 1e-6;
// largest lean of the wall from vertical (degrees; + = outwards)
function shell_taper_lean(pts, s, ht) = let(r = max([for (p=pts) norm(p)])) atan(r*(s - 1)/ht);
// raw fan: [sigma (1 = apex below, -1 = above), apex angle of every point (n + 1, the first again at the end),
// distance of every point from the apex]
function _sht_cum(b, i) = i <= 0 ? 0 : _sht_cum(b, i - 1) + b[i - 1];
function _sht_fan(pts, s, ht) = let(n = len(pts), za = -ht/(s - 1),
    v = [for (i=[0:n]) let(p = pts[i%n]) [p[0], p[1], -za]],
    b = [for (i=[0:n-1]) atan2(norm(cross(v[i], v[i+1])), v[i]*v[i+1])],
    c = [for (i=[0:n]) _sht_cum(b, i)])
    [s > 1 ? 1 : -1, c, [for (x=v) norm(x)]];
function _sht_raw(fan, i) = fan[2][i]*[sin(fan[1][i]), fan[0]*cos(fan[1][i])];
function _sht_rot(a, v) = [v[0]*cos(a) - v[1]*sin(a), v[0]*sin(a) + v[1]*cos(a)];
// frame for the strip over edges e0..e1, reference height h:
// [sigma (0 = straight wall), fan, rotation, shift, distances u, uc, s, ht, h, pts]
function shell_taper_frame(pts, s, ht, e0=0, e1, h=50) = let(n = len(pts), b = is_undef(e1) ? n - 1 : e1,
    u = shell_dists(pts), uc = (u[e0] + u[b + 1])/2)
    !shell_is_tapered(s) ? [0, undef, 0, [0, 0], u, uc, s, ht, h, pts] : let(
    fan = _sht_fan(pts, s, ht),
    k = [for (i=[e0:b]) if (u[i] <= uc + 1e-9 && uc <= u[i+1] + 1e-9) i][0],
    f = (uc - u[k])/(u[k+1] - u[k]),
    M = _sht_raw(fan, k) + (_sht_raw(fan, k + 1) - _sht_raw(fan, k))*f,
    th = fan[0]*atan2(M[0], fan[0]*M[1]))
    [fan[0], fan, th, [0, -h/2] - _sht_rot(th, M), u, uc, s, ht, h, pts];
// fan-frame point of the wall above edge i, fraction f along it, height z
function shell_taper_edge_at(F, i, f, z) = F[0] == 0 ? [F[4][i] + (F[4][i+1] - F[4][i])*f - F[5], z - F[8]/2] : let(
    A = _sht_raw(F[1], i), B = _sht_raw(F[1], i + 1))
    _sht_rot(F[2], (A + (B - A)*f)*shell_taper_k(F[6], F[7], z)) + F[3];
// fan-frame point at distance uu along the foot of the wall (from point 0, as shell_dists) and height z.
// The unrolled wall is not a loop: its two ends (point 0, the seam) lie apart in the fan. uu is clamped to 0 .. the
// perimeter, never wrapped: a shape that crosses the seam must be split there (container_taper_zones() does that
// for plain zones); one drawn across it would reach over the whole wall.
function shell_taper_at(F, uu, z) = let(u = F[4], n = len(u) - 1,
    w = max(0, min(u[n], uu)),
    i = [for (j=[0:n-1]) if (u[j] <= w + 1e-9 && w <= u[j+1] + 1e-9) j][0])
    shell_taper_edge_at(F, i, (w - u[i])/(u[i+1] - u[i]), z);
// the point of the outline at distance u along it (from point 0)
function shell_pt_at(pts, u) = let(d = shell_dists(pts), n = len(pts), L = d[n], w = u - floor(u/L)*L,
    i = [for (j=[0:n-1]) if (d[j] <= w + 1e-9 && w <= d[j+1] + 1e-9) j][0])
    pts[i] + (pts[(i+1)%n] - pts[i])*(w - d[i])/(d[i+1] - d[i]);
// distance along the outline (as shell_dists) where the direction `a` from the origin (degrees) meets it
function shell_dist_at_dir(pts, a) = let(n = len(pts), u = shell_dists(pts), d = [cos(a), sin(a)],
    hit = [for (i=[0:n-1]) let(A = pts[i], B = pts[(i+1)%n], e = B - A, den = d[0]*e[1] - d[1]*e[0])
        if (abs(den) > 1e-12) let(t = (A[0]*d[1] - A[1]*d[0])/den, r = (A[0]*e[1] - A[1]*e[0])/den)   // A + t e = r d
            if (t >= -1e-9 && t <= 1 + 1e-9 && r > 0) u[i] + t*norm(e)])
    hit[0];
// shortest distance from point c to the outline (to its nearest edge)
function shell_pt_dist(pts, c) = let(n = len(pts)) min([for (i=[0:n-1]) let(A = pts[i], e = pts[(i+1)%n] - A,
    t = max(0, min(1, (c - A)*e/max(1e-12, e*e)))) norm(c - A - e*t)]);
// Placing a round part near the wall: how far from the origin in direction a (degrees) a point can go and stay
// at least d from the outline (the outline must be star-shaped from the origin, like every shell outline).
// Unlike subtracting d from the radius it keeps the distance to both sides of a corner. 0 when even the origin
// is closer than d.
function shell_fit_along(pts, a, d) = let(v = [cos(a), sin(a)], R = norm(shell_pt_at(pts, shell_dist_at_dir(pts, a))))
    shell_pt_dist(pts, [0, 0]) < d ? 0 : _shell_fit(pts, v, d, 0, R, 40);
function _shell_fit(pts, v, d, lo, hi, k) = k <= 0 || hi - lo < 1e-4 ? lo
    : let(m = (lo + hi)/2) shell_pt_dist(pts, v*m) >= d ? _shell_fit(pts, v, d, m, hi, k - 1) : _shell_fit(pts, v, d, lo, m, k - 1);
// [[distance along the outline, turn in degrees], ...] of every point of the outline (how sharply the wall bends there)
// (third value: true where it bends inwards)
function shell_joints(pts) = let(n = len(pts), u = shell_dists(pts))
    [for (i=[0:n-1]) let(a = pts[i] - pts[(i + n - 1)%n], b = pts[(i+1)%n] - pts[i])
        [u[i], acos(max(-1, min(1, a*b/norm(a)/norm(b)))), a[0]*b[1] - a[1]*b[0] < 0]];
// fan-frame point at the foot of the wall nearest to plan point q, at height z
function shell_taper_at_plan(F, q, z) = shell_taper_at(F, shell_dist_at(F[9], q), z);
// Outline of the wall over edges e0..e1 in the fan frame, between the height functions lf (bottom, default
// z = z0) and hf (top, default h), sampled every `step` mm; reaches `ext` beyond both ends (as shell_strip_pts).
function shell_taper_strip_pts(pts, s, ht, e0=0, e1, hf, h=50, lf, z0=0, step=2, ext=0.3) = let(
    n = len(pts), b = is_undef(e1) ? n - 1 : e1, F = shell_taper_frame(pts, s, ht, e0, b, h), u = F[4],
    smp = [for (i=[e0:b]) let(A = pts[i], B = pts[(i+1)%n], m = max(1, ceil((u[i+1] - u[i])/step)))
        for (k=[0:(i == b ? m : m - 1)]) [i, k/m, A + (B - A)*k/m]],
    lo = [for (x=smp) shell_taper_edge_at(F, x[0], x[1], is_undef(lf) ? z0 : lf(x[2]))],
    hi = [for (x=smp) shell_taper_edge_at(F, x[0], x[1], is_undef(hf) ? h : hf(x[2]))],
    m = len(smp) - 1,
    d0 = let(v = shell_taper_edge_at(F, e0, 1, 0) - shell_taper_edge_at(F, e0, 0, 0)) v/norm(v),
    d1 = let(v = shell_taper_edge_at(F, b, 1, 0) - shell_taper_edge_at(F, b, 0, 0)) v/norm(v))
    concat([lo[0] - d0*ext], [for (i=[0:m]) lo[i]], [lo[m] + d1*ext, hi[m] + d1*ext], [for (i=[m:-1:0]) hi[i]], [hi[0] - d0*ext]);
// [w, h] of a rectangle centred on the fan frame's origin that holds the whole strip (the `size` for patterns)
function shell_taper_size(strip) = let(b = shell_bounds(strip))
    [2*max(abs(b[0][0]), abs(b[1][0])) + 2, 2*max(abs(b[0][1]), abs(b[1][1])) + 2];
// Bend the child (built in the fan frame) onto the tapered wall over edges e0..e1. t = wall thickness (measured
// square to the wall), h = reference height (the highest point of the rim, as in shell_wrap), above = relief
// beyond t. Each facet gets $pat_window (turned to the facet) and $pat_clip = its exact trapezoid in the fan
// (plus the laps at the joints), so the facets meet in the plane that halves their angle.
// z0 = where the strip's foot is: the inner face of a wall that leans in reaches below its outer foot, so start
// such walls a little higher (shell_taper_foot()) and let the floor fill in. The foot is 0.02 mm above z = 0 in
// any case: the wall's outer foot edge must not lie in other solids' bottom faces (a tank, a base beside it).
// s = 1 builds a straight wall the same way (shell_wrap is the faster choice there for panels without cuts).
// shrink = false: no facet is pulled in; lap = extra reach past each joint. Cutters read $shell_alt, $shell_turn,
// $shell_ends (see container_wall_taper).
function shell_taper_foot(pts, s, ht, t) = (s < 1 ? t*sin(abs(shell_taper_lean(pts, s, ht))) : 0) + 0.02;
module shell_wrap_taper(pts, s, ht, t, e0=0, e1, h=50, above=0, shrink=true, lap=0) {
    n = len(pts); b = is_undef(e1) ? n - 1 : e1;
    F = shell_taper_frame(pts, s, ht, e0, b, h);
    for (i=[e0:b]) {
        A = pts[i]; B = pts[(i+1)%n]; d = (B - A)/norm(B - A);
        dp = pts[i] - pts[(i + n - 1)%n]; dn = pts[(i+2)%n] - B;
        ta = dp[0]*d[1] - dp[1]*d[0]; tb = d[0]*dn[1] - d[1]*dn[0];               // > 0: outward (convex) corner
        turn_a = acos(max(-1, min(1, dp*d/norm(dp)))); turn_b = acos(max(-1, min(1, dn*d/norm(dn))));
        alt = (i == n - 1 && n%2 == 1) ? 2 : i%2;                                // neighbouring facets differ
        sh = shrink ? SHELL_SHRINK*alt : 0;
        ea = SHELL_TAPER_LAP + lap + sh + (ta < 0 ? (t + above)*tan(turn_a/2) : 0);
        eb = SHELL_TAPER_LAP + lap + sh + (tb < 0 ? (t + above)*tan(turn_b/2) : 0);
        // the facet in the fan frame
        Da = shell_taper_edge_at(F, i, 0, 0); Db = shell_taper_edge_at(F, i, 1, 0);
        e = (Db - Da)/norm(Db - Da); e2 = [-e[1], e[0]];
        zl = -1 - t; zh = h + 2;
        q = [shell_taper_edge_at(F, i, 0, zl) - e*ea, shell_taper_edge_at(F, i, 1, zl) + e*eb,
             shell_taper_edge_at(F, i, 1, zh) + e*eb, shell_taper_edge_at(F, i, 0, zh) - e*ea];
        c = (q[0] + q[1] + q[2] + q[3])/4;
        wx = [for (p=q) (p - c)*e]; wy = [for (p=q) (p - c)*e2];
        // the facet in the world: bottom edge A..B, up the slant, outer face on the outline
        P = [A[0], A[1], 0]; E1 = [d[0], d[1], 0];
        W = [A[0]*(s - 1), A[1]*(s - 1), ht]; W2 = W - (W*E1)*E1; E2 = W2/norm(W2); E3 = cross(E1, E2);
        o = P - E1*(e*Da) - E2*(e2*Da) - E3*(t + sh);
        $pat_shrink = sh;
        $pat_window = [c, [max(wx) - min(wx) + 0.2, max(wy) - min(wy) + 0.2], atan2(e[1], e[0])];
        $pat_clip = q;
        // for cutters (container_wall_taper): near each joint, every other facet's cut must contain its
        // neighbour's, whose faces stand square to a facet turned by up to $shell_turn degrees: $shell_alt
        // (0, 1, 2) says which facets grow, $shell_ends are the strips 1.5 mm from each end of the facet
        $shell_alt = alt;
        $shell_turn = max(turn_a, turn_b);
        $shell_ends = [[q[0], q[0] + e*1.5, q[3] + e*1.5, q[3]], [q[1] - e*1.5, q[1], q[2], q[2] - e*1.5]];
        multmatrix([[E1[0]*e[0] + E2[0]*e2[0], E1[0]*e[1] + E2[0]*e2[1], E3[0], o[0]],
                    [E1[1]*e[0] + E2[1]*e2[0], E1[1]*e[1] + E2[1]*e2[1], E3[1], o[1]],
                    [E1[2]*e[0] + E2[2]*e2[0], E1[2]*e[1] + E2[2]*e2[1], E3[2], o[2]],
                    [0, 0, 0, 1]]) children();
    }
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


// ----------------------- lib/container.scad -----------------------
// Containers: the parts of an open box built on a shell outline. Patterned walls with openings and plain areas,
// floor, lid ledge, ridge, compartments (divider walls), and a mounting zone for the attachment plates built into the back wall or the floor. Used by projects/custombox, projects/earbuds, projects/sunglasses.
// Use:  use <../../lib/container.scad>   (builds on shell.scad, patterns.scad, attach.scad)
//
// Frame: the outline `pts` (see shell.scad) is the outer face of the walls in the floor plane; the floor's
// underside is z = 0 and everything rises along +Z. "Front" is -Y, "back" is +Y.
// Openings (cable holes, slots) are 2D children:
//   container_walls / container_wall  in the wall's unrolled frame: x = distance along the outline measured from
//                                     the middle of the whole loop (use container_u() to get it from a plan
//                                     point), y = height above the floor plane minus h/2
//   container_floor                   in plan (x, y)
// Each opening gets a plain collar `frame` wide, so it never ends in the middle of a lattice.

// x in the loop's unrolled frame of the outline point nearest to plan point q; y of a height z
function container_u(pts, q) = shell_dist_at(pts, q) - shell_len(pts)/2;
function container_v(z, h) = z - h/2;

// ---------- outline ----------
// The outline of a box from its runs (shell_rect_runs). split = true: every side is its own panel, the outline
// starts at the front. Otherwise the wall is one loop, and its seam is put in the back left corner, where no
// opening, mount or grip ever sits.
function container_box_pts(runs, split=false) = let(e = shell_runs_edges(runs), p = shell_runs_pts(runs),
    c = [for (r=e) if (r[0] == "corner_bl") r])
    split ? p : shell_start_at(p, len(c) > 0 ? c[0][1] + floor((c[0][2] - c[0][1] + 1)/2) : shell_run(e, "left")[1]);

// ---------- walls ----------
// One stretch of wall over outline edges e0..e1 as a patterned panel bent round the outline.
// t = wall thickness, h = reference height (the highest point of the rim), hf = function (p) -> rim height,
// p / mode = pattern spec and how it is applied (PATTERN_MODES), border = [sides, bottom, top] plain bands,
// depth = relief height / engraving depth, lining_t = lining thickness in overlay mode.
// plain  = areas without pattern (solid wall): [[x, z, w, h, r, snap], ...] centre x in the loop frame, bottom z, size,
//          optional corner radius r and snap = true: the area grows to the pattern openings it touches (like the
//          mounting zone), so its edge runs along the ribs and leaves no sharp stubs (label holders, fixtures)
// mount  = a container_mount() spec: its solid zone and sockets are built into the wall where they belong
// anchor = plan point the pattern is centred on (default: the middle of the strip)
// The optional child cuts openings (loop frame, see the top of this file).
// fit    = on a wall that runs all the way round, adjust the pattern so it closes without a seam (pattern_wrapped)
module container_wall(pts, e0, e1, t, h, hf, p, mode="solid", border=[0, 4, 4], depth=0.8, lining_t=0.6, frame=2, plain=[], mount, anchor, fit=true) {
    q = fit && e0 == 0 && e1 == len(pts) - 1 ? pattern_wrapped(p, shell_len(pts)) : p;
    if ($children > 0) _container_wall(pts, e0, e1, t, h, hf, q, mode, border, depth, lining_t, frame, true, plain, mount, anchor) children();
    else _container_wall(pts, e0, e1, t, h, hf, q, mode, border, depth, lining_t, frame, false, plain, mount, anchor) square(1);
}
module _container_plain_2d(zones, h) { for (z=zones) translate([z[0] - z[2]/2, z[1] - h/2]) _container_rrect([z[2], z[3]], len(z) > 4 ? z[4] : 0); }
// rectangle [0, 0] .. size with round corners of radius r (as far as it fits)
module _container_rrect(size, r=0) {
    rr = max(0, min(r, size[0]/2 - 0.01, size[1]/2 - 0.01));
    if (rr <= 0) square(size); else translate([rr, rr]) offset(r=rr, $fn=max(24, ceil(rr*8))) square(size - [2*rr, 2*rr]);
}
// The solid area of a mounting zone (child 1) grows to the whole pattern openings it touches, so its edge runs
// along the pattern's ribs and never ends next to an opening. The openings (pattern cells of child 0, the outline
// the pattern fills, with the panel's border) are grown from the zone in steps smaller than a rib, so the growth
// fills each opening it reaches but never jumps a rib into the next one. Only for patterns with openings.
// The growth repeats the openings once per step, which costs gigabytes of memory: they are taken as drawn
// (min_opening 0; slivers are solid in the panel anyway), and wall facets out of the zones' reach skip it
// (zones = rows [centre x, any, width, ...] in the strip frame; undef = always grow).
module _container_snap_2d(p, mode, size, border, zones) {
    children(1);
    if (mode == "through_cut" || mode == "open_lattice") {
        f = pattern_features(p);
        step = max(0.25, 0.4*f[0]);                     // well under a rib, round: never reaches past one
        k = min(60, ceil((f[1] + 2*f[0])/step) + 1);
        raw = is_string(p) ? pattern_spec(p, min_opening=0) : [for (i=[0:len(p)-1]) i == 10 ? 0 : p[i]];
        near = is_undef(zones) || is_undef($pat_window) ||
            len([for (z=zones) if (abs(z[0] - $pat_window[0][0]) < (z[2] + $pat_window[1][0])/2 + 2*step) 1]) > 0;
        if (near) _container_grow_2d(k, step) { pattern_cutout_2d(raw, size, inset=border) children(0); children(1); }
    }
}
module _container_grow_2d(k, step) {
    intersection() {
        children(0);
        offset(r=step, $fn=12) if (k <= 0) children(1); else _container_grow_2d(k - 1, step) { children(0); children(1); }
    }
}
module _container_wall(pts, e0, e1, t, h, hf, p, mode, border, depth, lining_t, frame, holes, plain, mount, anchor) {
    u = shell_dists(pts); L = u[e1 + 1] - u[e0];
    dx = u[len(pts)]/2 - (u[e0] + u[e1 + 1])/2;                 // loop frame -> this strip's frame
    strip = shell_strip_pts(pts, e0, e1, hf, h);
    // the mount belongs to the strip that holds the middle of its zone
    mx = is_undef(mount) || mount[16] != "back" ? undef : container_u(pts, mount[3] + [mount[11], 0]) + dx;
    has_m = !is_undef(mx) && mount[16] == "back" && abs(mx) < L/2;
    zones = [for (z=plain) [z[0] + dx, z[1], z[2], z[3], len(z) > 4 ? z[4] : 0]];
    szones = [for (z=plain) if (len(z) > 5 && z[5]) [z[0] + dx, z[1], z[2], z[3], z[4]]];   // grown to the pattern
    mzones = concat(has_m ? _container_mount_plain(mount, mx, h) : [], szones);
    has_s = len(mzones) > 0;
    pp = is_undef(anchor) ? p : pattern_shift(p, [container_u(pts, anchor) + dx, 0]);
    // the solid areas that snap (mounting zone, snap = true plain areas), grown to the pattern openings they touch
    module mount_area() { _container_snap_2d(pp, mode, [L + 1, h], border, mzones) { polygon(strip); _container_plain_2d(mzones, h); } }
    module plain_area() { _container_plain_2d(zones, h); if (has_s) offset(delta=0.15) mount_area(); }   // overlaps the ribs a hair (facets are pulled in by SHELL_SHRINK)
    // with openings in the wall, the pattern is laid over the whole wall (its bands follow the wall's edges only)
    // and the snapped zone is cut out of it in 2D: cutting the zone out of the pattern's outline instead would put
    // the bands' frame along the zone's zig-zag edge
    flat = has_s && (mode == "through_cut" || (mode == "open_lattice" && !pattern_is_3d(pp)));
    module region() { difference() { polygon(strip); if (holes) translate([dx, 0]) children(); offset(delta=-0.3) _container_plain_2d(zones, h); } }
    module fill_2d() {
        difference() {
            intersection() { polygon(strip); plain_area(); }
            if (holes) translate([dx, 0]) children();
            if (has_m && !container_mount_curved(mount)) offset(delta=-0.3) _container_plain_2d(_container_mount_zones(mount, mx), h);
        }
    }
    curved = container_mount_curved(mount);
    difference() {                                              // a curved back's sockets cut into the wall too
    union() {
    if (has_m && curved) _container_mount_pad(mount, pts, t);
    shell_wrap(pts, t, e0, e1, h=h, above=depth) {
        if (flat) linear_extrude(t) offset(delta=0.29) offset(delta=-0.29) union() {    // the opening drops slivers thinner than 0.6 mm
            difference() { pattern_panel_2d(pp, [L + 1, h], border=border) region() children(); mount_area(); }
            shell_window_2d() fill_2d() children();
        }
        else {
            pattern_panel(mode, pp, [L + 1, h], t=t, depth=depth, border=border, lining_t=lining_t)
                difference() {
                    polygon(strip);
                    if (holes) translate([dx, 0]) children();
                    offset(delta=-0.3) plain_area();                   // the pattern stops at the plain areas ...
                }
            // ... which are filled with solid wall (minus the mount's own block, which is thicker)
            if (len(zones) > 0 || has_s) linear_extrude(t) shell_window_2d() fill_2d() children();
        }
        if (holes && frame > 0) linear_extrude(t) shell_window_2d() intersection() {
            polygon(strip);
            difference() { offset(delta=frame) translate([dx, 0]) children(); translate([dx, 0]) children(); }
        }
        if (has_m && !curved) _container_mount_block(mount, mx, t, h);
    }
    }
    if (curved) _container_mount_sockets(mount);
    }
}
// All walls of a container. runs = undef: one panel all the way round (the pattern runs through the corners).
// runs = shell_runs_edges(...) of a box outline: every side is its own panel with `post_w` of plain wall at both
// ends, and the corner runs are plain. bands = [bottom, top] plain bands; plain, mount, anchor: see container_wall
// (anchor only matters for the single panel; separate sides are centred on themselves).
module container_walls(pts, t, h, hf, p, mode="solid", bands=[4, 4], depth=0.8, lining_t=0.6, runs, post_w=3, frame=2, plain=[], mount, anchor, fit=true) {
    if ($children > 0) _container_walls(pts, t, h, hf, p, mode, bands, depth, lining_t, runs, post_w, frame, true, plain, mount, anchor, fit) children();
    else _container_walls(pts, t, h, hf, p, mode, bands, depth, lining_t, runs, post_w, frame, false, plain, mount, anchor, fit) square(1);
}
module _container_walls(pts, t, h, hf, p, mode, bands, depth, lining_t, runs, post_w, frame, holes, plain, mount, anchor, fit) {
    if (is_undef(runs)) {
        if (holes) container_wall(pts, 0, len(pts) - 1, t, h, hf, p, mode, [0, bands[0], bands[1]], depth, lining_t, frame, plain, mount, anchor, fit) children();
        else container_wall(pts, 0, len(pts) - 1, t, h, hf, p, mode, [0, bands[0], bands[1]], depth, lining_t, frame, plain, mount, anchor, fit);
    }
    else for (r=runs) {
        corner = container_is_corner(r[0]);
        if (holes) container_wall(pts, r[1], r[2], t, h, hf, p, corner ? "solid" : mode, [corner ? 0 : post_w, bands[0], bands[1]], depth, lining_t, frame, plain, mount) children();
        else container_wall(pts, r[1], r[2], t, h, hf, p, corner ? "solid" : mode, [corner ? 0 : post_w, bands[0], bands[1]], depth, lining_t, frame, plain, mount);
    }
}
function container_is_corner(name) = len(name) > 6 && name[0] == "c" && name[6] == "_";
// a pattern that would fall apart when cut through is raised instead
function container_safe_mode(mode, p) = (mode == "through_cut" || mode == "open_lattice") && !pattern_is_connected(p) ? "raised" : mode;

// ---------- tapered walls ----------
// A wall that leans in or out (pots, vases, cups, shades): the outline pts (outer face at z = 0) is scaled by s
// at z = ht (see shell_wrap_taper). Built as one solid wall bent onto the facets, with the pattern's openings
// and engravings cut out of it afterwards and reliefs added on top, so holes that cross a joint between two
// facets come out clean (two facets with their own copy of such a hole leave slivers).
//   t, h, hf  wall thickness, reference height (highest rim point), rim height function hf(p) (p on the foot)
//   p, mode   pattern spec and PATTERN_MODES mode (open_lattice works like through_cut here; weaves are cut
//             through flat, without over-under)
//   border    [sides, bottom, top] plain margins of the pattern area, mm
//   lf        the pattern area starts at this line (height function, like hf; undef = the floor): the wall
//             below it stays plain, e.g. a water-tight lower part with a styled band above it
//   zones     plain areas: [[u, width], ...] = vertical stripes of the wall centred at distance u along the foot
//             (shell_dist_at_dir() gives u for a direction); one that crosses the outline's point 0 (the seam,
//             where the unrolled wall's two ends meet) is split there by itself (container_taper_zones)
//   children  openings, 2D in the fan frame: they must not cross the seam (shell_taper_at clamps at the ends);
//             put the seam where there is none, or behind a plain zone
//   line      [style, width, height]: a decoration along lf: "bead" (raised), "groove" (engraved), "none"
//   lip       [height, out]: the top `height` mm of the wall `out` mm thicker (a rolled rim), 45 degree underside
//   frame     plain collar round each opening (2D children in the fan frame, cut through the wall)
// Joints where the wall bends sharply (outwards more than ~20 degrees, inwards more than ~5 degrees for a 2.4 mm
// through-cut) get a narrow plain post: give curved outlines enough points.
module container_wall_taper(pts, s, ht, t, h, hf, p, mode="solid", border=[0, 4, 4], depth=0.8, lining_t=0.6, lf,
                            zones=[], line=["none", 2, 0.8], lip=[0, 0], frame=2, z0) {
    if ($children > 0) _container_wall_taper(pts, s, ht, t, h, hf, p, mode, border, depth, lining_t, lf, zones, line, lip, frame, z0, true) children();
    else _container_wall_taper(pts, s, ht, t, h, hf, p, mode, border, depth, lining_t, lf, zones, line, lip, frame, z0, false) square(0.01);
}
// a facet's cut-out, th deep into the material, grown near its ends on every other facet so it contains the
// neighbour's (see shell_wrap_taper); joints sharper than CONTAINER_TAPER_POST get a plain post instead
CONTAINER_TAPER_GROW = 0.25;     // mm: the most a cut is grown at a joint (more would eat thin ribs that cross it)
CONTAINER_TAPER_POST = 1.2;      // mm: outward joints that would need more growth than this get a plain post
                                 // (inward joints: more than CONTAINER_TAPER_GROW; partial containment fails there)
function container_taper_grow(th, turn) = th*tan(1.15*turn) + 0.1;
module _container_taper_cut(th) {
    a = is_undef($shell_alt) ? 0 : $shell_alt;
    g = a*min(CONTAINER_TAPER_GROW, container_taper_grow(th, is_undef($shell_turn) ? 0 : $shell_turn));
    if (g <= 0) children();
    else union() { children(); intersection() { offset(delta=g) children(); union() { polygon($shell_ends[0]); polygon($shell_ends[1]); } } }
}
// plain zones [[u, width], ...] with any that cross the seam (u = 0 = the perimeter L) split into its two ends,
// and u taken round the loop (a zone at u = -10 is the one at L - 10)
function container_taper_zones(zones, L) = [for (z=zones) let(c = z[0] - floor(z[0]/L)*L, a = c - z[1]/2, b = c + z[1]/2)
    each (a < 0 ? [[b/2, b], [L + a/2, -a]] : b > L ? [[(a + L)/2, L - a], [(b - L)/2, b - L]] : [[c, z[1]]])];
// [u0, u1] stripes -> fan-frame polygons (sampled, they may span several facets)
function container_taper_zone_pts(F, zn, zlo, zhi, step=2) = let(a = zn[0] - zn[1]/2, b = zn[0] + zn[1]/2,
    m = max(1, ceil((b - a)/step)), us = [for (k=[0:m]) a + (b - a)*k/m])
    concat([for (x=us) shell_taper_at(F, x, zlo)], [for (k=[m:-1:0]) shell_taper_at(F, us[k], zhi)]);
module _container_wall_taper(pts, s, ht, t, h, hf, p, mode, border, depth, lining_t, lf, zones, line, lip, frame, z0, holes) {
    zf = is_undef(z0) ? shell_taper_foot(pts, s, ht, t) : z0;
    strip = shell_taper_strip_pts(pts, s, ht, hf=hf, h=h, z0=zf);
    b0 = _pat_b3(border);
    b = [b0[0], b0[1], max(b0[2], lip[0] + 1)];                         // the pattern stays below a rolled lip
    area = is_undef(lf) ? strip : shell_taper_strip_pts(pts, s, ht, hf=hf, h=h, lf=lf);
    sz = shell_taper_size(strip);
    F = shell_taper_frame(pts, s, ht, 0, len(pts) - 1, h);
    q = container_safe_mode(mode == "open_lattice" ? "through_cut" : mode, p);
    sp = q == "through_cut" ? pattern_tied(p) : p;
    rh = q == "raised" ? depth : q == "overlay" ? lining_t : 0;           // relief height
    lw = line[1]; lh = line[0] == "bead" ? line[2] : 0;
    up = max(rh, lh, lip[1]);
    th = q == "through_cut" ? t : q == "recessed" ? depth : rh;           // how deep the pattern cuts into material
    // joints too sharp for the cuts to be grown into each other get a plain post (split at the seam, point 0)
    posts = th <= 0 ? [] : [for (j=shell_joints(pts)) if (container_taper_grow(th, j[1]) > (j[2] ? CONTAINER_TAPER_GROW : CONTAINER_TAPER_POST))
        [j[0], 2*container_taper_grow(th, j[1]) + 2]];
    zs = container_taper_zones(concat(zones, posts), shell_len(pts));
    // where the pattern may go: its area minus the plain zones and the openings' collars, inset by the border
    module field_2d() {
        _pat_inset(b) difference() {
            polygon(area);
            for (zn=zs) polygon(container_taper_zone_pts(F, zn, zf - 2, h + 2));
            if (holes) offset(delta=frame) children();
        }
    }
    module line_2d(w) { polygon(shell_taper_strip_pts(pts, s, ht, hf=function(x) lf(x) + w/2, h=h, lf=function(x) lf(x) - w/2)); }
    render(convexity=6) difference() {                                  // render(): previews cannot show this many cuts
        // solids: the wall, the relief layer over the pattern area, the bead, the lip (none of them has holes)
        shell_wrap_taper(pts, s, ht, t, h=h, above=up) {
            linear_extrude(t) shell_window_2d() difference() { polygon(strip); if (holes) children(); }
            if (rh > 0) translate([0, 0, t - 0.5]) linear_extrude(rh + 0.5) shell_window_2d() field_2d() children();   // relief layer, deep in the wall
            if (lh > 0 && !is_undef(lf)) translate([0, 0, t - 0.5]) linear_extrude(lh + 0.5) shell_window_2d() line_2d(lw);
            if (lip[0] > 0 && lip[1] > 0) let(k = max(1, ceil(lip[1]/0.4)))
                for (j=[1:k]) translate([0, 0, t - 0.5]) linear_extrude(lip[1]*j/k + 0.5) shell_window_2d()
                    polygon(shell_taper_strip_pts(pts, s, ht, hf=hf, h=h, lf=function(x) hf(x) - lip[0] + lip[1]*(j - 1)/k));
        }
        // cuts: openings through the wall, engraved lines, and the spaces between the pattern's ribs (through the
        // wall, or only through the relief layer). They reach further past each joint than the wall's facets (their
        // ends must not lie in the facets' end faces); near the joints every other cut is grown so it contains its
        // neighbour's (see shell_wrap_taper): the cut faces of two facets then never cross in a hair-thin wedge.
        shell_wrap_taper(pts, s, ht, t, h=h, above=up, lap=0.3, shrink=false) {
            if (q == "through_cut") translate([0, 0, -1]) linear_extrude(t + up + 2) _container_taper_cut(t)
                pattern_cutout_2d(sp, sz, inset=0) field_2d() children();
            if (q == "recessed" && pattern_recess_levels(sp) > 1) _container_recess_cut(sp, sz, t, depth, up) field_2d() children();
            else if (q == "recessed") translate([0, 0, t - depth]) linear_extrude(depth + up + 1) _container_taper_cut(depth)
                pattern_cutout_2d(sp, sz, inset=0, cut=pattern_engrave_cut(sp)) field_2d() children();
            // raised: the relief layer minus the spaces between the ribs; overlay: the same inside a 1.5 mm frame
            if (q == "raised") _container_relief_cut(sp, sz, t, depth) field_2d() children();
            if (q == "overlay") _container_relief_cut(sp, sz, t, lining_t, true, 1.5) field_2d() children();
            if (line[0] == "groove" && !is_undef(lf)) translate([0, 0, t - line[2]]) linear_extrude(line[2] + up + 1) _container_taper_cut(line[2]) shell_window_2d() line_2d(lw);
            if (holes) translate([0, 0, -1]) linear_extrude(t + up + 2) _container_taper_cut(t + up) shell_window_2d() children();
        }
    }
}
// an engraving in levels (sandy): level k's holes (the area minus the material that reaches level k) are cut
// from (k - 1)/K of the depth below the face, so deep holes go in furthest and the top level carries dents and grain
module _container_recess_cut(p, sz, t, depth, up) {
    sp = _ps(p); K = pattern_recess_levels(sp); w = _pat_win(sz); $sd_cache = _pat_level_cache(sp, sz);
    for (k=[1:K]) let(d = depth*(K - k + 1)/K)
        translate([0, 0, t - d]) linear_extrude(d + up + 1) _container_taper_cut(d) shell_window_2d()
            difference() { children(); _pat_place(sp) _pat_level_2d(sp, _pat_cover(sp, w[1]), k, K, _pat_gcenter(sp, w[0])); }
}
// the spaces between a raised pattern's ribs, level by level (fluted and reeded ribs, fish-scale shingles keep
// their profile; flat = one level): above the height of level k everything but the material of levels k..K is cut
// away. Child: the area of the relief; frame > 0 keeps a plain frame that wide inside it (a lining). The first
// level's cut starts 0.2 mm inside the wall (no film is left on the wall's face, which a joint would pinch off),
// the others 0.01 above their level; all reach 0.5 past the area's edge. As in pattern_cutout_2d, the pattern is
// generated for the window but not clipped to it, opened, and then clipped.
module _container_relief_cut(p, sz, t, h, flat=false, frame=0) {
    sp = _ps(p); K = flat ? 1 : pattern_levels(sp); w = _pat_win(sz); $sd_cache = flat ? undef : _pat_level_cache(sp, sz);
    for (k=[1:K]) let(zk = k == 1 ? 0 : h*_pat_level_top(sp, k - 1, K))
        translate([0, 0, t + (k == 1 ? -0.2 : zk + 0.01)]) linear_extrude(h - zk + 1.2) _container_taper_cut(h - zk) shell_window_2d() _pat_trim(max(0.3, sp[10]))
            difference() {
                offset(delta=0.5) children();
                _pat_trim(0.4) union() {                           // the ribs (without stubs too thin to print), and the frame
                    intersection() {
                        children();
                        if (K == 1) _pat_place(sp) _pat_gen_2d(sp, _pat_cover(sp, w[1]), _pat_gcenter(sp, w[0]));
                        else union() for (j=[k:(sp[0] == "sandy" ? k : K)]) _pat_place(sp) _pat_level_2d(sp, _pat_cover(sp, w[1]), j, K, _pat_gcenter(sp, w[0]));   // sandy's levels nest: level k holds the higher ones
                    }
                    if (frame > 0) difference() { children(); offset(delta=-frame) children(); }
                }
            }
}

// ---------- floor ----------
// Floor plate z = 0..t on the outline (a hair inside it, so its edge does not lie in the walls' outer faces).
// border = plain margin from the outline to the pattern (wall thickness + what you want to see). Child: holes in plan.
// mount = a container_mount() spec: if it mounts under the floor, its solid zone and sockets are built in here.
module container_floor(pts, t, p, mode="solid", border=5, depth=0.6, lining_t=0.6, frame=2, mount) {
    if ($children > 0) _container_floor(pts, t, p, mode, border, depth, lining_t, frame, true, mount) children();
    else _container_floor(pts, t, p, mode, border, depth, lining_t, frame, false, mount) square(1);
}
module _container_floor_zones_2d(m, grow=0) { for (g=m[15]) translate(m[3] + [g[0] - g[1]/2 - grow, -m[6]/2 - grow]) _container_rrect([g[1] + 2*grow, m[6] + 2*grow], m[17] + grow); }
module _container_floor(pts, t, p, mode, border, depth, lining_t, frame, holes, mount) {
    has_m = !is_undef(mount) && mount[16] == "bottom";
    plan = container_plan(pts);
    // the mounting zone's solid area, grown to the floor pattern's openings it touches
    module mount_area() { _container_snap_2d(p, mode, plan, border) { offset(delta=-0.05) polygon(pts); _container_floor_zones_2d(mount, 2); } }
    // with openings, the pattern is laid over the whole floor and the snapped zone cut out of it in 2D (cutting it
    // out of the pattern's outline would frame it with the floor's border)
    flat = has_m && (mode == "through_cut" || (mode == "open_lattice" && !pattern_is_3d(p)));
    if (flat) linear_extrude(t) offset(delta=0.29) offset(delta=-0.29) difference() {
        pattern_panel_2d(p, plan, border=border) difference() { offset(delta=-0.05) polygon(pts); if (holes) children(); }
        mount_area();
    }
    else pattern_panel(mode, p, plan, t=t, depth=depth, border=border, lining_t=lining_t)
        difference() {
            offset(delta=-0.05) polygon(pts);
            if (holes) children();
            if (has_m) offset(delta=-0.3) mount_area();                 // the pattern stops at the mounting zone ...
        }
    if (holes && frame > 0) linear_extrude(t) intersection() {
        offset(delta=-0.05) polygon(pts);
        difference() { offset(delta=frame) children(); children(); }
    }
    // ... which is solid floor (rounded, as far as the pattern openings it touches), thickened upwards with 45
    // degree edges where the floor is thinner than the sockets need; sockets from below
    if (has_m) difference() {
        union() {
            linear_extrude(t) intersection() { offset(delta=-0.05) polygon(pts); offset(delta=0.15) mount_area(); }   // overlaps the ribs a hair
            if (mount[8] > 0) for (g=mount[15]) translate(mount[3] + [g[0], 0]) hull() {
                translate([-g[1]/2, -mount[6]/2, t - 0.01]) linear_extrude(0.01) _container_rrect([g[1], mount[6]], mount[17]);
                translate([-g[1]/2 + mount[8], -mount[6]/2 + mount[8], t + mount[8] - 0.01]) linear_extrude(0.01)
                    _container_rrect([g[1] - 2*mount[8], mount[6] - 2*mount[8]], max(0, mount[17] - mount[8]));
            }
        }
        for (g=mount[15]) translate([mount[3][0], 0, 0]) attach_sockets(mount[0], mount[1], g[2], attach_y(mount[3][1]));
    }
}
function container_plan(pts) = let(bb = shell_bounds(pts)) [2*max(abs(bb[0][0]), abs(bb[1][0])) + 2, 2*max(abs(bb[0][1]), abs(bb[1][1])) + 2];

// ---------- ridge ----------
// A rounded ridge standing on z = 0, centred on the origin, running along Y: a saddle that an item rests on or
// is centred by (the bridge of a pair of glasses, a bottle neck, a cable). It only ever rises from the floor:
// nothing reaches below z = 0, however wide and low it is.
//   w = width of the rounded top, foot = width on the floor, h = height, len = length on the floor (along Y)
//   run = [front, back]: how far the top is set in from the foot at the -Y and +Y end (0 = vertical face, more =
//         a gentler slope, so things slide over the ridge instead of catching behind it)
//   crown = 0..1: 0 = the top is a straight bar, 1 = fully domed along Y
module container_ridge(w=13, foot=24, h=26, len=12, run=[2, 6], crown=0.5) {
    r = min(w/2, h);                                       // top radius, never more than the height
    top = max(0.02, len - run[0] - run[1]);                // length of the top
    yc = (run[0] - run[1])/2;                              // the top sits towards the steeper end
    intersection() {
        hull() {
            translate([-max(foot, w)/2, -len/2, 0]) cube([max(foot, w), len, 0.01]);
            translate([0, yc, h - r]) rotate([90, 0, 0]) cylinder(r=r, h=max(0.02, top*(1 - crown)), center=true, $fn=48);
            if (crown > 0) translate([0, yc, h - r]) scale([1, max(0.02, top/2)/r, 1]) sphere(r=r, $fn=48);
        }
        translate([-max(foot, w), -len, 0]) cube([2*max(foot, w), 2*len, h + 1]);     // nothing below the floor
    }
}

// ---------- lid ledge ----------
// ring inside the walls with its top at z, `w` wide, growing out of the wall at 45 degrees (prints without support)
module container_ledge(pts, wall_t, z, w=1.6, steps=4) {
    for (k=[0:steps-1]) translate([0, 0, z - w*(k + 1)/steps]) linear_extrude(w/steps + 0.01) difference() {
        offset(delta=-wall_t + 0.1) polygon(pts);
        offset(delta=-wall_t - w*(steps - k)/steps) polygon(pts);
    }
}

// ---------- compartments ----------
// Divider walls that split the inside into compartments. The layout is a list of groups: rows (front to back)
// that are each split into compartments from left to right, or with order = "columns", columns (left to right)
// each split from front to back. Sizes are relative weights (percentages or any numbers): [[33, 33, 33], [50, 50],
// [100]] = a row of three, a row of two and one long compartment. The sizes are the compartments' own inside
// sizes: the divider thickness is taken off before sharing out the room.
//
//   g = container_layout(text, rows, cols, sizes_text);                 // from Customizer fields (see below)
//   grid = container_grid(pts, wall_t, g[0], g[1], order, divider_t);
//   container_walls(..., plain=container_grid_plain(pts, grid, post));  // solid joints in the outer walls
//   container_dividers(pts, grid, divider_t, h, hf, [px, mode_x], [py, mode_y], bands, ...);
//   grid[2] = notes ("" or what was changed), grid[3] = [smallest compartment x, y]
//
// Dividers along x (between rows) and along y (between columns) can carry different patterns (match them to the
// front / back and the side walls). They follow the rim height function hf (slopes, waves); lower them with an
// hf of their own. Their ends reach into the middle of the outer wall, where a plain joint keeps the pattern
// clear; a solid strip under each divider keeps a patterned floor closed under it.
CONTAINER_MIN_CELL = 8;      // narrowest compartment (mm); a layout that would go below it is thinned out
CONTAINER_DIV_FOOT = 2;      // solid floor strip on each side of a divider
// layout from text: "33,33,33 / 50,50 / 100" = one group per row (or column) with the compartments' sizes;
// empty = a plain grid of `rows` x `cols`. sizes_text = the rows' (columns') own sizes, empty = equal.
// Returns [groups, sizes, note]; weights of 0 or less are dropped.
function container_layout(text, rows=1, cols=1, sizes_text="") = let(
    g0 = [for (g=str_groups(text)) let(v = [for (x=g) if (x > 0) x]) if (len(v) > 0) v],
    groups = len(g0) > 0 ? g0 : [for (i=[1:1:max(1, rows)]) [for (j=[1:1:max(1, cols)]) 1]],
    s0 = [for (x=str_nums(sizes_text)) if (x > 0) x],
    sizes = len(s0) == len(groups) ? s0 : [for (g=groups) 1],
    off = [for (v=concat(len(g0) > 0 ? g0 : [], len(s0) == len(groups) ? [s0] : [])) let(t = v*[for (x=v) 1]) if (abs(t - 100) > 1.5 && len(v) > 1) 1])
    [groups, sizes, str(
        len(s0) > 0 && len(s0) != len(groups) ? str("compartments: ", len(s0), " row/column sizes given for ", len(groups), " rows/columns, using equal sizes") : "",
        len(s0) > 0 && len(s0) != len(groups) && len(off) > 0 ? "; " : "",
        len(off) > 0 ? "compartments: sizes that do not add up to 100 are scaled to fill the box" : "")];
// cells of span [a, b] for weights w with dividers t thick between them: [[start, end], ...]
function _ctr_cum(v, k) = k <= 0 ? 0 : _ctr_cum(v, k - 1) + v[k - 1];
function container_split(a, b, w, t) = let(n = len(w), s = w*[for (x=w) 1], avail = b - a - (n - 1)*t)
    [for (k=[0:1:n - 1]) let(c0 = a + avail*_ctr_cum(w, k)/s + k*t) [c0, c0 + avail*w[k]/s]];
// keep the groups and their compartments to what fits CONTAINER_MIN_CELL (the last ones are dropped)
function _ctr_fit(w, span, t) = len(w) <= 1 || (span - (len(w) - 1)*t)*min(w)/(w*[for (x=w) 1]) >= CONTAINER_MIN_CELL - 0.01 ? w
    : _ctr_fit([for (i=[0:1:len(w) - 2]) w[i]], span, t);
// where the line c + l*d leaves the outline: [l backwards (< 0), l forwards (> 0), cos of the angle at each wall]
function _ctr_hits(pts, c, d) = let(n = len(pts),
    h = [for (i=[0:n-1]) let(A = pts[i], B = pts[(i+1)%n], e = B - A, den = d[0]*e[1] - d[1]*e[0]) if (abs(den) > 1e-9)
        let(w = A - c, l = (w[0]*e[1] - w[1]*e[0])/den, m = (w[0]*d[1] - w[1]*d[0])/den) if (m >= -1e-6 && m <= 1 + 1e-6)
        [l, abs(d*[e[1], -e[0]])/norm(e)]],
    neg = [for (x=h) if (x[0] < 0) x], pos = [for (x=h) if (x[0] > 0) x],
    a = [for (x=neg) if (x[0] == max([for (y=neg) y[0]])) x][0], b = [for (x=pos) if (x[0] == min([for (y=pos) y[0]])) x][0])
    [a, b];
// how far in from the outer face (along the divider) its end must stop: the centre in the middle of the wall,
// both corners inside the outer face
function _ctr_inset(wall_t, t, cs) = let(c = max(0.5, cs), tn = sqrt(1 - c*c)/c) (wall_t/2 + t/2*tn)/c;
// The grid: [cells, dividers, notes, [smallest x, smallest y]]
//   cells    = [[x0, y0], [x1, y1]] inside each compartment
//   dividers = [A, B, axis ("x" = runs along x), junctions (distances from A where other dividers meet it), ends
//               in the outer wall [at A, at B]]
function container_grid(pts, wall_t, groups, sizes, order="rows", t=2) = let(
    bb = shell_bounds(pts), lo = bb[0] + [wall_t, wall_t], hi = bb[1] - [wall_t, wall_t],
    ax = order == "columns" ? 0 : 1, bx = 1 - ax,                       // groups are stacked along ax, split along bx
    P = function(a, b) ax == 1 ? [b, a] : [a, b],
    n0 = len(groups),
    sz = _ctr_fit(sizes, hi[ax] - lo[ax], t), n = len(sz),
    gr = [for (k=[0:1:n - 1]) _ctr_fit(groups[k], hi[bx] - lo[bx], t)],
    prim = container_split(lo[ax], hi[ax], sz, t),
    sec = [for (k=[0:1:n - 1]) container_split(lo[bx], hi[bx], gr[k], t)],
    cells = [for (k=[0:1:n - 1]) for (c=sec[k]) let(p0 = P(prim[k][0], c[0]), p1 = P(prim[k][1], c[1])) [p0, p1]],
    // dividers between groups: across the whole box, ends found on the outline
    mains = [for (k=[1:1:n - 1]) let(a = prim[k][0] - t/2, c = P(a, (lo[bx] + hi[bx])/2), d = P(0, 1), h = _ctr_hits(pts, c, d),
        A = c + d*(h[0][0] + _ctr_inset(wall_t, t, h[0][1])), B = c + d*(h[1][0] - _ctr_inset(wall_t, t, h[1][1])),
        js = [for (kk=[k - 1, k]) for (j=[1:1:len(sec[kk]) - 1]) (sec[kk][j][0] - t/2) - (c + d*(h[0][0] + _ctr_inset(wall_t, t, h[0][1])))[bx]])
        [A, B, ax == 1 ? "x" : "y", js, [true, true]]],
    // dividers inside a group: from divider to divider, or into the outer wall at the first and last group
    cross = [for (k=[0:1:n - 1]) for (j=[1:1:len(sec[k]) - 1]) let(b = sec[k][j][0] - t/2, c = P((prim[k][0] + prim[k][1])/2, b), d = P(1, 0),
        h = _ctr_hits(pts, c, d),
        a0 = k == 0 ? (c + d*(h[0][0] + _ctr_inset(wall_t, t, h[0][1])))[ax] : prim[k][0] - t/2,
        a1 = k == n - 1 ? (c + d*(h[1][0] - _ctr_inset(wall_t, t, h[1][1])))[ax] : prim[k][1] + t/2)
        [P(a0, b), P(a1, b), ax == 1 ? "y" : "x", [], [k == 0, k == n - 1]]],
    small = [min([for (c=cells) c[1][0] - c[0][0]]), min([for (c=cells) c[1][1] - c[0][1]])],
    cut = n < n0 || len([for (k=[0:1:n - 1]) if (len(gr[k]) < len(groups[k])) 1]) > 0)
    [cells, concat(mains, cross),
     cut ? str("compartments: fewer than asked, each needs at least ", CONTAINER_MIN_CELL, " mm inside") : "", small];
// plain (pattern-free) joints in the outer walls where the dividers meet them: pass as `plain` to container_walls
function container_grid_plain(pts, grid, t=2, post=3) = [for (dv=grid[1]) for (e=[0, 1]) if (dv[4][e])
    [container_u(pts, dv[e] + (dv[e] - dv[1 - e])/norm(dv[e] - dv[1 - e])*t), -1, t + 2*post, 1e4]];
// One divider wall from A to B (plan points), t thick, centred on the line. hf = top height function (plan point),
// h = reference height (the highest point), p / mode = pattern, border = [ends, bottom, top] plain bands,
// junctions = distances from A where other dividers meet it (kept plain), notch = [depth, width]: a finger notch
// in the middle of its top edge.
module container_divider(A, B, t, h, hf, p, mode="solid", border=[3, 4, 4], depth=0.8, lining_t=0.6, junctions=[], notch=[0, 30]) {
    L = norm(B - A); d = (B - A)/L; n = [d[1], -d[0]];
    q = [A + n*t/2, B + n*t/2];                                          // shell_wrap builds on the inner side of the line
    hn = function(x) is_undef(notch) || notch[0] <= 0 ? 0 : shell_rim_dip([(x - A)*d - L/2, -50], [L, 100], notch[0], notch[1], 0, "front");
    hfd = function(x) hf(x) - hn(x);
    jp = [for (s=junctions) [s - L, -1, t + 2*border[0], 1e4]];         // loop frame of a two-point outline
    container_wall(q, 0, 0, t, h, hfd, p, mode, border, depth, lining_t, 0, plain=jp, fit=false);
}
// all dividers of a grid. specs = [[pattern, mode] for dividers along x, [pattern, mode] along y]; bands = [bottom,
// top]; post = plain band at their ends and joints; floor_t = floor thickness (a solid strip under each divider)
// mount = the container_mount() spec: a mount under the floor keeps its sockets clear of the dividers
module container_dividers(pts, grid, t, h, hf, specs, bands=[4, 4], post=3, depth=0.8, lining_t=0.6, notch=[0, 30], floor_t=2, mount) {
    difference() {
        _container_dividers(grid, t, h, hf, specs, bands, post, depth, lining_t, notch, floor_t);
        if (!is_undef(mount) && mount[16] == "bottom") for (g=mount[15])
            translate([mount[3][0], 0, 0]) attach_sockets(mount[0], mount[1], g[2], attach_y(mount[3][1]));
    }
}
module _container_dividers(grid, t, h, hf, specs, bands, post, depth, lining_t, notch, floor_t) {
    for (dv=grid[1]) {
        s = dv[2] == "x" ? specs[0] : specs[1];
        container_divider(dv[0], dv[1], t, h, hf, s[0], s[1], [post, bands[0], bands[1]], depth, lining_t, dv[3], notch);
        L = norm(dv[1] - dv[0]);
        if (floor_t > 0) translate(dv[0]) rotate(atan2(dv[1][1] - dv[0][1], dv[1][0] - dv[0][0]))
            translate([0, -t/2 - CONTAINER_DIV_FOOT, 0]) cube([L, t + 2*CONTAINER_DIV_FOOT, floor_t]);
    }
}

// ---------- mounting ----------
// The snap-in attachment plates (attach.scad) need a socket ATTACH_T deep plus ATTACH_BACK of closed wall behind
// it (attach_host_t() = 5.2 mm), usually more than a wall is thick. So the back wall (the straight wall at the
// largest y) gets a solid zone that is part of the wall itself: the pattern stops at it and joins it. The zone is
// flush with the wall's INSIDE face (nothing stands into the container, its content keeps all its room) and uses
// the wall's own thickness; only what is missing (CONTAINER_BOSS_T - t) grows OUTWARDS, with 45 degree edges all
// round (a flat bottom where it stands on the floor), so it prints upright without support. The sockets are cut
// into it from behind and the plates sit flush with its outer face. Every plate type uses the same socket, so the
// plates stay interchangeable. If the rim band or the base band is close, the solid area of the wall runs on into
// it (following a sloped or wavy rim) instead of leaving a strip of pattern.
// Plates that sit close together share one zone; further apart, each gets its own and the pattern continues between.
//
//   m = container_mount(pts, attach_type, attach_size, attach_count, rim, wall_t, [bottom band, rim band]);
//   attach_note(container_mount_note(m, attach_type, attach_size, attach_count));   // warns if it had to be reduced or left out
//   container_walls(..., mount=m);                       // or container_wall(..., mount=m) for every run
//   container_floor(..., mount=m);                       // builds it instead when the type mounts under the floor
//   container_attach(part, m, attach_opts(), 0, h_top, attach_joint);     // plates, track / fin, ball joint parts
//   parts rows: each container_attach_rows(attach_type, m, attach_joint)
CONTAINER_BOSS_T = attach_host_t();   // wall thickness in the mounting zone: socket + closed back (5.2 mm)
CONTAINER_ZONE_M = 4;        // default margin: solid wall around the sockets (corners rounded by the same)
CONTAINER_MERGE  = 10;       // a strip of pattern narrower than this between the zone and a band is made solid too

// mount spec: [type, size, xs, back centre [x, y] (outer face of the wall), z0, total width, zone height, floating,
//              protrusion (how far the zone stands out behind the wall), t,
//              straight back length, centre x offset, lowest rim over the zones, merge up, merge down,
//              zones [[centre x offset, width, its plates' x], ...], face ("back" / "bottom"), margin used, margin asked]
// (undef for type "none"). hf = rim height function, t = wall thickness, bands = [bottom, top] plain bands.
// face = "back" (sockets in the straight back wall), "bottom" (under the floor) or "auto" (the type's own face:
// the fin under the floor, everything else on the back; the fin always goes under the floor).
// margin = solid wall around the sockets (mm): the zone is the sockets grown by it, with corners rounded by it;
// on the back it is at least the pad's protrusion, so the pad's 45 degree edges stay clear of the sockets.
// The mount is fitted to the container: if the plates asked for do not fit, fewer plates and then the next
// smaller plate size are tried; if nothing fits there is no mount (undef). container_mount_note() says what was
// changed, so a project can warn instead of stopping:  attach_note(container_mount_note(m, type, size, count, face));
function container_face(type, face="auto") = type == "fin" || face == "auto" || is_undef(face) ? attach_face(type) : face;
function container_mount(pts, type, size, count, hf, t, bands=[4, 4], floor_t=2, face="auto", margin=CONTAINER_ZONE_M) =
    type == "none" ? undef : _container_mount_fit(pts, type, size, count, count, hf, t, bands, floor_t, container_face(type, face), margin);
function _container_mount_fit(pts, type, size, count, count0, hf, t, bands, floor_t, face, margin) =
    let(m = _container_mount_try(pts, type, size, count, hf, t, bands, floor_t, face, margin))
    container_mount_problem(m) == "" ? m :
    count > 1 ? _container_mount_fit(pts, type, size, count - 1, count0, hf, t, bands, floor_t, face, margin) :
    attach_smaller(size) != "" ? _container_mount_fit(pts, type, attach_smaller(size), count0, count0, hf, t, bands, floor_t, face, margin) : undef;
function container_mount_note(m, type, size, count, face="auto") = let(f = container_face(type, face))
    type == "none" ? "" :
    is_undef(m) ? str("mounting left out: not even one S plate fits this ", f == "bottom" ? "floor" : "back wall",
                      f == "bottom" ? " (it needs about 38 x 41 mm of floor inside the walls)"
                                    : " (it needs about 41 mm of height and 38 mm of straight width: raise the back or the height)") :
    str(type == "fin" && face == "back" ? str("mounting: the fin always goes under the floor", m[1] != size || len(m[2]) < count || m[17] > m[18] + 0.01 ? "; " : "") : "",
        m[1] != size ? str("mounting: plate size reduced from ", size, " to ", m[1], ", ", len(m[2]), " plate(s), to fit the ", m[16] == "bottom" ? "floor" : "back wall") :
        len(m[2]) < count ? str("mounting: ", len(m[2]), " plate(s) instead of ", count, " fit the ", m[16] == "bottom" ? "floor" : "back wall") : "",
        m[17] > m[18] + 0.01 ? str(m[1] != size || len(m[2]) < count ? "; " : "", "mounting: margin ", m[18], " mm raised to ", m[17], " mm for the pad's 45 degree edges") : "");
function _container_mount_try(pts, type, size, count, hf, t, bands, floor_t, face, margin) =
    face == "bottom" ? _container_mount_bottom(pts, type, size, count, t, floor_t, margin) : let(
    bb = shell_bounds(pts), yb = bb[1][1],
    bx = [for (q=pts) if (q[1] > yb - 0.01) q[0]],                      // the points of the straight back wall
    len = max(bx) - min(bx), cx = (max(bx) + min(bx))/2,
    prot = max(0, CONTAINER_BOSS_T - t),
    mg = max(margin, prot, 1),                                         // the pad's edges need at least its protrusion
    sw = attach_socket_w(size), sl = attach_socket_len(size),
    xs = attach_xs(count, max(1, len - sw - 2*mg)/0.6, type, size=size),   // attach_xs spreads over 60% of its span
    xm = (max(xs) + min(xs))/2, zw = max(xs) - min(xs) + sw + 2*mg,
    hmin = min([for (i=[0:8]) hf([cx + xm + (i/8 - 0.5)*zw, yb - 0.01])]),
    zh0 = sl + 2*mg,
    z_mid = max(0, min(hmin - zh0, (hmin - zh0)/2)),                   // centred on the wall ...
    floating = z_mid - prot > bands[0] + 1,                            // ... unless that leaves it close to the floor
    zh = zh0 + (floating ? prot : 0),                                  // room for the pad's 45 degree underside
    z0 = floating ? max(0, min(hmin - zh, (hmin - zh)/2)) : 0,
    // plates close together share one zone; plates further apart get a zone each, with pattern between them
    gw = sw + 2*mg,
    apart = len(xs) > 1 && xs[1] - xs[0] - gw >= CONTAINER_MERGE,
    groups = apart ? [for (x=xs) [x, gw, [x]]] : [[xm, zw, xs]])
    zw > len + 0.01 ? _container_mount_curved(pts, type, size, count, hf, t, bands, margin) :   // no straight back for it: a pad on the curve
    [type, size, xs, [cx, yb], z0, zw, zh, floating, prot, t, len, xm, hmin,
     hmin - bands[1] - (z0 + zh) < CONTAINER_MERGE, floating && z0 - bands[0] < CONTAINER_MERGE, groups, "back", mg, margin];
// A back wall that is curved (an oval or round box, corners rounder than the plates are wide): the sockets go into
// a pad (attach_pad in attach.scad) whose flat face stands just far enough behind the wall's highest point for the
// socket and its closed back, with a 45 degree skirt down to the curve. The wall under it stays solid; the pattern
// stops round its footprint. Same layout as above, with [5] = footprint width, [10] = room in x, [17] = margin
// round the sockets on the face, and [19] = [plate centre z, face plane y, face lo, face hi (pad frame), pad reach,
// flat bottom].
function container_top_y(pts, x) = let(n = len(pts), ys = [for (i=[0:n-1]) let(a = pts[i], b = pts[(i+1)%n])
    if ((a[0] - x)*(b[0] - x) <= 0 && a[0] != b[0]) a[1] + (b[1] - a[1])*(x - a[0])/(b[0] - a[0])]) len(ys) == 0 ? -1e4 : max(ys);
function container_pad_drop(pts, cx, P) = function(x, y) P - container_top_y(pts, cx + x);
function _container_mount_curved(pts, type, size, count, hf, t, bands, margin) = let(
    bb = shell_bounds(pts), yb = bb[1][1],
    bx = [for (q=pts) if (q[1] > yb - 0.01) q[0]], cx = (max(bx) + min(bx))/2,
    ins = shell_inset_pts(pts, t),
    fm = max(1, margin - max(0, CONTAINER_BOSS_T - t)),                 // margin round the sockets on the face
    sw = attach_socket_w(size), sl = attach_socket_len(size), l = attach_dims(size)[1],
    xs = attach_xs(count, (count*(sw + 6) + 6)/0.6, type, size=size),   // close together: the curve falls away fast
    xm = (max(xs) + min(xs))/2, F = max(xs) - min(xs) + sw + 2*fm,
    P = max(max([for (i=[0:8]) container_top_y(pts, cx + xm + (i/8 - 0.5)*F)]),
            max([for (i=[0:8]) container_top_y(ins, cx + xm + (i/8 - 0.5)*(F - 2*fm))]) + CONTAINER_BOSS_T),
    drop = container_pad_drop(pts, cx, P),
    lo = [xm - F/2, -l/2 - ATTACH_NOTCH_ - fm], hi = [xm + F/2, l/2 + fm],   // face, plate centre at y = 0
    D = attach_pad_reach(lo, hi, drop),
    ring = attach_pad_ring(lo, hi, drop),
    rx = [for (q=ring) q[0]], fw = max(rx) - min(rx),
    hmin = min([for (i=[0:8]) hf([cx + min(rx) + i/8*fw, yb - 0.01])]),
    Fh = sl + 2*fm,
    z_mid = max(0, (hmin - Fh - 2*D)/2),                               // footprint centred on the wall ...
    floating = z_mid > bands[0] + 1,                                   // ... unless that leaves it close to the floor
    z0 = floating ? z_mid : 0, zh = Fh + (floating ? 2*D : D),
    mz = z0 + (floating ? D : 0) + fm + ATTACH_NOTCH_ + l/2,
    uw = abs(container_u(pts, [cx + max(rx), container_top_y(pts, cx + max(rx))]) - container_u(pts, [cx + min(rx), container_top_y(pts, cx + min(rx))])))
    [type, size, xs, [cx, yb], z0, D >= 1e3 ? 1e4 : fw, zh, floating, P - yb, t, bb[1][0] - bb[0][0] - 2*t, xm, hmin,
     hmin - bands[1] - (z0 + zh) < CONTAINER_MERGE, floating && z0 - bands[0] < CONTAINER_MERGE, [[xm, uw + 2, xs]], "back", fm, margin,
     [mz, P, lo, hi, D, !floating]];
function container_mount_curved(m) = !is_undef(m) && len(m) > 19;
// The same under the floor (face = "bottom"): the zone is in the floor, in the middle of the plan, the floor is
// as thick as the sockets need (container_mount_floor) and the sockets open downwards.
// Same layout; [3] = plan centre, [9] = floor thickness, [10] / [12] = room inside the walls in x / y.
function _container_mount_bottom(pts, type, size, count, t, floor_t, margin) = let(
    bb = shell_bounds(pts), c = (bb[0] + bb[1])/2,
    room = bb[1] - bb[0] - 2*[t + 2, t + 2],
    mg = max(margin, 1),
    sw = attach_socket_w(size), sl = attach_socket_len(size),
    xs = attach_xs(count, max(1, room[0] - sw - 2*mg)/0.6, type, size=size),
    xm = (max(xs) + min(xs))/2, zw = max(xs) - min(xs) + sw + 2*mg, gw = sw + 2*mg,
    apart = len(xs) > 1 && xs[1] - xs[0] - gw >= CONTAINER_MERGE)
    [type, size, xs, c, 0, zw, sl + 2*mg, false, max(0, CONTAINER_BOSS_T - floor_t), floor_t, room[0], xm, room[1],
     false, false, apart ? [for (x=xs) [x, gw, [x]]] : [[xm, zw, xs]], "bottom", mg, margin];

function container_mount_count(m) = is_undef(m) ? 0 : len(m[2]);
// "" if the mount fits, otherwise what is wrong
function container_mount_problem(m) = is_undef(m) ? "" :
    m[16] == "bottom" ? (m[5] > m[10] + 0.01 || m[6] > m[12] + 0.01 ? str("mounting under the floor: ", len(m[2]), " plate(s) of size ", m[1], " need ", m[5], " x ", m[6],
        " mm of floor inside the walls, there is ", m[10], " x ", m[12], " mm.") : "") :
    m[12] < m[6] - 0.01 ? str("mounting: the back wall is ", m[12], " mm high at its lowest point, the ", m[1], " plate needs ", m[6], " mm. Use a smaller plate or a higher back.") :
    m[5] > m[10] + 0.01 ? str("mounting: ", len(m[2]), " plate(s) of size ", m[1], " need ", m[5], " mm of straight back wall, there is ", m[10], " mm.") : "";
// height of the plate centres above the floor plane
function container_mount_z(m) = container_mount_curved(m) ? m[19][0] : m[4] + (m[7] ? m[8] : 0) + m[17] + ATTACH_NOTCH_ + attach_dims(m[1])[1]/2;
ATTACH_NOTCH_ = attach_socket_len("S") - attach_dims("S")[1];          // pry notch below a plate
// the zones and the plain (pattern-free) areas of the wall, in the strip frame (mx = strip x of the mount's middle;
// along the back wall the strip's x runs against the plates' x)
function _container_mount_zones(m, mx) = [for (g=m[15]) [mx - (g[0] - m[11]), m[4], g[1], m[6], m[17]]];   // rounded by the margin
function _container_mount_plain(m, mx, h) = [for (z=_container_mount_zones(m, mx)) each concat(
    [[z[0], z[1] - 2, z[2] + 4, z[3] + 4, z[4] + 2]],
    m[13] ? [[z[0], z[1], z[2] + 4, 2*h]] : [],                        // on up to the rim
    m[14] ? [[z[0], -h, z[2] + 4, z[1] + h + 1]] : [])];               // on down to the floor
// The thick parts, built in the strip frame of their facet (z = 0 inside face, z = t outside face). The zone is
// flush with the inside face; the thickness the sockets need beyond the wall (c = m[8]) stands out behind it as a
// pad with 45 degree edges (flat at the bottom when the zone stands on the floor). The sockets are cut in from
// the pad's outer face, leaving ATTACH_BACK of closed wall on the inside.
module _container_mount_block(m, mx, t, h) {
    for (g=m[15]) {
        gx = mx - (g[0] - m[11]); w = g[1]; r = m[17];
        c = m[8] + (is_undef($pat_shrink) ? 0 : $pat_shrink);            // shell_wrap pulls some facets in a hair: the pad face stays on the plane
        inside = is_undef($pat_window) || abs($pat_window[0][0] - gx) < $pat_window[1][0]/2;    // only on the facet that holds it
        if (inside) translate([gx, 0, t + c]) rotate([0, 180, 0]) difference() {             // now z = 0 is the pad's outer face, +z into the container
            union() {                                                                         // rounded by the margin
                translate([-w/2, m[4] - h/2, c - 0.01]) linear_extrude(t + 0.01) _container_rrect([w, m[6]], r);   // the wall itself, solid
                if (c > 0) hull() {
                    translate([-w/2, m[4] - h/2, c - 0.01]) linear_extrude(0.01) _container_rrect([w, m[6]], r);
                    translate([-w/2 + c, m[4] - h/2 + (m[7] ? c : 0), 0]) linear_extrude(0.01)
                        _container_rrect([w - 2*c, m[6] - c - (m[7] ? c : 0)], max(0, r - c));
                }
            }
            attach_sockets(m[0], m[1], [for (x=g[2]) x - g[0]], container_mount_z(m) - h/2);
        }
    }
}
// The pad of a curved back mount with its sockets cut through it and into the wall (world frame). pad = false:
// only the sockets (to cut them from the wall). The pad keeps out of the container's inside.
module _container_mount_pad(m, pts, t) {
    c = m[19]; cx = m[3][0];
    difference() {
        translate([cx, c[1], c[0]]) rotate([90, 0, 0])
            attach_pad(c[2], c[3], container_pad_drop(pts, cx, c[1]), deep=t + 1, flat_bottom=c[5]);
        translate([0, 0, -1]) linear_extrude(1e3) offset(delta=-t) polygon(pts);
        _container_mount_sockets(m);
    }
}
module _container_mount_sockets(m) {
    translate([m[3][0], m[19][1], 0]) rotate([90, 0, 0]) attach_sockets(m[0], m[1], m[2], m[19][0]);
}
// ---------- mounting on an upright round host ----------
// For a host that is round (or any convex outline) all the way up, with no back wall: a pot, a tube, a jar holder.
// The sockets go into a pad (attach_pad) on the host's side, facing direction `a` (degrees, 90 = +Y), between the
// heights z_lo and z_hi. outer / inner = function(z) -> the host's outer / inner outline (points) at height z, so a
// tapered host works too. The face stands just behind the outline's furthest point plus what the socket needs,
// side = the skirt angle on the left and right (steeper fits a narrower host). align = "centre" or "top" of the
// room. Fitted like container_mount(): fewer plates, then a smaller size, then undef.
// spec: [type, size, xs, a, face plane P (from the axis), plate centre z, face lo, face hi (pad frame), reach,
//        footprint width, footprint z range [bottom, top], side]
function _cr_rot(pts, a) = [for (p=pts) [p[0]*sin(a) - p[1]*cos(a), p[0]*cos(a) + p[1]*sin(a)]];   // direction a -> +Y
function container_round_drop(outer, a, P, mz) = function(x, y) P - container_top_y(_cr_rot(outer(mz + y), a), x);
function container_round_mount(outer, inner, a, type, size, count, z_lo, z_hi, margin=CONTAINER_ZONE_M, side=45, align="centre") =
    type == "none" ? undef : _cr_fit(outer, inner, a, type, size, count, count, z_lo, z_hi, margin, side, align);
function _cr_fit(outer, inner, a, type, size, count, count0, z_lo, z_hi, margin, side, align) =
    let(m = _cr_try(outer, inner, a, type, size, count, z_lo, z_hi, margin, side, align))
    !is_undef(m) ? m :
    count > 1 ? _cr_fit(outer, inner, a, type, size, count - 1, count0, z_lo, z_hi, margin, side, align) :
    attach_smaller(size) != "" ? _cr_fit(outer, inner, a, type, attach_smaller(size), count0, count0, z_lo, z_hi, margin, side, align) : undef;
function _cr_try(outer, inner, a, type, size, count, z_lo, z_hi, margin, side, align) = let(
    t = norm(outer(z_lo)[0]) - norm(inner(z_lo)[0]),                    // wall thickness (about)
    fm = max(1, margin - max(0, CONTAINER_BOSS_T - t)),                 // margin round the sockets on the face
    sw = attach_socket_w(size), l = attach_dims(size)[1],
    xs = attach_xs(count, (count*(sw + 6) + 6)/0.6, type, size=size),
    xm = (max(xs) + min(xs))/2, F = max(xs) - min(xs) + sw + 2*fm,
    lo = [xm - F/2, -l/2 - ATTACH_NOTCH_ - fm], hi = [xm + F/2, l/2 + fm],
    mz0 = align == "top" ? z_hi - hi[1] - 1 : (z_lo + z_hi)/2 - (lo[1] + hi[1])/2,
    mz = _cr_settle(outer, a, lo, hi, side, align, z_lo, z_hi, mz0, 3),
    zs = [mz + lo[1], mz, mz + hi[1]],
    P = max(max([for (z=zs, i=[0:8]) container_top_y(_cr_rot(outer(z), a), lo[0] + i/8*F)]),
            max([for (z=zs, i=[0:8]) container_top_y(_cr_rot(inner(z), a), lo[0] + fm + i/8*(F - 2*fm))]) + CONTAINER_BOSS_T),
    drop = container_round_drop(outer, a, P, mz),
    ring = attach_pad_ring(lo, hi, drop, side=side),
    D = max([for (q=ring) q[2]]), ry = [for (q=ring) q[1]], rx = [for (q=ring) q[0]],
    fz = [mz + min(ry), mz + max(ry)])
    D >= 1e3 || fz[0] < z_lo - 0.01 || fz[1] > z_hi + 0.01 ? undef :
    [type, size, xs, a, P, mz, lo, hi, D, max(rx) - min(rx), fz, side];
// the skirt's reach depends on the height for a tapered host: place, measure, place again
function _cr_settle(outer, a, lo, hi, side, align, z_lo, z_hi, mz, k) = k <= 0 ? mz : let(
    P = max([for (z=[mz + lo[1], mz + hi[1]], i=[0:8]) container_top_y(_cr_rot(outer(z), a), lo[0] + i/8*(hi[0] - lo[0]))]) + 3,
    ry = [for (q=attach_pad_ring(lo, hi, container_round_drop(outer, a, P, mz), side=side)) q[1]],
    mz1 = align == "top" ? z_hi - max(ry) - 0.5 : (z_lo + z_hi)/2 - (min(ry) + max(ry))/2)
    _cr_settle(outer, a, lo, hi, side, align, z_lo, z_hi, mz1, k - 1);
function container_round_note(m, type, size, count) = type == "none" ? "" :
    is_undef(m) ? "mounting left out: not even one S plate fits this side of the host (too low, or curved too tightly)" :
    m[1] != size ? str("mounting: plate size reduced from ", size, " to ", m[1], ", ", len(m[2]), " plate(s), to fit") :
    len(m[2]) < count ? str("mounting: ", len(m[2]), " plate(s) instead of ", count, " fit") : "";
// the frame of the plates (attach host frame) in the world
module container_round_frame(m) { rotate(m[3] - 90) translate([0, m[4], m[5]]) rotate([90, 0, 0]) children(); }
// the pad, cut back to the host's outside (child: the host's inside, world frame) and with its sockets
module container_round_pad(m, outer, deep=3) {
    difference() {
        container_round_frame(m) attach_pad(m[6], m[7], container_round_drop(outer, m[3], m[4], m[5]), deep=deep, side=m[11]);
        children();
        container_round_sockets(m);
    }
}
// the sockets alone, to cut them from the host's wall as well
module container_round_sockets(m) { container_round_frame(m) attach_sockets(m[0], m[1], m[2], 0); }
// plates, track, joints: like container_attach()
module container_round_attach(part, m, opts, z_bottom=0, z_top=100, joint="none") {
    if (!is_undef(m)) container_round_frame(m) attach_all(part, m[0], m[1], m[2], 0, opts, z_bottom - m[5], z_top - m[5], joint);
}
function container_round_rows(type, m, joint="none", opts=undef) =
    attach_rows(is_undef(m) ? "none" : type, is_undef(m) ? 0 : len(m[2]), joint, is_undef(m) ? [0, 40, 0] : 40*[cos(m[3]), sin(m[3]), 0], frame="back", opts=opts);
// Print settings of a round mount in part `id`, printed upright, for the `print_settings` table: container_mount_print()
// for container_round_mount(). Boxes are upright in x / y, so at oblique plate directions they are the box round the turned one.
//   print_settings = [ ["pot", ...], each container_round_print("pot", mount), ... ];
function container_round_print(id, m) = is_undef(m) ? [] : let(
    d = attach_dims(m[1]), a = m[3] - 90,
    box = function(x0, x1, y0, y1, z, h) let(q = [for (x=[x0, x1], y=[y0, y1]) [x*cos(a) - y*sin(a), x*sin(a) + y*cos(a)]],
        lo = [min([for (p=q) p[0]]), min([for (p=q) p[1]])], hi = [max([for (p=q) p[0]]), max([for (p=q) p[1]])]) [concat(lo, [z]), concat(hi - lo, [h])]) concat(
    [[id, "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
     concat([id, "modify"], box(m[6][0], m[7][0], m[4] - 2*CONTAINER_BOSS_T, m[4] + 1, m[5] + m[6][1], m[7][1] - m[6][1]), ["sparse_infill_density=100%"])],
    [for (x=m[2]) concat([id, "enforce"], box(x - d[0]/2, x + d[0]/2, m[4] - attach_depth(), m[4], m[5] + d[1]/2 - 1, 1.5))]);

// How thick a container's floor must be for a mount underneath (attach_face(type) == "bottom"): the whole floor
// gets that thickness, so it stays flat inside and the container still stands flat outside.
// How much deeper a container must be inside so that the pad of a back mount does not take room from its
// content, and how thick its floor must be for a mount underneath (the floor stays flat inside).
function container_mount_floor(type, floor_t, face="auto") = type != "none" && container_face(type, face) == "bottom" ? max(floor_t, CONTAINER_BOSS_T) : floor_t;
// Everything that hangs on the mount, seated: plates, slide track or fin, ball joint parts. `part` = the project's
// part variable: one line draws whichever of them is selected (see attach_all). z_bottom / z_top = lowest and
// highest point of the container (for roof plates).
module container_attach(part, m, opts, z_bottom=0, z_top=100, joint="none") {
    if (!is_undef(m)) {
        if (m[16] == "bottom") translate([m[3][0], 0, 0]) attach_all(part, m[0], m[1], m[2], attach_y(m[3][1]), opts, joint=joint);
        else translate([m[3][0], m[3][1] + m[8], container_mount_z(m)]) rotate([90, 0, 0])      // on the pad's outer face
            attach_all(part, m[0], m[1], m[2], 0, opts, z_bottom - container_mount_z(m), z_top - container_mount_z(m), joint);
    }
}
// rows for the project's `parts` table:  parts = [ ..., each container_attach_rows(attach_type, m, attach_joint) ];
// Print settings of the mount in container part `id`, printed upright, for the `print_settings` table (docs/printing.md):
// solid infill in the mounting zone, support only under the socket ceilings (see attach_socket_print).
//   print_settings = [ ["box", ...], each container_mount_print("box", mount), ... ];
function container_mount_print(id, m) = is_undef(m) ? [] : let(
    d = attach_dims(m[1]), x0 = m[3][0] + m[11] - m[5]/2, back = m[16] == "back", yb = attach_y(m[3][1])) concat(
    [[id, "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
     back ? [id, "modify", [x0, m[3][1] - 2*m[9], m[4]], [m[5], 2*m[9] + m[8] + 1, m[6]], "sparse_infill_density=100%"]
          : [id, "modify", [x0, yb - m[6]/2, 0], [m[5], m[6], attach_host_t()], "sparse_infill_density=100%"]],
    [for (x=m[2]) back
        ? [id, "enforce", [m[3][0] + x - d[0]/2, m[3][1] + m[8] - attach_depth(), container_mount_z(m) + d[1]/2 - 1], [d[0], attach_depth(), 1.5]]
        : [id, "enforce", [m[3][0] + x - d[0]/2 + 1, yb - d[1]/2 + 1, attach_depth() - 1], [d[0] - 2, d[1] - 2, 1.5]]]);
function container_attach_rows(type, m, joint="none", pull=[0, 40, 0], opts=undef) =
    attach_rows(is_undef(m) ? "none" : type, container_mount_count(m), joint, is_undef(m) || m[16] == "back" ? pull : [0, 0, -40],
                frame=is_undef(m) || m[16] == "back" ? "back" : "flat", opts=opts);


// ======================= ashtray.scad: the rest =======================
/* [Hidden] */
$fn = 96;
cutaway = false;                                                 // README pictures: the front half cut away
// jar presets: [jar_d, jar_h, mouth, neck_h, thread_d, pitch, profile, depth, starts, segment]. Mason jars: 70-450 and 86-450
// finishes (70 / 86 mm), 6 turns per inch; pint sizes. Measured jars differ by a few tenths: check with a caliper
JARS = [
  ["mason_regular", [78, 130, 60, 14, 70, 4.23, "round", 1.4, 1, 1]],
  ["mason_wide",    [92, 122, 75, 14, 86, 4.23, "round", 1.4, 1, 1]]
];
// cigarette diameters (mm)
CIGS = [["regular", 7.8], ["slim", 6.2], ["superslim", 5.4], ["cigarillo", 8.5], ["cigar", 18]];
ji = search([jar_preset], JARS)[0];
J = is_num(ji) ? JARS[ji][1] : [jar_d, jar_h, jar_mouth_d, neck_h, thread_d, thread_pitch, thread_profile, thread_depth, thread_starts, thread_segment];
j_d = J[0]; j_h = J[1]; j_neck = J[3]; td = J[4]; tp = J[5]; tprof = J[6];
th = J[7] > 0 ? J[7] : thread_profile_depth(tp, tprof);         // thread depth used
tst = J[8]; tseg = J[9]; tleft = thread_dir == "left";
j_mouth = min(J[2], 2*(J[4]/2 - th - 1.5));                      // the jar's opening (inside its neck)
ci = search([cig], CIGS)[0];
c_d = is_num(ci) ? CIGS[ci][1] : cig_d;                          // cigarette diameter
printed = reservoir == "printed";
one = tray_lip == "one_piece";                                   // tray, lip and connector in one part (printed upside down)
fmode = funnel;                                                  // the funnel used (one piece: an insert drops into the tray's opening)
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
// mounting plates: a pad on the tube right under the lip; the tube grows long enough for it (no table hole then)
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, slide_axis=slide_axis, track_len=track_len,
                     ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw, pipe_d=pipe_d, pipe_axis=pipe_axis,
                     angle=attach_angle, angle_axis=attach_angle_axis);
plated = attach_type != "none";
outer_t = function(z) shell_ellipse_pts([2*tube_or, 2*tube_or], 96);
inner_t = function(z) shell_ellipse_pts([2*r_b, 2*r_b], 96);
mount_m = plated ? container_round_mount(outer_t, inner_t, attach_dir, attach_type, attach_size, attach_count, -1000, 0, mount_margin, side=75, align="top") : undef;
has_att = !is_undef(mount_m);
tt = has_att ? max(table_t, ceil(-mount_m[10][0] + 2)) : table_t;   // tube length below the lip
att_note = plated ? container_round_note(mount_m, attach_type, attach_size, attach_count) : "";
r_stop = r_minor - 3;                                            // the jar rim presses on the ring from r_stop to r_minor
sh_t = 2;                                                        // thickness of that ring
lip_r = hole_d/2 + lip_w;
// funnel insert: flange in a counterbore under the tray
// the insert's flange is a 45 degree cone in a matching countersink at the top of the bore (both print without support)
fl_w = 2.5;
pins = centring == "pins" && !one;
pin_l = 3;                                                       // pin depth in each part
lip_need = max(!one && fmode == "insert" ? fl_w + 0.3 : 0, pins ? pin_l + 1.2 : 0, 3);
lip_tu = max(lip_t, lip_need);                                   // lip thickness used
lip_note = !one && lip_t < lip_need - 0.01 ? str("lip made ", lip_tu, " mm thick: the ", pins ? "pin holes" : "funnel's flange", " need it") : "";
z_p = one ? 0 : lip_tu;                                          // the tray's underside (the lip's flat top; one piece: the tabletop)
z_bo = z_p + base_t;                                             // bowl at the opening's edge
r_cb = r_b + fl_w;                                               // countersink for the insert's flange, at the top
cs_dz = 0.3*sqrt(2);                                             // the insert sits this much lower: 0.3 mm play in the bore
// the insert hangs on a 45 degree seat: the countersink at the top of the tube, or (one piece) the bowl's cone round the opening
// (a fixed funnel starts at the opening's edge: any higher its top would stand free in the bowl and start in the air in print)
seat_z = !one ? z_p : fmode == "insert" ? z_bo + fl_w : z_bo;
z_ft = seat_z - (fmode == "insert" ? cs_dz : 0);                 // funnel top
// the jar's rim: its shoulder stays below the table, the stop ring below the tray
neck_up = reservoir == "printed" ? tl + neck_clr : j_neck;
z_rim_ask = -tt - jar_drop;
z_rim = min(z_rim_ask, -tt + neck_up, z_ft - sh_t - max(0, r_b - r_stop) - 2);
rim_note = z_rim < z_rim_ask - 0.01 ? str("jar rim set ", -z_rim - tt, " mm below the table instead of ", jar_drop, ": its shoulder must stay below the table") : "";
z_bot = z_rim - tl;                                              // connector's lower end
z_s = z_rim + sh_t;

// ---------- tray ----------
tr_auto = one ? lip_r : lip_r - 3;
tr_want = tray_d > 0 ? tray_d/2 : tr_auto;
tr_max = one ? 1e4 : lip_r - (tray_pattern != "none" && tray_mode == "raised" ? tray_relief : 0);   // raised relief stays on the lip
tr_min = one ? tube_or + 4 : (fmode == "insert" ? r_cb : r_b) + (pins ? 4 + pin_d + funnel_t/sin(funnel_angle) : 4);   // it must lie on at least 4 mm of lip (and the pins) or table
r_tr = max(tr_min, min(tr_want, tr_max));
tr_note = abs(r_tr - tr_want) > 0.01 ? str("tray made ", 2*r_tr, " mm wide: ", r_tr < tr_want ? "it must fit in the lip" : one ? "it must reach 4 mm past the hole" : "it must lie on the lip") : "";
z_rt = z_p + tray_h;                                             // rim top
// outline (outer face, at most r_tr from the axis) and its smallest radius
tr_n = max(48, ceil(2*PI*r_tr/4/4)*4);                           // ~4 mm facets on curves
tr_pts = tray_shape == "polygon" ? [for (j=[0:tray_sides - 1]) r_tr*[cos(-90 + 180/tray_sides + 360*j/tray_sides), sin(-90 + 180/tray_sides + 360*j/tray_sides)]]
       : tray_shape == "wavy" ? shell_wavy_pts(shell_ellipse_pts([2*(r_tr - tray_wave), 2*(r_tr - tray_wave)], max(tr_n, 8*tray_wave_count)), tray_wave, tray_wave_count)
       : shell_ellipse_pts([2*r_tr, 2*r_tr], tr_n);
r_tmin = tray_shape == "polygon" ? r_tr*cos(180/tray_sides) : tray_shape == "wavy" ? r_tr - 2*tray_wave : r_tr;
// funnel
fa = funnel_angle; ft_h = funnel_t/sin(fa);                      // wall thickness measured level
r_th = funnel_d/2;                                               // throat (inner)
r_fm0 = fmode == "insert" ? r_b - 0.3 - ft_h : r_b;              // funnel mouth (inner) in the tube
// tray opening
r_o_max = min(one || fmode == "none" || r_fm0 <= r_th + 1 ? r_b : r_fm0, r_tmin - 8);   // into the funnel or the tube; a rim inside the outline
r_o = open_d > 0 ? min(open_d/2, r_o_max) : one ? r_o_max : min(r_o_max, max(r_th + 5, 0.55*r_tr));   // automatic: a bowl round it (one piece: as wide as it goes, the bowl's cone stays deep)
o_note = open_d > 0 && open_d/2 > r_o_max + 0.01 ? str("tray opening reduced to ", 2*r_o, " mm: ash must fall into the ", fmode != "none" ? "funnel" : "tube", " and the rim must fit inside the outline") : "";
seat_r = one ? r_o : r_b;                                        // the insert's seat
r_fm = fmode == "insert" ? seat_r - 0.3 - ft_h : r_b;            // funnel mouth (inner)
f_depth0 = funnel_depth > 0 ? funnel_depth : max(0, r_fm - r_th)*tan(fa);
f_ok = fmode != "none" && r_fm > r_th + 1;
f_note = fmode != "none" && !f_ok ? str("funnel left out: its lower opening is as wide as the ", one && fmode == "insert" ? "tray's opening" : "tube") : "";
z_th = z_ft - f_depth0;                                          // throat
z_fb0 = z_th - chute_len;                                        // lower end
// outer radius of the funnel at height z
function f_out(z) = z >= z_th ? r_th + (z - z_th)*(r_fm - r_th)/max(0.01, z_ft - z_th) + ft_h : r_th + funnel_t;
// it must not hit the jar's mouth or the printed container's neck, nor (insert) the stop ring in the mount
cp_core = td/2 - cont_clr - th;                                  // printed container: thread root radius
cp_ni = cp_core - cont_wall;                                     // printed container: neck inner radius
r_mo = printed ? cp_ni : j_mouth/2;                              // opening below the rim
z_clip_jar = f_ok && z_fb0 < z_rim && f_out(z_rim) > r_mo - 1 ? z_rim + 0.5 : -1e4;
z_clip_stop = f_ok && fmode == "insert" && z_fb0 < z_s + max(0, r_b - r_stop) && f_out(min(z_ft, z_s + max(0, r_b - r_stop))) > r_stop - 0.3
              ? z_s + max(0, r_b - r_stop) + 0.5 : -1e4;
z_floor_in = printed ? (cont_h > 0 ? z_rim - cont_h + cont_floor : -1e4) : z_rim - j_h + 5;   // inside floor (an automatic container grows instead)
z_clip_floor = f_ok && z_fb0 < z_floor_in + 15 ? z_floor_in + 15 : -1e4;
z_fb = max(z_fb0, z_clip_jar, z_clip_stop, z_clip_floor);        // lower end used
fc_note = f_ok && z_fb > z_fb0 + 0.01 ? str("funnel shortened to end ", round((z_ft - z_fb)*10)/10, " mm below its top: further down it would hit ",
          z_clip_floor >= max(z_clip_jar, z_clip_stop) ? "the floor (it stays 15 mm above it)" : z_clip_stop > z_clip_jar ? "the stop ring in the mount (insert)" : printed ? "the container's neck" : "the jar's mouth") : "";
// bowl: from the rim's inner wall foot to the opening's edge
rim_wu = max(2, min(rim_w, r_tmin - r_o - 6));                   // rim width used (at the outline's narrowest)
r_wi = r_tmin - rim_wu;                                          // rim's inner edge at the top
rw_note = rim_w > rim_wu + 0.01 ? str("rim made ", rim_wu, " mm wide: the tray is small for its opening") : "";
// one piece prints upside down: the rim's inner wall at most 40 degrees from vertical, and the bowl at least a 45 degree
// cone from the opening's edge (a flatter bowl would hang in the air)
rs = one ? min(rim_slope, 40) : rim_slope; rt = tan(rs);
rs_note = rim_slope > rs + 0.01 ? str("rim's inner wall made ", rs, " degrees from vertical: the one piece prints upside down") : "";
z_bw0 = z_rt - min(tray_depth, tray_h - base_t);                 // bowl edge at the rim wall
r_bw0 = max(r_o + 2, r_wi - (z_rt - z_bw0)*rt);
z_cone = (z_bo + r_bw0 - r_o - z_bw0*rt)/(1 - rt);              // where the 45 degree cone meets the rim's inner wall
z_bw = one && z_cone > z_bw0 ? min(z_cone, z_rt - 2) : z_bw0;
r_bw = r_bw0 + (z_bw - z_bw0)*rt;
cone_note = one && z_bw > z_bw0 + 0.5 ? str("bowl made ", round((z_rt - z_bw)*10)/10, " mm deep (a 45 degree cone from the opening: the one piece prints upside down)", r_o < r_o_max - 0.01 ? "; a wider open_d keeps it deeper" : "") : "";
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

// pattern on the tray's outer wall
function tray_opts(name) = name == "sandy" ? pattern_sandy_opts(sandy_holes, sandy_hole_min, sandy_hole_max, sandy_cavities, sandy_cavity_size, sandy_pores, sandy_rough, sandy_basins, sandy_depth_min, sandy_grain, sandy_grain_size, sandy_steps) : name == "flowing_waves" ? [["amplitude", 1.5], ["wavelength", 16]] : name == "concentric_ripples" ? [["spokes", 6]] : [];
want_pat = tray_pattern != "none";
tp_spec = want_pat ? pattern_sized(tray_pattern, 0.6, tray_cell, tray_strut, tray_angle, tray_seed, tray_opts(tray_pattern), strut_min=0.8, min_strut=0.8, min_opening=1) : undef;
tp_t = tray_mode == "recessed" ? tray_relief + 0.8 : 1.2;        // the patterned wall's thickness (the core fills the rest)
te = min(tray_edge_r, rim_wu - 1, tray_h - 2);                   // top edge size
pa_top0 = tray_pattern_area != "wall";                          // the pattern also runs over the rim's top
pa_in0 = tray_pattern_area == "wall_top_inner";                  // and down the rim's inner wall
eo = tray_edge == "flat" ? 0 : te;
tp_bands = [ch_e + tray_band, eo + (pa_top0 ? 0.3 : tray_band)];
tp_ok = want_pat && tray_h - tp_bands[0] - tp_bands[1] >= 3;
tp_note = want_pat && !tp_ok ? "tray pattern left out: the wall is too low for it and its plain bands (tray_h, tray_band)" : "";
raised = tray_mode == "raised";
pa_top = tp_ok && pa_top0 && r_tmin - eo - 0.3 - (r_wi + (pa_in0 ? 0 : tray_band)) >= 2;
h_in = z_rt - z_bw;                                              // the rim's inner wall
pa_in = tp_ok && pa_in0 && h_in - tray_band - 0.3 >= 3;
pa_note = !tp_ok ? "" : pa_top0 && !pa_top ? "pattern left off the rim's top: it is too narrow" : pa_in0 && !pa_in ? "pattern left off the rim's inner wall: it is too low" : "";
top_up = pa_top && raised ? tray_relief : 0;                     // raised pattern on top: the rim's highest point
n_in = max(fnt, 4*ceil(1.15*360/atan(0.14/tray_relief)/4));      // facets of the inner wall: joints flat enough for the pattern (no posts)
sn_ok = snuffer && !one;
sn_note = snuffer && one ? "snuffer left out: in one piece its bar would bridge the opening in print" : "";
top_note = one && pa_top && raised ? "raised pattern on the rim's top: the one piece prints upside down on its ribs (recessed prints cleaner)" : "";
// centring pins
pin_a0 = rest_count > 0 ? rest_start + rest_step/2 : 90;          // between rests
pin_r = (max(fmode == "insert" ? r_cb : f_ok ? r_b + ft_h : r_b, r_o) + 1.5 + pin_d/2 + min(r_tmin, lip_r) - 2 - pin_d/2)/2;   // over the lip, under the tray
pin_lt = min(pin_l, (pin_r >= r_bw ? z_bw - z_p : base_t) - 1);  // depth in the tray (thinner where the bowl is low)
pin_len = pin_l + pin_lt - 0.6;                                  // cut the pins to this
notes = [att_note, tp_note, pa_note, rs_note, cone_note, sn_note, top_note, rim_note, rw_note, cd_note, tl_note, cw_note, lip_note, tr_note, f_note, fc_note, o_note, rd_note, can_note,
         f_ok && fa < 45 ? str("funnel angle ", fa, " degrees: under 45 the funnel needs support in print") : ""];
for (n=notes) if (n != "") echo(str("WARNING: ", n));

// tables read by the tools
parts = [
  concat(["tray", one ? "Ashtray top + lip + connector (one piece)" : "Ashtray top", "PETG / ASA", [0, 0, 70], COL_GREY_DARK], one ? ["print=x180"] : []),
  ["mount", "Mounting lip + connector", "PETG / ASA", [0, 0, 30], COL_FIXTURE, "print=x180"],
  ["funnel", "Funnel insert", "PETG / ASA", [0, 0, 50], COL_GREY, "print=x180"],
  ["lid", "Lid", "PETG", [0, 0, 100], COL_GREY_DARK, "print=x180"],
  ["container", "Screw container", "PETG", [0, 0, -40], COL_GREY],
  ["hw_jar", "Glass jar (reference, back half)", "your jar", [0, 0, -40], COL_CLEAR],
  ["hw_can", "Cut can liner (reference)", "your can", [0, 0, -40], COL_SILVER],
  ["hw_table", "Tabletop (reference, back half)", "your table", [0, 0, 0], COL_WOOD],
  ["hw_pins", str("Centring pins, ", pin_d, " x ", pin_len, " mm (filament)"), "", [0, 0, 50], COL_WHITE, "pieces=3"],
  if (one) ["hw_bowl", "Bowl's hollow (check only, not a part)", "-", [0, 0, 0], COL_CLEAR, "flex=lid,funnel"],
  each container_round_rows(attach_type, mount_m, attach_joint, opts=a_opts)
];
mt = one ? "tray" : "mount";                                    // the part with the connector
checks = concat(
  one ? [["hw_bowl", "tray", ">=", 0]] : [["tray", "mount", ">=", 0], ["tray", "mount", "<=", 0.05]], plated ? [] : [[mt, "hw_table", ">=", 0], [mt, "hw_table", "<=", 0.05]],
  has_att ? [["attach", mt, "clear"], ["attach", printed ? "container" : "hw_jar", "clear"]] : [],
  [[printed ? "container" : "hw_jar", mt, ">=", 0]],
  f_ok && fmode == "insert" ? [["funnel", mt, ">=", 0], ["funnel", mt, "<=", 0.05]] : [], f_ok && fmode == "insert" && !one ? [["funnel", "tray", ">=", 0]] : [],
  f_ok && fmode == "insert" ? [["funnel", printed ? "container" : "hw_jar", "clear"]] : [],
  can_ok ? [["hw_can", "container", ">=", 0]] : [],
  lid ? [["lid", "tray", ">=", 0], ["lid", "tray", "<=", 0.05]] : []);
report = [["one piece", one ? 1 : 0], ["thread (mm)", td], ["pitch", tp], ["engagement", tl], ["connector outer diameter", 2*conn_or],
          ["tube outer diameter", 2*tube_or], ["lip outer diameter", one ? 0 : 2*lip_r], ["tray diameter", 2*r_tr],
          ["tray opening", 2*r_o], ["funnel", f_ok ? 1 : 0], ["funnel lower end below the tabletop", f_ok ? -z_fb : 0],
          ["jar rim below the tabletop", -z_rim], ["rest width", rest_w], ["rest depth", r_dep_u],
          ["container outer diameter", printed ? 2*r_c : 0], ["container height", printed ? c_h : 0],
          ["container (ml)", c_ml], ["can liner fits", can_ok ? 1 : 0], ["max can height", printed ? floor(can_hmax) : 0],
          ["rail thickness", rails_on ? rail_tu : 0], ["pin length", pins ? pin_len : 0], ["settings used as asked", len([for (n=notes) if (n != "") n]) == 0 ? 1 : 0],
          ["mounting plates fitted", has_att ? len(mount_m[2]) : 0], ["tube length below the lip", tt]];
// print settings of the 3MF export (docs/printing.md)
// box round the pad (its direction is free, the box is not): radius r0 to r1, width w, from height z0, h high
function pad_box(r0, r1, w, z0, h) = let(c = cos(attach_dir), s = sin(attach_dir),
    q = [for (r=[r0, r1], t=[-w/2, w/2]) [r*c - t*s, r*s + t*c]], x = [for (p=q) p[0]], y = [for (p=q) p[1]])
    [[min(x), min(y), z0], [max(x) - min(x), max(y) - min(y), h]];
fn_low = f_ok && r_fm - r_th > f_depth0 + 0.5;                   // funnel flatter than 45 degrees
bowl_flat = one && r_bw - (r_o + z_bw - z_bo) > 2;               // one piece, small opening: a flat ring of the bowl hangs 2 mm over the bed
print_settings = [
  ["tray mount funnel lid container", str("color=", COL_GREY_DARK), "wall_loops=4"],   // one colour = no filament changes; 4 walls fill the 2 to 3 mm walls and back the threads
  ["tray", "sparse_infill_density=15%", "top_shell_layers=6"],    // light rim, but a thick skin where ash and water lie
  ["container", "bottom_shell_layers=6", "top_shell_layers=6"],   // tight: solid floor, all walls are perimeters
  if (!one && !printed) ["mount", "group=Connector (print first, try it on your jar)"],   // glass threads differ
  if (one && top_up > 0) ["tray", "brim_type=outer_only", "brim_width=5"],               // it stands on the relief's ribs only
  if (fn_low || bowl_flat || has_att) [str(fn_low && fmode == "insert" ? "funnel " : "", bowl_flat || has_att || fmode == "fixed" ? mt : ""), "enable_support=1", "support_type=tree(manual)", "support_top_z_distance=0.2"],   // only in the boxes below; nowhere in the thread
  if (bowl_flat) ["tray", "enforce", [-r_bw, -r_bw, z_bw - 0.3], [2*r_bw, 2*r_bw, 0.6]],
  if (fn_low) [fmode == "insert" ? "funnel" : mt, "enforce", [-r_fm, -r_fm, z_th], [2*r_fm, 2*r_fm, z_ft - z_th]],   // inside of a flat funnel
  if (has_att) concat([mt, "modify"], pad_box(r_b, mount_m[4], mount_m[9], mount_m[10][0], mount_m[10][1] - mount_m[10][0]), ["sparse_infill_density=100%"]),   // solid: the plates carry everything here
  if (has_att) concat([mt, "enforce"], let(d = attach_dims(mount_m[1]), xs = mount_m[2])       // lower end of the sockets: a 30 to 60 mm ledge
      pad_box(mount_m[4] - attach_depth(), mount_m[4], max(xs) - min(xs) + d[0] - 2, mount_m[5] - d[1]/2 - 0.3, 0.6)),
  each attach_print(has_att ? attach_type : "none", attach_joint, a_opts, colour=COL_GREY_DARK)
];

// ---------- profiles (r, z) for rotate_extrude ----------
// a top outer corner at (r, z): flat, chamfer or round of size e, as points from the side up to the top
function edge_pts(r, z, style, e) = style == "chamfer" ? [[r, z - e], [r - e, z]]
    : style == "round" ? [for (i=[0:8]) let(a = 90*i/8) [r - e + e*cos(a), z - e + e*sin(a)]] : [[r, z]];

// tray: underside at z_p, rim top at z_rt
function bowl_pts0() = let(r_s = r_o + (z_bw - z_bo))
    bowl == "flat" && r_s < r_bw - 2 ? [[r_bw, z_bw], [r_s, z_bw], [r_o, z_bo]]   // flat floor, 45 degree step down to the opening
  : bowl == "curved" ? qbez([r_bw, z_bw], [r_o + (r_bw - r_o)*0.15, z_bo], [r_o, z_bo], 16)   // dish
  : [[r_bw, z_bw], [r_o, z_bo]];
// one piece (printed upside down): the bowl never lies below the 45 degree cone from the opening's edge
function _resample(p, step=1) = concat([for (i=[0:len(p) - 2]) let(m = max(1, ceil(norm(p[i + 1] - p[i])/step))) for (k=[0:m - 1]) p[i] + (p[i + 1] - p[i])*k/m], [p[len(p) - 1]]);
function bowl_pts() = !one ? bowl_pts0() : [for (q=_resample(bowl_pts0())) [q[0], min(z_bw, max(q[1], z_bo + q[0] - r_o))]];
// the bowl and the rim's top, reaching past the outline (the outline and its edges come from tray_outer())
function tray_pts() = concat([[r_o, z_p], [r_tr + 10, z_p], [r_tr + 10, z_rt], [r_wi, z_rt]], bowl_pts());
// mount solid: lip, tube through the table, 45 degree taper down to the connector
module mount_body() {
    k = max(0, tube_or - conn_or);
    zt1 = -tt - k;                                          // the taper starts here
    r_bot = max(conn_or, tube_or - max(0, -tt - z_bot));
    rotate_extrude($fn=fnt) polygon(concat(
        [[0, z_bot], [r_bot - ch_e, z_bot], [r_bot, z_bot + ch_e]],
        z_bot + ch_e < zt1 ? [[conn_or, zt1]] : [], z_bot + ch_e < -table_t ? [[tube_or, -tt]] : [],
        one ? [[tube_or, 0.5], [0, 0.5]]                         // one piece: the tray sits on the table and overlaps the tube
            : concat([[tube_or, 0], [lip_r, 0]], edge_pts(lip_r, lip_tu, lip_edge, min(lip_edge_r, lip_w - 1, lip_tu - 1)), [[0, lip_tu]])));
}
// mount bore above the jar's rim: stop ring, then 45 degrees out to the tube's bore (or a step in)
module mount_bore() {
    // the 45 degree cone keeps tube_wall from the outside: up the connector's wall, then along the taper to the tube
    rc = conn_or - tube_wall; zt1 = -tt - max(0, tube_or - conn_or);
    hits = z_s < zt1 && r_stop + (zt1 - z_s) > rc;
    rotate_extrude($fn=fnt) polygon(concat([[0, z_rim - 0.01], [r_stop, z_rim - 0.01], [r_stop, z_s]],
        r_b <= r_stop ? [[r_b, z_s]] : hits ? [[rc, z_s + rc - r_stop], [rc, zt1], [r_b, zt1 + r_b - rc]] : [[r_b, z_s + r_b - r_stop]],
        [[r_b, lip_tu + 1], [0, lip_tu + 1]]));
    if (fmode == "insert" && !one) translate([0, 0, z_p - fl_w]) cylinder(r1=r_b, r2=r_cb + 0.01, h=fl_w + 0.01);   // countersink for the flange
}
// thread of the connector (cutter) and the jar or container (rod): z = 0 of both a whole number of pitches below the rim
// seg < 1 only for the glass jar: the connector's continuous grooves take the jar's thread pieces
module jar_thread(len, grow=0, d=td, chamfer=true, seg=1) {
    thread_solid(d, tp, len, grow=grow, chamfer=chamfer, fn=fnt, profile=tprof, depth=th, starts=tst, left=tleft, segment=seg);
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
    if (flange) rotate_extrude($fn=fnt) polygon([[r_fm, z_ft], [seat_r + fl_w - cs_dz, z_ft], [seat_r - 0.3, seat_z - fl_w - 0.3], [r_fm, seat_z - fl_w - 0.3]]);
}

// ---------- centring pins ----------
module pin_holes(z0, h) { for (k=[0:2]) rotate(pin_a0 + 120*k) translate([pin_r, 0, z0]) pin_hole(pin_d, h + 0.01, "slip", fn=16); }
module pins_ref() { for (k=[0:2]) rotate(pin_a0 + 120*k) translate([pin_r, 0, z_p - pin_l + 0.3]) pin_rod(pin_d, pin_len, fn=16); }

// ---------- solids ----------
// the outline as a solid with its bottom chamfer and top edge (chamfer, or a quarter round in steps); the
// edges are scaled in toward the axis, which follows any outline that is star-shaped round it
module tray_outer(grow=0) {
    k = function(d) (r_tr - d)/r_tr;
    e = tray_edge == "flat" ? 0 : te;
    steps = tray_edge == "round" ? [for (i=[0:6]) let(a = 90*i/6) [e*sin(a), e - e*cos(a)]] : [[0, 0], [e, e]];   // [height above the edge's foot, inset]
    translate([0, 0, z_p]) linear_extrude(ch_e, scale=1/k(ch_e)) scale(k(ch_e)) offset(delta=grow) polygon(tr_pts);
    translate([0, 0, z_p + ch_e - 0.01]) linear_extrude(tray_h - ch_e - e + 0.02) offset(delta=grow) polygon(tr_pts);
    if (e > 0) for (i=[0:len(steps) - 2]) translate([0, 0, z_rt - e + steps[i][0] - (i > 0 ? 0.01 : 0)])
        linear_extrude(steps[i + 1][0] - steps[i][0] + (i > 0 ? 0.01 : 0), scale=k(steps[i + 1][1])/k(steps[i][1])) scale(k(steps[i][1])) polygon(tr_pts);
}
// the rim's top inside its outer edge (and its inner band, when the pattern stays off the inner wall)
module top_area_2d() { difference() { offset(delta=-eo - 0.3) polygon(tr_pts); circle(r=r_wi + (pa_in ? 0 : tray_band), $fn=n_in); } }
// the rim's inner wall: a wall of thickness tp_t into the rim, its outline turned round so the pattern faces the bowl
module inner_wall() {
    p0 = shell_ellipse_pts([2*r_bw, 2*r_bw], n_in);
    intersection() {
        translate([0, 0, z_bw]) container_wall_taper([for (i=[n_in - 1:-1:0]) p0[i]], r_wi/r_bw, h_in, tp_t, h_in, function(x) h_in, tp_spec, tray_mode, [0, tray_band, 0.3], tray_relief);
        translate([0, 0, z_bw]) cylinder(r=r_wi + tp_t + 2, h=h_in, $fn=n_in);
    }
}
// behind the inner wall (recessed): the rim's material the inner wall replaces
module inner_shell() {
    d = (tp_t - 0.05)/cos(rs);
    rotate_extrude($fn=n_in) polygon([[r_bw - 0.01, z_bw + 0.01], [r_wi - 0.01, z_rt + 0.01], [r_wi + d, z_rt + 0.01], [r_bw + d, z_bw + 0.01]]);
}
module tray_body() {
    difference() {
        union() {
            tray_wall();
            if (pa_in) inner_wall();
            if (pa_top && raised) translate([0, 0, z_rt - 0.01]) pattern_relief(tp_spec, [2*r_tr + 2, 2*r_tr + 2], h=tray_relief + 0.01) top_area_2d();
        }
        if (pa_top && !raised) translate([0, 0, z_rt]) pattern_cutter(tp_spec, [2*r_tr + 2, 2*r_tr + 2], depth=tray_relief, cut=pattern_engrave_cut(tp_spec)) top_area_2d();
    }
}
module tray_shell() {
    difference() {
        rotate_extrude($fn=n_in) polygon(tray_pts());
        if (pa_in && !raised) inner_shell();
    }
}
module tray_wall() {
    intersection() {
        tray_shell();
        union() {
            if (tp_ok) {
                tray_outer(-(tray_mode == "recessed" ? tp_t - 0.05 : 0));   // core (recessed: behind the engraved wall)
                intersection() {                                  // the patterned wall, kept off the bottom chamfer and top edge
                    translate([0, 0, z_p]) container_walls(tr_pts, tp_t, tray_h, function(p) tray_h, tp_spec, tray_mode, bands=tp_bands, depth=tray_relief);
                    union() { tray_outer(); translate([0, 0, z_p + tp_bands[0] - 0.5]) linear_extrude(tray_h - tp_bands[0] - tp_bands[1] + 1) offset(delta=tray_relief + 1) polygon(tr_pts); }
                }
            }
            else tray_outer();
        }
    }
}
module tray() {
    difference() {
        union() { tray_body(); if (one) mount(); }
        // one piece, insert: the bowl round the opening is the insert's 45 degree seat
        if (one && f_ok && fmode == "insert") rotate_extrude($fn=fnt) polygon([[r_o - 0.01, z_bo - 0.01], [r_o + fl_w + 1, z_bo + fl_w + 1], [r_o + fl_w + 1, z_rt + 5], [r_o - 0.01, z_rt + 5]]);
        if (rest_count > 0) for (i=[0:1:rest_count - 1]) rotate(rest_start + i*rest_step) translate([(r_wi + r_tr)/2, 0, z_rt - r_dep_u]) rotate(rest_turn)
            rotate([90, 0, 90]) linear_extrude(2*(r_tr - r_bw) + 2*tray_relief + 16, center=true) rest_2d();   // across the rim
        if (pins) pin_holes(z_p - 0.01, pin_lt);
    }
    if (sn_ok) {                                               // bar across the opening, cone in the middle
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
        union() {
            mount_body();
            if (has_att) container_round_pad(mount_m, outer_t, deep=tube_wall + 1) translate([0, 0, -tt - 1]) cylinder(r=r_b, h=tt + 2, $fn=fnt);   // not into the bore
        }
        if (has_att) container_round_sockets(mount_m);
        mount_bore();
        mount_thread_cut();
        if (gasket) gasket_groove();
        if (pins) pin_holes(z_p - pin_l, pin_l);
    }
    if (f_ok && fmode == "fixed") funnel_shell();
}
module lid_part() {                                              // disc on the rim, centring ring inside it, pull tab at the front
    translate([0, 0, z_rt + top_up]) {
        linear_extrude(lid_t) polygon(tr_pts);
        translate([0, -r_tr + 2, 0]) hull() { cylinder(r=2, h=lid_t, $fn=24); translate([0, -10, 0]) cylinder(r=6, h=lid_t, $fn=32); }
        rr = r_wi - 0.4 - (pa_in && raised ? tray_relief : 0);  // follows the rim's sloped inner wall (and its relief)
        translate([0, 0, -2.5 - top_up]) difference() { cylinder(r1=rr - 2.5*rt - 0.2, r2=rr, h=2.51 + top_up); translate([0, 0, -1]) cylinder(r=rr - 2.5*rt - 2, h=5 + top_up); }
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
                translate([0, 0, zt0]) jar_thread(jt_len, seg=tseg);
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
if (!one) pick("mount") cut() mount();
if (f_ok && fmode == "insert") pick("funnel") cut() funnel_shell(true);
if (lid) pick("lid") cut() lid_part();
if (printed) pick("container") cut() container();
if (!printed) pick("hw_jar") jar_ref();
if (can_ok) pick("hw_can") can_ref();
if (!plated) pick("hw_table") table_ref();
container_round_attach(part, mount_m, a_opts, z_rim - j_h, lip_tu, attach_joint);
if (part == "hw_bowl" && one) rotate_extrude($fn=fnt) translate([0, 0.05]) polygon(concat([[0, z_bw]], bowl_pts(), [[0, z_bo]]));   // nothing may stand in it: it would start in the air in print
if (pins) pick("hw_pins") pins_ref();

