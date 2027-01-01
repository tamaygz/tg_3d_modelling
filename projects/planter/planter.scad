// Self-watering planter: a tapered pot with a water reservoir, a soil insert that wicks from it, a float that
// shows the water level (with a cute topper), and a decorated band in the visible upper part of the wall.
// Reservoir below the insert (stacked), below with a fill tower on the side, or a sealed side tank that keeps the
// reservoir topped up. Built with lib/shell.scad (tapered walls), lib/container.scad, lib/patterns.scad and
// lib/thread.scad (tank cap).
include <../../lib/core.scad>
use <../../lib/shell.scad>
use <../../lib/patterns.scad>
use <../../lib/container.scad>
use <../../lib/thread.scad>
use <../../lib/emblem.scad>
use <../../lib/attach.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Outer pot] */
// printed = the decorated pot set up below; liner = plain water-tight parts that stand inside a container you
// already have (a metal cylinder that must stay dry): the Size and Style settings are then not used
outer_pot = "printed"; // [printed, liner]
// liner: stacked = a water tub with the soil insert standing on it (one wall round the soil, less filament);
// full = a liner up to the rim with the insert inside it (your container stays dry even when water is spilled)
liner_layout = "stacked"; // [stacked, full]
// your container: inside diameter at the rim (mm; inside width for square shapes)
can_d = 160; // [40:1:500]
// your container: inside diameter at the floor (mm; 0 = the same as at the rim)
can_d_bottom = 0; // [0:1:500]
// your container: inside depth from its floor to its rim (mm)
can_depth = 150; // [40:1:500]
// your container: wall thickness at the rim (mm), for the collar's skirt
can_wall = 1; // [0.3:0.1:10]
// gap between the liner and your container, all round (mm; 2 or more leaves room for the collar's centring ring)
can_clear = 2; // [0.5:0.5:10]
// rim collar: a plain ring on your container's rim that hides the gap and centres the liner
collar = true;
// rim collar: how far it reaches past the outside of your container (mm)
collar_w = 3; // [1.5:0.5:20]
// rim collar: skirt down the outside of your container (mm; 0 = none, e.g. for a rolled rim)
collar_skirt = 6; // [0:1:30]
// ribs under the liner's floor: air under it, so moisture can dry (rib height, mm; 0 = a flat floor)
feet_h = 3; // [0:0.5:10]
// riser ring under the liner, for a container deeper than the soil you want (mm; 0 = none)
riser = 0; // [0:1:400]

/* [Size] */
// outer radius at the foot of the pot (mm; half the width for square and polygon shapes)
r_bottom = 45; // [20:1:120]
// outer radius at the rim (mm): larger than r_bottom = the pot flares out, smaller = it narrows (an urn)
r_top = 58; // [20:1:125]
// height of the pot to the rim (mm), before rim waves and slants
pot_height = 110; // [50:1:250]
// outline of the pot
shape = "round"; // [round, polygon, rounded_square, squircle]
// polygon: number of sides
sides = 6; // [3:1:12]
// rounded square: corner radius (mm)
corner_r = 14; // [2:1:60]
// squircle: 2 = ellipse, 4 = soft square, 8 = nearly square
squareness = 4; // [2:0.5:10]
// depth / width (1 = round or square; less = oval or oblong)
aspect = 1; // [0.5:0.05:1.5]
// waves in the outline itself (a fluted, flower-like pot): how far the wall swings in and out (mm; 0 = none)
side_wave = 0; // [0:0.25:8]
// number of those waves round the pot
side_wave_count = 12; // [3:1:40]

/* [Style] */
// a preset sets the outline, band pattern, lines and lip below; custom = use the settings as they are
style_preset = "custom"; // [custom, terracotta, honeycomb, scallop, fluted, crown, blossom, reef]
// where the decorated band starts, in % of the pot height (the visible upper part; 66 = the upper third)
band_from = 66; // [0:1:95]
// pattern in the band
band_pattern = "hex_honeycomb"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the band pattern is applied (through_cut only above the reservoir: the insert holds the soil)
band_mode = "raised"; // [solid, through_cut, raised, recessed, overlay]
// band pattern repeat size (mm; 0 = the pattern's default)
band_cell = 0; // [0:0.5:60]
// band rib / line width (mm; 0 = the pattern's default)
band_strut = 0; // [0:0.1:12]
// rotation of the band pattern (degrees)
band_angle = 0; // [-90:5:90]
// relief height (raised), engraving depth (recessed), lining thickness (overlay) (mm)
band_relief = 1; // [0.2:0.1:3]
// seed for Voronoi, sandy and Truchet
seed = 1; // [1:1:999]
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
// shape of the line where the band starts
band_line = "wave"; // [straight, wave, zigzag, scallop, petal]
// band line: how far it rises and falls (mm)
band_line_amp = 4; // [0:0.5:30]
// band line: number of waves round the pot
band_line_count = 6; // [1:1:24]
// band line: slant (mm higher at the back, lower at the front; 0 = level)
band_line_tilt = 0; // [-40:1:40]
// decoration along the band line
band_edge = "bead"; // [none, bead, groove]
// band edge: width of the bead or groove (mm)
band_edge_w = 2.4; // [1:0.2:6]
// band edge: how far the bead stands out / the groove goes in (mm)
band_edge_h = 1; // [0.4:0.1:2.5]
// plain gap between the band line and the pattern (mm)
band_gap = 3; // [0:0.5:20]
// shape of the rim
rim_line = "straight"; // [straight, wave, zigzag, scallop, petal]
// rim: how far it rises and falls (mm)
rim_amp = 4; // [0:0.5:30]
// rim: number of waves round the pot
rim_count = 6; // [1:1:24]
// rim: slant (mm higher on the side given by rim_tilt_dir, as much lower opposite; 0 = level)
rim_tilt = 0; // [-50:1:50]
// rim slant: direction of the high side (degrees; 90 = back, -90 = front, 0 = right)
rim_tilt_dir = 90; // [-180:15:180]
// dip in the front of the rim, e.g. a lip or a cut-out for leaves (depth, mm; 0 = none)
rim_dip = 0; // [0:1:60]
// front dip: width at half its depth (mm)
rim_dip_w = 50; // [10:1:200]
// plain band under the rim (mm)
rim_band = 5; // [0:0.5:30]
// rolled lip on the rim, like a terracotta pot: height (mm; 0 = none)
lip_h = 0; // [0:1:40]
// rolled lip: how far it stands out (mm)
lip_out = 2.5; // [0.5:0.5:6]

/* [Water] */
// below = the reservoir is under the insert (stacked pots), filled through a shaft in the soil;
// below_side = the same reservoir, filled through a tower on the outside; side = a sealed tank on the side
// keeps the reservoir topped up to the top of its feed opening (bird-bath principle) and holds much more
reservoir = "below"; // [below, below_side, side]
// highest water level above the floor (mm): the overflow hole (below, below_side) or the tank's feed opening (side)
water_height = 30; // [10:1:120]
// air gap between the highest water level and the soil (mm): keeps the roots out of standing water
air_gap = 10; // [0:1:40]
// overflow hole at the highest water level, so rain or too much water runs out instead of reaching the soil
overflow = true;
// direction of the overflow hole (degrees; 90 = back, -90 = front)
overflow_dir = 180; // [-180:15:180]
// fill shaft and float guide: inner diameter (mm)
fill_d = 30; // [16:1:50]
// direction of the fill shaft in the soil (below, side) (degrees)
fill_dir = 90; // [-180:15:180]
// tower (below_side) or tank (side): inner diameter (mm)
tank_d = 44; // [20:1:100]
// direction of the tower or tank (degrees; 0 = right)
tank_dir = 0; // [-180:15:180]

/* [Insert] */
// gap between the insert and the pot wall (mm)
insert_gap = 1; // [0.4:0.1:4]
// insert wall thickness (mm)
insert_t = 1.6; // [1.2:0.2:4]
// how far the insert's top sits below the pot's lowest rim point (mm)
insert_drop = 4; // [0:1:30]
// how the soil drinks: cup = a perforated wick basket that the soil fills and stands in the water;
// rope = holes for cotton / nylon cords; both
wick = "cup"; // [cup, rope, both]
// wick basket: diameter (mm)
wick_d = 40; // [20:1:100]
// rope wicks: number of holes
rope_count = 2; // [1:1:6]
// rope wicks: rope diameter (mm)
rope_d = 5; // [2:0.5:12]
// small holes in the insert floor that let surplus water drip into the reservoir
drain_holes = 8; // [0:1:24]

/* [Level indicator] */
// float in the fill shaft or tower: a rod with a topper that rises when there is water
indicator = "float"; // [none, float]
// what sits on top of the rod
topper = "flower"; // [none, flower, sun, star, heart, drop, leaf, mushroom, cloud]
// topper size (mm)
topper_size = 24; // [12:1:50]
// a cute face on the topper (a separate part in a second colour)
topper_face = true;
// leaf topper: one leaf, a sprout (two leaves and a bud), three leaves, or a laurel sprig
leaf_form = "sprout"; // [single, sprout, trio, sprig]
// leaf topper: leaf shape (almond = the laurel leaf measured for the Bola Vuit logo, lib/emblem.scad)
leaf_style = "almond"; // [almond, pointed, round]
// leaf topper: width of a leaf, as a share of its length
leaf_width = 0.4; // [0.2:0.02:0.7]
// leaf topper: how far the leaves curve sideways (0 = straight)
leaf_bend = 0.1; // [-0.4:0.05:0.4]
// leaf topper: engraved centre veins (on the back when the face is on)
leaf_vein = true;
// rod: printed, or a bamboo skewer cut to the length given in the report
rod = "printed"; // [printed, skewer]
// rod or skewer diameter (mm)
rod_d = 4; // [2.5:0.5:8]

/* [Extras] */
// holder for a capacitive soil moisture sensor (v1.2 board about 98 x 23 mm; measure yours), with a cable notch in the rim
sensor = "none"; // [none, capacitive]
// sensor board width (mm)
sensor_w = 23; // [10:0.5:40]
// sensor board thickness (mm)
sensor_t = 1.6; // [0.8:0.1:4]
// direction of the sensor holder (degrees)
sensor_dir = -45; // [-180:15:180]
// clip for a drip irrigation line: tube outer diameter (mm; 0 = none; 4/7 mm drip line = 7)
drip_d = 0; // [0:0.5:16]
// direction of the drip line clip (degrees)
drip_dir = 45; // [-180:15:180]
// lugs at the rim for hanging cords
hanger = "none"; // [none, cords]
// number of lugs
hanger_count = 3; // [2:1:6]
// saucer under the pot (catches the overflow)
saucer = false;
// saucer: margin round the pot's foot (mm)
saucer_margin = 8; // [3:1:30]
// saucer: rim height (mm)
saucer_h = 14; // [6:1:40]

/* [Mounting] */
// hang the pot: snap-in plates on a pad on its side (a flat face over the curve, above the reservoir); none = it stands
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:3]
// direction the plates face (degrees; 90 = back, 0 = right)
attach_dir = 90; // [-180:15:180]
// solid face round the sockets (mm)
mount_margin = 4; // [1:0.5:30]
// ball joint between the pot and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the pot is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the pot faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the pot along it) or vertically (drop it onto the track)
slide_axis = "horizontal"; // [horizontal, vertical]
// wall, keyhole, roof, slide track: screw shank diameter (mm)
screw_d = 4.5; // [2.5:0.5:6]
// wall, roof, slide track: countersunk screw head diameter (mm)
screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height of the round magnets glued into the plate (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door the hook goes over (mm)
hook_gap = 6; // [2:0.5:40]
// roof: gap between the pot's top edge and the ceiling (mm)
roof_gap = 10; // [0:1:100]
// roof: angle between the pot and the ceiling (90 = hangs straight down)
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

/* [Print] */
// wall thickness of the pot (mm). Water-tight: 4 or more perimeters, PETG, no vase mode (see README)
wall_t = 2.4; // [1.6:0.2:5]
// floor thickness of the pot (mm)
floor_t = 2.4; // [1.2:0.2:6]
// curved walls are built from flat facets this long (mm; smaller = smoother and slower)
facet = 6; // [2:0.5:20]

/* [Hidden] */
$fn = 48;
// style presets: [shape, band pattern, band mode, band line, band edge, rim line, lip height, side wave]
PRESETS = [
  ["terracotta", ["round", "fluted", "solid", "straight", "bead", "straight", 14, 0]],
  ["honeycomb",  ["round", "hex_honeycomb", "through_cut", "wave", "bead", "straight", 0, 0]],
  ["scallop",    ["round", "fish_scales", "raised", "scallop", "none", "scallop", 0, 0]],
  ["fluted",     ["round", "fluted", "raised", "straight", "groove", "straight", 0, 0]],
  ["crown",      ["polygon", "asanoha", "recessed", "petal", "groove", "petal", 0, 0]],
  ["blossom",    ["round", "voronoi", "through_cut", "wave", "bead", "wave", 0, 1.5]],
  ["reef",       ["round", "sandy", "raised", "wave", "none", "wave", 0, 0]]
];
custom_style = [shape, band_pattern, band_mode, band_line, band_edge, rim_line, lip_h, side_wave];
pi_ = search([style_preset], PRESETS)[0];
liner = outer_pot == "liner";
stacked = liner && liner_layout == "stacked";
ST = liner ? [shape, band_pattern, "solid", "straight", "none", "straight", 0, 0]   // a liner is plain
   : is_num(pi_) ? PRESETS[pi_][1] : custom_style;              // active style
s_shape = ST[0]; s_pat = ST[1]; s_mode = ST[2]; s_line = ST[3]; s_edge = ST[4]; s_rim = ST[5]; s_lip = ST[6]; s_wave = ST[7];

// ---------- outline ----------
all = !is_undef($all_parts) && $all_parts;                       // the tools ask for every part the model can have
t = wall_t; ft = floor_t;
// liner mode: the liner is the inside of your container less can_clear; with a tower or tank it gets smaller and
// moves away from it by lt_T/2, so liner and tank both fit (exact for round containers)
has_tower = reservoir != "below";
lt_tro = tank_d/2 + max(t, 1.4);                                 // the tank's outer radius in liner mode (nothing stands out of a plain wall)
lt_off = stacked ? lt_tro + 0.6 : tank_d/2 + 0.6;                // tank axis from the outer face (stacked: the tank stands clear of the insert)
lt_T = liner && has_tower ? lt_off + lt_tro : 0;                 // how much of the width the tank takes
can_rt = can_d/2; can_rb = (can_d_bottom > 0 ? can_d_bottom : can_d)/2;
function can_r(zc) = can_rb + (can_rt - can_rb)*zc/can_depth;    // your container's inside radius, zc from its floor
lz0 = liner ? riser + feet_h : 0;                                // the liner's floor above your container's floor
R0 = liner ? can_r(lz0) - can_clear - lt_T/2 : r_bottom;         // foot radius
r_top_u = liner ? can_rt - can_clear - lt_T/2 : r_top;
assert(R0 >= 20, str("the liner would be only ", 2*R0, " mm wide: your container (can_d) is too small", has_tower ? " for the tank (tank_d)" : ""));
sc = r_top_u/R0;                                                 // taper: top / foot size
ht = liner ? can_depth - lz0 : pot_height;                       // height at which the outline is sc times larger
assert(ht >= 50, str("the liner would be only ", ht, " mm high: lower the riser or the feet"));
can_off = liner && has_tower ? lt_T/2*[cos(tank_dir), sin(tank_dir)] : [0, 0];   // your container's axis from the liner's
size0 = [2*R0, 2*R0*aspect];
n_round = max(24, ceil(2*PI*max(R0, r_top)/(s_wave > 0 ? facet/2 : facet)/4)*4);   // facets round a curved pot (a wavy one needs more)
poly_c = [for (j=[0:sides-1]) let(a = -90 + 180/sides + 360*j/sides) [R0*cos(a), R0*aspect*sin(a)]];   // a flat side at the front
poly_m = s_wave > 0 ? max(2, ceil(2*PI*R0/sides/(facet/2))) : 2;   // edges per polygon side (a vertex in each side's middle)
poly_pts = [for (j=[0:sides-1]) for (k=[0:poly_m-1]) poly_c[j] + (poly_c[(j+1)%sides] - poly_c[j])*k/poly_m];
sq_fn = max(2, ceil(min(corner_r, R0*min(1, aspect) - 0.5)*PI/2/(facet/2)));   // corners get short facets: patterns run round them
sq_pts = shell_runs_pts(shell_rect_runs(size0, "round", corner_r, sq_fn, s_wave > 0 ? max(2, ceil(2*R0/(facet/2))) : 2));
base0 = s_shape == "polygon" ? poly_pts : s_shape == "rounded_square" ? sq_pts
      : s_shape == "squircle" ? shell_squircle_pts(size0, squareness, n_round) : shell_ellipse_pts(size0, n_round);
wavy = shell_wavy_pts(base0, s_wave, side_wave_count);
// the unrolled wall's two ends meet at the seam, behind a plain stripe; nothing cut through the wall may cross it.
// With a tower or tank: inside its plain zone, beside the feed opening: the first outline point at least seam_off
// along the wall from the tank's middle (between the opening's edge and the zone's edge)
seam_off = tank_d/2 + wall_t + 1;                                // mm from the tank's middle: near the edge of its plain zone
function _adiff(a, b) = let(d = ((a - b)%360 + 540)%360 - 180) abs(d);
seam_k = let(wd = shell_dists(wavy), wL = wd[len(wavy)])
    has_tower ? let(u0 = shell_dist_at_dir(wavy, tank_dir), ahead = [for (i=[0:len(wavy)-1]) ((wd[i] - u0)%wL + wL)%wL],
                    ok = [for (i=[0:len(wavy)-1]) if (ahead[i] >= seam_off) ahead[i]], m = min(ok))
                [for (i=[0:len(wavy)-1]) if (ahead[i] == m) i][0]
    : let(d = [for (p=wavy) _adiff(atan2(p[1], p[0]), fill_dir)], m = min(d)) [for (i=[0:len(d)-1]) if (d[i] == m) i][0];
pts = shell_start_at(wavy, seam_k);
L = shell_len(pts);
lean = shell_taper_lean(pts, sc, ht);                            // largest lean of the wall from vertical (degrees)
tin = t/cos(lean);                                               // wall thickness measured level
function k_at(z) = shell_taper_k(sc, ht, z);
function u_dir(a) = shell_dist_at_dir(pts, a);                  // distance along the foot to direction a
function r_dir(a, z=0) = norm(shell_pt_at(pts, u_dir(a)))*k_at(z);   // outer radius in direction a at height z
function dir_v(a) = [cos(a), sin(a)];
r_big = max([for (p=pts) norm(p)])*max(1, sc) + 10;             // a circle round the whole pot (without tank and saucer)
Rm = sum([for (p=pts) norm(p)])/len(pts);                         // mean foot radius

// ---------- heights ----------
z_w = ft + water_height;                                         // highest water level
z_f = z_w + air_gap;                                             // underside of the insert floor
fi = 3;                                                          // insert floor thickness
cb_coll = fi - 0.6;                                              // wick basket: 45 degree collar in the insert floor
ledge_w = insert_gap + 3;                                        // ledge the insert stands on
// stacked liner: the insert's foot (spigot) steps into the tub like a roof tile; it rests on a flat land on the
// tub's rim, with a 45 degree chamfer inside it (water running down the outside drips into the tub)
sj_g = 0.3;                                                      // gap between spigot and tub
sj_land = 1;                                                     // flat land on the tub's rim
sj_sp = 8;                                                       // spigot length
z_t = z_f + sj_sp;                                               // the tub's rim
overflow_u = overflow && !liner;                                 // no overflow hole in liner mode (it would wet your container)
// rim
want_sensor = sensor != "none";
cable_dip = want_sensor && !liner ? [[sensor_dir, 6, 10]] : [];  // liner: the cable runs over the collar
rim_tilt_u = liner ? 0 : rim_tilt;
rim_dip_u = liner ? 0 : rim_dip;
dips = concat(rim_dip_u > 0 ? [[-90, rim_dip_u, rim_dip_w]] : [], cable_dip);
r_amp = s_rim == "straight" ? 0 : rim_amp;
rim_waves = [r_amp, rim_count, s_rim, 0];
rng0 = shell_rim_round_range(ht, [rim_tilt_u, rim_tilt_dir], rim_waves, concat(rim_dip_u > 0 ? [[-90, rim_dip_u, rim_dip_w]] : []));
z_ti_ask = rng0[0] - insert_drop;                                // insert top: below the lowest rim point
min_soil = 30;                                                   // insert at least this deep
dip_max = max(0, rng0[0] + (rim_dip_u > 0 ? shell_rim_dip_depth(rim_dip_u, rim_dip_w) : 0) - insert_drop - z_f - fi - min_soil);
dips_ok = concat(rim_dip_u > 0 ? [[-90, min(rim_dip_u, dip_max), rim_dip_w]] : [], cable_dip);
dip_note = rim_dip_u > 0 && rim_dip_u > dip_max + 0.01 ? str("front rim dip limited to ", dip_max, " mm: deeper would leave less than ", min_soil, " mm of soil above the reservoir") : "";
rim = function(p) shell_rim_round(p, ht, [rim_tilt_u, rim_tilt_dir], rim_waves, dips_ok);
rng = shell_rim_round_range(ht, [rim_tilt_u, rim_tilt_dir], rim_waves, dips_ok);
h_ref = rng[1] + 1;                                              // nothing is higher than this
rng_dec = shell_rim_round_range(ht, [rim_tilt_u, rim_tilt_dir], rim_waves, concat(rim_dip_u > 0 ? [[-90, min(rim_dip_u, dip_max), rim_dip_w]] : []));
z_ti = stacked ? ht : rng_dec[0] - insert_drop;                 // insert top (the cable notch is not counted; stacked: at the rim)
assert(z_ti - z_f - fi >= 15, str("the soil insert would be only ", z_ti - z_f - fi, " mm deep: make the pot taller (pot_height) or the reservoir lower (water_height, air_gap)"));
// band: the decorated upper part
b_amp = s_line == "straight" ? 0 : band_line_amp;
band_lo_min = s_mode == "through_cut" ? z_f + fi + 3 : ft + 2;   // through-cut only where the insert holds the soil
band_z_ask = ht*band_from/100;
band_z_max = rng[0] - rim_band - 8 - b_amp - abs(band_line_tilt);   // keep room for at least a little pattern
band_z = max(band_lo_min + b_amp + abs(band_line_tilt), min(band_z_ask, band_z_max));
band_note = abs(band_z - band_z_ask) > 0.01 ? str("band starts at ", band_z, " mm instead of ", band_z_ask,
    s_mode == "through_cut" && band_z_ask < band_lo_min + b_amp + abs(band_line_tilt) ? ": a through-cut band must stay above the reservoir" : ": it needs room under the rim") : "";
band_lf = function(p) shell_rim_round(p, band_z, [band_line_tilt, 90], [b_amp, band_line_count, s_line, 180/band_line_count], []);
has_band = s_mode != "solid" || s_edge != "none";

// ---------- pattern ----------
function opts_for(name) = name == "sandy" ? pattern_sandy_opts(sandy_holes, sandy_hole_min, sandy_hole_max, sandy_cavities, sandy_cavity_size, sandy_pores, sandy_rough, sandy_basins, sandy_depth_min, sandy_grain, sandy_grain_size, sandy_steps) : name == "flowing_waves" ? [["amplitude", 3], ["wavelength", 30]] : name == "concentric_ripples" ? [["spokes", 6]] : [];
band_spec = pattern_sized(s_pat, 1, band_cell, band_strut, band_angle, seed, opts_for(s_pat), min_strut=0.8, min_opening=1);
band_mode_used = container_safe_mode(s_mode, band_spec);
F = shell_taper_frame(pts, sc, ht, 0, len(pts) - 1, h_ref);      // the unrolled wall (fan frame), as the wall uses it
function fan(a, z) = shell_taper_at(F, u_dir(a), z);
function fan_u(u, z) = shell_taper_at(F, u, z);

// ---------- fill shaft and float guide (below, side) ----------
has_shaft = reservoir != "below_side";
// distance from the axis in direction a to the outline at height z inset by off (a corner moves in further than
// off: subtracting off from the radius put the shaft's fin through the insert wall in a triangle's corner)
function r_on(a, z, off) = let(q = shell_inset_pts(shell_taper_pts(pts, sc, ht, z), off)) norm(shell_pt_at(q, shell_dist_at_dir(q, a)));
r_in_dir = function(a, z) r_on(a, z, tin);                       // pot inner face
ins_gap_u = stacked ? sj_g : insert_gap;                        // stacked: the spigot's gap in the tub
function ins_off(z) = stacked && z >= z_t + 1 ? tin : tin + ins_gap_u + insert_t/cos(lean);   // insert inner face from the outer face
r_ins_in = function(a, z) r_on(a, z, ins_off(z));               // insert inner face
// how far out in direction a the axis of a round part can sit when it must keep `off` mm from the outer face at
// height z, measured to the nearest side (subtracting off from the radius let the shaft run into the insert wall
// in a polygon's corner)
function r_fit(a, z, off) = shell_fit_along(shell_taper_pts(pts, sc, ht, z), a, off);
// the widest guide up to fill_d whose shaft fits at the pot floor and at the insert's floor and top (narrow pots)
function shaft_fits(id) = let(ro = id/2 + 1.6 + 1.9)               // guide wall 1.6, gap 0.3, shaft wall 1.6
    min([for (o = [[ft, tin + id/2 + 2.6], [z_f + fi + 3, tin + id/2 + 2.6], [z_f + fi, ins_off(z_f + fi) + ro + 0.6],
                   [z_ti, ins_off(z_ti) + ro + 0.6]]) shell_pt_dist(shell_taper_pts(pts, sc, ht, o[0]), [0, 0]) - o[1]]) >= 0;
g_id = !has_shaft || shaft_fits(fill_d) ? fill_d : max(concat([12], [for (d=[fill_d - 1:-1:12]) if (shaft_fits(d)) d]));   // float guide: inner diameter
fill_note = g_id >= fill_d ? "" : shaft_fits(g_id) ? str("fill shaft narrowed to ", g_id, " mm (fill_d ", fill_d, " does not fit this pot)")
    : "fill shaft: even 12 mm does not fit this pot; make the pot wider or rounder";
g_ro = g_id/2 + 1.6;                                             // guide tube: outer radius
sh_ri = g_ro + 0.3; sh_ro = sh_ri + 1.6;                         // the insert's shaft round it
g_r = min(r_fit(fill_dir, ft, tin + g_ro + 1), r_fit(fill_dir, z_f + fi + 3, tin + g_ro + 1), r_fit(fill_dir, z_f + fi, ins_off(z_f + fi) + sh_ro + 0.6),
          r_fit(fill_dir, z_ti, ins_off(z_ti) + sh_ro + 0.6));   // the shaft is upright: it must fit at the insert's floor and top
g_xy = g_r*dir_v(fill_dir);                                      // guide axis
g_top = z_f + fi + 4;                                            // the guide reaches into the insert's shaft

// ---------- tower / tank (below_side, side) ----------
up_out = max(band_mode_used == "raised" || band_mode_used == "overlay" ? band_relief : 0, s_edge == "bead" ? band_edge_h : 0, s_lip > 0 ? lip_out : 0);   // what stands out of the pot wall
tk_ri = tank_d/2; tk_ro = tk_ri + max(t, up_out + 1.4);         // the tank's wall is thick enough to bridge reliefs on the pot
tk_d0 = r_dir(tank_dir, 0) + (liner ? lt_off : tk_ri + up_out + 0.6);   // tank axis from the pot axis, at the floor
tk_sl = r_dir(tank_dir, ht)/ht - r_dir(tank_dir, 0)/ht;          // it leans with the wall
tk_top = reservoir == "side" ? h_ref : rim(r_dir(tank_dir)*dir_v(tank_dir)) - 0.5;   // open tower: flush with the rim
tk_roof_k = 1/(1 - abs(tk_sl)) + 0.1;                            // roof cone steepness (45 degrees after the lean)
tk_neck = tk_ri >= 17 ? "M30" : tk_ri >= 14 ? "M24" : tk_ri >= 12 ? "M20" : "M16";   // filler neck: the largest that fits the tank
tk_neck_ro = thread_d(tk_neck)/2;
tk_body_top = reservoir == "side" ? max(z_w + 20, rng[0] - (tk_ro - tk_neck_ro)*tk_roof_k - 2) : tk_top;
tk_neck_z = tk_body_top + (tk_ro - tk_neck_ro + 1)*tk_roof_k;    // foot of the threaded neck
col_t = 2.4;                                                     // rim collar: plate thickness
tk_neck_e = liner && collar ? thread_pitch(tk_neck)*ceil((col_t + 1.5)/thread_pitch(tk_neck)) : 0;   // the neck reaches through the collar
tk_neck_l = 12 + tk_neck_e;
win_w = min(tank_d*0.6, 30);                                     // feed opening between tank and reservoir
win_lo = ft + 0.6;
win_hi = reservoir == "side" ? z_w : z_w + 5;
tk_seat = 0.8;                                                   // open tower: 45 degree seat of the loose guide ring in its top
tk_ring_h = 2;                                                   // guide ring: height
tk_vol = reservoir == "side" ? PI*tk_ri*tk_ri*(tk_body_top - ft) : 0;
function tk_c(z) = (tk_d0 + tk_sl*z)*dir_v(tank_dir);

// ---------- float ----------
want_float = indicator == "float";
tower_ring_on = want_float && reservoir == "below_side";          // the open tower's guide ring is a part of its own
fl_ro = (has_shaft ? g_id : tank_d)/2 - 1;                       // float: outer radius
fl_w = 1.2;                                                      // float wall
fl_h = min(max(14, water_height*0.8), 40);                       // float: cylinder height
fl_cone = fl_ro - (rod_d/2 + 1.6);                               // 45 degree roof
z_exit = has_shaft ? z_ti : tk_top;                              // the rod comes out here
rod_in = 8;                                                      // rod inserted into the float and the topper
fl_boss = rod_in + rod_d/2 + 1.6;                                // socket for the rod on top; its floor is fl_w above the bell's tip, so the bell stays closed
fl_ri = fl_ro - fl_w;                                            // the bell: a cylinder with a 45 degree tip
show_min = 4;                                                    // topper above the guide when the reservoir is empty
fl_top0 = ft + fl_h + fl_cone + fl_boss;                         // float top when resting on the floor
rod_len = z_exit + show_min - fl_top0 + 2*rod_in + (topper == "none" ? 6 : 0);
rho = 1.27;                                                      // PETG, g/cm3
v_air = PI*pow(fl_ri, 2)*fl_h + PI/3*pow(fl_ri, 3);
v_shell = PI*(pow(fl_ro, 2) - pow(fl_ro - fl_w, 2))*fl_h + PI*fl_ro*fl_ro*fl_w*1.4 + PI*pow(rod_d/2 + 1.6, 2)*fl_boss;
v_rod = rod == "printed" ? PI*pow(rod_d/2, 2)*rod_len : 0.6*PI*pow(rod_d/2, 2)*rod_len;   // bamboo ~0.75 g/cm3
tp_th = rod_d + 3.2;                                             // topper thickness (holds the rod's socket)
v_top = topper == "none" ? 0 : 0.45*(0.5*topper_size*topper_size*tp_th + 10*(rod_d + 4)*tp_th);   // printed with 15 % infill
mass = rho*(v_shell + v_top)/1000 + (rod == "printed" ? rho : 0.75)*v_rod/1000;   // g
lift = v_air/1000 - mass;                                        // g of spare lift with the bell full of air
draft = min(fl_h, mass*1000/(PI*fl_ro*fl_ro));                   // how deep it floats (mm, about)
float_z = want_float ? max(ft, z_w - draft) : ft;                // shown floating at the highest level
mark_h = z_exit + 1.5 - (float_z + fl_h + fl_cone + fl_boss - rod_in);   // rod mark: 1.5 mm above the guide ring at the highest level
float_note = want_float && lift < 2 ? str("the float may not lift its rod and topper (", round(lift*10)/10, " g spare): use a smaller topper, a skewer, or a wider fill_d") : "";

// ---------- wick basket ----------
ask_cup = wick == "cup" || wick == "both";
// the basket sits in the middle, or moves away from the float guide, or gets smaller (WARNING) where both do not fit
// room round a point c on the floor: to the pot's inner face, the insert's inner face above it and the guide (the
// nearest side counts, so the basket keeps clear of both sides of a corner)
cb_ft_pts = shell_taper_pts(pts, sc, ht, ft); cb_zf_pts = shell_taper_pts(pts, sc, ht, z_f);
function cb_room_at(c) = min(shell_pt_dist(cb_ft_pts, c) - tin - 1.5, shell_pt_dist(cb_zf_pts, c) - ins_off(z_f) - 1,
                             has_shaft ? norm(c - g_xy) - g_ro - 1.5 : 1e4);
// shifted away from the guide along -fill_dir: the shift that gives the widest basket (the smallest of those)
cb_try = [for (s=[0:0.5:max(0, g_r + Rm)]) [min(wick_d/2, cb_room_at(-s*dir_v(fill_dir)) - cb_coll - 0.5), s]];
cb_best = max([for (x=cb_try) x[0]]);
cb_r0 = cb_best;
want_cup = ask_cup && cb_r0 >= 8;                                // a basket narrower than 16 mm is left out: rope wicks instead
want_rope = wick == "rope" || wick == "both" || (ask_cup && !want_cup);
cb_r = max(8, cb_r0);                                            // basket outer radius at the top (+ collar)
cb_off = [for (x=cb_try) if (x[0] >= cb_best - 1e-6) x[1]][0];   // shift away from the guide
cb_c = -cb_off*dir_v(fill_dir);                                  // basket axis
cb_note = ask_cup && !want_cup ? "wick basket left out: the fill shaft leaves no room for it; holes for rope wicks instead"
        : want_cup && cb_r < wick_d/2 - 0.01 ? str("wick basket made ", 2*cb_r, " mm wide instead of ", wick_d, ": the fill shaft leaves no more room") : "";
cb_h = z_f + fi - ft - 0.02;                                     // from the pot floor to just under the top of the insert floor

// ---------- insert ----------
ins_pts0 = shell_merge_close(shell_inset_pts(shell_taper_pts(pts, sc, ht, z_f), tin + ins_gap_u));   // insert outline at its floor (tiny corners merged)
ins_h = z_ti - z_f;
ins_r = [for (p=pts) norm(p)];
ins_sc = min([for (r=[min(ins_r), max(ins_r)]) (r*k_at(z_ti) - tin - insert_gap)/(r*k_at(z_f) - tin - insert_gap)]);   // one scale for the insert: the tightest (it stays clear everywhere)
ins_rim = function(p) ins_h;
ins_in_area = function(z) shell_area(shell_inset_pts(shell_taper_pts(pts, sc, ht, z), ins_off(z)));
dr_r = (cb_r + cb_off + 4 + min([for (p=ins_pts0) norm(p)]) - insert_t - 3)/2;   // drain holes: on this ring
drains = [for (j=[0:1:drain_holes-1]) let(a = fill_dir + 180/max(1, drain_holes) + 360*j/max(1, drain_holes), q = dr_r*dir_v(a))
    if ((!has_shaft || norm(q - g_xy) > sh_ro + 4) && (!want_cup || norm(q - cb_c) > cb_r + cb_coll + 4)) q];
ropes = want_rope ? [for (j=[0:1:rope_count-1]) cb_c + ((want_cup ? cb_r + cb_coll : 0) + rope_d + 4)*dir_v(fill_dir + 90 + 360*j/rope_count)] : [];

// ---------- extras ----------
want_drip = drip_d > 0;
hang = hanger == "cords" && !liner;
hang_dirs = [for (j=[0:hanger_count-1]) 90 + 360*j/hanger_count + 180/hanger_count];
saucer_m = saucer_margin;
sc_floor = 2; sc_rib = 2;
saucer_u = saucer && !liner;
// liner extras: centring ring of the collar in the gap round the liner, rod mark for the highest water level
col_ring = liner && collar && can_clear >= 2 - 0.01;
col_note = liner && collar && !col_ring ? "rim collar without its centring ring: can_clear is under 2 mm" : "";
lin_note = liner && overflow ? "liner mode has no overflow hole (it would wet your container): stop pouring when the mark on the rod sinks to the guide ring" : "";
want_mark = !overflow_u;                                         // without an overflow hole the rod shows the highest level

// ---------- mounting ----------
// a pad on the pot's side, between the overflow hole and the rim (lip); not in liner mode (it stands in your container)
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
want_att = attach_type != "none" && !liner;
att_hits_tank = has_tower && _adiff(attach_dir, tank_dir) < 60;
att_dir = att_hits_tank ? tank_dir + 180 : attach_dir;          // never on the tower or tank
outer_f = function(z) shell_taper_pts(pts, sc, ht, z);
inner_f = function(z) shell_inset_pts(shell_taper_pts(pts, sc, ht, z), tin);
att_z_lo = z_w + (reservoir == "side" ? 13 : 10);               // above the overflow hole
att_z_hi = rng[0] - (s_lip > 0 ? s_lip : 0) - 2;                // under the rim and its lip
mount = want_att ? container_round_mount(outer_f, inner_f, att_dir, attach_type, attach_size, attach_count, att_z_lo, att_z_hi, mount_margin, side=75) : undef;
has_att = !is_undef(mount);
att_note = attach_type != "none" && liner ? "mounting left out in liner mode: the liner stands in your container"
         : str(att_hits_tank ? str("plates moved to ", att_dir, " degrees: they would sit on the tank", want_att ? "; " : "") : "",
               want_att ? container_round_note(mount, attach_type, attach_size, attach_count) : "");

// ---------- volumes (ml) ----------
pot_in_area = function(z) shell_area(shell_inset_pts(shell_taper_pts(pts, sc, ht, z), tin));
water_ml = ((pot_in_area(ft) + 4*pot_in_area((ft + z_w)/2) + pot_in_area(z_w))/6*water_height
          - (want_cup ? PI*cb_r*cb_r*water_height : 0) - (has_shaft ? PI*g_ro*g_ro*water_height : 0))/1000;
soil_ml = ((ins_in_area(z_f + fi) + 4*ins_in_area((z_f + fi + z_ti)/2) + ins_in_area(z_ti))/6*(z_ti - z_f - fi))/1000;

// ---------- plain zones of the decorated wall ----------
zones = concat([[0, 6]], has_tower ? [[u_dir(tank_dir), 2*tk_ro + 6]] : [],   // the seam (split there by the library), the tower / tank
               hang ? [for (a=hang_dirs) [u_dir(a), 14]] : [],
               has_att ? [[u_dir(att_dir), mount[9] + 8]] : []);   // no pattern under the mounting pad

// tables read by the tools
buoy_tip = has_shaft ? 0 : atan(tk_sl*sin(tank_dir));            // rod and topper lean with a tower at the front or back: turned back flat onto the bed
parts = [
  ["pot", liner ? (stacked ? "Water tub" : "Liner") : "Pot", "PETG, 4+ perimeters", [0, 0, 0], liner ? COL_GREY : COL_TERRACOTTA],
  ["insert", "Soil insert", stacked ? "PETG, 4+ perimeters" : "PETG", [0, 0, 120], COL_SAGE],
  ["wick", "Wick basket", "PETG", [0, 0, 60], COL_SAGE],
  ["float", "Float", "PETG, air-tight", [0, 0, 170], COL_WATER, "group=buoy"],
  ["rod", "Rod", rod == "skewer" ? "bamboo skewer (reference)" : "PETG", [0, 0, 170], COL_WHITE, "group=buoy", str("print=x", 90 + buoy_tip)],
  ["topper", "Topper", "PETG, 15% infill", [0, 0, 175], COL_PETAL, "group=buoy", str("print=x", 270 + buoy_tip), "plate=topper"],
  ["face", "Topper face", "PETG black", [0, -6, 175], COL_INK, "group=buoy", str("print=x", 270 + buoy_tip), "plate=topper", str("pieces=", face_pieces())],
  ["cap", "Tank cap", "PETG", [0, 0, 40], COL_WATER, "print=x180"],
  ["saucer", "Saucer", "PETG", [0, 0, -40], COL_TERRACOTTA],
  if (tower_ring_on || all) ["tower_ring", "Tower guide ring", "PETG", [0, 0, 172], COL_WATER, "group=buoy"],
  ["collar", "Rim collar", "PETG", [0, 0, 220], COL_GREY_DARK, "print=x180"],
  ["riser", "Riser ring", "PETG", [0, 0, -60], COL_GREY],
  ["hw_can", "Your container (back half shown)", "reference", [0, 0, 0], COL_SILVER],
  if (want_float) ["hw_bell", "Air in the float (check only, not a part)", "-", [0, 0, 0], COL_CLEAR],
  if (tower_ring_on) ["hw_float_way", "The float's way into the tower (check only, not a part)", "-", [0, 0, 0], COL_CLEAR, "flex=float,rod,topper,face,tower_ring,hw_bell"],
  each container_round_rows(attach_type, mount, attach_joint, opts=a_opts)
];
checks = concat(
  [["insert", "pot", ">=", 0], ["insert", "pot", "<=", 0.05]],                       // the insert stands on the ledge
  want_cup ? [["wick", "pot", ">=", 0], ["wick", "insert", ">=", 0]] : [],
  want_float ? [["float", "pot", "clear"], ["rod", "insert", "clear"], ["hw_bell", "rod", ">=", 1]] : [],      // a wall between the rod's socket and the air
  tower_ring_on ? [["hw_float_way", "pot", ">=", 0.5], ["tower_ring", "pot", ">=", 0], ["tower_ring", "rod", "clear"], ["tower_ring", "float", ">=", 0]] : [],
  tower_ring_on && liner && collar ? [["hw_float_way", "collar", ">=", 0.5], ["tower_ring", "collar", ">=", 0]] : [],
  want_float && topper != "none" ? [["topper", "insert", "clear"], ["topper", "pot", "clear"]] : [],
  reservoir == "side" ? [["cap", "pot", ">=", 0]] : [],
  saucer_u ? [["saucer", "pot", ">=", 0]] : [],
  liner && collar ? [[stacked ? "insert" : "pot", "collar", ">=", 0], [stacked ? "insert" : "pot", "collar", "<=", 0.05], ["collar", "hw_can", ">=", 0]] : [],
  liner && collar && reservoir == "side" ? [["cap", "collar", "clear"]] : [],
  liner && collar && want_float && topper != "none" ? [["topper", "collar", "clear"]] : [],
  liner && riser > 0 ? [["riser", "pot", ">=", 0], ["riser", "pot", "<=", 0.05]] : [],
  liner ? [["pot", "hw_can", ">=", 0], ["insert", "hw_can", ">=", 0]] : [],
  has_att ? [["attach", "pot", "clear"]] : []);
report = [["lean of the wall (deg)", lean], ["water (ml)", water_ml], ["tank (ml)", tk_vol/1000], ["soil (ml)", soil_ml],
          ["highest water level", z_w], ["insert floor", z_f], ["insert top", z_ti], ["band starts at", band_z],
          ["band as asked", band_note == "" ? 1 : 0], ["band pattern cut as asked", band_mode_used == s_mode || s_mode == "solid" ? 1 : 0],
          ["float: air in the bell (ml)", want_float ? v_air/1000 : 0], ["float with rod and topper (g)", want_float ? mass : 0], ["float lift (g)", want_float ? lift : 0], ["rod / skewer length", want_float ? rod_len : 0],
          ["topper rises (mm)", want_float ? water_height - draft : 0], ["rim dip as asked", dip_note == "" ? 1 : 0],
          ["wick basket width", want_cup ? 2*cb_r : 0], ["wick basket as asked", cb_note == "" ? 1 : 0],
          ["liner: outer width at the foot", liner ? 2*R0 : 0], ["liner: outer width at the rim", liner ? 2*r_top_u : 0],
          ["liner: height", liner ? ht : 0], ["stacked: tub height", stacked ? z_t : 0], ["overflow hole", overflow_u ? 1 : 0],
          ["fill shaft diameter", has_shaft ? g_id : 0], ["fill shaft as asked", fill_note == "" ? 1 : 0],
          ["max mark on the rod (mm from its foot)", want_float && want_mark ? mark_h : 0], ["collar centring ring", col_ring ? 1 : 0],
          ["mounting plates fitted", has_att ? len(mount[2]) : 0], ["mounting as asked", att_note == "" ? 1 : 0],
          ["mounting pad depth at its edge", has_att ? mount[8] : 0]];
band_open = band_mode_used == "through_cut" ? max(pattern_features(band_spec)[1], (is_list(band_spec[1]) ? band_spec[1][0] : band_spec[1]) - pattern_features(band_spec)[0]) : 0;   // widest flat top of a cut-out
base_col = liner ? COL_GREY : COL_TERRACOTTA;
print_settings = [
  // everything that holds water is solid: no hollow path through floor, tank web or mounting pad where a leak could spread;
  // random seam: aligned, the ends of all 6 loops lie in one strip 2.5 mm wide from top to bottom, a path through the wall
  [stacked ? "pot insert saucer" : "pot saucer", "seam_position=random", "wall_loops=5", "sparse_infill_density=100%"],
  if (h_ref > 6*R0*min(1, aspect) || ((s_shape == "polygon" && sides <= 4 || s_shape == "rounded_square") && 2*R0 > 150))
      ["pot insert", "brim_type=outer_only", "brim_width=5"],                                    // tall on a small foot, or long with corners that lift
  if (band_open > 25) ["pot", "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
  if (band_open > 25) ["pot", "enforce", [-r_big, -r_big, band_z], [2*r_big, 2*r_big, rng[1] - band_z]],   // very large pattern cells: bridges too long for PETG
  each container_round_print("pot", mount),                                                      // sockets: solid, support under their ceilings only
  // the guide ring's hub hangs in the middle of the shaft: a column from the bed, pulled out through the open bottom
  if (has_shaft && want_float || stacked) ["insert", "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2", "support_on_build_plate_only=1"],
  if (has_shaft && want_float) ["insert", "enforce", concat(g_xy - [sh_ri, sh_ri], [z_ti - 2.4]), [2*sh_ri, 2*sh_ri, 0.8]],
  if (stacked) ["insert", "enforce", [-r_big, -r_big, z_t - 0.4], [2*r_big, 2*r_big, 0.8]],      // the step on the tub's rim starts in the air, and it is the joint
  if (sc > 1 && lean > 50 && !has_att) ["pot insert", "enable_support=1", "support_type=tree(auto)", "support_top_z_distance=0.2", "support_on_build_plate_only=1"],   // a very flat flare
  ["float", "seam_position=random", "brim_type=outer_only", "brim_width=3"],                     // stands on a 1.2 mm ring; its walls are all perimeters: tight and light
  ["rod", "wall_loops=4", "brim_type=outer_only", "brim_width=5"],                               // a round bar touches the bed along a line
  if (rod == "skewer") ["rod", "skip=1"],                                                         // the bamboo one is not printed
  [str("float rod", tower_ring_on || all ? " tower_ring" : ""), str("color=", COL_SAGE)],       // hidden in the insert's shaft or the tower: its filament, its plate
  ["topper", "wall_loops=2", "sparse_infill_density=15%"],                                       // the float has to lift it
  ["cap", "wall_loops=5", "sparse_infill_density=100%", str("color=", liner && collar ? COL_GREY_DARK : base_col)],   // air-tight, and the thread takes the torque
  each attach_print(has_att ? attach_type : "none", attach_joint, a_opts, base_col)              // hidden behind the pot
];

// ---------- openings: never across the seam ----------
// the overflow must not open into the tower or tank (into a sealed tank it would also break its seal): opposite side
ov_hits_tank = has_tower && abs(((u_dir(overflow_dir) - u_dir(tank_dir))%L + 1.5*L)%L - L/2) < tk_ro + 8;
ov_dir = ov_hits_tank ? tank_dir + 180 : overflow_dir;
ov_note = overflow_u && ov_hits_tank ? "overflow hole moved to the side opposite the tank: it would open into the tank" : "";
ov_u0 = u_dir(ov_dir);
ov_u = ov_u0 < 8 ? 8 : ov_u0 > L - 8 ? L - 8 : ov_u0;            // the overflow hole moves a little off the seam
win_u = has_tower ? u_dir(tank_dir) : L/2;
// (the feed window is a 3D cut, not drawn in the unrolled wall: it may cross the seam)

// ---------- 2D shapes ----------
module topper_2d(st, S) {
    r = S/2;
    if (st == "flower") { for (j=[0:5]) rotate(90 + 60*j) translate([r*0.55, 0]) circle(r*0.42); circle(r*0.5); }
    else if (st == "sun") { circle(r*0.62); for (j=[0:9]) rotate(90 + 36*j) polygon([[r*0.5, -r*0.16], [r, 0], [r*0.5, r*0.16]]); }
    else if (st == "star") offset(r=r*0.08) offset(delta=-r*0.08) polygon([for (j=[0:9]) let(a = 90 + 36*j, q = j%2 == 0 ? r : r*0.45) [q*cos(a), q*sin(a)]]);
    else if (st == "heart") translate([0, -r*0.15]) { for (x=[-1, 1]) translate([x*r*0.38, r*0.3]) circle(r*0.5); rotate(45) square(r*0.95, center=true); }
    else if (st == "drop") translate([0, -r*0.25]) hull() { circle(r*0.7); translate([0, r*1.05]) circle(r*0.06); }
    else if (st == "leaf") leaf_topper_2d(S);
    else if (st == "mushroom") { translate([0, r*0.05]) intersection() { scale([1, 0.75]) circle(r); translate([-r, 0]) square([2*r, r]); }
                                 translate([0, -r*0.4]) square([r*0.7, r*0.95], center=true); }
    else if (st == "cloud") { translate([-r*0.45, -r*0.1]) circle(r*0.45); translate([r*0.4, -r*0.05]) circle(r*0.5); translate([0, r*0.25]) circle(r*0.55);
                              translate([-r*0.45, -r*0.55]) square([r*0.9, r*0.5]); }
}
// leaf topper from the laurel leaf of lib/emblem.scad (leaf_2d), in the box of size S round the origin, base at the
// bottom. leaf(): [base x, base y, angle (+ = leans left), length]. veins = true: only the leaves' centre veins.
function leaf_set(S) =
    leaf_form == "single" ? [[0, -S*0.55, 0, S*1.08]] :
    leaf_form == "sprout" ? [[0, -S*0.3, 42, S*0.8], [0, -S*0.3, -42, S*0.8]] :
    leaf_form == "trio" ? [[0, -S*0.3, 52, S*0.68], [0, -S*0.3, 0, S*0.8], [0, -S*0.3, -52, S*0.68]] :
    concat([for (k=[0:2]) for (sd=[-1, 1]) let(tk = 0.3 + 0.22*k + (sd > 0 ? 0.08 : 0))       // sprig: alternate pairs up a stem
        [0, -S*0.5 + tk*S*0.85, sd*58, S*0.44*(1 - 0.35*tk)]], [[0, S*0.33, 0, S*0.3]]);
module leaf_topper_2d(S, veins=false) {
    for (l=leaf_set(S)) translate([l[0], l[1]]) rotate(l[2]) let(w = l[3]*leaf_width)
        if (veins) difference() { leaf_2d(l[3], w, leaf_style, 0.45, leaf_bend); leaf_2d(l[3], w, leaf_style, 0.45, leaf_bend, vein=max(1.2, 0.16*w)); }
        else leaf_2d(l[3], w, leaf_style, 0.45, leaf_bend);
    if (!veins && leaf_form != "single") {
        translate([0, bud_y(S)]) circle(bud_r(S));                                     // the bud (the face sits on it)
        translate([-max(1.6, S*0.07)/2, -S*0.52]) square([max(1.6, S*0.07), leaf_form == "sprig" ? S*0.88 : S*0.25]);   // stem
    }
}
// face position and size per topper: [centre, scale]
function face_at(st, S) = st == "drop" ? [[0, -S*0.18], S*0.75] : st == "mushroom" ? [[0, -S*0.25], S*0.5] : st == "heart" ? [[0, S*0.02], S*0.85]
    : st == "leaf" ? (leaf_form == "single" ? [[0, -S*0.06], S*leaf_width*0.95] : [[0, bud_y(S)], bud_r(S)*2.25]) : [[0, 0], S*(st == "cloud" ? 0.8 : 0.6)];
function bud_y(S) = leaf_form == "sprig" ? -S*0.4 : -S*0.3;
function bud_r(S) = leaf_form == "sprig" ? S*0.16 : S*0.2;
function face_pieces() = 3;                                      // two eyes and a smile
module face_2d(S) {
    for (x=[-1, 1]) translate([x*S*0.17, S*0.08]) circle(S*0.065);
    translate([0, -S*0.02]) intersection() { difference() { circle(S*0.22); circle(S*0.15); } translate([-S*0.25, -S*0.3]) square([S*0.5, S*0.3]); }
}

// ---------- solids: pot ----------
module pot_openings_2d() {
    if (overflow_u) let(zc = (reservoir == "side" ? z_w + 3 : z_w) + 3) translate(fan_u(ov_u, zc)) circle(d=6, $fn=24);
    // pointed arch (prints without support), 1.5 mm wider than the tank's own cut: the web between tank and wall
    // alone forms the opening's sides (two cuts 0.5 mm apart left slivers there)
}
module pot_wall() {
    container_wall_taper(pts, sc, ht, t, h_ref, rim, band_spec, band_mode_used, [0, band_gap, rim_band], band_relief, band_relief,
        lf=has_band ? band_lf : undef, zones=zones, line=[s_edge, band_edge_w, band_edge_h], lip=[s_lip, lip_out]) pot_openings_2d();
}
// a vertical cylinder sheared to lean with the pot wall (horizontal sections stay circles)
module tank_shear() { c0 = tk_c(0); d = tk_c(1) - c0; multmatrix([[1, 0, d[0], c0[0]], [0, 1, d[1], c0[1]], [0, 0, 1, 0], [0, 0, 0, 1]]) children(); }
module tank_body() {
    difference() {
        union() {
            tank_shear() cylinder(r=tk_ro, h=tk_body_top, $fn=64);
            linear_extrude(ft) hull() { translate(tk_c(0)) circle(r=tk_ro, $fn=64); translate(0.8*r_dir(tank_dir)*dir_v(tank_dir)) circle(r=tk_ro*0.7); }   // one floor with the pot
            // web filling the narrow crotch between tank and pot wall (it would trap slivers): from the tank's axis to an
            // arc of the wall, 0.6 t deep in it; it scales with the pot, the bore cuts what reaches into the tank
            let(r0 = r_dir(tank_dir), ph = asin(min(0.95, 0.8*tk_ro/r0)), m = 8)
                let(wh = stacked ? z_t - 3 : tk_body_top) linear_extrude(wh, scale=k_at(wh)) polygon(concat([tk_d0*dir_v(tank_dir)],
                    [for (j=[0:m]) let(a = tank_dir - ph + 2*ph*j/m, q = shell_pt_at(pts, u_dir(a))) q*(1 - 0.6*t/norm(q))]));
            if (reservoir == "side") {
                tank_shear() translate([0, 0, tk_body_top]) cylinder(r1=tk_ro, r2=tk_neck_ro - 1, h=(tk_ro - tk_neck_ro + 1)*tk_roof_k, $fn=64);   // shares the body's top face exactly
                translate(concat(tk_c(tk_neck_z), [tk_neck_z - 0.5])) thread_rod(tk_neck, tk_neck_l + 0.5);
            }
        }
        // bore (open tower: up through the top), feed opening into the pot
        tank_shear() translate([0, 0, ft]) cylinder(r=tk_ri, h=(reservoir == "side" ? tk_body_top - ft : tk_top + 2), $fn=64);
        if (reservoir == "side") {
            tank_shear() translate([0, 0, tk_body_top]) cylinder(r1=tk_ri, r2=tk_neck_ro - 1 - t, h=(tk_ri - tk_neck_ro + 1 + t)*tk_roof_k, $fn=64);
            translate(concat(tk_c(tk_neck_z), [tk_neck_z - 6])) cylinder(r=tk_neck_ro - 1 - 1.6 - thread_depth(thread_pitch(tk_neck)), h=tk_neck_l + 10, $fn=48);
        }
        if (reservoir == "below_side") translate([0, 0, tk_top]) cylinder(r=tk_d0 + tk_ro + abs(tk_sl)*h_ref + 20, h=h_ref + 50);   // flush with the rim
    }
}
// open tower: the guide ring is a loose part, or it would close the tower before the float is in. It drops into a 45 degree
// seat in the tower's top (g = play) and leans with the tower
module tower_ring_shape(g=0, h=tk_ring_h) { cylinder(r1=tk_ri + g, r2=tk_ri + g + tk_seat, h=tk_seat, $fn=64); translate([0, 0, tk_seat - 0.01]) cylinder(r=tk_ri + g + tk_seat, h=h - tk_seat + 0.01, $fn=64); }
module tower_ring() {
    buoy_frame(tk_top - tk_ring_h) {
        difference() { tower_ring_shape(-0.2); translate([0, 0, -1]) cylinder(r=tk_ri - 1.2, h=tk_ring_h + 2, $fn=64); }
        guide_ring([0, 0], tk_ri - 1.2, 0);
    }
}
// spokes at the top of a guide: the rod runs in the centre, water is poured between them
module guide_ring(c, ri, z) {
    translate(concat(c, [z])) difference() {
        union() { for (j=[0:2]) rotate(90 + 120*j) translate([0, -1]) cube([ri + 0.5, 2, 2]); cylinder(r=rod_d/2 + 0.6 + 1.6, h=2); }
        translate([0, 0, -1]) cylinder(r=rod_d/2 + 0.6, h=4, $fn=24);
    }
}
module float_guide() {
    translate(concat(g_xy, [ft - 0.5])) difference() {
        cylinder(r=g_ro, h=g_top - ft + 0.5, $fn=48);
        translate([0, 0, -1]) cylinder(r=g_id/2, h=g_top - ft + 3, $fn=48);
        for (j=[0:2]) rotate(fill_dir + 60 + 120*j) translate([0, -2.5, 0.4]) cube([g_ro + 1, 5, 7]);   // water in and out
    }
}
module hanger_lug(a) {
    zt = rim(r_dir(a)*dir_v(a)) - 1.5; ro = 7; w = 12; h = 5;
    r_t = r_dir(a, zt); r_b = r_dir(a, zt - h - ro);
    rotate(a) difference() {
        hull() {
            translate([r_t - 0.8*t, -w/2, zt - h]) cube([ro + 0.8*t, w, h]);
            translate([r_b - 0.8*t, -w/2, zt - h - ro]) cube([0.8*t + 0.01, w, 0.01]);
        }
        translate([r_t + ro/2 + 0.3, 0, zt - h - ro - 1]) cylinder(d=4, h=h + ro + 2, $fn=24);
    }
}
// the feed opening between tank and reservoir: ONE cut through pot wall, web and tank wall together (two cuts,
// one in the unrolled wall and one in the tank, left near-coincident faces in the web). Pointed arch at 45 degrees:
// prints without support.
module feed_window() {                                          // between tower and pot (and the guide ring's seat)
    a = tank_dir; w = win_w/2;
    r0 = min(r_dir(a, 0), r_dir(a, win_hi)) - tin - 2;           // from inside the pot ...
    rotate(a) translate([r0, 0, 0]) rotate([90, 0, 90])          // ... to the tank's axis
        linear_extrude(tk_d0 - r0) polygon([[-w, win_lo], [w, win_lo], [w, win_hi - w], [0, win_hi], [-w, win_hi - w]]);
    if (tower_ring_on) {                                         // a rim bead on the pot must not reach into the float's way or the ring's seat
        tank_shear() translate([0, 0, ft]) cylinder(r=tk_ri, h=tk_top + 2, $fn=64);
        buoy_frame(tk_top - tk_ring_h) tower_ring_shape(h=tk_ring_h + 2);
    }
}
module pot() {
    if (liner) liner_pot(); else difference() {
        union() {
            linear_extrude(ft) offset(delta=-0.05) polygon(pts);
            pot_wall();
            container_ledge(shell_taper_pts(pts, sc, ht, z_f), tin, z_f - 0.01, ledge_w, 6);
            if (has_shaft) float_guide();
            if (has_tower) tank_body();
            if (hang) for (a=hang_dirs) hanger_lug(a);
            if (has_att) container_round_pad(mount, outer_f, deep=tin + 1)       // nothing into the pot
                shell_loft([for (z=[mount[10][0] - 2, mount[10][1] + 2]) [inner_f(z), z]]);
        }
        if (has_tower) feed_window();
        if (has_att) container_round_sockets(mount);
    }
}

// ---------- solids: liner mode ----------
// outline at height z grown by d (negative = inward, measured level); lofts through [z, d] levels
function lin_pts(z, d) = shell_inset_pts(shell_taper_pts(pts, sc, ht, z), -d);
module lin_loft(lv) shell_loft([for (l=lv) [lin_pts(l[0], l[1]), l[0]]]);
// your container's inside outline at height z, grown by d
function can_pts(z, d) = [for (q=lin_pts(z, can_clear + lt_T/2 + d)) q + can_off];
module can_loft(lv) shell_loft([for (l=lv) [can_pts(l[0], l[1]), l[0]]]);
// footprint of liner and tank at height z (feet, riser)
module foot_2d(z, d) offset(delta=d) hull() { polygon(shell_taper_pts(pts, sc, ht, z)); if (has_tower) translate(tk_c(z)) circle(r=tk_ro, $fn=64); }
module liner_body() {
    zc = z_t - (tin - sj_land);                                  // foot of the chamfer inside the tub's rim
    difference() {
        lin_loft([[0, 0], [stacked ? z_t : ht, 0]]);
        if (stacked) lin_loft([[ft, -tin], [zc, -tin], [z_t, -sj_land], [z_t + 1, -sj_land + 1]]);
        else lin_loft([[ft, -tin], [ht + 1, -tin]]);
    }
}
// ribs under the floor with 45 degree channels between them (they print without support), chamfered round the edge
module feet_ribs() {
    w = feet_h - 0.4; pitch = 2*w + 6; ext = 2*(R0 + tank_d + 20); n = 4;
    difference() {
        union() {
            for (k=[0:n-1]) translate([0, 0, -feet_h + feet_h*k/n]) linear_extrude(feet_h/n + 0.01) foot_2d(0, -feet_h*(n - k)/n);
            translate([0, 0, -0.01]) linear_extrude(0.51) foot_2d(0, -0.3);
        }
        for (j=[-ceil(ext/pitch):ceil(ext/pitch)]) translate([0, j*pitch, -feet_h - 0.01]) rotate([90, 0, 90])
            linear_extrude(ext, center=true) polygon([[-w, 0], [w, 0], [0, w]]);
    }
}
module liner_pot() {
    difference() {
        union() {
            liner_body();
            if (!stacked) container_ledge(shell_taper_pts(pts, sc, ht, z_f), tin, z_f - 0.01, ledge_w, 6);
            if (has_shaft) float_guide();
            if (has_tower) tank_body();
            if (feet_h > 0) feet_ribs();
        }
        if (has_tower) feed_window();
    }
}
// stacked: the insert's wall is the outer wall above the tub; below, its spigot steps into the tub
module stacked_insert_body() {
    g = sj_g; ti = insert_t/cos(lean); zc = z_t - (tin - sj_land); zh = z_t + 1 - (g + ti);
    difference() {
        lin_loft([[z_f, -(tin + g)], [zc, -(tin + g)], [z_t, -(sj_land + g)], [z_t, 0], [ht, 0]]);
        lin_loft([[z_f + fi, -(tin + g + ti)], [zh, -(tin + g + ti)], [z_t + 1, -tin], [ht + 1, -tin]]);
    }
}
// rim collar on your container's rim: plate over the gap, a skirt outside the metal, a ring in the gap round the
// liner that centres it (cut away beside the tank), holes for the tower or the tank's neck. Printed upside down.
module collar_part() {
    zt = ht; do = can_wall + collar_w; di = -tin;
    difference() {
        union() {
            difference() {
                can_loft([[zt, do], [zt + col_t - 0.8, do], [zt + col_t, do - 0.8]]);
                lin_loft([[zt - 0.01, di], [zt + col_t - 0.8, di], [zt + col_t + 0.01, di + 0.8]]);
            }
            if (collar_skirt > 0) difference() {
                can_loft([[zt - collar_skirt, do], [zt + 0.5, do]]);
                can_loft([[zt - collar_skirt - 1, can_wall + 0.4], [zt + 1, can_wall + 0.4]]);
            }
            if (col_ring) difference() {
                lin_loft([[zt - 6, can_clear - 0.4], [zt + 0.5, can_clear - 0.4]]);
                lin_loft([[zt - 7, 0.4], [zt + 1, 0.4]]);
                if (has_tower) translate([0, 0, zt - 8]) linear_extrude(10) hull() { translate(tk_c(zt)) circle(r=tk_ro + 1, $fn=48); circle(r=1); }
            }
        }
        if (reservoir == "below_side") translate(concat(tk_c(zt), [zt - 1])) cylinder(r=tk_ri, h=col_t + 2, $fn=64);
        if (reservoir == "side") translate(concat(tk_c(tk_neck_z), [zt - 1])) cylinder(r=tk_neck_ro + 0.8, h=col_t + 2, $fn=64);
    }
}
// riser ring: upright, at the narrower end's footprint so it fits all the way up
module riser_part() {
    zr = sc >= 1 ? 0 : -lz0; d = -feet_h - 1;
    translate([0, 0, -feet_h - riser]) linear_extrude(riser) difference() { foot_2d(zr, d); foot_2d(zr, d - 2.4); }
}
// your container (reference, back half): its floor is under the riser / feet
module can_part() {
    z0 = -lz0;
    intersection() {
        difference() { can_loft([[z0 - 1, can_wall], [ht, can_wall]]); can_loft([[z0, 0], [ht + 1, 0]]); }
        let(w = can_rt + can_wall + 5) translate([can_off[0] - w, 0, z0 - 5]) cube([2*w, can_off[1] + w, ht + lz0 + 10]);   // sized: framing
    }
}

// ---------- solids: insert ----------
module tab(a, w, tab_l) {                                 // a holder reaching tab_l in from the insert's rim
    r_t = r_ins_in(a, z_ti); r_b = r_ins_in(a, z_ti - 4 - tab_l);
    z0 = z_ti - 4 - tab_l - 1;
    in_pts = function(z) shell_inset_pts(shell_taper_pts(pts, sc, ht, z), stacked ? tin*0.5 : tin + insert_gap + insert_t/cos(lean)*0.4);   // to the middle of the insert wall
    intersection() {
        translate([0, 0, z0]) linear_extrude(z_ti - z0) intersection() { polygon(in_pts(z0)); polygon(in_pts(z_ti)); }
        rotate(a) difference() {
        hull() {
            translate([r_t - tab_l, -w/2, z_ti - 4]) cube([tab_l + 0.6, w, 4]);
            translate([r_b - 0.01, -w/2, z_ti - 4 - tab_l]) cube([0.61, w, 0.01]);
        }
        translate([r_t - tab_l/2 - 0.3, 0, z_ti - 30]) children();
        }
    }
}
module insert() {
    difference() {
        if (stacked) stacked_insert_body();
        else translate([0, 0, z_f]) {
            container_wall_taper(ins_pts0, ins_sc, ins_h, insert_t, ins_h + 1, ins_rim, "square_grid", "solid");
            linear_extrude(fi) offset(delta=-0.05) polygon(ins_pts0);
        }
        translate([0, 0, z_f]) {
            if (want_cup) translate(concat(cb_c, [-0.01])) { cylinder(r=cb_r + 0.3, h=fi + 0.02, $fn=64); translate([0, 0, 0.6]) cylinder(r1=cb_r + 0.3, r2=cb_r + 0.3 + cb_coll + 0.02, h=cb_coll + 0.03, $fn=64); }
            if (has_shaft) translate(concat(g_xy, [-1])) cylinder(r=sh_ri, h=fi + 2, $fn=48);
            for (q=drains) translate(concat(q, [-1])) cylinder(d=4, h=fi + 2, $fn=16);
            for (q=ropes) translate(concat(q, [-1])) cylinder(d=rope_d + 1, h=fi + 2, $fn=24);
        }
    }
    if (has_shaft) {
        translate(concat(g_xy, [z_f + fi - 0.01])) difference() {
            cylinder(r=sh_ro, h=z_ti - z_f - fi + 0.01, $fn=48);
            translate([0, 0, -1]) cylinder(r=sh_ri, h=z_ti - z_f + 2, $fn=48);
        }
        // fin from the shaft to the wall (stacked: following the step above the spigot, from where its inner
        // chamfer starts (zh in stacked_insert_body); starting it higher left the fin's end short of the chamfer)
        rotate(fill_dir) let(r0 = g_r + sh_ro - 0.5, h0 = z_f + fi - 0.01, Rw = function(z) r_ins_in(fill_dir, z) + 0.5,
                             zh = z_t + 1 - (sj_g + insert_t/cos(lean))) rotate([90, 0, 0]) translate([0, 0, -0.8])
            linear_extrude(1.6) polygon(concat([[r0, h0], [Rw(h0), h0]], stacked ? [[Rw(zh), zh], [Rw(z_t + 1), z_t + 1]] : [],
                                               [[Rw(z_ti), z_ti], [r0, z_ti]]));
        if (want_float) guide_ring(g_xy, sh_ri, z_ti - 2);
    }
    if (want_sensor) tab(sensor_dir, sensor_w + 7, sensor_t + 7) translate([-sensor_t/2 - 0.25, -sensor_w/2 - 0.3, 0]) cube([sensor_t + 0.5, sensor_w + 0.6, 40]);
    if (want_drip) tab(drip_dir, drip_d + 7, drip_d + 6) cylinder(d=drip_d + 0.4, h=40, $fn=32);
}

// ---------- solids: wick basket, float, rod, topper, cap, saucer ----------
module wick_basket() {
    translate(concat(cb_c, [ft])) difference() {
        union() {
            cylinder(r1=cb_r - 1, r2=cb_r, h=cb_h - cb_coll, $fn=64);
            translate([0, 0, cb_h - cb_coll - 0.01]) cylinder(r1=cb_r, r2=cb_r + cb_coll, h=cb_coll + 0.01, $fn=64);
        }
        translate([0, 0, 1.6]) cylinder(r1=cb_r - 2.6, r2=cb_r - 1.6, h=cb_h, $fn=64);
        n = max(6, floor(2*PI*cb_r/9));
        for (j=[0:n-1]) rotate(360*j/n) translate([0, -0.8, 3]) cube([cb_r + 2, 1.6, cb_h - cb_coll - 7]);
        for (j=[-2:2]) translate([j*6 - 0.8, -cb_r*0.5, -1]) cube([1.6, cb_r, 3]);
    }
}
module float_bell() { cylinder(r=fl_ri, h=fl_h, $fn=48); translate([0, 0, fl_h - 0.01]) cylinder(r1=fl_ri, r2=0.01, h=fl_ri, $fn=48); }   // the air under it carries the float
module float_body() {
    buoy_frame(float_z) difference() {
        union() {
            cylinder(r=fl_ro, h=fl_h, $fn=48);
            translate([0, 0, fl_h - 0.01]) cylinder(r1=fl_ro, r2=rod_d/2 + 1.6, h=fl_cone, $fn=48);
            translate([0, 0, fl_h + fl_cone - 0.02]) cylinder(r=rod_d/2 + 1.6, h=fl_boss, $fn=32);
        }
        translate([0, 0, -0.01]) float_bell();
        translate([0, 0, fl_h + fl_cone + fl_boss - rod_in]) cylinder(d=rod_d + 0.25, h=rod_in + 1, $fn=24);
    }
}
fl_lean = has_shaft ? [0, 0] : tk_c(1) - tk_c(0);              // in the leaning tower the float, rod and topper lean with it
function buoy_at(z) = concat(has_shaft ? g_xy : tk_c(z), [z]);  // the point of the float's axis at height z
// place children (built round a vertical axis from z = 0) on the float's axis from height z, leaning with it
module buoy_frame(z) { translate(buoy_at(z)) multmatrix([[1, 0, fl_lean[0], 0], [0, 1, fl_lean[1], 0], [0, 0, 1, 0], [0, 0, 0, 1]]) children(); }
rod_z0 = float_z + fl_h + fl_cone + fl_boss - rod_in;           // rod foot
module rod_part() {
    buoy_frame(rod_z0) difference() {
        cylinder(d=rod_d, h=rod_len, $fn=24);
        if (want_mark && rod == "printed") translate([0, 0, mark_h - 0.6]) difference() { cylinder(d=rod_d + 1, h=1.2, $fn=24); translate([0, 0, -1]) cylinder(d=rod_d - 1, h=3.2, $fn=24); }
    }
}
tp_z = rod_z0 + rod_len - rod_in;                               // topper foot
module topper_solid() {
    S = topper_size; stem = 10;
    buoy_frame(tp_z) difference() {
        rotate([90, 0, 0]) linear_extrude(tp_th, center=true) offset(r=0.6) offset(delta=-0.6) {
            translate([0, stem + S/2]) topper_2d(topper, S);
            translate([-(rod_d + 4)/2, 0]) square([rod_d + 4, stem + S*0.3]);
        }
        translate([0, 0, -1]) cylinder(d=rod_d + 0.25, h=rod_in + 1, $fn=24);
        if (topper == "leaf" && leaf_vein) let(front = !topper_face)          // veins, 0.8 deep, on the front (no face) or back
            rotate([90, 0, 0]) translate([0, 0, front ? tp_th/2 - 0.8 : -tp_th/2 - 0.01]) linear_extrude(0.81)
                translate([0, stem + S/2]) leaf_topper_2d(S, veins=true);
    }
}
module face_part() {
    S = topper_size; stem = 10; f = face_at(topper, S);
    buoy_frame(tp_z) rotate([90, 0, 0]) translate([0, 0, tp_th/2]) linear_extrude(0.6) translate(f[0] + [0, stem + S/2]) face_2d(f[1]);
}
cap_z = tk_neck_z - 0.5 + thread_pitch(tk_neck)*ceil(1.5/thread_pitch(tk_neck)) + tk_neck_e;   // the cap's thread in phase with the neck's
module tank_cap() {
    ch = 12 + 3; cr = tk_neck_ro + 3;
    translate(concat(tk_c(tk_neck_z), [cap_z])) difference() {
        thread_knob(2*cr, ch, "wave");
        translate([0, 0, -0.01]) thread_cutter(tk_neck, 12);
    }
}
module saucer_2d() { offset(r=saucer_m) hull() { polygon(pts); if (has_tower) translate(tk_c(0)) circle(r=tk_ro, $fn=64); } }
module saucer_part() {
    translate([0, 0, -sc_floor - sc_rib]) {
        difference() {
            union() {
                linear_extrude(saucer_h - 1) offset(r=2) saucer_2d();
                translate([0, 0, saucer_h - 1.01]) linear_extrude(1.01, scale=1) offset(r=1) saucer_2d();   // chamfered top edge
            }
            translate([0, 0, sc_floor]) linear_extrude(saucer_h) saucer_2d();
        }
        for (j=[0:2]) rotate(90 + 120*j) translate([max(4, Rm*0.25), -1, sc_floor - 0.01]) cube([Rm*0.55, 2, sc_rib + 0.01]);
    }
}

// ---------- assembly ----------
module warn(note) { if (note != "") echo(str("WARNING: ", note)); }
warn(band_note);
warn(dip_note);
warn(fill_note);
warn(float_note);
warn(cb_note);
warn(ov_note);
warn(col_note);
warn(lin_note);
warn(att_note);
if (band_mode_used != s_mode && s_mode != "solid") echo(str("WARNING: ", s_pat, " falls apart when cut through: raised instead"));
pick("pot") pot();
pick("insert") insert();
if (want_cup) pick("wick") wick_basket();
if (want_float) {
    pick("float") float_body();
    pick("rod") rod_part();
    if (tower_ring_on) pick("tower_ring") tower_ring();
    if (part == "hw_bell") buoy_frame(float_z) translate([0, 0, 0.01]) float_bell();
    if (part == "hw_float_way" && tower_ring_on) buoy_frame(ft + 1) cylinder(r=fl_ro, h=tk_top + 20 - ft, $fn=48);
    if (topper != "none") pick("topper") topper_solid();
    if (topper != "none" && topper_face) pick("face") face_part();
}
if (reservoir == "side") pick("cap") tank_cap();
if (saucer_u) pick("saucer") saucer_part();
if (liner && collar) pick("collar") collar_part();
if (liner && riser > 0) pick("riser") riser_part();
if (liner) pick("hw_can") can_part();
container_round_attach(part, mount, a_opts, 0, h_ref, attach_joint);
