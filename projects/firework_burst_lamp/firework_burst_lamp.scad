// Firework burst lamp: a lamp screwed to a wall (or standing by itself: mounting) made of rectangular cable tubes with LED strips. A stem rises from an electronics
// box on the floor to a radial joint, from which the arms fan out in one plane like an exploding firework.
// This file is a generator: pick a preset, or set the arms, angles, lengths and tube sizes. The tubes are bought and
// cut to length (the CUT LIST is printed in the render log); every joint, box, cap, clip and sparkle is printed.
// Frame: the burst lies in the XZ plane, its front looks to -Y, z = 0 is the floor, the stem stands at x = y = 0.
// Inside, the burst is drawn in its own frame (burst()): X right, Y up, front +Z, the joint's centre at the origin.
include <../../lib/core.scad>
use <../../lib/tube.scad>
use <../../lib/spark.scad>
use <../../lib/snap.scad>
use <../../lib/led.scad>
use <../../lib/cable.scad>
use <../../lib/pins.scad>
use <../../lib/shapes.scad>
use <../../lib/strings.scad>
use <../../lib/attach.scad>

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
