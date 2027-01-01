// Sunglasses holder: a tray for folded glasses with nose support, grip cut-out and mounting
// Size presets (or your own), patterned walls from lib/patterns.scad, snap-in attachment plates from lib/attach.scad.
// Built with lib/container.scad on lib/shell.scad. Sister project of projects/earbuds.
include <../../lib/core.scad>
use <../../lib/shell.scad>
use <../../lib/patterns.scad>
use <../../lib/attach.scad>
use <../../lib/container.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Glasses] */
// size of the folded glasses (typical values: measure yours, or use custom)
preset = "standard"; // [standard, small, aviator, oversized, sport wrap, custom]
// custom: width, depth when folded, lens height (mm)
custom_size = [148, 48, 50];
// play around the glasses on every side (mm)
clearance = 2; // [0.5:0.5:10]
// how much of the lens height the walls cover
hold = 0.55; // [0.2:0.05:1.1]

/* [Nose support] */
// a ridge the bridge of the glasses rests on: keeps them centred and the lenses off the walls
nose = true;
// nose ridge: width at the top (the gap between the nose pads is 14-20 mm)
nose_w = 13; // [6:0.5:30]
// nose ridge: width at the foot (mm)
nose_foot = 24; // [8:1:60]
// height above the floor: the bridge height carries the glasses, less only centres them
nose_h = 26; // [5:1:80]
// nose ridge: length front to back (mm)
nose_len = 16; // [4:1:60]
// nose ridge: distance from the front wall (mm)
nose_setback = 5; // [0:0.5:40]
// slope of the front and the back face: how far the top is set in from the foot (mm; 0 = vertical).
// A sloped back lets the glasses slide up and off instead of hooking behind the ridge
nose_run_front = 2; // [0:0.5:30]
// nose ridge: slope at the back end (mm of run; more = gentler)
nose_run_back = 8; // [0:0.5:30]
// roundness of the top along its length: 0 = straight bar, 1 = fully domed
nose_crown = 0.6; // [0:0.05:1]

/* [Walls] */
// wall thickness (mm)
wall_t = 2.4; // [1.2:0.2:6]
// corner shape of the holder
corners = "round"; // [round, chamfer, square]
// corner radius (mm)
corner_r = 14; // [1:0.5:40]
// pattern on the walls
wall_pattern = "diamond_lattice"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the wall pattern is applied
wall_mode = "through_cut"; // [solid, through_cut, open_lattice, raised, recessed, overlay]
// pattern repeat size in mm (0 = a size that suits the holder)
wall_cell = 0; // [0:0.5:40]
// rib width in mm (0 = a width that suits the holder)
wall_strut = 0; // [0:0.1:8]
// rotation of the wall pattern (degrees)
wall_angle = 0; // [-90:5:90]
// seed for Voronoi, sandy and Truchet
wall_seed = 1; // [1:1:999]
// relief height / engraving depth / lining thickness
wall_relief = 0.6; // [0.2:0.1:2]
// plain band under the rim (mm)
rim_band = 3; // [0:0.5:20]
// plain band above the floor (mm)
base_band = 2; // [0:0.5:20]
// corners: pattern = the pattern runs round the corners; solid = plain corners
corner_fill = "pattern"; // [pattern, solid]
// how much higher the back wall is than the front (mm)
rise_back = 12; // [0:1:80]

/* [Front grip] */
// lower the front rim so the glasses are easy to take out
grip = true;
// grip cut-out: width at half its depth (mm)
grip_width = 70; // [10:1:200]
// grip cut-out: how far down it goes (mm); a narrow cut-out cannot be deep
grip_depth = 14; // [2:1:80]

/* [Floor] */
// floor thickness (mm)
floor_t = 2; // [1:0.2:8]
// pattern on the floor
floor_pattern = "hex_honeycomb"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the floor pattern is applied
floor_mode = "solid"; // [solid, through_cut, raised, recessed]

/* [Mounting] */
// how it mounts: plates snap into a solid zone of the back wall (none = stands on a shelf)
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, fin, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 2; // [1:1:3]
// where the mounting sockets go: auto = the back wall (the fin: under the floor), back = the back wall,
// floor = under the floor (the holder then hangs from or stands on its plate)
mount_face = "auto"; // [auto, back, floor]
// solid wall around the sockets (mm); its corners are rounded by the same, and it grows on to the pattern ribs
mount_margin = 4; // [1:0.5:30]
// ball joint between the holder and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the holder along it) or vertically (drop it onto the track)
slide_axis = "horizontal"; // [horizontal, vertical]
// fin: a blade under the holder that anchors it, e.g. between two sofa cushions: how far down it reaches (mm)
fin_len = 100; // [30:5:250]
// fin: width of the blade (mm)
fin_w = 60; // [30:5:240]
// fin: thickness of the blade (mm)
fin_t = 4; // [2:0.5:10]
// wall, keyhole, roof, slide track: screw shank diameter (mm)
screw_d = 4.5; // [2.5:0.5:6]
// wall, roof, slide track: countersunk screw head diameter (mm)
screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height of the round magnets glued into the plate (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door the hook goes over (mm)
hook_gap = 6; // [2:0.5:40]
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

/* [Pattern details] */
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
// cube rosette: one hexagon in three a cube (sparse), two in three (dense), all (tumbling blocks) or none
cube_density = "sparse"; // [sparse, dense, all, none]
// fluted: convex half-round ribs (reeded), concave grooves (fluted) or flat ribs
flute_style = "reeded"; // [reeded, fluted, ribbed]
// fluted: ribs upright (vertical) or lying (horizontal)
flute_orient = "vertical"; // [vertical, horizontal]

/* [Hidden] */
m_face = mount_face == "floor" ? "bottom" : mount_face;      // container_mount's name for it
$fn = 48;
ft = container_mount_floor(attach_type, floor_t, m_face);      // a mount under the floor needs a thicker floor (it stays flat inside)
// typical folded sizes [width, depth, lens height]
function preset_size(n) =
    n == "standard" ? [148, 48, 50] : n == "small" ? [130, 42, 42] : n == "aviator" ? [142, 46, 56] :
    n == "oversized" ? [156, 54, 62] : n == "sport wrap" ? [152, 64, 48] : custom_size;
gs = preset_size(preset);
inner = [gs[0] + 2*clearance, gs[1] + 2*clearance];
size = inner + [2*wall_t, 2*wall_t];
height = ft + max(8, gs[2]*hold);                // rim height at the front corners
split = corner_fill == "solid";
cr = min(corner_r, min(size)/2 - 0.5);
round_fn = max(3, ceil(cr*PI/2/5));

// ---------- outline and rim ----------
runs = shell_rect_runs(size, corners, cr, round_fn, 1);
run_edges = shell_runs_edges(runs);
pts = container_box_pts(runs, split);                 // one loop with its seam in the back left corner, or separate sides
grip_w = min(grip_width, (size[0] - 2*cr)/1.6);        // width at half depth; the shoulders need room on the straight front
dip = grip ? shell_rim_dip_depth(min(grip_depth, height - ft - 2), grip_w) : 0;
rim = function(p) shell_rim_height(p, size, height, [0, rise_back]) - shell_rim_dip(p, size, dip, grip_w, 0, "front", wall_t + 4);
h_ref = height + rise_back;

// ---------- patterns ----------
k_auto = max(0.5, min(1, min(size[0], height)/50));      // automatic pattern size: a few cells across the smaller wall dimension
function spec_for(name, ang=0) = pattern_sized(name, k_auto, wall_cell, wall_strut, ang, wall_seed, strut_min=1.2,
    opts=name == "concentric_ripples" ? [["spokes", 6]] : name == "voronoi" ? [["round", 0.8]] : name == "sandy" ? pattern_sandy_opts(sandy_holes, sandy_hole_min, sandy_hole_max, sandy_cavities, sandy_cavity_size, sandy_pores, sandy_rough, sandy_basins, sandy_depth_min, sandy_grain, sandy_grain_size, sandy_steps) :
         name == "cube_rosette" ? [["cubes", cube_density]] : name == "fluted" ? [["style", flute_style], ["orient", flute_orient]] : []);
wall_spec = spec_for(wall_pattern, wall_angle);
floor_spec = spec_for(floor_pattern);
wmode = container_safe_mode(wall_mode, wall_spec);
fmode = container_safe_mode(floor_mode, floor_spec);

// ---------- nose support ----------
nose_y = -inner[1]/2 + nose_setback + nose_len/2;     // centre of the ridge, behind the front wall
assert(!nose || nose_setback + nose_len <= inner[1], str("nose support: setback ", nose_setback, " + length ", nose_len, " is more than the inside depth ", inner[1]));

// ---------- mounting ----------
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, fin_len=fin_len, fin_w=fin_w, fin_t=fin_t, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
mount = container_mount(pts, attach_type, attach_size, attach_count, rim, wall_t, [base_band + ft, rim_band], ft, m_face, mount_margin);   // solid zone + sockets in the back wall (fin: in the floor)
has_att = !is_undef(mount);
h_back = height + rise_back;
mount_note = container_mount_note(mount, attach_type, attach_size, attach_count, m_face);    // "" or what had to be reduced / left out

// tables read by the tools
parts = [
  ["holder", "Sunglasses holder", "PETG", [0,0,0], COL_GREY_DARK],
  each container_attach_rows(attach_type, mount, attach_joint, opts=a_opts)
];
checks = has_att ? [["attach", "holder", "clear"]] : [];
report = [["glasses width", gs[0]], ["folded depth", gs[1]], ["lens height", gs[2]], ["outer width", size[0]], ["outer depth", size[1]],
          ["rim height front", height], ["rim height back", h_back], ["grip cut-out depth", dip],
          ["wall pattern cut as asked", wmode == wall_mode ? 1 : 0],
          ["mounting plates fitted", container_mount_count(mount)], ["mounting as asked", mount_note == "" ? 1 : 0]];

// ---------- how to print it: docs/printing.md (calculated starting values) ----------
airy = pattern_airy(wall_spec, wmode);      // wide window tops (large wall_cell), or ribs whose lowest points start in mid-air
print_settings = [
  // upright, no supports: the pattern's bridges are short and the nose ridge only narrows upwards; the default 3 loops
  // make walls up to 2.6 mm solid. But: the mounting sockets' ceilings, or every overhang where the pattern
  // cannot print in the air (airy). Snug columns stay inside the opening, where they pull out again
  each container_mount_print("holder", mount),                                                   // solid zone: 100% infill; support pulls out of the open socket
  if (airy) ["holder", "enable_support=1", "support_type=normal(auto)", "support_style=snug", "support_top_z_distance=0.2"],
  if (h_ref > 3*size[1] || (corners == "square" && size[0] > 150))
      ["holder", "brim_type=outer_only", "brim_width=5"],                                        // a high back on a slim foot, or long with sharp corners that lift
  each attach_print(has_att ? attach_type : "none", attach_joint, a_opts, COL_GREY_DARK)         // hidden behind the holder: its filament, its plate
];

// ---------- solids ----------
// the nose ridge (lib/container.scad), kept inside the walls: it only grows up from the floor
module nose_support() {
    intersection() {
        translate([0, nose_y, ft - 0.2]) container_ridge(nose_w, nose_foot, nose_h + 0.2, nose_len, [nose_run_front, nose_run_back], nose_crown);
        translate([0, 0, ft - 0.3]) linear_extrude(nose_h + 1) offset(delta=-wall_t + 0.3) polygon(pts);
    }
}
module holder() {
    container_floor(pts, ft, floor_spec, fmode, wall_t + 3, 0.5, mount=mount);
    container_walls(pts, wall_t, h_ref, rim, wall_spec, wmode, [base_band + ft, rim_band],
                    wmode == "overlay" ? min(wall_relief, 0.4) : wall_relief, wall_relief, split ? run_edges : undef, 3, mount=mount, anchor=[0, -size[1]/2]);
    if (nose) {
        nose_support();
        if (fmode == "through_cut") linear_extrude(ft) intersection() {                                     // solid ground under the ridge
            translate([0, nose_y]) square([max(nose_foot, nose_w) + 4, nose_len + 4], center=true); offset(delta=-0.05) polygon(pts); }
    }
}

// ---------- assembly ----------
attach_note(mount_note);
pick("holder") holder();
container_attach(part, mount, a_opts, 0, h_ref, attach_joint);
