// Earbuds holder: a dock for the charging case of your earbuds, with cable opening, grip cut-out and mounting
// Presets for popular cases (or your own size), patterned walls from lib/patterns.scad, snap-in attachment plates
// from lib/attach.scad. Built with lib/container.scad on lib/shell.scad.
include <../../lib/core.scad>
use <../../lib/shell.scad>
use <../../lib/patterns.scad>
use <../../lib/attach.scad>
use <../../lib/container.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Earbuds case] */
// charging case model (sizes are the makers' figures: measure yours and adjust the clearance, or use custom)
preset = "Soundcore P31i"; // [Soundcore P31i, AirPods Pro 2, AirPods 4, AirPods 2, Galaxy Buds2 Pro / FE, Galaxy Buds3 Pro, Sony WF-1000XM5, Bose QC Ultra Earbuds, Pixel Buds Pro 2, Nothing Ear, custom]
// custom case: width, thickness, height as it stands with the lid up (mm)
custom_size = [58, 30, 58];
// how the case sits in the holder: upright (lid up), flat (lying on its back) or on its side
pose = "upright"; // [upright, flat, side]
// play around the case on every side (mm; add more for a silicone sleeve)
clearance = 0.6; // [0.2:0.1:4]
// how much of the case's height the walls cover (the rest sticks out to grab)
hold = 0.6; // [0.2:0.05:1.1]

/* [Walls] */
// wall thickness (mm)
wall_t = 2; // [1.2:0.2:6]
// corner shape of the holder
corners = "round"; // [round, chamfer, square]
// corner radius (mm)
corner_r = 8; // [1:0.5:40]
// pattern on the walls
wall_pattern = "hex_honeycomb"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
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
rise_back = 0; // [0:1:80]

/* [Front grip] */
// lower the front rim so a finger can get under the case
grip = true;
// grip cut-out: width at half its depth (mm)
grip_width = 26; // [8:1:120]
// grip cut-out: how far down it goes (mm); a narrow cut-out cannot be deep
grip_depth = 14; // [2:1:80]

/* [Charging cable] */
// none, hole = the plug passes through, dock = the hole grips the plug so the case docks onto it
cable = "hole"; // [none, hole, dock]
// where the opening is: in the floor or in a wall
cable_on = "floor"; // [floor, back, front, left, right]
// position: along the floor / wall from its middle (mm)
cable_x = 0; // [-60:0.5:60]
// position: front (-) to back (+) on the floor, or height above the inside floor on a wall (mm)
cable_y = 0; // [-40:0.5:80]
// plug body (overmould) width and thickness (USB-C is about 12.5 x 6.5)
plug_size = [12.5, 6.5];
// cable diameter (for the slot)
cable_d = 4; // [2:0.5:8]
// slot from the opening to the edge, so the cable can be laid in without threading the plug
cable_slot = true;

/* [Floor] */
// floor thickness (5 or more for a dock, so the plug is held straight)
floor_t = 3; // [1:0.2:12]
// pattern on the floor
floor_pattern = "concentric_ripples"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the floor pattern is applied
floor_mode = "solid"; // [solid, through_cut, recessed]

/* [Mounting] */
// how it mounts: plates snap into a solid zone of the back wall (none = stands on a desk)
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, fin, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:2]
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
// maker's sizes [width, thickness, height] of the closed case standing with its lid up
function preset_size(n) =
    n == "Soundcore P31i" ? [57.5, 29.3, 57.5] : n == "AirPods Pro 2" ? [60.6, 21.7, 45.2] :
    n == "AirPods 4" ? [50.1, 21.2, 46.2] : n == "AirPods 2" ? [44.3, 21.3, 53.5] :
    n == "Galaxy Buds2 Pro / FE" ? [50.1, 27.7, 50.2] : n == "Galaxy Buds3 Pro" ? [58.9, 24.4, 48.7] :
    n == "Sony WF-1000XM5" ? [64.6, 26.5, 40.0] : n == "Bose QC Ultra Earbuds" ? [59.4, 26.7, 66.3] :
    n == "Pixel Buds Pro 2" ? [65.0, 25.0, 49.9] : n == "Nothing Ear" ? [55.5, 22.0, 55.5] : custom_size;
cs = preset_size(preset);
item = pose == "flat" ? [cs[0], cs[2], cs[1]] : pose == "side" ? [cs[2], cs[1], cs[0]] : cs;   // [x, y, z] as it sits
inner = [item[0] + 2*clearance, item[1] + 2*clearance];
size = inner + [2*wall_t, 2*wall_t];
height = ft + max(6, item[2]*hold);              // rim height at the front corners
split = corner_fill == "solid";
cr = min(corner_r, min(size)/2 - 0.5);
round_fn = max(3, ceil(cr*PI/2/4));

// ---------- outline and rim ----------
runs = shell_rect_runs(size, corners, cr, round_fn, 1);
run_edges = shell_runs_edges(runs);
pts = container_box_pts(runs, split);                 // one loop with its seam in the back left corner, or separate sides
grip_w = min(grip_width, (size[0] - 2*cr)/1.6);        // width at half depth; the shoulders need room on the straight front
dip = grip ? shell_rim_dip_depth(min(grip_depth, height - ft - 2), grip_w) : 0;
rim = function(p) shell_rim_height(p, size, height, [0, rise_back]) - shell_rim_dip(p, size, dip, grip_w, 0, "front", wall_t + 4);
h_ref = height + rise_back;

// ---------- patterns ----------
k_auto = max(0.35, min(0.8, min(size[0], height)/70));      // automatic pattern size: a few cells across the smaller wall dimension
function spec_for(name, ang=0) = pattern_sized(name, k_auto, wall_cell, wall_strut, ang, wall_seed, strut_min=1,
    opts=name == "concentric_ripples" ? [["spokes", 6]] : name == "voronoi" ? [["round", 0.6]] : name == "sandy" ? pattern_sandy_opts(sandy_holes, sandy_hole_min, sandy_hole_max, sandy_cavities, sandy_cavity_size, sandy_pores, sandy_rough, sandy_basins, sandy_depth_min, sandy_grain, sandy_grain_size, sandy_steps) :
         name == "cube_rosette" ? [["cubes", cube_density]] : name == "fluted" ? [["style", flute_style], ["orient", flute_orient]] : []);
wall_spec = spec_for(wall_pattern, wall_angle);
floor_spec = spec_for(floor_pattern);
wmode = container_safe_mode(wall_mode, wall_spec);
fmode = container_safe_mode(floor_mode, floor_spec);

// ---------- cable opening ----------
under = container_face(attach_type, m_face) == "bottom" && attach_type != "none";     // the mounting zone is in the floor
behind = attach_type != "none" && !under;                 // the mounting zone is in the back wall
has_cable = cable != "none" && !(under && cable_on == "floor") && !(behind && cable_on == "back");
cable_note = cable == "none" || has_cable ? "" :
    under ? "cable opening left out: the floor holds the mounting zone; put the opening in a wall"
          : "cable opening left out: the back wall holds the mounting zone; put the opening in the floor or a side wall";
fit = cable == "dock" ? 0.15 : 1.0;                   // play round the plug: a dock grips it
hole = [plug_size[0] + 2*fit, plug_size[1] + 2*fit];
on_floor = cable_on == "floor";
// centre of the opening: on the floor in plan, on a wall as the plan point of the wall plus a height
wall_pt = cable_on == "back" ? [cable_x, size[1]/2] : cable_on == "front" ? [cable_x, -size[1]/2] :
          cable_on == "left" ? [-size[0]/2, cable_x] : [size[0]/2, cable_x];
cable_z = ft + hole[1]/2 + max(0, cable_y);      // height of a wall opening's centre
assert(!has_cable || on_floor || cable_z + hole[1]/2 < height - (cable_on == "front" ? dip : 0) + (cable_slot ? 100 : -1),
       "cable opening: too high for this wall; lower cable_y or use the slot");

// ---------- mounting ----------
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, fin_len=fin_len, fin_w=fin_w, fin_t=fin_t, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
mount = container_mount(pts, attach_type, attach_size, attach_count, rim, wall_t, [base_band + ft, rim_band], ft, m_face, mount_margin);   // solid zone + sockets in the back wall (fin: in the floor)
has_att = !is_undef(mount);
mount_note = container_mount_note(mount, attach_type, attach_size, attach_count, m_face);    // "" or what had to be reduced / left out

// tables read by the tools
parts = [
  ["holder", "Earbuds holder", "PETG", [0,0,0], COL_GREY_DARK],
  each container_attach_rows(attach_type, mount, attach_joint, opts=a_opts),
  ["hw_case", "Charging case (reference)", "your earbuds", [0,0,40], COL_WHITE]
];
checks = concat([["hw_case", "holder", ">=", 0]], has_att ? [["attach", "holder", "clear"]] : []);
report = [["case width", cs[0]], ["case thickness", cs[1]], ["case height", cs[2]], ["outer width", size[0]], ["outer depth", size[1]],
          ["rim height", height], ["grip cut-out depth", dip], ["case stands out above the rim", item[2] + ft - height],
          ["wall pattern cut as asked", wmode == wall_mode ? 1 : 0],
          ["mounting plates fitted", container_mount_count(mount)], ["mounting as asked", mount_note == "" ? 1 : 0]];

// ---------- how to print it: docs/printing.md (calculated starting values) ----------
// the sockets' ceilings [corner, size]: 30 mm bridges and more with the snap lip on them, too long for PETG
mount_w = has_att ? attach_dims(mount[1])[0] : 0; mount_l = has_att ? attach_dims(mount[1])[1] : 0;
socket_tops = !has_att ? [] : [for (x=mount[2]) mount[16] == "back"
    ? [[mount[3][0] + x - mount_w/2, mount[3][1] + mount[8] - attach_depth(), container_mount_z(mount) + mount_l/2 - 1], [mount_w, attach_depth(), 1.5]]
    : [[mount[3][0] + x - mount_w/2 + 1, attach_y(mount[3][1]) - mount_l/2 + 1, attach_depth() - 1], [mount_w - 2, mount_l - 2, 1.5]]];
// the solid mounting zone [corner, size], through the wall and its pad or through the floor
mount_box = !has_att ? [] : let(x0 = mount[3][0] + mount[11] - mount[5]/2) mount[16] == "back"
    ? [[x0, mount[3][1] - 2*wall_t, mount[4]], [mount[5], 2*wall_t + mount[8] + 1, mount[6]]]
    : [[x0, attach_y(mount[3][1]) - mount[6]/2, 0], [mount[5], mount[6], ft]];
// widest flat top of a wall opening: at most a cell less its rib
open_top = let(f = pattern_features(wall_spec)) max(f[1], (is_list(wall_spec[1]) ? wall_spec[1][0] : wall_spec[1]) - f[0]);
wide_open = (wmode == "through_cut" || wmode == "open_lattice") && open_top > 25;      // only with a large wall_cell
print_settings = [
  // upright, no supports: the pattern's bridges and the cable openings are short; the default 3 loops make walls up to
  // 2.6 mm solid. But the sockets' ceilings (the boxes below), or every overhang where a large wall_cell leaves wide window
  // tops. Snug columns stay inside the opening, where they pull out again
  if (has_att || wide_open) ["holder", "enable_support=1", str("support_type=normal(", wide_open ? "auto" : "manual", ")"), "support_style=snug", "support_top_z_distance=0.2"],
  for (b=socket_tops) ["holder", "enforce", b[0], b[1]],                                         // comes out through the open socket
  if (has_att) ["holder", "modify", mount_box[0], mount_box[1], "wall_loops=6"],                 // the sockets carry the whole load
  if (has_cable && cable == "dock" && on_floor)                                                  // takes the push and pull of plugging in
      ["holder", "modify", [cable_x - hole[0]/2 - 4, cable_y - hole[1]/2 - 4, 0], [hole[0] + 8, hole[1] + 8, ft], "wall_loops=6"],
  if (h_ref > 3*size[1]) ["holder", "brim_type=outer_only", "brim_width=5"],                     // a high back on a slim foot
  each attach_print(has_att ? attach_type : "none", attach_joint, a_opts, COL_GREY_DARK)         // hidden behind the holder: its filament, its plate
];

// ---------- 2D shapes ----------
module slot_2d(w, h) { hull() for (s=[-1, 1]) translate([s*max(0, w - h)/2, 0]) circle(d=min(w, h), $fn=32); }
// the opening in the floor (plan), with its slot running to the back edge
module floor_hole_2d() {
    translate([cable_x, cable_y]) slot_2d(hole[0], hole[1]);                       // under the case, which sits against the front
    if (cable_slot) translate([cable_x - (cable_d + 1)/2, cable_y]) square([cable_d + 1, size[1]]);
}
// openings in the walls, in the loop's unrolled frame
module wall_holes_2d() {
    if (!on_floor) translate([container_u(pts, wall_pt), container_v(cable_z, h_ref)]) {
        slot_2d(hole[0], hole[1]);
        if (cable_slot) translate([-(cable_d + 1)/2, 0]) square([cable_d + 1, h_ref]);            // up to the rim
    }
    // the floor slot leaves through the foot of the back wall
    if (on_floor && cable_slot) translate([container_u(pts, [cable_x, size[1]/2]) - (cable_d + 1)/2, container_v(-1, h_ref)])
        square([cable_d + 1, ft + 1]);
}

// ---------- solids ----------
module holder() {
    relief = wmode == "overlay" ? min(wall_relief, 0.4) : wall_relief;
    if (has_cable && on_floor) container_floor(pts, ft, floor_spec, fmode, wall_t + 2, 0.5) floor_hole_2d();
    else container_floor(pts, ft, floor_spec, fmode, wall_t + 2, 0.5, mount=mount);
    if (has_cable && (!on_floor || cable_slot))
        container_walls(pts, wall_t, h_ref, rim, wall_spec, wmode, [base_band + ft, rim_band], relief, wall_relief, split ? run_edges : undef, 2.5, mount=mount, anchor=[0, -size[1]/2]) wall_holes_2d();
    else container_walls(pts, wall_t, h_ref, rim, wall_spec, wmode, [base_band + ft, rim_band], relief, wall_relief, split ? run_edges : undef, 2.5, mount=mount, anchor=[0, -size[1]/2]);
}
// the charging case as a block, to check the fit
module case_ref() {
    r = min(item[0], item[1])*0.4;                    // cases are well rounded
    translate([0, 0, ft + item[2]/2]) hull() for (sx=[-1, 1], sy=[-1, 1]) translate([sx*(item[0]/2 - r), sy*(item[1]/2 - r), 0]) cylinder(r=r, h=item[2], center=true);
}

// ---------- assembly ----------
attach_note(mount_note);
attach_note(cable_note);
pick("holder") holder();
container_attach(part, mount, a_opts, 0, h_ref, attach_joint);
pick("hw_case") case_ref();
