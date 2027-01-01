// Table ashtray that hangs in a hole in the tabletop: a tray with cigarette rests lies in the mounting lip, the lip
// rests on the table, and the threaded connector below it screws onto a glass jar (or a printed screw container with
// rails for a cut can as liner) that collects ash and ends. A funnel (fixed in the connector or a removable insert)
// guides them into the jar. Threads from lib/thread.scad (glass-jar profile, any pitch, starts and hand).
// Frame: z = 0 is the tabletop, the axis is the hole's axis; the table reaches down to z = -table_t.
include <../../lib/core.scad>
use <../../lib/pins.scad>
use <../../lib/thread.scad>
use <../../lib/shell.scad>
use <../../lib/patterns.scad>
use <../../lib/container.scad>
use <../../lib/attach.scad>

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
