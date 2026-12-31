// custombox.scad with its library inlined into one file (tools/flatten_scad.py); do not edit:
// change projects/custombox/custombox.scad and lib/ in https://github.com/tamaygz/tg_3d_modelling and regenerate.
// Licence: CC BY-NC-SA 4.0 (see LICENSE in the repository).
// Custom box: a fully configurable container, from square and modern to round and flowing
// Walls, floor and lid each take any pattern from lib/patterns.scad; the outline, the corners, the rim (slopes and
// waves) and the mounting are all settings. Built with lib/shell.scad, lib/patterns.scad and lib/attach.scad.

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Size] */
// how the size is given: outer = width and depth below; compartments = the inside size of one compartment
// (compart_w x compart_d) times the grid (compart_rows x compart_cols), walls and dividers are added to it
size_from = "outer"; // [outer, compartments]
// outer width (x, left to right) in mm
width = 120; // [30:1:1000]
// outer depth (y, front to back) in mm
depth = 90; // [30:1:1000]
// height of the rim (mm) before slopes, waves and notches
height = 60; // [15:1:500]
// inside width of one compartment (x, mm), used when size_from = compartments
compart_w = 60; // [5:0.5:500]
// inside depth of one compartment (y, mm), used when size_from = compartments
compart_d = 60; // [5:0.5:500]
// your printer's bed size (mm): a larger box gets a warning (0 = no check)
bed_size = 256; // [0:1:1000]

/* [Outline] */
// box = straight sides with the corners below; ellipse and squircle = round, flowing outlines
shape = "box"; // [box, ellipse, squircle]
// corners of the box shape
corners = "round"; // [round, chamfer, square]
// corner radius / chamfer size (mm)
corner_r = 16; // [1:0.5:100]
// squircle: 2 = ellipse, 4 = soft box, 8 = nearly square
squareness = 4; // [2:0.5:10]
// waves in the outline itself: how far the walls swing in and out (0 = straight walls)
side_wave = 0; // [0:0.25:10]
// number of those waves round the box
side_wave_count = 8; // [2:1:40]

/* [Rim: slopes and waves] */
// raise (+) or lower (-) the front wall's rim (mm). Each wall's raise slopes back to 0 at the opposite wall, and they add up: back 20 + right 10 = the back right corner 30 mm higher
rise_front = 0; // [-500:1:500]
// raise (+) or lower (-) the back wall's rim (mm)
rise_back = 0; // [-500:1:500]
// raise (+) or lower (-) the left wall's rim (mm)
rise_left = 0; // [-500:1:500]
// raise (+) or lower (-) the right wall's rim (mm)
rise_right = 0; // [-500:1:500]
// rim waves along the front and back: amplitude = how far the rim rises and falls (mm; 0 = no waves)
rim_wave_x_amp = 0; // [0:0.5:40]
// number of those waves across the width (any amplitude above 0 is needed to see them)
rim_wave_x_count = 1; // [0.5:0.5:8]
// rim waves along the left and right sides: amplitude (mm; 0 = no waves)
rim_wave_y_amp = 0; // [0:0.5:40]
// number of those waves across the depth
rim_wave_y_count = 1; // [0.5:0.5:8]
// shifts the waves (degrees; 180 turns crests into troughs)
rim_wave_phase = 0; // [0:15:345]

/* [Rim: notches] */
// notch (dip) in the front wall's rim, e.g. a grip or a pouring lip: depth (mm; 0 = none)
notch_front = 0; // [0:1:500]
// front notch: width at half its depth (mm)
notch_front_w = 40; // [10:1:1000]
// notch in the back wall's rim: depth (mm; 0 = none)
notch_back = 0; // [0:1:500]
// back notch: width at half its depth (mm)
notch_back_w = 40; // [10:1:1000]
// notch in the left wall's rim: depth (mm; 0 = none)
notch_left = 0; // [0:1:500]
// left notch: width at half its depth (mm)
notch_left_w = 40; // [10:1:1000]
// notch in the right wall's rim: depth (mm; 0 = none)
notch_right = 0; // [0:1:500]
// right notch: width at half its depth (mm)
notch_right_w = 40; // [10:1:1000]

/* [Compartments] */
// rows of compartments (front to back) in the plain grid
compart_rows = 1; // [1:1:12]
// columns of compartments (left to right) in the plain grid
compart_cols = 1; // [1:1:12]
// your own layout instead of the grid: one group per row, the sizes of its compartments in %, groups separated
// by "/". "33,33,33 / 50,50 / 100" = three equal compartments in the front row, two in the middle, one at the back
compart_layout = "";
// the rows' own depths in % from front to back, e.g. "50, 25, 25" (empty = equal)
compart_sizes = "";
// rows = groups are rows split left to right; columns = groups are columns (left to right) split front to back
compart_order = "rows"; // [rows, columns]
// divider thickness (mm; 0 = same as the walls)
divider_t = 0; // [0:0.2:8]
// how much lower than the rim the dividers are (mm; 0 = as high as the rim)
divider_drop = 0; // [0:0.5:500]
// finger notch in the middle of every divider: depth (mm; 0 = none)
divider_notch = 0; // [0:1:100]
// divider finger notch: width at half its depth (mm)
divider_notch_w = 30; // [10:1:120]
// divider pattern: match = like the walls they run along (front / back for dividers along x, the sides for
// dividers along y), solid = no pattern, or a pattern of their own
divider_pattern = "match"; // [match, solid, hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the divider pattern is applied (match = like those walls)
divider_mode = "match"; // [match, solid, through_cut, open_lattice, raised, recessed, overlay]

/* [Walls] */
// build the front wall (off = open front, like a drawer or a shelf bin; box shape only)
front_wall = true;
// build the back wall (off = open back; a mount on the back moves under the floor)
back_wall = true;
// build the left wall (off = open left side)
left_wall = true;
// build the right wall (off = open right side)
right_wall = true;
// slope the rim down towards the open side(s): how much lower it gets at the open edge (mm; 0 = no slope)
open_drop = 0; // [0:1:500]
// where the slope starts: its length from the open edge (mm; 0 = right from the opposite wall)
open_slope_len = 0; // [0:1:1000]
// shape of the slope: straight, concave (a scooped bin: falls quickly, levels out at the edge), convex (stays high,
// rounds down at the edge), s_curve (level at both ends). Waves, raises and notches of the rim add to it
open_slope_style = "concave"; // [straight, concave, convex, s_curve]
// wall thickness (woven open lattice: total height of the weave)
wall_t = 2.4; // [1.2:0.2:8]
// pattern on the walls
wall_pattern = "hex_honeycomb"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the pattern is applied
wall_mode = "through_cut"; // [solid, through_cut, open_lattice, raised, recessed, overlay]
// pattern repeat size in mm (0 = the pattern's default)
wall_cell = 0; // [0:0.5:60]
// rib / strip / line width in mm (0 = the pattern's default)
wall_strut = 0; // [0:0.1:12]
// rotation of the pattern (degrees)
wall_angle = 0; // [-90:5:90]
// seed for Voronoi, sandy and Truchet
wall_seed = 1; // [1:1:999]
// relief height (raised), engraving depth (recessed), lining thickness (overlay)
wall_relief = 0.8; // [0.2:0.1:3]
// plain band under the rim (mm)
rim_band = 4; // [0:0.5:30]
// plain band above the floor (mm)
base_band = 4; // [0:0.5:30]
// corners: pattern = the pattern runs round the corners; solid = plain corners, every wall is its own panel
corner_fill = "pattern"; // [pattern, solid]
// plain strip at both ends of each wall panel (solid corners) (mm)
post_w = 3; // [0:0.5:20]
// adjust the pattern slightly so it closes round the box without a seam (pattern corners only): cell size for
// lattices, wavelength for waves, and Voronoi / Truchet are made to repeat after one round
fit_cells = true;
// pattern on the front wall (box shape with solid corners; same = like the other walls)
front_pattern = "same"; // [same, hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the front pattern is applied
front_mode = "raised"; // [solid, through_cut, open_lattice, raised, recessed, overlay]
// pattern on the back wall (box shape with solid corners; same = like the other walls)
back_pattern = "same"; // [same, hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the back pattern is applied
back_mode = "solid"; // [solid, through_cut, open_lattice, raised, recessed, overlay]

/* [Floor] */
// floor thickness = strength (mm)
floor_t = 2; // [0.8:0.2:8]
// pattern on the floor
floor_pattern = "concentric_ripples"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the floor pattern is applied
floor_mode = "solid"; // [solid, through_cut, open_lattice, raised, recessed, overlay]
// floor pattern repeat size in mm (0 = the pattern's default)
floor_cell = 0; // [0:0.5:60]
// floor rib width in mm (0 = the pattern's default)
floor_strut = 0; // [0:0.1:12]
// rotation of the floor pattern (degrees)
floor_angle = 0; // [-90:5:90]
// relief height / engraving depth on the floor
floor_relief = 0.6; // [0.2:0.1:3]
// plain margin between the walls and the floor pattern
floor_margin = 3; // [0:0.5:30]

/* [Lid] */
// inset = a lid that drops into the box onto a ledge (flat rims only)
lid = "none"; // [none, inset]
// lid thickness (mm)
lid_t = 2; // [1:0.2:6]
// pattern on the lid
lid_pattern = "girih_star_cross"; // [hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the lid pattern is applied
lid_mode = "recessed"; // [solid, through_cut, open_lattice, raised, recessed, overlay]
// lid pattern repeat size in mm (0 = default)
lid_cell = 0; // [0:0.5:60]
// lid rib width in mm (0 = default)
lid_strut = 0; // [0:0.1:12]
// how to lift the lid
lid_grip = "hole"; // [none, hole, knob]
// how far the lid sits below the rim (mm)
lid_drop = 1; // [0:0.5:20]
// lid play in the box per side (mm)
lid_clearance = 0.3; // [0.1:0.05:1]

/* [Stacking] */
// stack boxes of the same outline on each other: foot = the bottom steps in and drops into the box below (outer
// size unchanged), collar = a low collar round the rim holds the flat bottom of the box above, pegs = pegs on
// corner posts go into sockets under the box above. Needs a flat rim (no slopes, waves or notches)
stack = "none"; // [none, foot, collar, pegs]
// foot: how tall the stepped-in foot is (it reaches about this far into the box below); collar: its height above the rim (mm)
stack_h = 5; // [3:0.5:20]
// play between two stacked boxes, per side (mm)
stack_clearance = 0.3; // [0.1:0.05:1]
// collar: wall thickness of the collar (mm)
collar_t = 1.6; // [1:0.2:4]
// pegs: peg diameter (mm)
peg_d = 5; // [3:0.5:10]
// pegs: how far the pegs stand up from the rim (mm)
peg_h = 4; // [2:0.5:10]
// pegs: 4 = every corner, 2 = two opposite corners
stack_pegs = 4; // [2, 4]
// draw this many more boxes stacked on top in the preview (assembly only, not a part to print)
stack_show = 0; // [0:1:3]

/* [Label] */
// slide-in label plate: the wall that gets the holder (none = no label). The plate slides in from the top
label_wall = "none"; // [none, front, back, left, right]
// height on that wall: bottom, center or top (the offset below moves it from there)
label_pos = "top"; // [bottom, center, top]
// move the label up (+) or down (-) from that position (mm)
label_offset = 0; // [-500:0.5:500]
// move the label along the wall: + = right as seen from outside (mm; one label only)
label_shift = 0; // [-500:0.5:500]
// text on the plate (several labels: one text each, separated by ";")
label_text = "SCREWS";
// text size in points (sets the plate height: one line of text plus the lips and a margin)
label_pt = 24; // [6:1:200]
// plate width (mm; 0 = as wide as the text and icon need)
label_width = 0; // [0:1:1000]
// number of labels side by side along the wall, e.g. one per compartment
label_count = 1; // [1:1:12]
// font of the text
label_font = "sans bold"; // [serif, serif bold, sans, sans bold, book serif bold, round sans bold]
// icon at one end of the plate: none, left or right (text and icon are separate objects on the plate, e.g. in another colour)
label_icon_side = "none"; // [none, left, right]
// the icon (category/name)
label_icon = "screws/screw-flat-top"; // [none, tools/wrench, tools/hammer, tools/screwdriver, tools/pliers, tools/hammer-wrench, tools/tools, tools/toolbox, tools/hand-saw, tools/saw-blade, tools/axe, tools/tape-measure, tools/ruler, tools/ruler-square-compass, tools/knife, diy/brush, diy/format-paint, diy/spray, diy/pencil, diy/scissors-cutting, diy/paperclip, diy/pin, diy/magnet, diy/shovel, diy/bucket, diy/layers, diy/shape, diy/flower, diy/sprout, electronics/chip, electronics/memory, electronics/integrated-circuit-chip, electronics/resistor, electronics/fuse, electronics/led-on, electronics/led-strip-variant, electronics/electric-switch, electronics/battery, electronics/battery-charging, electronics/power-plug, electronics/lightning-bolt, electronics/sine-wave, electronics/soldering-iron, electronics/cable-data, electronics/sd, electronics/micro-sd, electronics/antenna, electronics/wifi, electronics/bluetooth, electronics/fan, electronics/speaker, electronics/thermometer, electronics/gauge, arduino/developer-board, arduino/expansion-card, arduino/led-outline, arduino/usb, arduino/usb-port, 3dprint/printer-3d, 3dprint/printer-3d-nozzle, 3dprint/cube-outline, 3dprint/cube, 3dprint/layers-triple, 3dprint/hexagon-multiple, screws/screw-flat-top, screws/screw-round-top, screws/screw-lag, screws/screw-machine-flat-top, screws/screw-machine-round-top, screws/bolt, screws/nut, screws/nail, general/home, general/tag, general/star, general/heart, general/flag, general/key, general/lock, general/lightbulb, general/gift, general/map-marker, general/clock, general/timer, general/book-open-variant, general/camera, general/headphones, general/glasses, general/paw, general/archive, general/package-variant-closed, general/grid, general/dots-grid, general/puzzle, general/music-note, general/gamepad-variant, household/silverware-fork-knife, household/coffee, household/cup, household/pot-steam, household/spray-bottle, household/broom, household/bucket-outline, household/washing-machine, household/tshirt-crew, household/toothbrush, household/pill, household/bandage, household/medical-bag, household/needle, household/water, household/candle, household/lamp, household/lightbulb-on, household/bottle-tonic, screws/washer]
// plate thickness (mm)
label_t = 1.6; // [1:0.2:4]
// height of the raised text and icon (mm)
label_relief = 0.6; // [0.2:0.1:2]
// play of the plate in its holder, per side (mm)
label_clearance = 0.3; // [0.1:0.05:1]

/* [Mounting] */
// mount the box: snap-in plates in a solid zone of the back wall (on a curved back: a pad with a flat face) or under the floor (see
// mount_face); fin = a blade under the floor (any shape); none = free-standing
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, flat, roof, slide, fin, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:4]
// where the mounting sockets go: auto = the back wall (the fin: under the floor), back = the back wall,
// floor = under the floor (the holder then hangs from or stands on its plate)
mount_face = "auto"; // [auto, back, floor]
// solid wall around the sockets (mm); its corners are rounded by the same, and it grows on to the pattern ribs
mount_margin = 4; // [1:0.5:30]
// ball joint between the box and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the box along it) or vertically (drop it onto the track)
slide_axis = "horizontal"; // [horizontal, vertical]
// fin: a blade under the box that anchors it, e.g. between two sofa cushions: how far down it reaches (mm)
fin_len = 120; // [30:5:250]
// fin: width of the blade (mm)
fin_w = 80; // [30:5:240]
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
// weaves: strand cross-section
strand_style = "flat"; // [flat, rounded]
// Voronoi: corner radius of the cells
voronoi_round = 0.8; // [0:0.1:4]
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
// honeycomb: corners or flats pointing up
hex_orient = "pointy"; // [pointy, flat]
// cube rosette: one hexagon in three a cube (sparse), two in three (dense), all (tumbling blocks) or none
cube_density = "sparse"; // [sparse, dense, all, none]
// fluted: convex half-round ribs (reeded), concave grooves (fluted) or flat ribs
flute_style = "reeded"; // [reeded, fluted, ribbed]
// fluted: ribs upright (vertical) or lying (horizontal)
flute_orient = "vertical"; // [vertical, horizontal]
// flowing waves: wave height (mm)
wave_amplitude = 3; // [0:0.5:20]
// flowing waves: wavelength (mm)
wave_length = 30; // [8:1:120]
// ripples: radial bars tying the rings together (needed for cut-through and open lattice)
ripple_spokes = 6; // [0:1:16]
// smallest printable rib (mm; 0 = no check)
min_strut = 0.8; // [0:0.1:3]
// smallest printable opening (mm; 0 = no check)
min_opening = 1; // [0:0.1:5]
// curved walls are built from flat facets this long (mm; smaller = smoother and slower)
facet = 6; // [2:0.5:20]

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


// ----------------------- lib/fonts_metrics.scad -----------------------
// GENERATED by tools/font_metrics.py: do not edit.
// [font name, OpenSCAD units per em at size=1, cap height at size=1 (OpenSCAD units), characters, advances in em]
FONT_METRICS = [
  ["Liberation Serif", 1.35633, 0.90937, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~", [0.25, 0.33302, 0.4082, 0.5, 0.5, 0.83302, 0.77783, 0.18017, 0.33302, 0.33302, 0.5, 0.56397, 0.25, 0.33302, 0.25, 0.27783, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.27783, 0.27783, 0.56397, 0.56397, 0.56397, 0.44384, 0.92091, 0.72217, 0.667, 0.667, 0.72217, 0.61084, 0.55616, 0.72217, 0.72217, 0.33302, 0.38916, 0.72217, 0.61084, 0.88916, 0.72217, 0.72217, 0.55616, 0.72217, 0.667, 0.55616, 0.61084, 0.72217, 0.72217, 0.94384, 0.72217, 0.72217, 0.61084, 0.33302, 0.27783, 0.33302, 0.46923, 0.5, 0.33302, 0.44384, 0.5, 0.44384, 0.5, 0.44384, 0.33302, 0.5, 0.5, 0.27783, 0.27783, 0.5, 0.27783, 0.77783, 0.5, 0.5, 0.5, 0.5, 0.33302, 0.38916, 0.27783, 0.5, 0.5, 0.72217, 0.5, 0.5, 0.44384, 0.47998, 0.2002, 0.47998, 0.54102]],
  ["Liberation Serif:style=Bold", 1.35634, 0.90937, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~", [0.25, 0.33302, 0.55517, 0.5, 0.5, 1.0, 0.83302, 0.27783, 0.33302, 0.33302, 0.5, 0.56983, 0.25, 0.33302, 0.25, 0.27783, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.33302, 0.33302, 0.56983, 0.56983, 0.56983, 0.5, 0.93017, 0.72217, 0.667, 0.72217, 0.72217, 0.667, 0.61084, 0.77783, 0.77783, 0.38916, 0.5, 0.77783, 0.667, 0.94384, 0.72217, 0.77783, 0.61084, 0.77783, 0.72217, 0.55616, 0.667, 0.72217, 0.72217, 1.0, 0.72217, 0.72217, 0.667, 0.33302, 0.27783, 0.33302, 0.58106, 0.5, 0.33302, 0.5, 0.55616, 0.44384, 0.55616, 0.44384, 0.33302, 0.5, 0.55616, 0.27783, 0.33302, 0.55616, 0.27783, 0.83302, 0.55616, 0.5, 0.55616, 0.55616, 0.44384, 0.38916, 0.33302, 0.55616, 0.5, 0.72217, 0.5, 0.5, 0.44384, 0.39405, 0.22022, 0.39405, 0.52002]],
  ["Liberation Sans", 1.35633, 0.95548, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~", [0.27783, 0.27783, 0.35498, 0.55616, 0.55616, 0.88916, 0.667, 0.19092, 0.33302, 0.33302, 0.38916, 0.58398, 0.27783, 0.33302, 0.27783, 0.27783, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.27783, 0.27783, 0.58398, 0.58398, 0.58398, 0.55616, 1.01514, 0.667, 0.667, 0.72217, 0.72217, 0.667, 0.61084, 0.77783, 0.72217, 0.27783, 0.5, 0.667, 0.55616, 0.83302, 0.72217, 0.77783, 0.667, 0.77783, 0.72217, 0.667, 0.61084, 0.72217, 0.667, 0.94384, 0.667, 0.667, 0.61084, 0.27783, 0.27783, 0.27783, 0.46923, 0.55616, 0.33302, 0.55616, 0.55616, 0.5, 0.55616, 0.55616, 0.27783, 0.55616, 0.55616, 0.22217, 0.22217, 0.5, 0.22217, 0.83302, 0.55616, 0.55616, 0.55616, 0.55616, 0.33302, 0.5, 0.27783, 0.55616, 0.5, 0.72217, 0.5, 0.5, 0.5, 0.33398, 0.25977, 0.33398, 0.58398]],
  ["Liberation Sans:style=Bold", 1.35633, 0.95548, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~", [0.27783, 0.33302, 0.47413, 0.55616, 0.55616, 0.88916, 0.72217, 0.2378, 0.33302, 0.33302, 0.38916, 0.58398, 0.27783, 0.33302, 0.27783, 0.27783, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.55616, 0.33302, 0.33302, 0.58398, 0.58398, 0.58398, 0.61084, 0.97509, 0.72217, 0.72217, 0.72217, 0.72217, 0.667, 0.61084, 0.77783, 0.72217, 0.27783, 0.55616, 0.72217, 0.61084, 0.83302, 0.72217, 0.77783, 0.667, 0.77783, 0.72217, 0.667, 0.61084, 0.72217, 0.667, 0.94384, 0.667, 0.667, 0.61084, 0.33302, 0.27783, 0.33302, 0.58398, 0.55616, 0.33302, 0.55616, 0.61084, 0.55616, 0.61084, 0.55616, 0.33302, 0.61084, 0.61084, 0.27783, 0.27783, 0.55616, 0.27783, 0.88916, 0.61084, 0.61084, 0.61084, 0.61084, 0.38916, 0.55616, 0.33302, 0.61084, 0.55616, 0.77783, 0.55616, 0.55616, 0.5, 0.38916, 0.27978, 0.38916, 0.58398]],
  ["Book Serif:style=Bold", 1.35634, 0.91250, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~", [0.218, 0.343, 0.471, 0.566, 0.562, 0.97, 0.751, 0.235, 0.409, 0.409, 0.459, 0.563, 0.312, 0.352, 0.312, 0.39, 0.569, 0.569, 0.569, 0.569, 0.569, 0.569, 0.569, 0.569, 0.569, 0.569, 0.312, 0.312, 0.563, 0.563, 0.563, 0.448, 0.905, 0.712, 0.686, 0.664, 0.751, 0.63, 0.608, 0.727, 0.803, 0.4, 0.409, 0.744, 0.614, 0.925, 0.746, 0.746, 0.655, 0.746, 0.728, 0.578, 0.671, 0.756, 0.703, 1.037, 0.685, 0.667, 0.599, 0.38, 0.39, 0.38, 0.563, 0.543, 0.4, 0.57, 0.643, 0.535, 0.634, 0.547, 0.381, 0.591, 0.66, 0.344, 0.325, 0.64, 0.346, 0.969, 0.662, 0.602, 0.644, 0.626, 0.497, 0.487, 0.379, 0.654, 0.584, 0.866, 0.603, 0.598, 0.506, 0.371, 0.315, 0.371, 0.563]],
  ["Lato:style=Bold", 1.35634, 1.00480, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~", [0.193, 0.3605, 0.422, 0.58, 0.58, 0.803, 0.714, 0.238, 0.3, 0.3, 0.4, 0.58, 0.225, 0.359, 0.225, 0.387, 0.58, 0.58, 0.58, 0.58, 0.58, 0.58, 0.58, 0.58, 0.58, 0.58, 0.265, 0.265, 0.58, 0.58, 0.58, 0.4205, 0.8225, 0.71, 0.6515, 0.6705, 0.7475, 0.5725, 0.5615, 0.723, 0.756, 0.314, 0.437, 0.698, 0.517, 0.93, 0.756, 0.7995, 0.625, 0.7995, 0.655, 0.5365, 0.595, 0.728, 0.71, 1.0465, 0.679, 0.6545, 0.617, 0.3, 0.3905, 0.3, 0.58, 0.394, 0.319, 0.5235, 0.57, 0.477, 0.57, 0.5345, 0.3505, 0.5175, 0.5685, 0.271, 0.269, 0.5515, 0.271, 0.842, 0.5685, 0.5685, 0.5655, 0.57, 0.4085, 0.437, 0.387, 0.5685, 0.5335, 0.791, 0.54, 0.5335, 0.4695, 0.3, 0.3, 0.3, 0.58]]
];


// ----------------------- lib/fonts.scad -----------------------
// Bundled fonts (Liberation; Book Serif Bold = Source Serif 4 Bold, hinted and renamed; Lato Bold; all SIL OFL). `use <../../lib/fonts.scad>` registers them for every OpenSCAD build.

FONT_STYLES = ["serif", "serif bold", "sans", "sans bold", "book serif bold", "round sans bold"];   // choices for a font_style parameter

// font string for text(font=...) from a style name
function font_for(style) =
    style == "serif bold" ? "Liberation Serif:style=Bold" :
    style == "sans"       ? "Liberation Sans" :
    style == "sans bold"  ? "Liberation Sans:style=Bold" :
    style == "book serif bold" ? "Book Serif:style=Bold" :   // closest open match to the Bola Vuit lettering
    style == "round sans bold" ? "Lato:style=Bold" :            // closest open match to the Bola Vuit "8"
                            "Liberation Serif";

// ---------- text metrics (OpenSCAD 2021 has no textmetrics(); tables from tools/font_metrics.py) ----------
function _fm(font) = let(i = search([font], FONT_METRICS)[0]) is_num(i) ? FONT_METRICS[i] : FONT_METRICS[0];
// OpenSCAD units per em at size 1 (the scale OpenSCAD applies to `size`)
function font_em(font) = _fm(font)[1];
// capital letter height at size 1
function font_cap(font) = _fm(font)[2];
// advance width of one character in em (0.7 for characters outside ASCII 32-126)
function font_adv(font, ch) = let(m = _fm(font), i = search(ch, m[3])[0]) is_num(i) ? m[4][i] : 0.7;
// length of a string set on a straight line: size = text size, tracking = extra space per letter (em), width = x scale
function text_len(txt, size, font, tracking=0, width=1) =
    sum([for (i=[0:1:len(txt)-1]) (font_adv(font, txt[i]) + tracking)*font_em(font)*size*width]) - tracking*font_em(font)*size*width;
// size that makes a capital letter this tall (cap height h)
function size_for_cap(h, font) = h/font_cap(font);


// ----------------------- lib/icons/icons_data.scad -----------------------
// generated by tools/make_icons.py from Pictogrammers Material Design Icons (@mdi/svg 7.4.47, Apache 2.0)
// [name, separate solids, regions]; 24 x 24 frame, y up; do not edit by hand. Use through lib/icons.scad.
function icons_table() = [
  ["tools/wrench", 1, [[[[22.7,5],[13.6,14.1],[13.752,14.536],[13.872,14.979],[13.959,15.428],[14.013,15.881],[14.034,16.337],[14.022,16.793],[13.977,17.248],[13.9,17.7],[13.79,18.147],[13.647,18.588],[13.471,19.021],[13.262,19.444],[13.021,19.855],[12.747,20.252],[12.44,20.635],[12.1,21],[11.737,21.336],[11.355,21.64],[10.957,21.91],[10.543,22.147],[10.116,22.352],[9.679,22.524],[9.232,22.664],[8.779,22.771],[8.32,22.846],[7.858,22.889],[7.395,22.9],[6.933,22.879],[6.473,22.826],[6.018,22.742],[5.569,22.626],[5.129,22.479],[4.7,22.3],[9,18],[6,15],[1.6,19.3],[1.416,18.895],[1.263,18.48],[1.141,18.057],[1.05,17.629],[0.989,17.195],[0.959,16.759],[0.96,16.322],[0.99,15.885],[1.05,15.45],[1.14,15.019],[1.259,14.593],[1.407,14.174],[1.585,13.764],[1.791,13.364],[2.026,12.976],[2.289,12.602],[2.581,12.242],[2.9,11.9],[3.265,11.56],[3.648,11.253],[4.045,10.979],[4.456,10.737],[4.879,10.529],[5.312,10.353],[5.753,10.21],[6.2,10.1],[6.652,10.023],[7.107,9.978],[7.563,9.966],[8.019,9.988],[8.472,10.041],[8.921,10.128],[9.364,10.248],[9.8,10.4],[18.9,1.3],[19.231,1.075],[19.6,1],[19.969,1.075],[20.3,1.3],[22.6,3.6],[22.883,3.945],[22.988,4.337],[22.923,4.711]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80]]]]],
  ["tools/hammer", 1, [[[[2,4.37],[13.43,15.8],[12.72,16.5],[14.14,17.93],[12,20.11],[12.343,20.405],[12.715,20.641],[13.107,20.818],[13.515,20.936],[13.933,20.995],[14.352,20.995],[14.768,20.936],[15.175,20.818],[15.564,20.641],[15.932,20.405],[16.27,20.11],[19.87,16.5],[18.45,15.09],[21.29,15.09],[22,14.38],[18.45,10.79],[17.74,11.5],[17.74,14.38],[16.27,12.96],[15.56,13.67],[4.13,2.24]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25]]]]],
  ["tools/screwdriver", 1, [[[[18,22.17],[17.626,22.137],[17.261,22.034],[16.913,21.854],[16.59,21.59],[16.232,21.232],[15.851,20.851],[15.448,20.448],[15.029,20.029],[14.595,19.595],[14.15,19.15],[13.697,18.697],[13.24,18.24],[12.782,17.782],[12.326,17.326],[11.876,16.876],[11.435,16.435],[11.006,16.006],[10.592,15.592],[10.197,15.197],[9.824,14.824],[9.476,14.476],[9.157,14.157],[8.87,13.87],[8.618,13.618],[8.404,13.404],[8.232,13.232],[8.105,13.105],[8.027,13.027],[8,13],[9.5,11.5],[6,8],[4,8],[2,4],[4,2],[8,4],[8,6],[11.5,9.5],[13,8],[13.027,8.027],[13.105,8.105],[13.232,8.232],[13.404,8.404],[13.618,8.618],[13.87,8.87],[14.157,9.157],[14.476,9.476],[14.824,9.824],[15.197,10.197],[15.592,10.592],[16.006,11.006],[16.435,11.435],[16.876,11.876],[17.326,12.326],[17.782,12.782],[18.24,13.24],[18.697,13.697],[19.15,14.15],[19.595,14.595],[20.029,15.029],[20.448,15.448],[20.851,15.851],[21.232,16.232],[21.59,16.59],[21.826,16.992],[21.998,17.411],[22.096,17.836],[22.113,18.259],[22.04,18.669],[21.868,19.056],[21.59,19.41],[19.41,21.59],[19.087,21.854],[18.739,22.034],[18.374,22.137],[18,20],[20,18],[13,11],[11,13]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74],[75,76,77,78]]]]],
  ["tools/pliers", 3, [[[[10.4,18.5],[7.6,21.3],[4.1,22],[3.6,21.5],[5.9,19.2],[6.273,19.236],[6.638,19.188],[6.983,19.045],[7.3,18.8],[7.55,18.478],[7.7,18.122],[7.75,17.75],[7.7,17.378],[7.55,17.022],[7.3,16.7],[6.978,16.45],[6.622,16.3],[6.25,16.25],[5.878,16.3],[5.522,16.45],[5.2,16.7],[4.955,17.033],[4.812,17.413],[4.764,17.811],[4.8,18.2],[2.5,20.4],[2,19.9],[2.7,16.4],[5.5,13.6],[6.9,10.8],[8.8,12.7],[7.8,14.5],[9.4,16.1],[11.3,15.2],[13.2,17.1]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34]]],[[[9.4,11.8],[9.434,11.754],[9.534,11.622],[9.692,11.413],[9.905,11.136],[10.166,10.801],[10.471,10.415],[10.812,9.988],[11.187,9.528],[11.587,9.046],[12.009,8.549],[12.447,8.047],[12.895,7.549],[13.348,7.064],[13.8,6.6],[14.185,6.232],[14.567,5.897],[14.941,5.592],[15.306,5.314],[15.656,5.058],[15.988,4.821],[16.3,4.6],[16.605,4.352],[16.832,4.048],[16.974,3.705],[17.028,3.342],[16.987,2.975],[16.846,2.622],[16.6,2.3],[16.252,2.042],[15.837,1.887],[15.405,1.864],[15,2],[14.719,2.148],[14.411,2.326],[14.078,2.533],[13.723,2.77],[13.348,3.037],[12.956,3.333],[12.549,3.659],[12.129,4.015],[11.7,4.4],[11.248,4.864],[10.795,5.349],[10.347,5.847],[9.909,6.349],[9.487,6.846],[9.087,7.328],[8.713,7.788],[8.371,8.215],[8.066,8.601],[7.805,8.936],[7.592,9.213],[7.434,9.422],[7.334,9.554],[7.3,9.6]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55]]],[[[12.2,14.6],[12.246,14.566],[12.378,14.466],[12.587,14.308],[12.864,14.095],[13.199,13.834],[13.585,13.529],[14.012,13.188],[14.472,12.813],[14.954,12.413],[15.451,11.991],[15.953,11.553],[16.451,11.105],[16.936,10.652],[17.4,10.2],[17.768,9.815],[18.103,9.433],[18.408,9.059],[18.686,8.694],[18.942,8.344],[19.179,8.012],[19.4,7.7],[19.648,7.395],[19.952,7.168],[20.295,7.026],[20.658,6.972],[21.025,7.013],[21.378,7.154],[21.7,7.4],[21.958,7.748],[22.113,8.163],[22.136,8.595],[22,9],[21.852,9.281],[21.674,9.589],[21.467,9.922],[21.23,10.277],[20.963,10.652],[20.667,11.044],[20.341,11.451],[19.985,11.871],[19.6,12.3],[19.136,12.752],[18.651,13.205],[18.153,13.653],[17.651,14.091],[17.154,14.513],[16.672,14.913],[16.212,15.287],[15.785,15.629],[15.399,15.934],[15.064,16.195],[14.787,16.408],[14.578,16.566],[14.446,16.666],[14.4,16.7]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55]]]]],
  ["tools/hammer-wrench", 2, [[[[17.5,13.9],[17.104,13.918],[16.716,13.979],[16.36,14.09],[4.97,2.75],[2.86,4.86],[10.27,12.26],[8.5,14.04],[7.78,13.34],[6.33,14.75],[6.33,11.89],[5.63,11.19],[2.11,14.75],[2.81,15.45],[5.62,15.45],[4.22,16.86],[7.78,20.42],[8.116,20.71],[8.48,20.942],[8.867,21.116],[9.27,21.232],[9.682,21.29],[10.098,21.29],[10.51,21.232],[10.913,21.116],[11.3,20.942],[11.664,20.71],[12,20.42],[9.89,18.26],[11.3,16.86],[10.59,16.15],[12.38,14.37],[14.2,16.25],[14.086,16.605],[14.021,16.989],[14,17.37],[14.027,17.817],[14.106,18.245],[14.235,18.653],[14.409,19.036],[14.625,19.392],[14.881,19.718],[15.173,20.011],[15.497,20.266],[15.852,20.483],[16.232,20.656],[16.636,20.784],[17.06,20.863],[17.5,20.89],[17.93,20.864],[18.335,20.785],[18.718,20.654],[19.08,20.47],[16.41,17.8],[17.91,16.3],[20.58,18.97],[20.764,18.61],[20.895,18.23],[20.974,17.82],[21,17.37],[20.973,16.934],[20.894,16.514],[20.766,16.114],[20.593,15.737],[20.378,15.386],[20.123,15.064],[19.831,14.775],[19.507,14.521],[19.153,14.306],[18.772,14.133],[18.367,14.006],[17.942,13.927]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71]]],[[[13.78,8.7],[19.78,2.7],[21.89,4.86],[15.89,10.86]],[[0,1,2,3]]]]],
  ["tools/tools", 3, [[[[21.71,3.71],[20.29,2.29],[19.966,2.075],[19.585,1.999],[19.204,2.075],[18.88,2.29],[7,14.15],[6.754,14.088],[6.505,14.042],[6.253,14.012],[6,14],[5.494,14.032],[4.997,14.129],[4.516,14.287],[4.058,14.504],[3.632,14.778],[3.244,15.104],[2.9,15.476],[2.606,15.888],[2.366,16.335],[2.185,16.808],[2.065,17.3],[2.008,17.803],[2.015,18.31],[2.086,18.811],[2.22,19.3],[4.76,16.76],[5.29,17.29],[6.71,18.71],[7.24,19.24],[4.7,21.78],[5.189,21.914],[5.69,21.985],[6.197,21.992],[6.7,21.935],[7.192,21.815],[7.665,21.634],[8.112,21.394],[8.524,21.1],[8.896,20.756],[9.222,20.368],[9.496,19.942],[9.713,19.484],[9.871,19.003],[9.968,18.506],[10,18],[9.988,17.747],[9.958,17.495],[9.912,17.246],[9.85,17],[21.71,5.12],[21.925,4.796],[22.001,4.415],[21.925,4.034]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53]]],[[[2.29,5.12],[2.075,4.796],[1.999,4.415],[2.075,4.034],[2.29,3.71],[3.71,2.29],[4.034,2.075],[4.415,1.999],[4.796,2.075],[5.12,2.29],[10.59,7.75],[7.76,10.58]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[20,22],[16,20],[16,18],[13.83,15.83],[15.83,13.83],[18,16],[20,16],[22,20]],[[0,1,2,3,4,5,6,7]]]]],
  ["tools/toolbox", 2, [[[[20,16],[17,16],[17,18],[16.947,18.457],[16.796,18.878],[16.559,19.249],[16.249,19.559],[15.878,19.796],[15.457,19.947],[15,20],[9,20],[8.543,19.947],[8.122,19.796],[7.751,19.559],[7.441,19.249],[7.204,18.878],[7.053,18.457],[7,18],[7,16],[4,16],[3.543,15.947],[3.122,15.796],[2.751,15.559],[2.441,15.249],[2.204,14.878],[2.053,14.457],[2,14],[2,10],[6,10],[6,12],[8,12],[8,10],[16,10],[16,12],[18,12],[18,10],[22,10],[22,14],[21.947,14.457],[21.796,14.878],[21.559,15.249],[21.249,15.559],[20.878,15.796],[20.457,15.947],[15,16],[9,16],[9,18],[15,18]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43],[44,45,46,47]]],[[[18,8],[16,8],[16,9],[8,9],[8,8],[6,8],[6,9],[2,9],[2,4],[22,4],[22,9],[18,9]],[[0,1,2,3,4,5,6,7,8,9,10,11]]]]],
  ["tools/hand-saw", 2, [[[[9.8,7],[5.9,12.4],[20,22],[22,19],[22,16],[19,16],[19,13],[16,13],[16,10],[13,10],[13,7]],[[0,1,2,3,4,5,6,7,8,9,10]]],[[[9.7,5.3],[9.2,2.5],[7.6,1.3],[7.198,1.092],[6.774,0.979],[6.341,0.962],[5.913,1.036],[5.504,1.202],[5.128,1.457],[4.8,1.8],[1.3,6.7],[1.092,7.102],[0.979,7.526],[0.962,7.959],[1.036,8.387],[1.202,8.796],[1.457,9.172],[1.8,9.5],[5.1,11.8],[4.6,9],[3,7.9],[6.5,3],[8.1,4.2]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18],[19,20,21,22]]]]],
  ["tools/saw-blade", 1, [[[[20,9],[19.963,8.963],[19.874,8.859],[19.765,8.7],[19.667,8.498],[19.613,8.262],[19.633,8.006],[19.76,7.741],[20.026,7.477],[20.462,7.226],[21.1,7],[18.3,4.2],[15.5,4.2],[15.448,4.2],[15.314,4.192],[15.127,4.16],[14.921,4.088],[14.725,3.962],[14.571,3.768],[14.491,3.489],[14.514,3.112],[14.674,2.62],[15,2],[11,2],[9,4],[8.963,4.037],[8.859,4.126],[8.7,4.235],[8.498,4.333],[8.262,4.387],[8.006,4.367],[7.741,4.24],[7.477,3.974],[7.226,3.538],[7,2.9],[4.2,5.7],[4.2,8.5],[4.201,8.552],[4.192,8.686],[4.159,8.873],[4.088,9.079],[3.962,9.275],[3.768,9.429],[3.489,9.509],[3.112,9.486],[2.62,9.326],[2,9],[2,13],[4,15],[4.037,15.037],[4.125,15.14],[4.232,15.297],[4.326,15.496],[4.375,15.725],[4.346,15.972],[4.206,16.225],[3.923,16.472],[3.465,16.701],[2.8,16.9],[5.6,19.8],[8.5,19.8],[8.552,19.799],[8.686,19.808],[8.873,19.84],[9.079,19.912],[9.275,20.038],[9.429,20.232],[9.509,20.511],[9.486,20.888],[9.326,21.38],[9,22],[13,22],[15,20],[15.037,19.963],[15.141,19.875],[15.3,19.768],[15.502,19.674],[15.738,19.625],[15.994,19.654],[16.259,19.794],[16.523,20.077],[16.774,20.535],[17,21.2],[19.8,18.4],[19.8,15.5],[19.8,15.448],[19.808,15.314],[19.84,15.127],[19.912,14.921],[20.038,14.725],[20.232,14.571],[20.511,14.491],[20.888,14.514],[21.38,14.674],[22,15],[22,11],[14,12],[13.932,12.518],[13.732,13],[13.414,13.414],[13,13.732],[12.518,13.932],[12,14],[11.482,13.932],[11,13.732],[10.586,13.414],[10.268,13],[10.068,12.518],[10,12],[10.068,11.482],[10.268,11],[10.586,10.586],[11,10.268],[11.482,10.068],[12,10],[12.518,10.068],[13,10.268],[13.414,10.586],[13.732,11],[13.932,11.482]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95],[96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119]]]]],
  ["tools/axe", 2, [[[[12,22],[22,16],[21.988,15.467],[21.95,14.958],[21.888,14.473],[21.802,14.011],[21.69,13.571],[21.554,13.153],[21.393,12.757],[21.207,12.382],[20.996,12.027],[20.76,11.691],[20.5,11.375],[20.215,11.077],[19.905,10.798],[19.57,10.536],[19.211,10.29],[18.826,10.062],[18.417,9.849],[17.983,9.651],[17.525,9.467],[17.041,9.298],[16.533,9.143],[16,9],[13,14],[9,18]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25]]],[[[4.11,4.16],[2.12,5.67],[9.19,15],[11,13.19]],[[0,1,2,3]]]]],
  ["tools/tape-measure", 2, [[[[9,19],[9.523,18.98],[10.043,18.922],[10.558,18.824],[11.063,18.689],[11.557,18.516],[12.037,18.307],[12.5,18.062],[12.943,17.784],[13.364,17.473],[13.761,17.131],[14.131,16.761],[14.473,16.364],[14.784,15.943],[15.062,15.5],[15.307,15.037],[15.516,14.557],[15.689,14.063],[15.824,13.558],[15.922,13.043],[15.98,12.523],[16,12],[17,12],[17,9],[16,9],[16,5],[9,5],[8.477,5.02],[7.957,5.078],[7.442,5.176],[6.937,5.311],[6.443,5.484],[5.963,5.693],[5.5,5.938],[5.057,6.216],[4.636,6.527],[4.239,6.869],[3.869,7.239],[3.527,7.636],[3.216,8.057],[2.938,8.5],[2.693,8.963],[2.484,9.443],[2.311,9.937],[2.176,10.442],[2.078,10.957],[2.02,11.477],[2,12],[2.02,12.523],[2.078,13.043],[2.176,13.558],[2.311,14.063],[2.484,14.557],[2.693,15.037],[2.938,15.5],[3.216,15.943],[3.527,16.364],[3.869,16.761],[4.239,17.131],[4.636,17.473],[5.057,17.784],[5.5,18.062],[5.963,18.307],[6.443,18.516],[6.937,18.689],[7.442,18.824],[7.957,18.922],[8.477,18.98],[9,16],[8.478,15.966],[7.965,15.864],[7.469,15.696],[7,15.464],[6.565,15.173],[6.172,14.828],[5.827,14.435],[5.536,14],[5.304,13.531],[5.136,13.035],[5.034,12.522],[5,12],[5.034,11.478],[5.136,10.965],[5.304,10.469],[5.536,10],[5.827,9.565],[6.172,9.172],[6.565,8.827],[7,8.536],[7.469,8.304],[7.965,8.136],[8.478,8.034],[9,8],[9.522,8.034],[10.035,8.136],[10.531,8.304],[11,8.536],[11.435,8.827],[11.828,9.172],[12.173,9.565],[12.464,10],[12.696,10.469],[12.864,10.965],[12.966,11.478],[13,12],[12.966,12.522],[12.864,13.035],[12.696,13.531],[12.464,14],[12.173,14.435],[11.828,14.828],[11.435,15.173],[11,15.464],[10.531,15.696],[10.035,15.864],[9.522,15.966]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67],[68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115]]],[[[17,7],[22,7],[22,5],[22,3],[20,3],[20,5],[17,5]],[[0,1,2,3,4,5,6]]]]],
  ["tools/ruler", 1, [[[[1.39,5.64],[3.16,7.4],[4.58,6],[5.64,7.05],[4.22,8.46],[5.64,9.88],[8.11,7.4],[9.17,8.46],[6.7,10.94],[8.11,12.35],[9.53,10.94],[10.59,12],[9.17,13.41],[10.59,14.83],[13.06,12.35],[14.12,13.41],[11.65,15.89],[13.06,17.3],[14.47,15.89],[15.54,16.95],[14.12,18.36],[15.54,19.78],[18,17.3],[19.07,18.36],[16.6,20.84],[18.36,22.61],[22.61,18.36],[5.64,1.39]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]]]],
  ["tools/ruler-square-compass", 5, [[[[15,17],[14.954,16.479],[14.819,15.974],[14.598,15.5],[14.298,15.072],[13.928,14.702],[13.5,14.402],[13.026,14.181],[12.521,14.046],[12,14],[11.89,13.994],[11.78,13.993],[11.67,13.994],[11.56,14],[5.8,3.17],[4,2],[4,4.12],[9.79,15],[9.474,15.423],[9.237,15.895],[9.086,16.402],[9.027,16.926],[9.06,17.454],[9.186,17.967],[9.399,18.45],[9.694,18.888],[10.062,19.268],[10.49,19.577],[10.966,19.806],[11.474,19.949],[12,20],[12,22],[12.383,21.924],[12.707,21.707],[12.924,21.383],[13,21],[13,19.82],[13.478,19.602],[13.911,19.304],[14.286,18.935],[14.59,18.506],[14.814,18.031],[14.952,17.524],[13,17],[12.866,17.5],[12.5,17.866],[12,18],[11.5,17.866],[11.134,17.5],[11,17],[11.134,16.5],[11.5,16.134],[12,16],[12.383,16.076],[12.707,16.293],[12.924,16.617]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42],[43,44,45,46,47,48,49,50,51,52,53,54,55]]],[[[20,4.12],[20,2],[18.2,3.17],[13.41,12.17],[13.892,12.349],[14.352,12.577],[14.787,12.852],[15.19,13.17]],[[0,1,2,3,4,5,6,7]]],[[[12,6.24],[10.5,7.75],[9,5],[12,2],[15,5],[13.53,7.77]],[[0,1,2,3,4,5]]],[[[4.22,14],[6,12.2],[4.56,9.44],[2.1,11.9]],[[0,1,2,3]]],[[[19.78,14],[18,12.2],[19.5,9.44],[21.9,11.9]],[[0,1,2,3]]]]],
  ["tools/knife", 1, [[[[20.62,22],[20.81,21.641],[20.963,21.264],[21.081,20.872],[21.163,20.464],[21.213,20.043],[21.232,19.609],[21.22,19.164],[21.179,18.708],[21.112,18.242],[21.018,17.767],[20.901,17.286],[20.76,16.797],[20.598,16.304],[20.415,15.806],[20.214,15.305],[19.996,14.801],[19.762,14.297],[19.513,13.792],[19.252,13.288],[18.979,12.787],[18.696,12.288],[18.405,11.794],[18.106,11.304],[17.801,10.821],[17.492,10.346],[17.18,9.878],[16.867,9.42],[16.553,8.973],[16.241,8.537],[15.932,8.114],[15.627,7.704],[15.327,7.309],[15.035,6.93],[14.751,6.567],[14.477,6.223],[14.215,5.897],[13.965,5.591],[13.729,5.307],[13.509,5.044],[13.306,4.805],[13.122,4.59],[12.958,4.4],[12.815,4.236],[12.694,4.1],[12.598,3.992],[12.528,3.914],[12.485,3.866],[12.47,3.85],[9.6,6.72],[4.91,2],[2.77,4.14]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51]]]]],
  ["diy/brush", 2, [[[[20.71,19.37],[19.37,20.71],[19.048,20.929],[18.673,21.003],[18.293,20.929],[17.96,20.71],[9,11.75],[11.75,9],[20.71,17.96],[20.929,18.293],[21.003,18.672],[20.929,19.048]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[7,10],[6.479,9.954],[5.974,9.819],[5.5,9.598],[5.072,9.298],[4.702,8.928],[4.402,8.5],[4.181,8.026],[4.046,7.521],[4,7],[3.933,6.477],[3.75,6.031],[3.477,5.663],[3.14,5.375],[2.764,5.167],[2.375,5.042],[2,5],[2.295,4.648],[2.625,4.324],[2.986,4.03],[3.373,3.769],[3.782,3.543],[4.209,3.353],[4.648,3.201],[5.096,3.091],[5.548,3.023],[6,3],[6.522,3.034],[7.035,3.136],[7.531,3.304],[8,3.536],[8.435,3.827],[8.828,4.172],[9.173,4.565],[9.464,5],[9.696,5.469],[9.864,5.965],[9.966,6.478],[10,7],[9.954,7.521],[9.819,8.026],[9.598,8.5],[9.298,8.928],[8.928,9.298],[8.5,9.598],[8.026,9.819],[7.521,9.954]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46]]]]],
  ["diy/format-paint", 1, [[[[18,20],[18,21],[17.924,21.383],[17.707,21.707],[17.383,21.924],[17,22],[5,22],[4.617,21.924],[4.293,21.707],[4.076,21.383],[4,21],[4,17],[4.076,16.617],[4.293,16.293],[4.617,16.076],[5,16],[17,16],[17.383,16.076],[17.707,16.293],[17.924,16.617],[18,17],[18,18],[19,18],[19,14],[9,14],[9,3],[9.076,2.617],[9.293,2.293],[9.617,2.076],[10,2],[12,2],[12.383,2.076],[12.707,2.293],[12.924,2.617],[13,3],[13,12],[21,12],[21,20]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37]]]]],
  ["diy/spray", 7, [[[[13,2],[12.482,2.068],[12,2.268],[11.586,2.586],[11.268,3],[11.068,3.482],[11,4],[11,14],[11.068,14.518],[11.268,15],[11.586,15.414],[12,15.732],[12.482,15.932],[13,16],[13,17],[14,17],[14,20],[17,20],[17,17],[18,17],[18,16],[18.518,15.932],[19,15.732],[19.414,15.414],[19.732,15],[19.932,14.518],[20,14],[20,4],[19.932,3.482],[19.732,3],[19.414,2.586],[19,2.268],[18.518,2.068],[18,2],[13,14],[13,4],[18,4],[18,14]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33],[34,35,36,37]]],[[[10,20],[12,20],[12,18],[10,18]],[[0,1,2,3]]],[[[7,21],[9,21],[9,19],[7,19]],[[0,1,2,3]]],[[[7,18],[9,18],[9,16],[7,16]],[[0,1,2,3]]],[[[6,16],[6,14],[4,14],[4,16]],[[0,1,2,3]]],[[[6,19],[6,17],[4,17],[4,19]],[[0,1,2,3]]],[[[6,22],[6,20],[4,20],[4,22]],[[0,1,2,3]]]]],
  ["diy/pencil", 2, [[[[3,6.75],[3,3],[6.75,3],[17.81,14.07],[14.06,17.82]],[[0,1,2,3,4]]],[[[20.71,16.96],[20.929,17.293],[21.003,17.672],[20.929,18.048],[20.71,18.37],[18.37,20.71],[18.048,20.929],[17.673,21.003],[17.293,20.929],[16.96,20.71],[15.12,18.88],[18.87,15.13]],[[0,1,2,3,4,5,6,7,8,9,10,11]]]]],
  ["diy/scissors-cutting", 5, [[[[15.5,5],[17,5],[17,3],[13,3],[13,5],[13.2,5],[11.8,11.1],[9.3,10.5],[9.17,10.03],[8.996,9.604],[8.8,9.2],[8.531,8.818],[8.218,8.492],[7.869,8.222],[7.489,8.01],[7.084,7.855],[6.662,7.76],[6.228,7.724],[5.788,7.75],[5.349,7.837],[4.918,7.987],[4.5,8.2],[4.118,8.469],[3.792,8.782],[3.522,9.131],[3.31,9.511],[3.155,9.916],[3.06,10.338],[3.024,10.772],[3.05,11.212],[3.137,11.651],[3.287,12.082],[3.5,12.5],[3.769,12.882],[4.082,13.208],[4.431,13.478],[4.811,13.69],[5.216,13.845],[5.638,13.94],[6.072,13.976],[6.512,13.95],[6.951,13.863],[7.382,13.713],[7.8,13.5],[8.167,13.244],[8.467,12.922],[8.7,12.6],[11.2,13.2],[10.6,15.7],[10.2,15.83],[9.8,16.004],[9.4,16.2],[9.041,16.469],[8.729,16.782],[8.466,17.131],[8.254,17.511],[8.096,17.916],[7.994,18.338],[7.95,18.772],[7.966,19.212],[8.045,19.651],[8.189,20.082],[8.4,20.5],[8.669,20.882],[8.982,21.208],[9.331,21.478],[9.711,21.69],[10.116,21.845],[10.538,21.94],[10.972,21.976],[11.412,21.95],[11.851,21.863],[12.282,21.713],[12.7,21.5],[13.082,21.231],[13.408,20.918],[13.678,20.569],[13.89,20.189],[14.045,19.784],[14.14,19.362],[14.176,18.928],[14.15,18.488],[14.063,18.049],[13.913,17.618],[13.7,17.2],[13.444,16.833],[13.122,16.533],[12.8,16.3],[12.4,18],[12.585,18.371],[12.648,18.77],[12.6,19.175],[12.452,19.563],[12.215,19.912],[11.9,20.2],[11.529,20.385],[11.13,20.448],[10.725,20.4],[10.337,20.252],[9.988,20.015],[9.7,19.7],[9.55,19.329],[9.5,18.93],[9.55,18.525],[9.7,18.137],[9.95,17.788],[10.3,17.5],[10.671,17.35],[11.067,17.296],[11.463,17.337],[11.833,17.47],[12.154,17.692],[7,12.2],[6.629,12.385],[6.23,12.448],[5.825,12.4],[5.437,12.252],[5.088,12.015],[4.8,11.7],[4.615,11.329],[4.552,10.933],[4.6,10.537],[4.748,10.167],[4.985,9.846],[5.3,9.6],[5.671,9.408],[6.07,9.33],[6.475,9.363],[6.863,9.504],[7.212,9.75],[7.5,10.1],[7.65,10.471],[7.704,10.867],[7.663,11.263],[7.53,11.633],[7.308,11.954],[12.8,12.7],[12.512,12.763],[12.3,12.6],[12.237,12.312],[12.4,12.1],[12.688,12.037],[12.9,12.2],[13,12.488]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87],[88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111],[112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135],[136,137,138,139,140,141,142,143]]],[[[21,15.5],[14.5,14],[15,11.8],[22.5,13.6],[23,14.3]],[[0,1,2,3,4]]],[[[11,3],[7,3],[7,5],[11,5]],[[0,1,2,3]]],[[[23,5],[19,5],[19,3],[23,3]],[[0,1,2,3]]],[[[5,5],[1,5],[1,3],[5,3]],[[0,1,2,3]]]]],
  ["diy/paperclip", 1, [[[[16.5,18],[16.5,6.5],[16.466,5.978],[16.364,5.465],[16.196,4.969],[15.964,4.5],[15.673,4.065],[15.328,3.672],[14.935,3.327],[14.5,3.036],[14.031,2.804],[13.535,2.636],[13.022,2.534],[12.5,2.5],[11.978,2.534],[11.465,2.636],[10.969,2.804],[10.5,3.036],[10.065,3.327],[9.672,3.672],[9.327,4.065],[9.036,4.5],[8.804,4.969],[8.636,5.465],[8.534,5.978],[8.5,6.5],[8.5,19],[8.563,19.556],[8.748,20.085],[9.045,20.559],[9.441,20.955],[9.915,21.252],[10.444,21.437],[11,21.5],[11.556,21.437],[12.085,21.252],[12.559,20.955],[12.955,20.559],[13.252,20.085],[13.437,19.556],[13.5,19],[13.5,8.5],[13.424,8.117],[13.207,7.793],[12.883,7.576],[12.5,7.5],[12.117,7.576],[11.793,7.793],[11.576,8.117],[11.5,8.5],[11.5,18],[10,18],[10,8.5],[10.063,7.944],[10.248,7.415],[10.545,6.941],[10.941,6.545],[11.415,6.248],[11.944,6.063],[12.5,6],[13.056,6.063],[13.585,6.248],[14.059,6.545],[14.455,6.941],[14.752,7.415],[14.937,7.944],[15,8.5],[15,19],[14.966,19.522],[14.864,20.035],[14.696,20.531],[14.464,21],[14.173,21.435],[13.828,21.828],[13.435,22.173],[13,22.464],[12.531,22.696],[12.035,22.864],[11.522,22.966],[11,23],[10.478,22.966],[9.965,22.864],[9.469,22.696],[9,22.464],[8.565,22.173],[8.172,21.828],[7.827,21.435],[7.536,21],[7.304,20.531],[7.136,20.035],[7.034,19.522],[7,19],[7,6.5],[7.023,5.993],[7.094,5.489],[7.21,4.995],[7.371,4.513],[7.577,4.048],[7.824,3.605],[8.111,3.186],[8.435,2.795],[8.795,2.435],[9.186,2.111],[9.605,1.824],[10.048,1.577],[10.513,1.371],[10.995,1.21],[11.489,1.094],[11.993,1.023],[12.5,1],[13.007,1.023],[13.511,1.094],[14.005,1.21],[14.487,1.371],[14.952,1.577],[15.395,1.824],[15.814,2.111],[16.205,2.435],[16.565,2.795],[16.889,3.186],[17.176,3.605],[17.423,4.048],[17.629,4.513],[17.79,4.995],[17.906,5.489],[17.977,5.993],[18,6.5],[18,18]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127]]]]],
  ["diy/pin", 1, [[[[16,12],[16,20],[17,20],[17,22],[7,22],[7,20],[8,20],[8,12],[6,10],[6,8],[11.2,8],[11.2,2],[12.8,2],[12.8,8],[18,8],[18,10]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]]]]],
  ["diy/magnet", 3, [[[[3,17],[3,11],[3.014,10.495],[3.057,9.992],[3.127,9.492],[3.226,8.997],[3.352,8.508],[3.505,8.027],[3.685,7.556],[3.891,7.095],[4.123,6.647],[4.379,6.212],[4.66,5.792],[4.964,5.389],[5.289,5.003],[5.636,4.636],[6.003,4.289],[6.389,3.964],[6.792,3.66],[7.212,3.379],[7.647,3.123],[8.095,2.891],[8.556,2.685],[9.027,2.505],[9.508,2.352],[9.997,2.226],[10.492,2.127],[10.992,2.057],[11.495,2.014],[12,2],[12.505,2.014],[13.008,2.057],[13.508,2.127],[14.003,2.226],[14.492,2.352],[14.973,2.505],[15.444,2.685],[15.905,2.891],[16.353,3.123],[16.788,3.379],[17.208,3.66],[17.611,3.964],[17.997,4.289],[18.364,4.636],[18.711,5.003],[19.036,5.389],[19.34,5.792],[19.621,6.212],[19.877,6.647],[20.109,7.095],[20.315,7.556],[20.495,8.027],[20.648,8.508],[20.774,8.997],[20.873,9.492],[20.943,9.992],[20.986,10.495],[21,11],[21,17],[17,17],[17,11],[16.973,10.477],[16.891,9.96],[16.755,9.455],[16.568,8.966],[16.33,8.5],[16.045,8.061],[15.716,7.654],[15.346,7.284],[14.939,6.955],[14.5,6.67],[14.034,6.432],[13.545,6.245],[13.04,6.109],[12.523,6.027],[12,6],[11.477,6.027],[10.96,6.109],[10.455,6.245],[9.966,6.432],[9.5,6.67],[9.061,6.955],[8.654,7.284],[8.284,7.654],[7.955,8.061],[7.67,8.5],[7.432,8.966],[7.245,9.455],[7.109,9.96],[7.027,10.477],[7,11],[7,17]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91]]],[[[17,19],[21,19],[21,22],[17,22]],[[0,1,2,3]]],[[[3,19],[7,19],[7,22],[3,22]],[[0,1,2,3]]]]],
  ["diy/shovel", 1, [[[[15.1,22.19],[12.27,19.36],[11.987,18.999],[11.799,18.594],[11.704,18.164],[11.704,17.726],[11.799,17.296],[11.987,16.891],[12.27,16.53],[13.68,15.12],[9.13,10.57],[6.31,13.4],[4.89,12],[4.336,11.407],[3.859,10.83],[3.455,10.268],[3.118,9.723],[2.845,9.196],[2.63,8.687],[2.469,8.197],[2.357,7.726],[2.29,7.277],[2.262,6.848],[2.27,6.442],[2.309,6.058],[2.374,5.698],[2.461,5.362],[2.564,5.052],[2.679,4.767],[2.802,4.51],[2.928,4.279],[3.052,4.077],[3.169,3.904],[3.276,3.761],[3.367,3.648],[3.438,3.566],[3.484,3.517],[3.5,3.5],[3.518,3.483],[3.572,3.434],[3.66,3.359],[3.782,3.263],[3.938,3.152],[4.125,3.03],[4.344,2.902],[4.593,2.774],[4.871,2.652],[5.178,2.539],[5.513,2.441],[5.875,2.364],[6.263,2.312],[6.676,2.291],[7.113,2.306],[7.574,2.362],[8.057,2.465],[8.562,2.618],[9.088,2.829],[9.634,3.101],[10.199,3.44],[10.782,3.851],[11.383,4.339],[12,4.91],[13.41,6.32],[10.61,9.12],[15.15,13.66],[16.54,12.27],[16.901,11.987],[17.306,11.799],[17.736,11.704],[18.174,11.704],[18.604,11.799],[19.009,11.987],[19.37,12.27],[22.2,15.1],[17.93,13.72],[16.55,15.1],[15.11,16.54],[13.71,17.94],[15.12,19.35],[19.35,15.12]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73],[74,75,76,77,78,79]]]]],
  ["diy/bucket", 1, [[[[3,20],[21,20],[21,17],[20,17],[17.5,3],[6.5,3],[4,17],[3,17]],[[0,1,2,3,4,5,6,7]]]]],
  ["diy/layers", 2, [[[[12,8],[19.36,13.73],[21,15],[12,22],[3,15],[4.63,13.73]],[[0,1,2,3,4,5]]],[[[12,5.46],[4.62,11.19],[3,9.93],[12,2.93],[21,9.93],[19.37,11.2]],[[0,1,2,3,4,5]]]]],
  ["diy/shape", 3, [[[[11,10.5],[11,2.5],[3,2.5],[3,10.5]],[[0,1,2,3]]],[[[17.5,11],[17.963,10.977],[18.411,10.909],[18.844,10.799],[19.258,10.648],[19.651,10.46],[20.022,10.235],[20.369,9.977],[20.688,9.688],[20.977,9.369],[21.235,9.022],[21.46,8.651],[21.648,8.258],[21.799,7.844],[21.909,7.411],[21.977,6.963],[22,6.5],[21.977,6.037],[21.909,5.589],[21.799,5.156],[21.648,4.742],[21.46,4.349],[21.235,3.978],[20.977,3.631],[20.688,3.312],[20.369,3.023],[20.022,2.765],[19.651,2.54],[19.258,2.352],[18.844,2.201],[18.411,2.091],[17.963,2.023],[17.5,2],[17.037,2.023],[16.589,2.091],[16.156,2.201],[15.742,2.352],[15.349,2.54],[14.978,2.765],[14.631,3.023],[14.312,3.312],[14.023,3.631],[13.765,3.978],[13.54,4.349],[13.352,4.742],[13.201,5.156],[13.091,5.589],[13.023,6.037],[13,6.5],[13.023,6.963],[13.091,7.411],[13.201,7.844],[13.352,8.258],[13.54,8.651],[13.765,9.022],[14.023,9.369],[14.312,9.688],[14.631,9.977],[14.978,10.235],[15.349,10.46],[15.742,10.648],[16.156,10.799],[16.589,10.909],[17.037,10.977]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63]]],[[[12,22],[17.5,13],[6.5,13]],[[0,1,2]]]]],
  ["diy/flower", 2, [[[[5.6,13.75],[5.663,13.194],[5.848,12.665],[6.145,12.191],[6.541,11.795],[7.015,11.498],[7.544,11.313],[8.1,11.25],[8.489,11.281],[8.856,11.369],[9.195,11.507],[9.5,11.69],[9.5,11.599],[9.5,11.5],[9.563,10.944],[9.748,10.415],[10.045,9.941],[10.441,9.545],[10.915,9.248],[11.444,9.063],[12,9],[12.556,9.063],[13.085,9.248],[13.559,9.545],[13.955,9.941],[14.252,10.415],[14.437,10.944],[14.5,11.5],[14.5,11.599],[14.5,11.69],[14.805,11.507],[15.144,11.369],[15.511,11.281],[15.9,11.25],[16.349,11.29],[16.772,11.406],[17.161,11.591],[17.51,11.838],[17.812,12.14],[18.059,12.489],[18.244,12.878],[18.36,13.301],[18.4,13.75],[18.352,14.236],[18.216,14.689],[18,15.1],[17.714,15.461],[17.368,15.764],[16.97,16],[17.368,16.237],[17.714,16.541],[18,16.904],[18.216,17.316],[18.352,17.767],[18.4,18.25],[18.36,18.699],[18.244,19.122],[18.059,19.511],[17.812,19.86],[17.51,20.162],[17.161,20.409],[16.772,20.594],[16.349,20.71],[15.9,20.75],[15.511,20.721],[15.144,20.635],[14.805,20.497],[14.5,20.31],[14.5,20.405],[14.5,20.5],[14.437,21.056],[14.252,21.585],[13.955,22.059],[13.559,22.455],[13.085,22.752],[12.556,22.937],[12,23],[11.444,22.937],[10.915,22.752],[10.441,22.455],[10.045,22.059],[9.748,21.585],[9.563,21.056],[9.5,20.5],[9.5,20.405],[9.5,20.31],[9.195,20.497],[8.856,20.635],[8.489,20.721],[8.1,20.75],[7.544,20.687],[7.015,20.502],[6.541,20.205],[6.145,19.809],[5.848,19.335],[5.663,18.806],[5.6,18.25],[5.648,17.767],[5.784,17.316],[6,16.904],[6.286,16.541],[6.632,16.237],[7.03,16],[6.632,15.764],[6.286,15.461],[6,15.1],[5.784,14.689],[5.648,14.236],[12,18.5],[12.556,18.437],[13.085,18.252],[13.559,17.955],[13.955,17.559],[14.252,17.085],[14.437,16.556],[14.5,16],[14.437,15.444],[14.252,14.915],[13.955,14.441],[13.559,14.045],[13.085,13.748],[12.556,13.563],[12,13.5],[11.444,13.563],[10.915,13.748],[10.441,14.045],[10.045,14.441],[9.748,14.915],[9.563,15.444],[9.5,16],[9.563,16.556],[9.748,17.085],[10.045,17.559],[10.441,17.955],[10.915,18.252],[11.444,18.437]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107],[108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135]]],[[[12,2],[12.505,2.014],[13.008,2.057],[13.508,2.127],[14.003,2.226],[14.492,2.352],[14.973,2.505],[15.444,2.685],[15.905,2.891],[16.353,3.123],[16.788,3.379],[17.208,3.66],[17.611,3.964],[17.997,4.289],[18.364,4.636],[18.711,5.003],[19.036,5.389],[19.34,5.792],[19.621,6.212],[19.877,6.647],[20.109,7.095],[20.315,7.556],[20.495,8.027],[20.648,8.508],[20.774,8.997],[20.873,9.492],[20.943,9.992],[20.986,10.495],[21,11],[20.534,10.988],[20.075,10.954],[19.623,10.897],[19.178,10.818],[18.741,10.718],[18.313,10.598],[17.894,10.457],[17.484,10.297],[17.085,10.118],[16.697,9.92],[16.32,9.704],[15.955,9.471],[15.603,9.221],[15.263,8.954],[14.937,8.672],[14.625,8.375],[14.328,8.063],[14.046,7.737],[13.779,7.397],[13.529,7.045],[13.296,6.68],[13.08,6.303],[12.882,5.915],[12.703,5.516],[12.543,5.106],[12.402,4.687],[12.282,4.259],[12.182,3.822],[12.103,3.377],[12.046,2.925],[12.012,2.466]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59]]],[[[3,11],[3.014,10.495],[3.057,9.992],[3.127,9.492],[3.226,8.997],[3.352,8.508],[3.505,8.027],[3.685,7.556],[3.891,7.095],[4.123,6.647],[4.379,6.212],[4.66,5.792],[4.964,5.389],[5.289,5.003],[5.636,4.636],[6.003,4.289],[6.389,3.964],[6.792,3.66],[7.212,3.379],[7.647,3.123],[8.095,2.891],[8.556,2.685],[9.027,2.505],[9.508,2.352],[9.997,2.226],[10.492,2.127],[10.992,2.057],[11.495,2.014],[12,2],[11.988,2.466],[11.954,2.925],[11.896,3.377],[11.817,3.822],[11.717,4.259],[11.595,4.687],[11.454,5.106],[11.293,5.516],[11.112,5.915],[10.914,6.303],[10.697,6.68],[10.463,7.045],[10.212,7.397],[9.945,7.737],[9.662,8.063],[9.364,8.375],[9.051,8.672],[8.725,8.954],[8.385,9.221],[8.032,9.471],[7.667,9.704],[7.29,9.92],[6.902,10.118],[6.503,10.297],[6.094,10.457],[5.676,10.598],[5.249,10.718],[4.814,10.818],[4.37,10.897],[3.92,10.954],[3.463,10.988]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59]]]]],
  ["diy/sprout", 2, [[[[11.3,14.9],[11.096,15.425],[10.833,15.889],[10.518,16.294],[10.157,16.646],[9.758,16.946],[9.328,17.2],[8.874,17.411],[8.403,17.582],[7.923,17.718],[7.44,17.822],[6.962,17.897],[6.495,17.947],[6.048,17.977],[5.626,17.989],[5.237,17.987],[4.889,17.976],[4.588,17.959],[4.341,17.938],[4.156,17.92],[4.04,17.906],[4,17.9],[4.001,17.871],[4.005,17.787],[4.013,17.652],[4.028,17.471],[4.049,17.249],[4.08,16.991],[4.12,16.7],[4.173,16.382],[4.238,16.04],[4.318,15.681],[4.414,15.307],[4.527,14.924],[4.66,14.537],[4.812,14.15],[4.987,13.767],[5.185,13.394],[5.407,13.034],[5.656,12.693],[5.932,12.374],[6.238,12.084],[6.573,11.825],[6.941,11.603],[7.342,11.422],[7.778,11.288],[8.251,11.204],[8.761,11.174],[9.31,11.205],[9.9,11.3],[9.75,12.108],[9.549,12.798],[9.313,13.378],[9.058,13.855],[8.8,14.238],[8.554,14.533],[8.335,14.749],[8.159,14.894],[8.042,14.975],[8,15],[8.601,14.943],[9.116,14.783],[9.553,14.54],[9.916,14.232],[10.213,13.878],[10.451,13.496],[10.636,13.104],[10.775,12.722],[10.873,12.368],[10.939,12.06],[10.977,11.817],[10.995,11.657],[11,11.6],[11,7],[11.5,7],[12,7],[12.5,7],[13,7],[13,11.2],[13.001,11.25],[13.007,11.392],[13.024,11.614],[13.057,11.903],[13.111,12.248],[13.192,12.637],[13.305,13.057],[13.455,13.496],[13.648,13.943],[13.889,14.385],[14.183,14.81],[14.536,15.206],[14.953,15.561],[15.439,15.863],[16,16.1],[15.961,16.04],[15.852,15.869],[15.688,15.6],[15.481,15.248],[15.248,14.827],[15,14.35],[14.752,13.831],[14.519,13.285],[14.312,12.725],[14.148,12.165],[14.039,11.619],[14,11.1],[14.6,11.064],[15.164,11.079],[15.694,11.142],[16.191,11.248],[16.656,11.396],[17.09,11.582],[17.494,11.804],[17.87,12.057],[18.217,12.34],[18.538,12.649],[18.833,12.981],[19.104,13.333],[19.351,13.702],[19.575,14.085],[19.778,14.479],[19.961,14.881],[20.125,15.288],[20.271,15.696],[20.399,16.103],[20.511,16.506],[20.609,16.902],[20.692,17.287],[20.763,17.659],[20.822,18.015],[20.87,18.351],[20.909,18.665],[20.939,18.953],[20.962,19.212],[20.978,19.44],[20.989,19.634],[20.995,19.789],[20.999,19.904],[21,19.976],[21,20],[20.973,20.003],[20.893,20.01],[20.765,20.021],[20.592,20.033],[20.377,20.044],[20.123,20.054],[19.834,20.06],[19.514,20.061],[19.166,20.055],[18.792,20.04],[18.398,20.016],[17.985,19.98],[17.558,19.93],[17.12,19.866],[16.675,19.785],[16.225,19.685],[15.774,19.566],[15.326,19.426],[14.884,19.262],[14.452,19.074],[14.032,18.859],[13.629,18.616],[13.246,18.343],[12.885,18.039],[12.552,17.703],[12.248,17.331],[11.978,16.924],[11.744,16.479],[11.551,15.994],[11.402,15.468]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169]]],[[[2,2],[2,4],[2.033,4.013],[2.132,4.051],[2.292,4.111],[2.51,4.19],[2.783,4.286],[3.108,4.397],[3.481,4.519],[3.9,4.65],[4.362,4.787],[4.861,4.929],[5.397,5.071],[5.965,5.213],[6.562,5.35],[7.185,5.481],[7.831,5.603],[8.496,5.714],[9.177,5.81],[9.872,5.889],[10.576,5.949],[11.286,5.987],[12,6],[12.714,5.987],[13.424,5.949],[14.128,5.889],[14.823,5.81],[15.504,5.714],[16.169,5.603],[16.815,5.481],[17.438,5.35],[18.035,5.213],[18.603,5.071],[19.139,4.929],[19.638,4.787],[20.1,4.65],[20.519,4.519],[20.892,4.397],[21.217,4.286],[21.49,4.19],[21.708,4.111],[21.868,4.051],[21.967,4.013],[22,4],[22,2]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44]]]]],
  ["electronics/chip", 1, [[[[6,20],[18,20],[18,19],[21,19],[21,17],[18,17],[18,15],[21,15],[21,13],[18,13],[18,11],[21,11],[21,9],[18,9],[18,7],[21,7],[21,5],[18,5],[18,4],[6,4],[6,5],[3,5],[3,7],[6,7],[6,9],[3,9],[3,11],[6,11],[6,13],[3,13],[3,15],[6,15],[6,17],[3,17],[3,19],[6,19],[11,9],[11,6],[12,6],[12,9],[13,9],[13,6],[14,6],[14,9],[15,9],[15,6],[16,6],[16,9]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35],[36,37,38,39],[40,41,42,43],[44,45,46,47]]]]],
  ["electronics/memory", 2, [[[[21,13],[21,15],[19,15],[19,17],[18.947,17.46],[18.796,17.882],[18.559,18.253],[18.249,18.562],[17.878,18.798],[17.457,18.947],[17,19],[15,19],[15,21],[13,21],[13,19],[11,19],[11,21],[9,21],[9,19],[7,19],[6.54,18.947],[6.118,18.798],[5.747,18.562],[5.438,18.253],[5.202,17.882],[5.053,17.46],[5,17],[5,15],[3,15],[3,13],[5,13],[5,11],[3,11],[3,9],[5,9],[5,7],[5.068,6.482],[5.268,6],[5.586,5.586],[6,5.268],[6.482,5.068],[7,5],[9,5],[9,3],[11,3],[11,5],[13,5],[13,3],[15,3],[15,5],[17,5],[17.518,5.068],[18,5.268],[18.414,5.586],[18.732,6],[18.932,6.482],[19,7],[19,9],[21,9],[21,11],[19,11],[19,13],[17,7],[7,7],[7,17],[17,17]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61],[62,63,64,65]]],[[[15,15],[9,15],[9,9],[15,9],[13,11],[11,11],[11,13],[13,13]],[[0,1,2,3],[4,5,6,7]]]]],
  ["electronics/integrated-circuit-chip", 6, [[[[10,20],[20,20],[20.46,19.947],[20.882,19.798],[21.253,19.562],[21.562,19.253],[21.798,18.882],[21.947,18.46],[22,18],[22,16],[18.59,16],[16,13.41],[16,9.41],[14,7.41],[14,4],[10,4],[10,7.41],[8,9.41],[8,14.59],[10,16.59]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19]]],[[[17.41,8],[16,6.59],[16,4],[20,4],[20.46,4.053],[20.882,4.202],[21.253,4.438],[21.562,4.747],[21.798,5.118],[21.947,5.54],[22,6],[22,8]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[8,6.59],[6.59,8],[2,8],[2,6],[2.053,5.54],[2.202,5.118],[2.438,4.747],[2.747,4.438],[3.118,4.202],[3.54,4.053],[4,4],[8,4]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[6.59,16],[8,17.41],[8,20],[4,20],[3.54,19.947],[3.118,19.798],[2.747,19.562],[2.438,19.253],[2.202,18.882],[2.053,18.46],[2,18],[2,16]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[6,10],[6,14],[2,14],[2,10]],[[0,1,2,3]]],[[[18,12.59],[18,10],[22,10],[22,14],[19.41,14]],[[0,1,2,3,4]]]]],
  ["electronics/resistor", 1, [[[[2,13],[7,13],[10.07,8.65],[13.11,20],[18,13],[22,13],[22,11],[17,11],[13.93,15.35],[10.89,4],[6,11],[2,11]],[[0,1,2,3,4,5,6,7,8,9,10,11]]]]],
  ["electronics/fuse", 3, [[[[8,17],[8,7],[15,7],[15,17],[11.16,8],[11.16,11.13],[9.41,11.13],[11.91,16],[11.91,12.86],[13.59,12.86]],[[0,1,2,3],[4,5,6,7,8,9]]],[[[16,6],[16,2],[15.924,1.617],[15.707,1.293],[15.383,1.076],[15,1],[8,1],[7.617,1.076],[7.293,1.293],[7.076,1.617],[7,2],[7,6]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[16,22],[16,18],[7,18],[7,22],[7.076,22.383],[7.293,22.707],[7.617,22.924],[8,23],[15,23],[15.383,22.924],[15.707,22.707],[15.924,22.383]],[[0,1,2,3,4,5,6,7,8,9,10,11]]]]],
  ["electronics/led-on", 6, [[[[12,18],[11.478,17.966],[10.965,17.864],[10.469,17.696],[10,17.464],[9.565,17.173],[9.172,16.828],[8.827,16.435],[8.536,16],[8.304,15.531],[8.136,15.035],[8.034,14.522],[8,14],[8,8],[6,8],[6,6],[9,6],[9,1],[11,1],[11,6],[13,6],[13,1],[15,1],[15,6],[18,6],[18,8],[16,8],[16,14],[15.966,14.522],[15.864,15.035],[15.696,15.531],[15.464,16],[15.173,16.435],[14.828,16.828],[14.435,17.173],[14,17.464],[13.531,17.696],[13.035,17.864],[12.522,17.966]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38]]],[[[18.3,21.71],[15.24,18.71],[16.64,17.29],[19.7,20.29]],[[0,1,2,3]]],[[[5.71,21.71],[4.29,20.29],[7.29,17.29],[8.71,18.71]],[[0,1,2,3]]],[[[11,24],[11,20],[13,20],[13,24]],[[0,1,2,3]]],[[[2,15],[2,13],[6,13],[6,15]],[[0,1,2,3]]],[[[18,15],[18,13],[22,13],[22,15]],[[0,1,2,3]]]]],
  ["electronics/led-strip-variant", 3, [[[[2.95,21],[2,17.09],[19.34,12.75],[20.29,16.66],[9.94,16.14],[8,16.62],[8.5,18.58],[10.42,18.09],[17.65,14.21],[15.72,14.69],[16.2,16.65],[18.13,16.16],[6.09,17.11],[4.16,17.59],[4.64,19.54],[6.57,19.06],[13.8,15.18],[11.87,15.66],[12.35,17.61],[14.27,17.13]],[[0,1,2,3],[4,5,6,7],[8,9,10,11],[12,13,14,15],[16,17,18,19]]],[[[4.66,11.25],[3.71,7.34],[21.05,3],[22,6.9],[15.5,5.42],[13.58,5.91],[14.06,7.86],[16,7.38],[19.36,4.46],[17.43,4.94],[17.91,6.89],[19.84,6.41],[7.8,7.35],[5.88,7.84],[6.35,9.79],[8.28,9.31],[11.65,6.39],[9.73,6.87],[10.2,8.82],[12.13,8.34]],[[0,1,2,3],[4,5,6,7],[8,9,10,11],[12,13,14,15],[16,17,18,19]]],[[[6.25,11.89],[11,13.8],[17.75,12.11],[13,10.2]],[[0,1,2,3]]]]],
  ["electronics/electric-switch", 2, [[[[1,13],[3.17,13],[3.356,13.422],[3.601,13.806],[3.9,14.147],[4.248,14.439],[4.637,14.676],[5.063,14.852],[5.519,14.962],[6,15],[6.477,14.962],[6.93,14.851],[7.353,14.675],[7.74,14.44],[14.44,19.13],[15.58,17.5],[8.89,12.8],[8.971,12.411],[9,12],[8.954,11.479],[8.819,10.974],[8.598,10.5],[8.298,10.072],[7.928,9.702],[7.5,9.402],[7.026,9.181],[6.521,9.046],[6,9],[5.519,9.038],[5.063,9.148],[4.637,9.324],[4.248,9.561],[3.9,9.853],[3.601,10.194],[3.356,10.578],[3.17,11],[1,11],[6,13],[5.617,12.924],[5.293,12.707],[5.076,12.383],[5,12],[5.076,11.617],[5.293,11.293],[5.617,11.076],[6,11],[6.383,11.076],[6.707,11.293],[6.924,11.617],[7,12],[6.924,12.383],[6.707,12.707],[6.383,12.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36],[37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52]]],[[[23,13],[23,11],[20.83,11],[20.644,10.578],[20.399,10.194],[20.1,9.853],[19.752,9.561],[19.363,9.324],[18.937,9.148],[18.481,9.038],[18,9],[17.479,9.046],[16.974,9.181],[16.5,9.402],[16.072,9.702],[15.702,10.072],[15.402,10.5],[15.181,10.974],[15.046,11.479],[15,12],[15.046,12.521],[15.181,13.026],[15.402,13.5],[15.702,13.928],[16.072,14.298],[16.5,14.598],[16.974,14.819],[17.479,14.954],[18,15],[18.481,14.962],[18.937,14.852],[19.363,14.676],[19.752,14.439],[20.1,14.147],[20.399,13.806],[20.644,13.422],[20.83,13],[18,13],[17.617,12.924],[17.293,12.707],[17.076,12.383],[17,12],[17.076,11.617],[17.293,11.293],[17.617,11.076],[18,11],[18.383,11.076],[18.707,11.293],[18.924,11.617],[19,12],[18.924,12.383],[18.707,12.707],[18.383,12.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36],[37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52]]]]],
  ["electronics/battery", 1, [[[[16.67,20],[15,20],[15,22],[9,22],[9,20],[7.33,20],[6.821,19.899],[6.39,19.61],[6.101,19.179],[6,18.67],[6,3.33],[6.068,2.911],[6.258,2.546],[6.546,2.258],[6.911,2.068],[7.33,2],[16.67,2],[17.179,2.101],[17.61,2.39],[17.899,2.821],[18,3.33],[18,18.67],[17.932,19.089],[17.742,19.454],[17.454,19.742],[17.089,19.932]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25]]]]],
  ["electronics/battery-charging", 1, [[[[16.67,20],[15,20],[15,22],[9,22],[9,20],[7.33,20],[6.821,19.899],[6.39,19.61],[6.101,19.179],[6,18.67],[6,3.34],[6.068,2.916],[6.258,2.549],[6.546,2.259],[6.911,2.068],[7.33,2],[16.66,2],[17.084,2.068],[17.451,2.258],[17.741,2.546],[17.932,2.911],[18,3.33],[18,18.67],[17.932,19.089],[17.742,19.454],[17.454,19.742],[17.089,19.932],[11,4],[11,9.5],[9,9.5],[13,17],[13,11.5],[15,11.5]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26],[27,28,29,30,31,32]]]]],
  ["electronics/power-plug", 1, [[[[16,17],[16,21],[14,21],[14,17],[10,17],[10,21],[8,21],[8,17],[7.574,16.942],[7.166,16.778],[6.793,16.528],[6.472,16.207],[6.222,15.834],[6.058,15.426],[6,15],[6,9.5],[9.5,6],[9.5,3],[14.5,3],[14.5,6],[18,9.5],[18,15],[17.942,15.426],[17.778,15.834],[17.528,16.207],[17.207,16.528],[16.834,16.778],[16.426,16.942]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]]]],
  ["electronics/lightning-bolt", 1, [[[[11,9],[6,9],[13,23],[13,15],[18,15],[11,1]],[[0,1,2,3,4,5]]]]],
  ["electronics/sine-wave", 1, [[[[16.5,3],[16.149,3.02],[15.814,3.079],[15.495,3.176],[15.191,3.309],[14.902,3.477],[14.627,3.677],[14.364,3.909],[14.114,4.171],[13.876,4.462],[13.648,4.779],[13.431,5.122],[13.223,5.488],[13.024,5.877],[12.833,6.287],[12.649,6.715],[12.471,7.162],[12.3,7.624],[12.133,8.101],[11.971,8.591],[11.813,9.093],[11.657,9.604],[11.504,10.124],[11.352,10.651],[11.201,11.184],[11.05,11.72],[10.904,12.238],[10.755,12.764],[10.601,13.296],[10.443,13.828],[10.281,14.356],[10.115,14.876],[9.944,15.385],[9.768,15.877],[9.588,16.348],[9.403,16.795],[9.213,17.213],[9.018,17.597],[8.817,17.944],[8.612,18.249],[8.401,18.508],[8.184,18.717],[7.962,18.871],[7.734,18.967],[7.5,19],[7.038,18.954],[6.618,18.823],[6.239,18.616],[5.898,18.341],[5.594,18.008],[5.324,17.624],[5.086,17.201],[4.878,16.745],[4.699,16.267],[4.546,15.775],[4.417,15.278],[4.31,14.784],[4.223,14.304],[4.154,13.846],[4.101,13.418],[4.061,13.031],[4.034,12.691],[4.016,12.41],[4.006,12.195],[4.001,12.055],[4,12],[2,12],[2,12.067],[2.003,12.189],[2.008,12.361],[2.017,12.58],[2.033,12.841],[2.055,13.141],[2.085,13.474],[2.125,13.837],[2.176,14.226],[2.24,14.637],[2.316,15.065],[2.408,15.506],[2.515,15.956],[2.641,16.411],[2.784,16.866],[2.948,17.319],[3.134,17.764],[3.341,18.197],[3.573,18.614],[3.831,19.011],[4.114,19.384],[4.426,19.729],[4.767,20.041],[5.139,20.317],[5.542,20.552],[5.979,20.742],[6.45,20.882],[6.956,20.97],[7.5,21],[7.852,20.98],[8.187,20.92],[8.506,20.823],[8.81,20.69],[9.1,20.522],[9.376,20.321],[9.639,20.088],[9.89,19.826],[10.13,19.535],[10.359,19.217],[10.577,18.873],[10.786,18.506],[10.987,18.116],[11.179,17.706],[11.364,17.276],[11.543,16.829],[11.715,16.365],[11.883,15.887],[12.046,15.396],[12.205,14.893],[12.362,14.38],[12.515,13.859],[12.668,13.331],[12.819,12.797],[12.97,12.26],[13.108,11.768],[13.252,11.262],[13.401,10.746],[13.555,10.226],[13.714,9.705],[13.878,9.188],[14.048,8.681],[14.223,8.187],[14.403,7.712],[14.588,7.26],[14.779,6.835],[14.975,6.443],[15.177,6.088],[15.384,5.775],[15.596,5.509],[15.814,5.293],[16.037,5.133],[16.266,5.034],[16.5,5],[16.969,5.046],[17.395,5.177],[17.779,5.384],[18.124,5.659],[18.431,5.992],[18.704,6.376],[18.944,6.799],[19.153,7.255],[19.334,7.733],[19.487,8.225],[19.617,8.722],[19.724,9.216],[19.811,9.696],[19.879,10.154],[19.932,10.582],[19.971,10.969],[19.998,11.309],[20.015,11.59],[20.025,11.805],[20.029,11.945],[20.03,12],[22.03,12],[22.03,11.933],[22.027,11.811],[22.022,11.639],[22.013,11.42],[21.997,11.159],[21.975,10.859],[21.944,10.526],[21.904,10.163],[21.853,9.774],[21.789,9.363],[21.712,8.935],[21.62,8.494],[21.512,8.044],[21.386,7.589],[21.241,7.134],[21.077,6.681],[20.89,6.236],[20.681,5.803],[20.448,5.386],[20.189,4.989],[19.904,4.616],[19.591,4.271],[19.248,3.959],[18.874,3.683],[18.469,3.448],[18.03,3.258],[17.556,3.118],[17.047,3.03]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189]]]]],
  ["electronics/soldering-iron", 3, [[[[4.86,19.97],[2.03,17.14],[5.21,13.96],[5.21,11.13],[6.63,9.72],[12.28,15.37],[10.87,16.79],[8.04,16.79]],[[0,1,2,3,4,5,6,7]]],[[[11.93,12.9],[9.1,10.07],[14.05,5.12],[14.76,5.83],[16.88,3.71],[19,3],[18.29,5.12],[16.17,7.24],[16.88,7.95]],[[0,1,2,3,4,5,6,7,8]]],[[[17,18],[17,16.5],[17.417,16.451],[17.804,16.312],[18.148,16.093],[18.437,15.806],[18.658,15.463],[18.8,15.074],[18.85,14.65],[18.8,14.226],[18.658,13.837],[18.437,13.494],[18.148,13.207],[17.804,12.988],[17.417,12.849],[17,12.8],[17,11.3],[17.441,11.276],[17.867,11.206],[18.276,11.092],[18.665,10.937],[19.033,10.743],[19.376,10.512],[19.692,10.249],[19.98,9.954],[20.237,9.63],[20.461,9.281],[20.649,8.908],[20.799,8.513],[20.909,8.101],[20.977,7.672],[21,7.23],[21,3],[22.5,3],[22.5,7.24],[22.481,7.711],[22.424,8.171],[22.33,8.619],[22.203,9.052],[22.042,9.471],[21.849,9.872],[21.626,10.254],[21.375,10.616],[21.096,10.956],[20.792,11.272],[20.464,11.563],[20.113,11.828],[19.741,12.064],[19.35,12.27],[19.639,12.594],[19.885,12.951],[20.082,13.34],[20.229,13.755],[20.319,14.193],[20.35,14.65],[20.319,15.105],[20.23,15.541],[20.087,15.954],[19.893,16.341],[19.652,16.697],[19.369,17.019],[19.047,17.302],[18.691,17.543],[18.304,17.737],[17.891,17.88],[17.455,17.969]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65]]]]],
  ["electronics/cable-data", 1, [[[[7.05,20.5],[6.758,20.167],[6.515,19.81],[6.32,19.431],[6.174,19.037],[6.077,18.631],[6.029,18.219],[6.029,17.804],[6.077,17.392],[6.174,16.987],[6.32,16.593],[6.515,16.217],[6.758,15.86],[7.05,15.53],[15.54,7.05],[15.782,6.728],[15.927,6.365],[15.975,5.983],[15.927,5.602],[15.782,5.244],[15.54,4.93],[15.218,4.684],[14.857,4.537],[14.475,4.487],[14.093,4.537],[13.732,4.684],[13.41,4.93],[9.17,9.17],[10.23,10.23],[6.7,13.77],[6.34,13.41],[4.93,14.83],[4.6,15.049],[4.223,15.123],[3.842,15.049],[3.5,14.83],[2.1,13.41],[1.881,13.072],[1.807,12.697],[1.881,12.327],[2.1,12],[3.5,10.59],[3.16,10.23],[6.7,6.7],[7.76,7.76],[12,3.5],[12.33,3.212],[12.686,2.973],[13.062,2.781],[13.454,2.637],[13.858,2.541],[14.269,2.493],[14.681,2.493],[15.092,2.541],[15.496,2.637],[15.888,2.781],[16.264,2.973],[16.62,3.212],[16.95,3.5],[17.242,3.833],[17.485,4.19],[17.68,4.569],[17.826,4.963],[17.923,5.368],[17.971,5.78],[17.971,6.194],[17.923,6.606],[17.826,7.01],[17.68,7.402],[17.485,7.777],[17.242,8.132],[16.95,8.46],[8.46,16.95],[8.218,17.272],[8.073,17.635],[8.025,18.017],[8.073,18.398],[8.218,18.756],[8.46,19.07],[8.782,19.316],[9.143,19.463],[9.525,19.512],[9.907,19.463],[10.268,19.316],[10.59,19.07],[14.83,14.83],[13.77,13.77],[17.3,10.23],[17.66,10.59],[19.07,9.17],[19.402,8.951],[19.781,8.877],[20.163,8.951],[20.5,9.17],[21.9,10.59],[22.119,10.928],[22.193,11.303],[22.119,11.673],[21.9,12],[20.5,13.41],[20.84,13.77],[17.3,17.3],[16.24,16.24],[12,20.5],[11.67,20.788],[11.314,21.027],[10.938,21.219],[10.546,21.363],[10.142,21.459],[9.731,21.507],[9.319,21.507],[8.908,21.459],[8.504,21.363],[8.112,21.219],[7.736,21.027],[7.38,20.788],[18.36,11.29],[19.78,12.71],[21.19,11.29],[19.78,9.88],[2.81,12.71],[4.22,14.12],[5.64,12.71],[4.22,11.29]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115],[116,117,118,119],[120,121,122,123]]]]],
  ["electronics/sd", 1, [[[[18,22],[10,22],[4,16],[4,4],[4.068,3.482],[4.268,3],[4.586,2.586],[5,2.268],[5.482,2.068],[6,2],[18,2],[18.518,2.068],[19,2.268],[19.414,2.586],[19.732,3],[19.932,3.482],[20,4],[20,20],[19.932,20.518],[19.732,21],[19.414,21.414],[19,21.732],[18.518,21.932],[18,16],[16,16],[16,20],[18,20],[15,16],[13,16],[13,20],[15,20],[12,16],[10,16],[10,20],[12,20]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22],[23,24,25,26],[27,28,29,30],[31,32,33,34]]]]],
  ["electronics/micro-sd", 1, [[[[8,22],[7.482,21.932],[7,21.732],[6.586,21.414],[6.268,21],[6.068,20.518],[6,20],[6,13],[4,11],[4,4],[4.068,3.482],[4.268,3],[4.586,2.586],[5,2.268],[5.482,2.068],[6,2],[18,2],[18.518,2.068],[19,2.268],[19.414,2.586],[19.732,3],[19.932,3.482],[20,4],[20,20],[19.932,20.518],[19.732,21],[19.414,21.414],[19,21.732],[18.518,21.932],[18,22],[9,20],[11,20],[11,16],[9,16],[12,20],[14,20],[14,16],[12,16],[15,20],[17,20],[17,16],[15,16]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29],[30,31,32,33],[34,35,36,37],[38,39,40,41]]]]],
  ["electronics/antenna", 5, [[[[12,16.5],[12.497,16.457],[12.955,16.326],[13.375,16.108],[13.76,15.8],[14.025,15.502],[14.232,15.174],[14.381,14.814],[14.47,14.422],[14.5,14],[14.469,13.568],[14.378,13.171],[14.224,12.81],[14.01,12.484],[13.735,12.194],[13.398,11.939],[13,11.72],[13,3],[11,3],[11,11.72],[10.602,11.939],[10.265,12.194],[9.99,12.484],[9.776,12.81],[9.622,13.171],[9.531,13.568],[9.5,14],[9.531,14.422],[9.622,14.814],[9.772,15.174],[9.979,15.502],[10.24,15.8],[10.62,16.108],[11.041,16.326],[11.501,16.457]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34]]],[[[19.08,21.09],[19.409,20.728],[19.719,20.36],[20.01,19.984],[20.281,19.602],[20.533,19.213],[20.766,18.817],[20.978,18.414],[21.171,18.004],[21.344,17.587],[21.497,17.163],[21.63,16.732],[21.743,16.294],[21.835,15.85],[21.907,15.398],[21.959,14.939],[21.99,14.473],[22,14],[21.99,13.51],[21.959,13.03],[21.907,12.558],[21.835,12.095],[21.743,11.641],[21.63,11.196],[21.497,10.76],[21.344,10.333],[21.171,9.914],[20.978,9.505],[20.766,9.105],[20.533,8.713],[20.281,8.331],[20.01,7.957],[19.719,7.593],[19.409,7.237],[19.08,6.89],[17.91,8.11],[18.239,8.457],[18.543,8.815],[18.823,9.184],[19.079,9.565],[19.311,9.958],[19.518,10.362],[19.701,10.777],[19.86,11.204],[19.994,11.642],[20.104,12.091],[20.19,12.552],[20.251,13.024],[20.288,13.506],[20.3,14],[20.288,14.494],[20.251,14.978],[20.19,15.452],[20.104,15.914],[19.994,16.367],[19.86,16.808],[19.701,17.238],[19.518,17.656],[19.311,18.063],[19.079,18.459],[18.823,18.842],[18.543,19.214],[18.239,19.573],[17.91,19.92]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63]]],[[[6.09,19.92],[5.761,19.573],[5.457,19.215],[5.177,18.845],[4.921,18.464],[4.689,18.071],[4.482,17.666],[4.299,17.249],[4.14,16.82],[4.006,16.38],[3.896,15.928],[3.81,15.464],[3.749,14.988],[3.712,14.5],[3.7,14],[3.712,13.501],[3.749,13.014],[3.81,12.54],[3.896,12.078],[4.006,11.629],[4.14,11.192],[4.299,10.766],[4.482,10.353],[4.689,9.951],[4.921,9.56],[5.177,9.181],[5.457,8.813],[5.761,8.456],[6.09,8.11],[4.92,6.89],[4.591,7.252],[4.281,7.621],[3.99,7.997],[3.719,8.381],[3.467,8.771],[3.234,9.169],[3.022,9.574],[2.829,9.985],[2.656,10.404],[2.503,10.83],[2.37,11.262],[2.257,11.701],[2.165,12.148],[2.093,12.601],[2.041,13.06],[2.01,13.527],[2,14],[2.01,14.473],[2.041,14.939],[2.093,15.398],[2.165,15.85],[2.257,16.294],[2.37,16.732],[2.503,17.163],[2.656,17.587],[2.829,18.004],[3.022,18.414],[3.234,18.817],[3.467,19.213],[3.719,19.602],[3.99,19.984],[4.281,20.36],[4.591,20.728],[4.92,21.09]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63]]],[[[7.31,18.7],[8.5,17.5],[8.185,17.184],[7.907,16.851],[7.667,16.499],[7.463,16.129],[7.296,15.741],[7.167,15.334],[7.074,14.908],[7.019,14.464],[7,14],[7.019,13.563],[7.074,13.137],[7.167,12.724],[7.296,12.322],[7.463,11.933],[7.667,11.556],[7.907,11.192],[8.185,10.84],[8.5,10.5],[7.31,9.28],[6.961,9.651],[6.646,10.035],[6.363,10.43],[6.114,10.836],[5.898,11.254],[5.715,11.684],[5.566,12.125],[5.45,12.577],[5.366,13.04],[5.317,13.515],[5.3,14],[5.317,14.485],[5.366,14.958],[5.45,15.42],[5.566,15.869],[5.715,16.308],[5.898,16.734],[6.114,17.15],[6.363,17.554],[6.646,17.947],[6.961,18.329]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41]]],[[[16.69,18.7],[17.017,18.351],[17.314,17.987],[17.583,17.608],[17.824,17.212],[18.035,16.801],[18.218,16.375],[18.372,15.932],[18.497,15.473],[18.593,14.998],[18.661,14.507],[18.7,14],[18.683,13.515],[18.634,13.04],[18.55,12.577],[18.434,12.125],[18.285,11.684],[18.102,11.254],[17.886,10.836],[17.637,10.43],[17.354,10.035],[17.039,9.651],[16.69,9.28],[15.5,10.5],[15.815,10.813],[16.093,11.145],[16.333,11.496],[16.537,11.867],[16.704,12.256],[16.833,12.664],[16.926,13.09],[16.981,13.536],[17,14],[16.981,14.437],[16.926,14.863],[16.833,15.276],[16.704,15.678],[16.537,16.067],[16.333,16.444],[16.093,16.808],[15.815,17.16],[15.5,17.5]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41]]]]],
  ["electronics/wifi", 3, [[[[12,21],[11.495,20.993],[10.994,20.972],[10.497,20.938],[10.003,20.89],[9.513,20.829],[9.027,20.755],[8.546,20.668],[8.069,20.569],[7.597,20.457],[7.129,20.332],[6.667,20.196],[6.21,20.047],[5.758,19.887],[5.312,19.715],[4.872,19.532],[4.438,19.338],[4.01,19.132],[3.588,18.916],[3.173,18.689],[2.764,18.451],[2.362,18.204],[1.967,17.946],[1.58,17.678],[1.2,17.4],[3,15],[3.38,15.276],[3.768,15.541],[4.166,15.793],[4.572,16.034],[4.986,16.262],[5.408,16.477],[5.837,16.679],[6.275,16.868],[6.719,17.043],[7.17,17.205],[7.628,17.352],[8.092,17.485],[8.562,17.604],[9.038,17.707],[9.519,17.796],[10.006,17.868],[10.498,17.926],[10.994,17.967],[11.495,17.992],[12,18],[12.505,17.992],[13.006,17.967],[13.502,17.926],[13.994,17.868],[14.481,17.796],[14.962,17.707],[15.438,17.604],[15.908,17.485],[16.372,17.352],[16.83,17.205],[17.281,17.043],[17.725,16.868],[18.163,16.679],[18.592,16.477],[19.014,16.262],[19.428,16.034],[19.834,15.793],[20.232,15.541],[20.62,15.276],[21,15],[22.8,17.4],[22.42,17.678],[22.033,17.946],[21.638,18.204],[21.236,18.451],[20.827,18.689],[20.412,18.916],[19.99,19.132],[19.562,19.338],[19.128,19.532],[18.688,19.715],[18.242,19.887],[17.79,20.047],[17.333,20.196],[16.871,20.332],[16.403,20.457],[15.931,20.569],[15.454,20.668],[14.973,20.755],[14.487,20.829],[13.997,20.89],[13.503,20.938],[13.006,20.972],[12.505,20.993]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89]]],[[[12,15],[11.496,14.99],[10.998,14.959],[10.505,14.908],[10.019,14.837],[9.539,14.747],[9.065,14.639],[8.599,14.512],[8.141,14.366],[7.691,14.203],[7.25,14.023],[6.817,13.826],[6.393,13.612],[5.979,13.382],[5.576,13.137],[5.182,12.876],[4.8,12.6],[6.6,10.2],[6.983,10.473],[7.38,10.726],[7.791,10.958],[8.216,11.169],[8.653,11.358],[9.101,11.524],[9.561,11.666],[10.031,11.784],[10.511,11.878],[10.999,11.945],[11.496,11.986],[12,12],[12.504,11.986],[13.001,11.945],[13.489,11.878],[13.969,11.784],[14.439,11.666],[14.899,11.524],[15.347,11.358],[15.784,11.169],[16.209,10.958],[16.62,10.726],[17.017,10.473],[17.4,10.2],[19.2,12.6],[18.818,12.876],[18.424,13.137],[18.021,13.382],[17.607,13.612],[17.183,13.826],[16.75,14.023],[16.309,14.203],[15.859,14.366],[15.401,14.512],[14.935,14.639],[14.461,14.747],[13.981,14.837],[13.495,14.908],[13.002,14.959],[12.504,14.99]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57]]],[[[12,3],[15.6,7.8],[15.214,8.067],[14.805,8.304],[14.377,8.509],[13.931,8.681],[13.469,8.818],[12.991,8.918],[12.501,8.979],[12,9],[11.499,8.979],[11.009,8.918],[10.531,8.818],[10.069,8.681],[9.623,8.509],[9.195,8.304],[8.786,8.067],[8.4,7.8]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]]]]],
  ["electronics/bluetooth", 1, [[[[17.71,16.29],[12,22],[11,22],[11,14.42],[6.41,19],[5,17.59],[10.59,12],[5,6.42],[6.41,5],[11,9.59],[11,2],[12,2],[17.71,7.71],[13.41,12],[14.88,7.71],[13,5.83],[13,9.59],[13,18.17],[14.88,16.29],[13,14.42]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13],[14,15,16],[17,18,19]]]]],
  ["electronics/fan", 1, [[[[12.5,22],[13.087,21.978],[13.62,21.916],[14.101,21.816],[14.531,21.682],[14.91,21.517],[15.241,21.324],[15.524,21.108],[15.76,20.87],[15.95,20.616],[16.096,20.347],[16.197,20.067],[16.257,19.781],[16.275,19.49],[16.252,19.199],[16.191,18.91],[16.091,18.628],[15.954,18.355],[15.781,18.095],[15.573,17.851],[15.331,17.627],[15.056,17.425],[14.75,17.25],[14.359,17.008],[14.029,16.709],[13.757,16.365],[13.536,15.988],[13.361,15.591],[13.228,15.184],[13.13,14.78],[13.478,14.61],[13.8,14.4],[14.092,14.153],[14.35,13.87],[14.814,14.105],[15.278,14.312],[15.742,14.489],[16.204,14.637],[16.66,14.757],[17.111,14.847],[17.553,14.908],[17.986,14.94],[18.406,14.943],[18.813,14.917],[19.204,14.862],[19.578,14.777],[19.932,14.664],[20.265,14.522],[20.576,14.35],[20.861,14.15],[21.12,13.92],[21.35,13.662],[21.55,13.374],[21.718,13.057],[21.852,12.712],[21.95,12.337],[22.01,11.933],[22.03,11.5],[22.008,10.913],[21.946,10.38],[21.846,9.9],[21.712,9.47],[21.547,9.091],[21.354,8.761],[21.138,8.479],[20.9,8.244],[20.646,8.054],[20.377,7.91],[20.098,7.809],[19.811,7.75],[19.52,7.734],[19.229,7.757],[18.94,7.82],[18.658,7.921],[18.385,8.059],[18.125,8.234],[17.881,8.443],[17.657,8.686],[17.455,8.962],[17.28,9.27],[17.033,9.661],[16.73,9.991],[16.383,10.263],[16.003,10.484],[15.603,10.659],[15.195,10.792],[14.79,10.89],[14.62,10.543],[14.41,10.223],[14.163,9.928],[13.88,9.66],[14.114,9.198],[14.32,8.734],[14.496,8.271],[14.643,7.811],[14.762,7.356],[14.851,6.906],[14.912,6.465],[14.943,6.034],[14.945,5.615],[14.919,5.209],[14.863,4.819],[14.779,4.446],[14.665,4.093],[14.523,3.76],[14.351,3.451],[14.15,3.166],[13.921,2.908],[13.662,2.678],[13.374,2.478],[13.058,2.311],[12.712,2.178],[12.337,2.08],[11.933,2.02],[11.5,2],[10.914,2.022],[10.381,2.084],[9.9,2.185],[9.471,2.319],[9.092,2.485],[8.762,2.678],[8.481,2.895],[8.246,3.133],[8.057,3.388],[7.913,3.657],[7.812,3.938],[7.754,4.225],[7.738,4.516],[7.762,4.808],[7.825,5.097],[7.926,5.38],[8.064,5.654],[8.237,5.914],[8.446,6.159],[8.689,6.383],[8.964,6.585],[9.27,6.76],[9.658,7.002],[9.985,7.299],[10.256,7.64],[10.477,8.014],[10.653,8.408],[10.789,8.81],[10.89,9.21],[10.535,9.382],[10.206,9.595],[9.91,9.846],[9.65,10.13],[9.188,9.897],[8.724,9.693],[8.262,9.517],[7.802,9.37],[7.347,9.252],[6.898,9.163],[6.457,9.103],[6.027,9.071],[5.608,9.068],[5.203,9.095],[4.813,9.15],[4.441,9.234],[4.088,9.347],[3.757,9.488],[3.448,9.659],[3.163,9.859],[2.906,10.088],[2.676,10.345],[2.477,10.632],[2.31,10.947],[2.177,11.292],[2.08,11.666],[2.02,12.068],[2,12.5],[2.022,13.087],[2.084,13.62],[2.184,14.101],[2.317,14.531],[2.482,14.91],[2.674,15.241],[2.89,15.524],[3.127,15.759],[3.381,15.949],[3.649,16.095],[3.928,16.196],[4.214,16.255],[4.504,16.273],[4.794,16.25],[5.082,16.188],[5.364,16.087],[5.636,15.949],[5.896,15.775],[6.14,15.566],[6.364,15.323],[6.565,15.048],[6.74,14.74],[6.986,14.349],[7.288,14.021],[7.633,13.751],[8.011,13.532],[8.409,13.359],[8.816,13.227],[9.22,13.13],[9.386,13.478],[9.598,13.8],[9.85,14.092],[10.14,14.35],[9.906,14.812],[9.7,15.276],[9.524,15.738],[9.377,16.198],[9.258,16.653],[9.169,17.102],[9.108,17.543],[9.076,17.973],[9.074,18.392],[9.1,18.797],[9.155,19.187],[9.239,19.559],[9.352,19.912],[9.493,20.243],[9.664,20.552],[9.864,20.837],[10.092,21.094],[10.35,21.324],[10.636,21.523],[10.951,21.69],[11.295,21.823],[11.668,21.92],[12.069,21.98],[12,13],[11.617,12.924],[11.293,12.707],[11.076,12.383],[11,12],[11.076,11.617],[11.293,11.293],[11.617,11.076],[12,11],[12.383,11.076],[12.707,11.293],[12.924,11.617],[13,12],[12.924,12.383],[12.707,12.707],[12.383,12.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227],[228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243]]]]],
  ["electronics/speaker", 2, [[[[17,22],[7,22],[6.54,21.947],[6.118,21.798],[5.747,21.562],[5.438,21.253],[5.202,20.882],[5.053,20.46],[5,20],[5,4],[5.068,3.482],[5.268,3],[5.586,2.586],[6,2.268],[6.482,2.068],[7,2],[17,2],[17.518,2.068],[18,2.268],[18.414,2.586],[18.732,3],[18.932,3.482],[19,4],[19,20],[18.947,20.46],[18.796,20.882],[18.559,21.253],[18.249,21.562],[17.878,21.798],[17.457,21.947],[12,4],[11.477,4.027],[10.96,4.109],[10.455,4.245],[9.966,4.432],[9.5,4.67],[9.061,4.955],[8.654,5.284],[8.284,5.654],[7.955,6.061],[7.67,6.5],[7.432,6.966],[7.245,7.455],[7.109,7.96],[7.027,8.477],[7,9],[7.027,9.523],[7.109,10.04],[7.245,10.545],[7.432,11.034],[7.67,11.5],[7.955,11.939],[8.284,12.346],[8.654,12.716],[9.061,13.045],[9.5,13.33],[9.966,13.568],[10.455,13.755],[10.96,13.891],[11.477,13.973],[12,14],[12.523,13.973],[13.04,13.891],[13.545,13.755],[14.034,13.568],[14.5,13.33],[14.939,13.045],[15.346,12.716],[15.716,12.346],[16.045,11.939],[16.33,11.5],[16.568,11.034],[16.755,10.545],[16.891,10.04],[16.973,9.523],[17,9],[16.973,8.477],[16.891,7.96],[16.755,7.455],[16.568,6.966],[16.33,6.5],[16.045,6.061],[15.716,5.654],[15.346,5.284],[14.939,4.955],[14.5,4.67],[14.034,4.432],[13.545,4.245],[13.04,4.109],[12.523,4.027],[12,20],[12.518,19.932],[13,19.732],[13.414,19.414],[13.732,19],[13.932,18.518],[14,18],[13.932,17.482],[13.732,17],[13.414,16.586],[13,16.268],[12.518,16.068],[12,16],[11.54,16.053],[11.118,16.204],[10.747,16.441],[10.438,16.751],[10.202,17.122],[10.053,17.543],[10,18],[10.053,18.46],[10.202,18.882],[10.438,19.253],[10.747,19.562],[11.118,19.798],[11.54,19.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29],[30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89],[90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115]]],[[[12,12],[11.479,11.954],[10.974,11.819],[10.5,11.598],[10.072,11.298],[9.702,10.928],[9.402,10.5],[9.181,10.026],[9.046,9.521],[9,9],[9.046,8.479],[9.181,7.974],[9.402,7.5],[9.702,7.072],[10.072,6.702],[10.5,6.402],[10.974,6.181],[11.479,6.046],[12,6],[12.521,6.046],[13.026,6.181],[13.5,6.402],[13.928,6.702],[14.298,7.072],[14.598,7.5],[14.819,7.974],[14.954,8.479],[15,9],[14.954,9.521],[14.819,10.026],[14.598,10.5],[14.298,10.928],[13.928,11.298],[13.5,11.598],[13.026,11.819],[12.521,11.954]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35]]]]],
  ["electronics/thermometer", 1, [[[[15,11],[15,19],[14.954,19.521],[14.819,20.026],[14.598,20.5],[14.298,20.928],[13.928,21.298],[13.5,21.598],[13.026,21.819],[12.521,21.954],[12,22],[11.479,21.954],[10.974,21.819],[10.5,21.598],[10.072,21.298],[9.702,20.928],[9.402,20.5],[9.181,20.026],[9.046,19.521],[9,19],[9,11],[8.608,10.674],[8.252,10.31],[7.935,9.911],[7.66,9.482],[7.429,9.027],[7.247,8.552],[7.114,8.06],[7.031,7.557],[7,7.048],[7.021,6.539],[7.094,6.035],[7.218,5.54],[7.391,5.061],[7.613,4.602],[7.879,4.168],[8.189,3.763],[8.538,3.392],[8.924,3.059],[9.341,2.766],[9.785,2.517],[10.253,2.315],[10.739,2.162],[11.238,2.058],[11.745,2.006],[12.255,2.006],[12.762,2.058],[13.261,2.162],[13.747,2.315],[14.215,2.517],[14.659,2.766],[15.076,3.059],[15.462,3.392],[15.811,3.763],[16.121,4.168],[16.387,4.602],[16.609,5.061],[16.782,5.54],[16.906,6.035],[16.979,6.539],[17,7.048],[16.969,7.557],[16.886,8.06],[16.753,8.552],[16.571,9.027],[16.34,9.482],[16.065,9.911],[15.748,10.31],[15.392,10.674],[12,20],[12.383,19.924],[12.707,19.707],[12.924,19.383],[13,19],[13,16],[11,16],[11,19],[11.076,19.383],[11.293,19.707],[11.617,19.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68],[69,70,71,72,73,74,75,76,77,78,79]]]]],
  ["electronics/gauge", 5, [[[[12,22],[11.494,21.987],[10.988,21.949],[10.486,21.885],[9.987,21.795],[9.493,21.681],[9.006,21.541],[8.527,21.378],[8.056,21.19],[7.596,20.978],[7.147,20.743],[6.71,20.486],[6.287,20.208],[5.879,19.908],[5.486,19.588],[5.11,19.248],[4.752,18.89],[4.412,18.514],[4.092,18.121],[3.792,17.713],[3.514,17.29],[3.257,16.853],[3.022,16.404],[2.81,15.944],[2.622,15.473],[2.459,14.994],[2.319,14.507],[2.205,14.013],[2.115,13.514],[2.051,13.012],[2.013,12.506],[2,12],[2.013,11.494],[2.051,10.988],[2.115,10.486],[2.205,9.987],[2.319,9.493],[2.459,9.006],[2.622,8.527],[2.81,8.056],[3.022,7.596],[3.257,7.147],[3.514,6.71],[3.792,6.287],[4.092,5.879],[4.412,5.486],[4.752,5.11],[5.11,4.752],[5.486,4.412],[5.879,4.092],[6.287,3.792],[6.71,3.514],[7.147,3.257],[7.596,3.022],[8.056,2.81],[8.527,2.622],[9.006,2.459],[9.493,2.319],[9.987,2.205],[10.486,2.115],[10.988,2.051],[11.494,2.013],[12,2],[12.506,2.013],[13.012,2.051],[13.514,2.115],[14.013,2.205],[14.507,2.319],[14.994,2.459],[15.473,2.622],[15.944,2.81],[16.404,3.022],[16.853,3.257],[17.29,3.514],[17.713,3.792],[18.121,4.092],[18.514,4.412],[18.89,4.752],[19.248,5.11],[19.588,5.486],[19.908,5.879],[20.208,6.287],[20.486,6.71],[20.743,7.147],[20.978,7.596],[21.19,8.056],[21.378,8.527],[21.541,9.006],[21.681,9.493],[21.795,9.987],[21.885,10.486],[21.949,10.988],[21.987,11.494],[22,12],[21.987,12.506],[21.949,13.012],[21.885,13.514],[21.795,14.013],[21.681,14.507],[21.541,14.994],[21.378,15.473],[21.19,15.944],[20.978,16.404],[20.743,16.853],[20.486,17.29],[20.208,17.713],[19.908,18.121],[19.588,18.514],[19.248,18.89],[18.89,19.248],[18.514,19.588],[18.121,19.908],[17.713,20.208],[17.29,20.486],[16.853,20.743],[16.404,20.978],[15.944,21.19],[15.473,21.378],[14.994,21.541],[14.507,21.681],[14.013,21.795],[13.514,21.885],[13.012,21.949],[12.506,21.987],[12,20],[12.502,19.984],[13.003,19.937],[13.499,19.858],[13.99,19.749],[14.472,19.608],[14.945,19.438],[15.406,19.239],[15.854,19.01],[16.287,18.755],[16.702,18.472],[17.099,18.164],[17.476,17.832],[17.832,17.476],[18.164,17.099],[18.472,16.702],[18.755,16.287],[19.01,15.854],[19.239,15.406],[19.438,14.945],[19.608,14.472],[19.749,13.99],[19.858,13.499],[19.937,13.003],[19.984,12.502],[20,12],[19.985,11.49],[19.94,10.991],[19.865,10.501],[19.762,10.023],[19.631,9.557],[19.473,9.103],[19.288,8.662],[19.076,8.236],[18.84,7.823],[18.579,7.426],[18.293,7.044],[17.985,6.679],[17.653,6.331],[17.3,6],[16.94,6.312],[16.56,6.6],[16.163,6.861],[15.748,7.096],[15.319,7.305],[14.875,7.488],[14.419,7.643],[13.952,7.77],[13.475,7.87],[12.99,7.942],[12.498,7.985],[12,8],[11.504,7.985],[11.017,7.942],[10.539,7.87],[10.07,7.77],[9.611,7.643],[9.162,7.488],[8.724,7.305],[8.296,7.096],[7.88,6.861],[7.475,6.6],[7.081,6.312],[6.7,6],[6.347,6.331],[6.015,6.679],[5.707,7.044],[5.421,7.426],[5.16,7.823],[4.924,8.236],[4.713,8.662],[4.527,9.103],[4.369,9.557],[4.238,10.023],[4.135,10.501],[4.06,10.991],[4.015,11.49],[4,12],[4.016,12.502],[4.063,13.003],[4.142,13.499],[4.251,13.99],[4.392,14.472],[4.562,14.945],[4.761,15.406],[4.99,15.854],[5.245,16.287],[5.528,16.702],[5.836,17.099],[6.168,17.476],[6.524,17.832],[6.901,18.164],[7.298,18.472],[7.713,18.755],[8.146,19.01],[8.594,19.239],[9.055,19.438],[9.528,19.608],[10.01,19.749],[10.501,19.858],[10.997,19.937],[11.498,19.984]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123],[124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225]]],[[[14,18.11],[13.633,18.024],[13.32,17.8],[13.1,17.46],[11.81,14.23],[11.71,14],[11.3,13.882],[10.928,13.69],[10.605,13.431],[10.339,13.112],[10.14,12.74],[10.019,12.293],[10.003,11.846],[10.084,11.413],[10.258,11.011],[10.516,10.655],[10.852,10.359],[11.26,10.14],[11.707,10.019],[12.154,10.003],[12.587,10.084],[12.989,10.258],[13.345,10.516],[13.641,10.852],[13.86,11.26],[13.971,11.666],[13.994,12.081],[13.933,12.491],[13.79,12.882],[13.57,13.24],[13.67,13.5],[14.96,16.71],[14.97,16.74],[15.039,17.129],[14.956,17.503],[14.741,17.82],[14.41,18.04],[14.213,18.094]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37]]],[[[10,18],[9.617,17.924],[9.293,17.707],[9.076,17.383],[9,17],[9.076,16.617],[9.293,16.293],[9.617,16.076],[10,16],[10.383,16.076],[10.707,16.293],[10.924,16.617],[11,17],[10.924,17.383],[10.707,17.707],[10.383,17.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]]],[[[7,15],[6.617,14.924],[6.293,14.707],[6.076,14.383],[6,14],[6.076,13.617],[6.293,13.293],[6.617,13.076],[7,13],[7.383,13.076],[7.707,13.293],[7.924,13.617],[8,14],[7.924,14.383],[7.707,14.707],[7.383,14.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]]],[[[17,15],[16.617,14.924],[16.293,14.707],[16.076,14.383],[16,14],[16.076,13.617],[16.293,13.293],[16.617,13.076],[17,13],[17.383,13.076],[17.707,13.293],[17.924,13.617],[18,14],[17.924,14.383],[17.707,14.707],[17.383,14.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]]]]],
  ["arduino/developer-board", 5, [[[[22,15],[22,17],[20,17],[20,19],[19.932,19.518],[19.732,20],[19.414,20.414],[19,20.732],[18.518,20.932],[18,21],[4,21],[3.482,20.932],[3,20.732],[2.586,20.414],[2.268,20],[2.068,19.518],[2,19],[2,5],[2.068,4.482],[2.268,4],[2.586,3.586],[3,3.268],[3.482,3.068],[4,3],[18,3],[18.518,3.068],[19,3.268],[19.414,3.586],[19.732,4],[19.932,4.482],[20,5],[20,7],[22,7],[22,9],[20,9],[20,11],[22,11],[22,13],[20,13],[20,15],[18,5],[4,5],[4,19],[18,19]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39],[40,41,42,43]]],[[[6,17],[11,17],[11,12],[6,12]],[[0,1,2,3]]],[[[12,13],[16,13],[16,7],[12,7]],[[0,1,2,3]]],[[[6,11],[11,11],[11,7],[6,7]],[[0,1,2,3]]],[[[12,17],[16,17],[16,14],[12,14]],[[0,1,2,3]]]]],
  ["arduino/expansion-card", 2, [[[[6,17],[6,8],[7,8],[7,7],[14,7],[14,8],[22,8],[22,17],[17.5,15],[18.056,14.937],[18.585,14.752],[19.059,14.455],[19.455,14.059],[19.752,13.585],[19.937,13.056],[20,12.5],[19.937,11.944],[19.752,11.415],[19.455,10.941],[19.059,10.545],[18.585,10.248],[18.056,10.063],[17.5,10],[16.944,10.063],[16.415,10.248],[15.941,10.545],[15.545,10.941],[15.248,11.415],[15.063,11.944],[15,12.5],[15.063,13.056],[15.248,13.585],[15.545,14.059],[15.941,14.455],[16.415,14.752],[16.944,14.937]],[[0,1,2,3,4,5,6,7],[8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35]]],[[[2,17],[2,15.5],[3,15.5],[3,7],[4.5,7],[4.5,17],[4.01,17],[3.505,17],[2.995,17],[2.49,17]],[[0,1,2,3,4,5,6,7,8,9]]]]],
  ["arduino/led-outline", 1, [[[[12,18],[11.478,17.966],[10.965,17.864],[10.469,17.696],[10,17.464],[9.565,17.173],[9.172,16.828],[8.827,16.435],[8.536,16],[8.304,15.531],[8.136,15.035],[8.034,14.522],[8,14],[8,8],[6,8],[6,6],[9,6],[9,1],[11,1],[11,6],[13,6],[13,1],[15,1],[15,6],[18,6],[18,8],[16,8],[16,14],[15.966,14.522],[15.864,15.035],[15.696,15.531],[15.464,16],[15.173,16.435],[14.828,16.828],[14.435,17.173],[14,17.464],[13.531,17.696],[13.035,17.864],[12.522,17.966],[12,16],[12.518,15.932],[13,15.732],[13.414,15.414],[13.732,15],[13.932,14.518],[14,14],[14,9],[10,9],[10,14],[10.068,14.518],[10.268,15],[10.586,15.414],[11,15.732],[11.482,15.932]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38],[39,40,41,42,43,44,45,46,47,48,49,50,51,52,53]]]]],
  ["arduino/usb", 1, [[[[15,17],[15,13],[16,13],[16,11],[13,11],[13,19],[15,19],[12,23],[9,19],[11,19],[11,11],[8,11],[8,13.07],[8.332,13.282],[8.622,13.546],[8.862,13.855],[9.044,14.204],[9.16,14.588],[9.2,15],[9.155,15.445],[9.026,15.858],[8.823,16.232],[8.554,16.558],[8.228,16.826],[7.854,17.028],[7.442,17.156],[7,17.2],[6.555,17.156],[6.142,17.028],[5.768,16.826],[5.442,16.558],[5.174,16.232],[4.972,15.858],[4.844,15.445],[4.8,15],[4.84,14.588],[4.956,14.204],[5.137,13.855],[5.378,13.546],[5.668,13.282],[6,13.07],[6,11],[6.068,10.482],[6.268,10],[6.586,9.586],[7,9.268],[7.482,9.068],[8,9],[11,9],[11,5.95],[10.665,5.74],[10.373,5.473],[10.134,5.159],[9.953,4.803],[9.84,4.415],[9.8,4],[9.875,3.431],[10.095,2.9],[10.444,2.444],[10.9,2.095],[11.431,1.875],[12,1.8],[12.569,1.875],[13.1,2.095],[13.556,2.444],[13.905,2.9],[14.125,3.431],[14.2,4],[14.16,4.415],[14.047,4.803],[13.866,5.159],[13.627,5.473],[13.335,5.74],[13,5.95],[13,9],[16,9],[16.518,9.068],[17,9.268],[17.414,9.586],[17.732,10],[17.932,10.482],[18,11],[18,13],[19,13],[19,17]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84]]]]],
  ["arduino/usb-port", 3, [[[[8,22],[7.543,21.947],[7.122,21.796],[6.751,21.559],[6.441,21.249],[6.204,20.878],[6.053,20.457],[6,20],[6,12],[5,12],[5,8],[9,4],[9,2],[15,2],[15,4],[19,8],[19,12],[18,12],[18,20],[17.947,20.457],[17.798,20.878],[17.562,21.249],[17.253,21.559],[16.882,21.796],[16.46,21.947],[16,22],[8,20],[16,20],[16,12],[8,12]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29]]],[[[9,17],[9,15],[11,15],[11,17]],[[0,1,2,3]]],[[[13,17],[13,15],[15,15],[15,17]],[[0,1,2,3]]]]],
  ["3dprint/printer-3d", 2, [[[[19,22],[19.521,21.954],[20.026,21.819],[20.5,21.598],[20.928,21.298],[21.298,20.928],[21.598,20.5],[21.819,20.026],[21.954,19.521],[22,19],[22,13],[18,13],[18,17],[6,17],[6,13],[2,13],[2,19],[2.046,19.521],[2.181,20.026],[2.402,20.5],[2.702,20.928],[3.072,21.298],[3.5,21.598],[3.974,21.819],[4.479,21.954],[5,22],[19,18],[19.383,18.076],[19.707,18.293],[19.924,18.617],[20,19],[19.924,19.383],[19.707,19.707],[19.383,19.924],[19,20],[18.617,19.924],[18.293,19.707],[18.076,19.383],[18,19],[18.076,18.617],[18.293,18.293],[18.617,18.076]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41]]],[[[18,5.75],[17.934,5.391],[17.75,5.089],[17.47,4.87],[12.57,2.18],[12.3,2.045],[12,2],[11.696,2.045],[11.43,2.18],[6.53,4.87],[6.25,5.089],[6.066,5.391],[6,5.75],[6,11],[6.066,11.359],[6.25,11.661],[6.53,11.88],[11.43,14.32],[11.696,14.455],[12,14.5],[12.3,14.455],[12.57,14.32],[17.47,11.88],[17.75,11.661],[17.934,11.359],[18,11],[8,6.34],[11,4.71],[11,7.67],[8,9.29],[16,6.34],[16,9.29],[13,7.67],[13,4.71],[12,12.35],[9.04,11],[12,9.4],[14.96,11]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29],[30,31,32,33],[34,35,36,37]]]]],
  ["3dprint/printer-3d-nozzle", 2, [[[[7,22],[17,22],[17,16],[19,16],[19,11],[16.5,11],[13,7],[11,7],[7.5,11],[5,11],[5,16],[7,16]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[10,2],[2,2],[2,4],[10,4],[10.383,4.076],[10.707,4.293],[10.924,4.617],[11,5],[11,6],[13,6],[13,5],[12.954,4.479],[12.819,3.974],[12.598,3.5],[12.298,3.072],[11.928,2.702],[11.5,2.402],[11.026,2.181],[10.521,2.046]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18]]]]],
  ["3dprint/cube-outline", 1, [[[[21,7.5],[20.934,7.141],[20.75,6.839],[20.47,6.62],[12.57,2.18],[12.304,2.045],[12,2],[11.696,2.045],[11.43,2.18],[3.53,6.62],[3.25,6.839],[3.066,7.141],[3,7.5],[3,16.5],[3.066,16.859],[3.25,17.161],[3.53,17.38],[11.43,21.82],[11.696,21.955],[12,22],[12.304,21.955],[12.57,21.82],[20.47,17.38],[20.75,17.161],[20.934,16.859],[21,16.5],[5,8.09],[11,4.71],[11,11.42],[5,14.79],[19,8.09],[19,14.79],[13,11.42],[13,4.71],[12,19.85],[6.04,16.5],[12,13.15],[17.96,16.5]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29],[30,31,32,33],[34,35,36,37]]]]],
  ["3dprint/cube", 1, [[[[21,7.5],[20.934,7.141],[20.75,6.839],[20.47,6.62],[12.57,2.18],[12.304,2.045],[12,2],[11.696,2.045],[11.43,2.18],[3.53,6.62],[3.25,6.839],[3.066,7.141],[3,7.5],[3,16.5],[3.066,16.859],[3.25,17.161],[3.53,17.38],[11.43,21.82],[11.696,21.955],[12,22],[12.304,21.955],[12.57,21.82],[20.47,17.38],[20.75,17.161],[20.934,16.859],[21,16.5],[12,19.85],[6.04,16.5],[12,13.15],[17.96,16.5]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29]]]]],
  ["3dprint/layers-triple", 3, [[[[12,24],[3,17],[4.63,15.73],[12,10],[19.36,15.73],[21,17]],[[0,1,2,3,4,5]]],[[[19.37,8.27],[12,2.53],[4.62,8.26],[3,7],[12,0],[21,7]],[[0,1,2,3,4,5]]],[[[19.37,13.27],[12,7.53],[4.62,13.26],[3,12],[12,5],[21,12]],[[0,1,2,3,4,5]]]]],
  ["3dprint/hexagon-multiple", 3, [[[[10.25,11],[10.511,10.926],[10.69,10.74],[12.91,6.78],[13,6.5],[12.91,6.22],[10.69,2.26],[10.511,2.074],[10.25,2],[5.75,2],[5.489,2.074],[5.31,2.26],[3.09,6.22],[3,6.5],[3.09,6.78],[5.31,10.74],[5.489,10.926],[5.75,11]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]]],[[[10.25,22],[10.511,21.926],[10.69,21.74],[12.91,17.78],[13,17.5],[12.91,17.22],[10.69,13.26],[10.511,13.074],[10.25,13],[5.75,13],[5.489,13.074],[5.31,13.26],[3.09,17.22],[3,17.5],[3.09,17.78],[5.31,21.74],[5.489,21.926],[5.75,22]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]]],[[[19.5,16.5],[19.761,16.426],[19.94,16.24],[22.16,12.28],[22.25,12],[22.16,11.72],[19.94,7.76],[19.761,7.574],[19.5,7.5],[15,7.5],[14.739,7.574],[14.56,7.76],[12.34,11.72],[12.25,12],[12.34,12.28],[14.56,16.24],[14.739,16.426],[15,16.5]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]]]]],
  ["screws/screw-flat-top", 5, [[[[8,22],[7.844,21.984],[7.5,21.875],[7.156,21.578],[7,21],[10,19],[14,19],[17,21],[16.984,21.156],[16.875,21.5],[16.578,21.844],[16,22],[15.745,22],[15.369,22],[14.89,22],[14.328,22],[13.701,22],[13.029,22],[12.331,22],[11.625,22],[10.931,22],[10.268,22],[9.654,22],[9.109,22],[8.653,22],[8.303,22],[8.079,22]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26]]],[[[14.5,17.7],[13.5,17],[13.5,18],[10.5,18],[10.5,15],[9.5,14.3],[9.5,13.3],[14.5,16.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,13.7],[13.5,13],[13.5,15],[10.5,13],[10.5,11],[9.5,10.3],[9.5,9.3],[14.5,12.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,9.7],[13.5,9],[13.5,11],[10.5,9],[10.5,7],[9.5,6.3],[9.5,5.3],[14.5,8.6]],[[0,1,2,3,4,5,6,7]]],[[[13.5,7],[13.5,5],[12,2],[10.5,5]],[[0,1,2,3]]]]],
  ["screws/screw-round-top", 5, [[[[7,19],[17,19],[16.986,19.038],[16.942,19.146],[16.864,19.312],[16.749,19.526],[16.593,19.778],[16.392,20.056],[16.143,20.35],[15.843,20.65],[15.488,20.944],[15.074,21.222],[14.598,21.474],[14.056,21.688],[13.445,21.854],[12.761,21.962],[12,22],[11.239,21.962],[10.555,21.854],[9.944,21.688],[9.402,21.474],[8.926,21.222],[8.512,20.944],[8.157,20.65],[7.857,20.35],[7.608,20.056],[7.407,19.778],[7.251,19.526],[7.136,19.312],[7.058,19.146],[7.014,19.038]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]]],[[[14.5,17.7],[13.5,17],[13.5,18],[10.5,18],[10.5,15],[9.5,14.3],[9.5,13.3],[14.5,16.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,13.7],[13.5,13],[13.5,15],[10.5,13],[10.5,11],[9.5,10.3],[9.5,9.3],[14.5,12.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,9.7],[13.5,9],[13.5,11],[10.5,9],[10.5,7],[9.5,6.3],[9.5,5.3],[14.5,8.6]],[[0,1,2,3,4,5,6,7]]],[[[13.5,7],[13.5,5],[12,2],[10.5,5]],[[0,1,2,3]]]]],
  ["screws/screw-lag", 4, [[[[9,18],[9,15],[10,14.3],[10,10.6],[9,10],[9,9],[15,12.9],[15,14],[14,13.3],[14,13.575],[14,14.3],[15,15],[15,18]],[[0,1,2,3,4,5,6,7,8,9,10,11,12]]],[[[7,22],[7,19],[17,19],[17,22]],[[0,1,2,3]]],[[[14,11.3],[10,8.6],[10,6.6],[9,6],[9,5],[15,8.9],[15,10],[14,9.3]],[[0,1,2,3,4,5,6,7]]],[[[10,4.7],[14,7.4],[14,4],[12,2],[10,4]],[[0,1,2,3,4]]]]],
  ["screws/screw-machine-flat-top", 5, [[[[8,21],[7.844,20.984],[7.5,20.875],[7.156,20.578],[7,20],[10,18],[14,18],[17,20],[16.984,20.156],[16.875,20.5],[16.578,20.844],[16,21],[15.745,21],[15.369,21],[14.89,21],[14.328,21],[13.701,21],[13.029,21],[12.331,21],[11.625,21],[10.931,21],[10.268,21],[9.654,21],[9.109,21],[8.653,21],[8.303,21],[8.079,21]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26]]],[[[14.5,16.7],[13.5,16],[13.5,17],[10.5,17],[10.5,14],[9.5,13.3],[9.5,12.3],[14.5,15.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,12.7],[13.5,12],[13.5,14],[10.5,12],[10.5,10],[9.5,9.3],[9.5,8.3],[14.5,11.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,8.7],[13.5,8],[13.5,10],[10.5,8],[10.5,6],[9.5,5.3],[9.5,4.3],[14.5,7.6]],[[0,1,2,3,4,5,6,7]]],[[[13.5,6],[13.5,3],[10.5,3],[10.5,4]],[[0,1,2,3]]]]],
  ["screws/screw-machine-round-top", 5, [[[[7,18],[17,18],[16.986,18.038],[16.942,18.146],[16.864,18.312],[16.749,18.526],[16.593,18.778],[16.392,19.056],[16.143,19.35],[15.843,19.65],[15.488,19.944],[15.074,20.222],[14.598,20.474],[14.056,20.688],[13.445,20.854],[12.761,20.962],[12,21],[11.239,20.962],[10.555,20.854],[9.944,20.688],[9.402,20.474],[8.926,20.222],[8.512,19.944],[8.157,19.65],[7.857,19.35],[7.608,19.056],[7.407,18.778],[7.251,18.526],[7.136,18.312],[7.058,18.146],[7.014,18.038]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30]]],[[[14.5,16.7],[13.5,16],[13.5,17],[10.5,17],[10.5,14],[9.5,13.3],[9.5,12.3],[14.5,15.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,12.7],[13.5,12],[13.5,14],[10.5,12],[10.5,10],[9.5,9.3],[9.5,8.3],[14.5,11.6]],[[0,1,2,3,4,5,6,7]]],[[[14.5,8.7],[13.5,8],[13.5,10],[10.5,8],[10.5,6],[9.5,5.3],[9.5,4.3],[14.5,7.6]],[[0,1,2,3,4,5,6,7]]],[[[13.5,6],[13.5,3],[10.5,3],[10.5,4]],[[0,1,2,3]]]]],
  ["screws/bolt", 5, [[[[17,21],[7,21],[7,18],[17,18]],[[0,1,2,3]]],[[[15,17],[14,16.3],[14,17],[10,17],[10,13.7],[9,13],[9,12],[15,15.9]],[[0,1,2,3,4,5,6,7]]],[[[15,9],[14,8.3],[14,10.3],[10,7.6],[10,5.6],[9,5],[9,4],[15,7.9]],[[0,1,2,3,4,5,6,7]]],[[[15,13],[14,12.3],[14,14.3],[10,11.6],[10,9.6],[9,9],[9,8],[15,11.9]],[[0,1,2,3,4,5,6,7]]],[[[14,6.3],[14,3],[10,3],[10,3.7]],[[0,1,2,3]]]]],
  ["screws/nut", 1, [[[[21,7.5],[20.934,7.141],[20.75,6.839],[20.47,6.62],[12.57,2.18],[12.304,2.045],[12,2],[11.696,2.045],[11.43,2.18],[3.53,6.62],[3.25,6.839],[3.066,7.141],[3,7.5],[3,16.5],[3.066,16.859],[3.25,17.161],[3.53,17.38],[11.43,21.82],[11.696,21.955],[12,22],[12.304,21.955],[12.57,21.82],[20.47,17.38],[20.75,17.161],[20.934,16.859],[21,16.5],[12,17],[11.477,16.973],[10.96,16.891],[10.455,16.755],[9.966,16.568],[9.5,16.33],[9.061,16.045],[8.654,15.716],[8.284,15.346],[7.955,14.939],[7.67,14.5],[7.432,14.034],[7.245,13.545],[7.109,13.04],[7.027,12.523],[7,12],[7.027,11.477],[7.109,10.96],[7.245,10.455],[7.432,9.966],[7.67,9.5],[7.955,9.061],[8.284,8.654],[8.654,8.284],[9.061,7.955],[9.5,7.67],[9.966,7.432],[10.455,7.245],[10.96,7.109],[11.477,7.027],[12,7],[12.523,7.027],[13.04,7.109],[13.545,7.245],[14.034,7.432],[14.5,7.67],[14.939,7.955],[15.346,8.284],[15.716,8.654],[16.045,9.061],[16.33,9.5],[16.568,9.966],[16.755,10.455],[16.891,10.96],[16.973,11.477],[17,12],[16.973,12.523],[16.891,13.04],[16.755,13.545],[16.568,14.034],[16.33,14.5],[16.045,14.939],[15.716,15.346],[15.346,15.716],[14.939,16.045],[14.5,16.33],[14.034,16.568],[13.545,16.755],[13.04,16.891],[12.523,16.973]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85]]]]],
  ["screws/nail", 2, [[[[13.5,19],[13.5,8],[12,2],[10.5,8],[10.5,19]],[[0,1,2,3,4]]],[[[17,22],[7,22],[7,20],[17,20]],[[0,1,2,3]]]]],
  ["general/home", 1, [[[[10,4],[10,10],[14,10],[14,4],[19,4],[19,12],[22,12],[12,21],[2,12],[5,12],[5,4]],[[0,1,2,3,4,5,6,7,8,9,10]]]]],
  ["general/tag", 1, [[[[21.41,12.42],[12.41,21.42],[12.115,21.663],[11.776,21.845],[11.402,21.96],[11,22],[4,22],[3.54,21.947],[3.118,21.798],[2.747,21.562],[2.438,21.253],[2.202,20.882],[2.053,20.46],[2,20],[2,13],[2.04,12.598],[2.156,12.224],[2.342,11.885],[2.59,11.59],[11.58,2.59],[11.881,2.346],[12.222,2.16],[12.598,2.042],[13,2],[13.402,2.042],[13.776,2.16],[14.115,2.346],[14.41,2.59],[21.41,9.59],[21.658,9.885],[21.844,10.224],[21.96,10.598],[22,11],[21.958,11.407],[21.84,11.785],[21.654,12.125],[5.5,17],[4.926,17.114],[4.439,17.439],[4.114,17.926],[4,18.5],[4.114,19.074],[4.439,19.561],[4.926,19.886],[5.5,20],[6.074,19.886],[6.561,19.561],[6.886,19.074],[7,18.5],[6.886,17.926],[6.561,17.439],[6.074,17.114]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35],[36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51]]]]],
  ["general/star", 1, [[[[12,6.73],[18.18,3],[16.54,10.03],[22,14.76],[14.81,15.38],[12,22],[9.19,15.38],[2,14.76],[7.45,10.03],[5.82,3]],[[0,1,2,3,4,5,6,7,8,9]]]]],
  ["general/heart", 1, [[[[12,2.65],[10.55,3.97],[10.057,4.417],[9.576,4.855],[9.106,5.283],[8.647,5.704],[8.202,6.116],[7.768,6.52],[7.348,6.918],[6.941,7.309],[6.547,7.693],[6.168,8.072],[5.802,8.445],[5.452,8.814],[5.116,9.178],[4.795,9.539],[4.49,9.895],[4.201,10.249],[3.928,10.6],[3.672,10.949],[3.433,11.297],[3.211,11.643],[3.006,11.988],[2.819,12.333],[2.651,12.678],[2.501,13.024],[2.37,13.371],[2.258,13.719],[2.166,14.07],[2.094,14.423],[2.042,14.778],[2.011,15.137],[2,15.5],[2.018,15.958],[2.071,16.405],[2.157,16.839],[2.276,17.259],[2.426,17.663],[2.606,18.051],[2.814,18.42],[3.049,18.771],[3.31,19.101],[3.595,19.409],[3.903,19.694],[4.233,19.954],[4.584,20.188],[4.954,20.396],[5.341,20.575],[5.745,20.725],[6.164,20.843],[6.598,20.929],[7.043,20.982],[7.5,21],[7.972,20.98],[8.439,20.922],[8.898,20.826],[9.346,20.696],[9.781,20.531],[10.202,20.334],[10.605,20.106],[10.989,19.849],[11.351,19.565],[11.689,19.255],[12,18.92],[12.311,19.255],[12.649,19.565],[13.011,19.849],[13.395,20.106],[13.798,20.334],[14.219,20.531],[14.654,20.696],[15.102,20.826],[15.561,20.922],[16.028,20.98],[16.5,21],[16.957,20.982],[17.402,20.929],[17.836,20.843],[18.255,20.725],[18.659,20.575],[19.046,20.396],[19.416,20.188],[19.767,19.954],[20.097,19.694],[20.405,19.409],[20.69,19.101],[20.951,18.771],[21.186,18.42],[21.394,18.051],[21.574,17.663],[21.724,17.259],[21.843,16.839],[21.929,16.405],[21.982,15.958],[22,15.5],[21.989,15.137],[21.958,14.778],[21.906,14.423],[21.834,14.07],[21.742,13.719],[21.63,13.371],[21.499,13.024],[21.349,12.678],[21.181,12.333],[20.994,11.988],[20.789,11.643],[20.567,11.297],[20.328,10.949],[20.072,10.6],[19.799,10.249],[19.51,9.895],[19.205,9.539],[18.884,9.178],[18.548,8.814],[18.198,8.445],[17.832,8.072],[17.453,7.693],[17.059,7.309],[16.652,6.918],[16.232,6.52],[15.798,6.116],[15.353,5.704],[14.894,5.283],[14.424,4.855],[13.943,4.417],[13.45,3.97]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125]]]]],
  ["general/flag", 1, [[[[14.4,18],[14,20],[5,20],[5,3],[7,3],[7,10],[12.6,10],[13,8],[20,8],[20,18]],[[0,1,2,3,4,5,6,7,8,9]]]]],
  ["general/key", 1, [[[[12.6,14],[12.434,14.424],[12.236,14.832],[12.009,15.223],[11.753,15.595],[11.47,15.947],[11.162,16.276],[10.83,16.582],[10.475,16.863],[10.099,17.116],[9.704,17.341],[9.29,17.536],[8.859,17.698],[8.414,17.828],[7.954,17.922],[7.483,17.98],[7,18],[6.533,17.982],[6.075,17.928],[5.629,17.841],[5.194,17.721],[4.773,17.569],[4.367,17.388],[3.978,17.178],[3.606,16.941],[3.253,16.678],[2.921,16.39],[2.61,16.079],[2.322,15.747],[2.059,15.394],[1.822,15.022],[1.612,14.633],[1.431,14.227],[1.279,13.806],[1.159,13.371],[1.072,12.925],[1.018,12.467],[1,12],[1.018,11.533],[1.072,11.075],[1.159,10.629],[1.279,10.194],[1.431,9.773],[1.612,9.367],[1.822,8.978],[2.059,8.606],[2.322,8.253],[2.61,7.921],[2.921,7.61],[3.253,7.322],[3.606,7.059],[3.978,6.822],[4.367,6.612],[4.773,6.431],[5.194,6.279],[5.629,6.159],[6.075,6.072],[6.533,6.018],[7,6],[7.483,6.02],[7.954,6.078],[8.414,6.172],[8.859,6.302],[9.29,6.464],[9.704,6.659],[10.099,6.884],[10.475,7.137],[10.83,7.418],[11.162,7.724],[11.47,8.053],[11.753,8.405],[12.009,8.777],[12.236,9.168],[12.434,9.576],[12.6,10],[16,10],[16,6],[20,6],[20,10],[23,10],[23,14],[7,10],[6.543,10.053],[6.122,10.204],[5.751,10.441],[5.441,10.751],[5.204,11.122],[5.053,11.543],[5,12],[5.053,12.457],[5.204,12.878],[5.441,13.249],[5.751,13.559],[6.122,13.796],[6.543,13.947],[7,14],[7.457,13.947],[7.878,13.796],[8.249,13.559],[8.559,13.249],[8.796,12.878],[8.947,12.457],[9,12],[8.947,11.543],[8.796,11.122],[8.559,10.751],[8.249,10.441],[7.878,10.204],[7.457,10.053]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80],[81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108]]]]],
  ["general/lock", 1, [[[[18,16],[18.518,15.932],[19,15.732],[19.414,15.414],[19.732,15],[19.932,14.518],[20,14],[20,4],[19.932,3.482],[19.732,3],[19.414,2.586],[19,2.268],[18.518,2.068],[18,2],[6,2],[5.482,2.068],[5,2.268],[4.586,2.586],[4.268,3],[4.068,3.482],[4,4],[4,14],[4.053,14.46],[4.204,14.882],[4.441,15.253],[4.751,15.562],[5.122,15.798],[5.543,15.947],[6,16],[7,16],[7,18],[7.027,18.523],[7.109,19.04],[7.245,19.545],[7.432,20.034],[7.67,20.5],[7.955,20.939],[8.284,21.346],[8.654,21.716],[9.061,22.045],[9.5,22.33],[9.966,22.568],[10.455,22.755],[10.96,22.891],[11.477,22.973],[12,23],[12.523,22.973],[13.04,22.891],[13.545,22.755],[14.034,22.568],[14.5,22.33],[14.939,22.045],[15.346,21.716],[15.716,21.346],[16.045,20.939],[16.33,20.5],[16.568,20.034],[16.755,19.545],[16.891,19.04],[16.973,18.523],[17,18],[17,16],[12,21],[11.479,20.954],[10.974,20.819],[10.5,20.598],[10.072,20.298],[9.702,19.928],[9.402,19.5],[9.181,19.026],[9.046,18.521],[9,18],[9,16],[15,16],[15,18],[14.954,18.521],[14.819,19.026],[14.598,19.5],[14.298,19.928],[13.928,20.298],[13.5,20.598],[13.026,20.819],[12.521,20.954],[12,7],[12.518,7.068],[13,7.268],[13.414,7.586],[13.732,8],[13.932,8.482],[14,9],[13.947,9.46],[13.796,9.882],[13.559,10.253],[13.249,10.562],[12.878,10.798],[12.457,10.947],[12,11],[11.482,10.932],[11,10.732],[10.586,10.414],[10.268,10],[10.068,9.518],[10,9],[10.068,8.482],[10.268,8],[10.586,7.586],[11,7.268],[11.482,7.068]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61],[62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82],[83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107]]]]],
  ["general/lightbulb", 2, [[[[12,22],[11.477,21.98],[10.957,21.922],[10.442,21.824],[9.937,21.689],[9.443,21.516],[8.963,21.307],[8.5,21.062],[8.057,20.784],[7.636,20.473],[7.239,20.131],[6.869,19.761],[6.527,19.364],[6.216,18.943],[5.938,18.5],[5.693,18.037],[5.484,17.557],[5.311,17.063],[5.176,16.558],[5.078,16.043],[5.02,15.523],[5,15],[5.018,14.495],[5.071,13.999],[5.158,13.515],[5.278,13.043],[5.429,12.585],[5.611,12.142],[5.821,11.714],[6.059,11.303],[6.324,10.91],[6.614,10.537],[6.927,10.184],[7.264,9.853],[7.622,9.545],[8,9.26],[8,7],[8.076,6.617],[8.293,6.293],[8.617,6.076],[9,6],[15,6],[15.383,6.076],[15.707,6.293],[15.924,6.617],[16,7],[16,9.26],[16.378,9.545],[16.736,9.853],[17.073,10.184],[17.386,10.537],[17.676,10.91],[17.941,11.303],[18.179,11.714],[18.389,12.142],[18.571,12.585],[18.722,13.043],[18.842,13.515],[18.929,13.999],[18.982,14.495],[19,15],[18.98,15.523],[18.922,16.043],[18.824,16.558],[18.689,17.063],[18.516,17.557],[18.307,18.037],[18.062,18.5],[17.784,18.943],[17.473,19.364],[17.131,19.761],[16.761,20.131],[16.364,20.473],[15.943,20.784],[15.5,21.062],[15.037,21.307],[14.557,21.516],[14.063,21.689],[13.558,21.824],[13.043,21.922],[12.523,21.98]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80]]],[[[9,3],[9.076,2.617],[9.293,2.293],[9.617,2.076],[10,2],[14,2],[14.383,2.076],[14.707,2.293],[14.924,2.617],[15,3],[15,4],[9,4]],[[0,1,2,3,4,5,6,7,8,9,10,11]]]]],
  ["general/gift", 2, [[[[2,12],[2,4],[2.068,3.482],[2.268,3],[2.586,2.586],[3,2.268],[3.482,2.068],[4,2],[20,2],[20.518,2.068],[21,2.268],[21.414,2.586],[21.732,3],[21.932,3.482],[22,4],[22,12],[13,12],[13,4],[11,4],[11,12]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19]]],[[[9.06,22.07],[8.657,22.045],[8.261,21.966],[7.878,21.838],[7.514,21.663],[7.174,21.444],[6.865,21.184],[6.591,20.886],[6.36,20.554],[6.176,20.19],[6.045,19.797],[5.973,19.379],[5.966,18.938],[6.03,18.477],[6.17,18],[3,18],[2.482,17.932],[2,17.732],[1.586,17.414],[1.268,17],[1.068,16.518],[1,16],[1,14],[1.076,13.617],[1.293,13.293],[1.617,13.076],[2,13],[11,13],[11,16],[13,16],[13,13],[22,13],[22.383,13.076],[22.707,13.293],[22.924,13.617],[23,14],[23,16],[22.932,16.518],[22.732,17],[22.414,17.414],[22,17.732],[21.518,17.932],[21,18],[17.83,18],[17.948,18.403],[18.011,18.795],[18.023,19.173],[17.988,19.536],[17.908,19.881],[17.787,20.207],[17.629,20.513],[17.437,20.796],[17.215,21.054],[16.966,21.286],[16.693,21.49],[16.4,21.664],[16.09,21.806],[15.768,21.915],[15.435,21.988],[15.096,22.024],[14.754,22.022],[14.413,21.978],[14.076,21.892],[13.746,21.762],[13.427,21.585],[13.122,21.361],[12.836,21.086],[12.57,20.76],[12,20],[11.43,20.78],[11.096,21.184],[10.729,21.508],[10.335,21.755],[9.921,21.929],[9.494,22.033],[9,20],[9.405,19.917],[9.72,19.697],[9.925,19.381],[10.004,19.013],[9.938,18.635],[9.71,18.29],[9.365,18.062],[8.987,17.996],[8.619,18.075],[8.303,18.28],[8.083,18.595],[8,19],[8.076,19.383],[8.293,19.707],[8.617,19.924],[15,20],[15.405,19.917],[15.72,19.697],[15.925,19.381],[16.004,19.013],[15.938,18.635],[15.71,18.29],[15.365,18.062],[14.987,17.996],[14.619,18.075],[14.303,18.28],[14.083,18.595],[14,19],[14.076,19.383],[14.293,19.707],[14.617,19.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74],[75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90],[91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106]]]]],
  ["general/map-marker", 1, [[[[12,22],[11.477,21.98],[10.957,21.922],[10.442,21.824],[9.937,21.689],[9.443,21.516],[8.963,21.307],[8.5,21.062],[8.057,20.784],[7.636,20.473],[7.239,20.131],[6.869,19.761],[6.527,19.364],[6.216,18.943],[5.938,18.5],[5.693,18.037],[5.484,17.557],[5.311,17.063],[5.176,16.558],[5.078,16.043],[5.02,15.523],[5,15],[5.02,14.501],[5.079,13.989],[5.173,13.466],[5.301,12.934],[5.459,12.395],[5.646,11.851],[5.858,11.303],[6.094,10.754],[6.35,10.205],[6.624,9.659],[6.913,9.116],[7.215,8.58],[7.527,8.051],[7.847,7.532],[8.172,7.025],[8.5,6.531],[8.828,6.053],[9.153,5.592],[9.473,5.15],[9.785,4.729],[10.087,4.331],[10.376,3.958],[10.65,3.611],[10.906,3.293],[11.142,3.005],[11.354,2.75],[11.541,2.529],[11.699,2.343],[11.827,2.196],[11.921,2.088],[11.98,2.022],[12,2],[12.02,2.022],[12.079,2.088],[12.173,2.196],[12.301,2.343],[12.459,2.529],[12.646,2.75],[12.858,3.005],[13.094,3.293],[13.35,3.611],[13.624,3.958],[13.913,4.331],[14.215,4.729],[14.527,5.15],[14.847,5.592],[15.172,6.053],[15.5,6.531],[15.828,7.025],[16.153,7.532],[16.473,8.051],[16.785,8.58],[17.087,9.116],[17.376,9.659],[17.65,10.205],[17.906,10.754],[18.142,11.303],[18.354,11.851],[18.541,12.395],[18.699,12.934],[18.827,13.466],[18.921,13.989],[18.98,14.501],[19,15],[18.98,15.523],[18.922,16.043],[18.824,16.558],[18.689,17.063],[18.516,17.557],[18.307,18.037],[18.062,18.5],[17.784,18.943],[17.473,19.364],[17.131,19.761],[16.761,20.131],[16.364,20.473],[15.943,20.784],[15.5,21.062],[15.037,21.307],[14.557,21.516],[14.063,21.689],[13.558,21.824],[13.043,21.922],[12.523,21.98],[12,12.5],[11.444,12.563],[10.915,12.748],[10.441,13.045],[10.045,13.441],[9.748,13.915],[9.563,14.444],[9.5,15],[9.563,15.556],[9.748,16.085],[10.045,16.559],[10.441,16.955],[10.915,17.252],[11.444,17.437],[12,17.5],[12.556,17.437],[13.085,17.252],[13.559,16.955],[13.955,16.559],[14.252,16.085],[14.437,15.556],[14.5,15],[14.437,14.444],[14.252,13.915],[13.955,13.441],[13.559,13.045],[13.085,12.748],[12.556,12.563]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105],[106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133]]]]],
  ["general/clock", 1, [[[[12,22],[11.494,21.987],[10.988,21.949],[10.486,21.885],[9.987,21.795],[9.493,21.681],[9.006,21.541],[8.527,21.378],[8.056,21.19],[7.596,20.978],[7.147,20.743],[6.71,20.486],[6.287,20.208],[5.879,19.908],[5.486,19.588],[5.11,19.248],[4.752,18.89],[4.412,18.514],[4.092,18.121],[3.792,17.713],[3.514,17.29],[3.257,16.853],[3.022,16.404],[2.81,15.944],[2.622,15.473],[2.459,14.994],[2.319,14.507],[2.205,14.013],[2.115,13.514],[2.051,13.012],[2.013,12.506],[2,12],[2.013,11.494],[2.051,10.988],[2.115,10.486],[2.205,9.987],[2.319,9.493],[2.459,9.006],[2.622,8.527],[2.81,8.056],[3.022,7.596],[3.257,7.147],[3.514,6.71],[3.792,6.287],[4.092,5.879],[4.412,5.486],[4.752,5.11],[5.11,4.752],[5.486,4.412],[5.879,4.092],[6.287,3.792],[6.71,3.514],[7.147,3.257],[7.596,3.022],[8.056,2.81],[8.527,2.622],[9.006,2.459],[9.493,2.319],[9.987,2.205],[10.486,2.115],[10.988,2.051],[11.494,2.013],[12,2],[12.506,2.013],[13.012,2.051],[13.514,2.115],[14.013,2.205],[14.507,2.319],[14.994,2.459],[15.473,2.622],[15.944,2.81],[16.404,3.022],[16.853,3.257],[17.29,3.514],[17.713,3.792],[18.121,4.092],[18.514,4.412],[18.89,4.752],[19.248,5.11],[19.588,5.486],[19.908,5.879],[20.208,6.287],[20.486,6.71],[20.743,7.147],[20.978,7.596],[21.19,8.056],[21.378,8.527],[21.541,9.006],[21.681,9.493],[21.795,9.987],[21.885,10.486],[21.949,10.988],[21.987,11.494],[22,12],[21.987,12.506],[21.949,13.012],[21.885,13.514],[21.795,14.013],[21.681,14.507],[21.541,14.994],[21.378,15.473],[21.19,15.944],[20.978,16.404],[20.743,16.853],[20.486,17.29],[20.208,17.713],[19.908,18.121],[19.588,18.514],[19.248,18.89],[18.89,19.248],[18.514,19.588],[18.121,19.908],[17.713,20.208],[17.29,20.486],[16.853,20.743],[16.404,20.978],[15.944,21.19],[15.473,21.378],[14.994,21.541],[14.507,21.681],[14.013,21.795],[13.514,21.885],[13.012,21.949],[12.506,21.987],[16.2,7.8],[11,11],[11,17],[12.5,17],[12.5,11.8],[17,9.1]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123],[124,125,126,127,128,129]]]]],
  ["general/timer", 2, [[[[19.03,16.61],[20.45,18.03],[20.112,18.404],[19.768,18.761],[19.412,19.106],[19.04,19.44],[17.62,18],[17.255,18.281],[16.877,18.544],[16.486,18.787],[16.082,19.009],[15.667,19.211],[15.241,19.391],[14.804,19.549],[14.358,19.684],[13.902,19.796],[13.438,19.884],[12.966,19.948],[12.486,19.987],[12,20],[11.537,19.988],[11.08,19.954],[10.63,19.896],[10.186,19.817],[9.751,19.717],[9.324,19.595],[8.906,19.454],[8.497,19.293],[8.098,19.112],[7.71,18.914],[7.333,18.697],[6.968,18.463],[6.615,18.212],[6.275,17.945],[5.949,17.662],[5.636,17.364],[5.338,17.051],[5.055,16.725],[4.788,16.385],[4.537,16.032],[4.303,15.667],[4.086,15.29],[3.888,14.902],[3.707,14.503],[3.546,14.094],[3.405,13.676],[3.283,13.249],[3.183,12.814],[3.104,12.37],[3.046,11.92],[3.012,11.463],[3,11],[3.012,10.537],[3.046,10.08],[3.104,9.63],[3.183,9.186],[3.283,8.751],[3.405,8.324],[3.546,7.906],[3.707,7.497],[3.888,7.098],[4.086,6.71],[4.303,6.333],[4.537,5.968],[4.788,5.615],[5.055,5.275],[5.338,4.949],[5.636,4.636],[5.949,4.338],[6.275,4.055],[6.615,3.788],[6.968,3.537],[7.333,3.303],[7.71,3.086],[8.098,2.888],[8.497,2.707],[8.906,2.546],[9.324,2.405],[9.751,2.283],[10.186,2.183],[10.63,2.104],[11.08,2.046],[11.537,2.012],[12,2],[12.466,2.012],[12.925,2.046],[13.377,2.104],[13.822,2.183],[14.259,2.283],[14.687,2.405],[15.106,2.546],[15.516,2.707],[15.915,2.888],[16.303,3.086],[16.68,3.303],[17.045,3.537],[17.397,3.788],[17.737,4.055],[18.063,4.338],[18.375,4.636],[18.672,4.949],[18.954,5.275],[19.221,5.615],[19.471,5.968],[19.704,6.333],[19.92,6.71],[20.118,7.098],[20.297,7.497],[20.457,7.906],[20.598,8.324],[20.718,8.751],[20.818,9.186],[20.897,9.63],[20.954,10.08],[20.988,10.537],[21,11],[20.987,11.486],[20.948,11.966],[20.885,12.438],[20.797,12.902],[20.686,13.357],[20.552,13.803],[20.395,14.239],[20.218,14.665],[20.019,15.079],[19.8,15.481],[19.562,15.871],[19.305,16.247],[13,10],[11,10],[11,17],[13,17]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127],[128,129,130,131]]],[[[15,23],[9,23],[9,21],[15,21]],[[0,1,2,3]]]]],
  ["general/book-open-variant", 4, [[[[12,2.5],[11.641,2.708],[11.242,2.906],[10.81,3.093],[10.352,3.267],[9.873,3.426],[9.381,3.569],[8.882,3.694],[8.381,3.8],[7.887,3.885],[7.404,3.948],[6.94,3.987],[6.5,4],[6.004,3.991],[5.507,3.963],[5.011,3.915],[4.518,3.846],[4.031,3.756],[3.552,3.644],[3.082,3.508],[2.623,3.347],[2.179,3.162],[1.75,2.95],[1.625,2.906],[1.5,2.9],[1.156,3.056],[1,3.4],[1,18],[1.366,18.253],[1.747,18.474],[2.145,18.67],[2.562,18.843],[3,19],[3.421,19.122],[3.851,19.226],[4.287,19.312],[4.728,19.381],[5.171,19.434],[5.616,19.471],[6.059,19.493],[6.5,19.5],[6.99,19.491],[7.484,19.465],[7.978,19.42],[8.47,19.356],[8.958,19.27],[9.438,19.163],[9.907,19.032],[10.363,18.878],[10.803,18.698],[11.225,18.493],[11.624,18.261],[12,18],[12.376,18.261],[12.775,18.493],[13.197,18.698],[13.637,18.878],[14.093,19.032],[14.562,19.163],[15.042,19.27],[15.53,19.356],[16.022,19.42],[16.516,19.465],[17.01,19.491],[17.5,19.5],[17.941,19.493],[18.384,19.471],[18.829,19.434],[19.273,19.381],[19.713,19.312],[20.149,19.226],[20.579,19.122],[21,19],[21.438,18.843],[21.855,18.67],[22.253,18.474],[22.634,18.253],[23,18],[23,3.4],[22.844,3.056],[22.5,2.9],[22.375,2.906],[22.25,2.95],[21.821,3.162],[21.377,3.347],[20.918,3.508],[20.448,3.644],[19.969,3.756],[19.482,3.846],[18.989,3.915],[18.493,3.963],[17.996,3.991],[17.5,4],[17.06,3.987],[16.596,3.948],[16.113,3.885],[15.619,3.8],[15.118,3.694],[14.619,3.569],[14.127,3.426],[13.648,3.267],[13.19,3.093],[12.758,2.906],[12.359,2.708],[12,16],[12,4.5],[12.359,4.708],[12.758,4.906],[13.19,5.093],[13.648,5.267],[14.127,5.426],[14.619,5.569],[15.118,5.694],[15.619,5.8],[16.113,5.885],[16.596,5.948],[17.06,5.987],[17.5,6],[17.95,5.993],[18.398,5.971],[18.845,5.934],[19.287,5.881],[19.726,5.812],[20.158,5.726],[20.583,5.622],[21,5.5],[21,17],[20.583,17.122],[20.158,17.226],[19.726,17.312],[19.287,17.381],[18.845,17.434],[18.398,17.471],[17.95,17.493],[17.5,17.5],[17.06,17.487],[16.596,17.448],[16.113,17.385],[15.619,17.3],[15.118,17.194],[14.619,17.069],[14.127,16.926],[13.648,16.767],[13.19,16.593],[12.758,16.406],[12.359,16.208]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103],[104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145]]],[[[20,9.43],[19.568,9.503],[19.141,9.563],[18.72,9.61],[18.306,9.643],[17.899,9.663],[17.5,9.67],[16.961,9.662],[16.442,9.638],[15.942,9.597],[15.462,9.541],[15.002,9.469],[14.562,9.381],[14.142,9.277],[13.742,9.157],[13.361,9.021],[13,8.87],[13,7.18],[13.344,7.368],[13.712,7.536],[14.102,7.685],[14.516,7.814],[14.954,7.922],[15.415,8.012],[15.9,8.081],[16.409,8.13],[16.942,8.16],[17.5,8.17],[18.003,8.163],[18.473,8.143],[18.907,8.11],[19.307,8.063],[19.672,8.003],[20,7.93]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33]]],[[[13,12.5],[13.344,12.693],[13.712,12.865],[14.102,13.016],[14.516,13.146],[14.954,13.255],[15.415,13.344],[15.9,13.413],[16.409,13.461],[16.942,13.49],[17.5,13.5],[17.95,13.492],[18.388,13.47],[18.814,13.431],[19.225,13.377],[19.621,13.307],[20,13.22],[20,14.77],[19.568,14.839],[19.141,14.896],[18.72,14.941],[18.306,14.974],[17.899,14.993],[17.5,15],[16.977,14.992],[16.47,14.966],[15.98,14.924],[15.506,14.866],[15.047,14.79],[14.606,14.698],[14.18,14.588],[13.77,14.462],[13.377,14.32],[13,14.16]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33]]],[[[17.5,12.33],[16.993,12.322],[16.499,12.299],[16.018,12.26],[15.549,12.205],[15.093,12.134],[14.649,12.047],[14.218,11.944],[13.799,11.826],[13.393,11.691],[13,11.54],[13,9.85],[13.344,10.036],[13.712,10.203],[14.102,10.35],[14.516,10.479],[14.954,10.589],[15.415,10.679],[15.9,10.749],[16.409,10.799],[16.942,10.83],[17.5,10.84],[18.003,10.833],[18.473,10.813],[18.907,10.78],[19.307,10.733],[19.672,10.673],[20,10.6],[20,12.1],[19.568,12.173],[19.141,12.231],[18.72,12.275],[18.306,12.306],[17.899,12.324]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33]]]]],
  ["general/camera", 2, [[[[4,20],[7,20],[9,22],[15,22],[17,20],[20,20],[20.518,19.932],[21,19.732],[21.414,19.414],[21.732,19],[21.932,18.518],[22,18],[22,6],[21.932,5.482],[21.732,5],[21.414,4.586],[21,4.268],[20.518,4.068],[20,4],[4,4],[3.482,4.068],[3,4.268],[2.586,4.586],[2.268,5],[2.068,5.482],[2,6],[2,18],[2.068,18.518],[2.268,19],[2.586,19.414],[3,19.732],[3.482,19.932],[12,17],[11.477,16.973],[10.96,16.891],[10.455,16.755],[9.966,16.568],[9.5,16.33],[9.061,16.045],[8.654,15.716],[8.284,15.346],[7.955,14.939],[7.67,14.5],[7.432,14.034],[7.245,13.545],[7.109,13.04],[7.027,12.523],[7,12],[7.027,11.477],[7.109,10.96],[7.245,10.455],[7.432,9.966],[7.67,9.5],[7.955,9.061],[8.284,8.654],[8.654,8.284],[9.061,7.955],[9.5,7.67],[9.966,7.432],[10.455,7.245],[10.96,7.109],[11.477,7.027],[12,7],[12.523,7.027],[13.04,7.109],[13.545,7.245],[14.034,7.432],[14.5,7.67],[14.939,7.955],[15.346,8.284],[15.716,8.654],[16.045,9.061],[16.33,9.5],[16.568,9.966],[16.755,10.455],[16.891,10.96],[16.973,11.477],[17,12],[16.973,12.523],[16.891,13.04],[16.755,13.545],[16.568,14.034],[16.33,14.5],[16.045,14.939],[15.716,15.346],[15.346,15.716],[14.939,16.045],[14.5,16.33],[14.034,16.568],[13.545,16.755],[13.04,16.891],[12.523,16.973]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31],[32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91]]],[[[12,15],[12.521,14.954],[13.026,14.819],[13.5,14.598],[13.928,14.298],[14.298,13.928],[14.598,13.5],[14.819,13.026],[14.954,12.521],[15,12],[14.954,11.479],[14.819,10.974],[14.598,10.5],[14.298,10.072],[13.928,9.702],[13.5,9.402],[13.026,9.181],[12.521,9.046],[12,9],[11.479,9.046],[10.974,9.181],[10.5,9.402],[10.072,9.702],[9.702,10.072],[9.402,10.5],[9.181,10.974],[9.046,11.479],[9,12],[9.046,12.521],[9.181,13.026],[9.402,13.5],[9.702,13.928],[10.072,14.298],[10.5,14.598],[10.974,14.819],[11.479,14.954]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35]]]]],
  ["general/headphones", 1, [[[[12,23],[11.534,22.988],[11.075,22.954],[10.623,22.897],[10.178,22.818],[9.741,22.718],[9.313,22.598],[8.894,22.457],[8.484,22.297],[8.085,22.118],[7.697,21.92],[7.32,21.704],[6.955,21.471],[6.603,21.221],[6.263,20.954],[5.937,20.672],[5.625,20.375],[5.328,20.063],[5.046,19.737],[4.779,19.397],[4.529,19.045],[4.296,18.68],[4.08,18.303],[3.882,17.915],[3.703,17.516],[3.543,17.106],[3.402,16.687],[3.282,16.259],[3.182,15.822],[3.103,15.377],[3.046,14.925],[3.012,14.466],[3,14],[3,7],[3.046,6.479],[3.181,5.974],[3.402,5.5],[3.702,5.072],[4.072,4.702],[4.5,4.402],[4.974,4.181],[5.479,4.046],[6,4],[9,4],[9,12],[5,12],[5,14],[5.02,14.523],[5.078,15.043],[5.176,15.558],[5.311,16.063],[5.484,16.557],[5.693,17.037],[5.938,17.5],[6.216,17.943],[6.527,18.364],[6.869,18.761],[7.239,19.131],[7.636,19.473],[8.057,19.784],[8.5,20.062],[8.963,20.307],[9.443,20.516],[9.937,20.689],[10.442,20.824],[10.957,20.922],[11.477,20.98],[12,21],[12.523,20.98],[13.043,20.922],[13.558,20.824],[14.063,20.689],[14.557,20.516],[15.037,20.307],[15.5,20.062],[15.943,19.784],[16.364,19.473],[16.761,19.131],[17.131,18.761],[17.473,18.364],[17.784,17.943],[18.062,17.5],[18.307,17.037],[18.516,16.557],[18.689,16.063],[18.824,15.558],[18.922,15.043],[18.98,14.523],[19,14],[19,12],[15,12],[15,4],[18,4],[18.521,4.046],[19.026,4.181],[19.5,4.402],[19.928,4.702],[20.298,5.072],[20.598,5.5],[20.819,5.974],[20.954,6.479],[21,7],[21,14],[20.988,14.466],[20.954,14.925],[20.896,15.377],[20.817,15.822],[20.717,16.259],[20.595,16.687],[20.454,17.106],[20.293,17.516],[20.112,17.915],[19.914,18.303],[19.697,18.68],[19.463,19.045],[19.212,19.397],[18.945,19.737],[18.662,20.063],[18.364,20.375],[18.051,20.672],[17.725,20.954],[17.385,21.221],[17.032,21.471],[16.667,21.704],[16.29,21.92],[15.902,22.118],[15.503,22.297],[15.094,22.457],[14.676,22.598],[14.249,22.718],[13.814,22.818],[13.37,22.897],[12.92,22.954],[12.463,22.988]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133]]]]],
  ["general/glasses", 1, [[[[7,7],[4,7],[3.564,7.031],[3.142,7.119],[2.74,7.262],[2.361,7.456],[2.011,7.695],[1.693,7.975],[1.413,8.294],[1.175,8.645],[0.984,9.027],[0.844,9.433],[0.76,9.86],[0.26,12.85],[0.235,13.353],[0.292,13.835],[0.425,14.289],[0.632,14.707],[0.91,15.08],[1.249,15.398],[1.637,15.654],[2.064,15.843],[2.522,15.96],[3,16],[9,16],[9.487,15.959],[9.945,15.838],[10.367,15.641],[10.741,15.374],[11.06,15.04],[11.216,14.806],[11.35,14.55],[11.782,14.61],[12.214,14.61],[12.64,14.55],[12.775,14.806],[12.94,15.04],[13.254,15.374],[13.626,15.641],[14.047,15.838],[14.508,15.959],[15,16],[21,16],[21.478,15.96],[21.936,15.843],[22.363,15.654],[22.751,15.398],[23.09,15.08],[23.363,14.707],[23.568,14.292],[23.701,13.844],[23.76,13.373],[23.74,12.89],[23.23,9.82],[23.148,9.403],[23.01,9.005],[22.819,8.63],[22.582,8.283],[22.302,7.969],[21.984,7.691],[21.634,7.454],[21.256,7.262],[20.854,7.119],[20.434,7.031],[20,7],[17,7],[16.576,7.029],[16.16,7.113],[15.755,7.248],[15.367,7.43],[15.001,7.656],[14.661,7.921],[14.354,8.222],[14.083,8.554],[13.854,8.913],[13.671,9.297],[13.54,9.7],[12.64,12.41],[12.221,12.597],[11.769,12.597],[11.35,12.41],[10.43,9.63],[10.289,9.204],[10.085,8.8],[9.825,8.422],[9.516,8.078],[9.165,7.771],[8.778,7.508],[8.361,7.294],[7.921,7.134],[7.465,7.034],[15,14],[14.709,13.95],[14.5,13.81],[14.426,13.585],[14.45,13.3],[15.46,10.25],[15.628,9.855],[15.896,9.512],[16.233,9.241],[16.611,9.064],[17,9],[20,9],[20.434,9.088],[20.82,9.326],[21.108,9.679],[21.25,10.11],[21.76,13.18],[21.739,13.484],[21.59,13.75],[21.332,13.935],[21,14],[3,14],[2.667,13.935],[2.41,13.75],[2.261,13.479],[2.24,13.14],[2.74,10.15],[2.844,9.781],[3.045,9.464],[3.32,9.218],[3.646,9.057],[4,9],[7,9],[7.388,9.063],[7.764,9.237],[8.096,9.497],[8.352,9.819],[8.5,10.18],[9.56,13.37],[9.571,13.594],[9.5,13.81],[9.291,13.95],[9,14]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90],[91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111],[112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133]]]]],
  ["general/paw", 5, [[[[19.33,5.62],[19.302,5.213],[19.193,4.807],[19.011,4.415],[18.77,4.051],[18.478,3.726],[18.148,3.455],[17.79,3.25],[17.402,3.111],[17.004,3.041],[16.598,3.028],[16.186,3.066],[15.767,3.143],[15.343,3.252],[14.915,3.383],[14.484,3.525],[14.051,3.672],[13.617,3.812],[13.183,3.937],[12.749,4.038],[12.318,4.106],[11.89,4.13],[11.461,4.105],[11.03,4.035],[10.595,3.93],[10.16,3.8],[9.725,3.655],[9.29,3.503],[8.859,3.356],[8.431,3.223],[8.007,3.112],[7.589,3.035],[7.179,3.001],[6.776,3.019],[6.383,3.098],[6,3.25],[5.641,3.47],[5.316,3.753],[5.033,4.089],[4.796,4.464],[4.613,4.867],[4.488,5.285],[4.429,5.707],[4.44,6.12],[4.54,6.547],[4.722,6.939],[4.974,7.301],[5.279,7.64],[5.625,7.96],[5.997,8.268],[6.382,8.571],[6.765,8.873],[7.132,9.181],[7.47,9.5],[7.766,9.82],[8.053,10.169],[8.334,10.539],[8.611,10.922],[8.889,11.308],[9.169,11.69],[9.455,12.059],[9.75,12.406],[10.058,12.723],[10.381,13.002],[10.723,13.233],[11.086,13.409],[11.474,13.521],[11.89,13.56],[12.305,13.521],[12.693,13.411],[13.058,13.238],[13.403,13.009],[13.729,12.733],[14.04,12.419],[14.339,12.074],[14.627,11.707],[14.909,11.326],[15.185,10.939],[15.46,10.555],[15.736,10.181],[16.015,9.827],[16.3,9.5],[16.619,9.171],[16.964,8.849],[17.322,8.528],[17.683,8.206],[18.036,7.88],[18.368,7.545],[18.669,7.198],[18.927,6.836],[19.13,6.454],[19.269,6.05]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91]]],[[[15.5,21],[15.841,20.902],[16.147,20.729],[16.415,20.486],[16.643,20.182],[16.828,19.822],[16.966,19.416],[17.055,18.969],[17.093,18.49],[17.075,17.984],[17,17.46],[16.861,16.942],[16.675,16.459],[16.448,16.017],[16.187,15.622],[15.895,15.28],[15.579,14.997],[15.246,14.778],[14.899,14.631],[14.545,14.559],[14.19,14.57],[13.85,14.665],[13.545,14.836],[13.278,15.077],[13.052,15.381],[12.87,15.739],[12.735,16.145],[12.649,16.591],[12.617,17.07],[12.639,17.576],[12.72,18.1],[12.854,18.618],[13.035,19.101],[13.258,19.544],[13.517,19.939],[13.806,20.281],[14.12,20.565],[14.452,20.785],[14.796,20.935],[15.148,21.008]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]]],[[[8.35,21],[8.705,21.008],[9.059,20.935],[9.405,20.785],[9.738,20.565],[10.053,20.281],[10.342,19.939],[10.602,19.544],[10.825,19.101],[11.006,18.618],[11.14,18.1],[11.218,17.576],[11.239,17.07],[11.204,16.591],[11.118,16.145],[10.982,15.739],[10.801,15.381],[10.576,15.077],[10.311,14.836],[10.008,14.665],[9.67,14.57],[9.317,14.559],[8.965,14.631],[8.619,14.778],[8.286,14.997],[7.97,15.28],[7.678,15.622],[7.417,16.017],[7.191,16.459],[7.007,16.942],[6.87,17.46],[6.79,17.984],[6.769,18.49],[6.803,18.969],[6.891,19.416],[7.029,19.822],[7.213,20.182],[7.44,20.486],[7.707,20.729],[8.012,20.902]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]]],[[[3,16.4],[3.353,16.506],[3.724,16.534],[4.106,16.488],[4.491,16.372],[4.874,16.19],[5.246,15.947],[5.602,15.647],[5.934,15.295],[6.236,14.894],[6.5,14.45],[6.698,13.975],[6.835,13.502],[6.913,13.04],[6.932,12.596],[6.894,12.176],[6.799,11.79],[6.648,11.443],[6.442,11.144],[6.183,10.901],[5.87,10.72],[5.52,10.613],[5.152,10.585],[4.774,10.631],[4.391,10.746],[4.013,10.927],[3.644,11.171],[3.292,11.472],[2.965,11.826],[2.668,12.23],[2.41,12.68],[2.205,13.153],[2.062,13.624],[1.981,14.085],[1.96,14.529],[1.996,14.949],[2.09,15.335],[2.238,15.682],[2.44,15.98],[2.695,16.222]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]]],[[[21,16.4],[21.305,16.222],[21.56,15.98],[21.762,15.682],[21.91,15.335],[22.004,14.949],[22.04,14.529],[22.019,14.085],[21.938,13.624],[21.795,13.153],[21.59,12.68],[21.332,12.23],[21.035,11.826],[20.708,11.472],[20.356,11.171],[19.988,10.927],[19.609,10.746],[19.226,10.631],[18.848,10.585],[18.48,10.613],[18.13,10.72],[17.817,10.901],[17.558,11.144],[17.352,11.443],[17.201,11.79],[17.106,12.176],[17.068,12.596],[17.087,13.04],[17.165,13.502],[17.302,13.975],[17.5,14.45],[17.764,14.894],[18.066,15.295],[18.398,15.647],[18.754,15.947],[19.126,16.19],[19.509,16.372],[19.894,16.488],[20.276,16.534],[20.647,16.506]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]]]]],
  ["general/archive", 2, [[[[4,16],[20,16],[20,3],[4,3],[9.5,13],[9.309,12.962],[9.146,12.854],[9.038,12.691],[9,12.5],[9,11],[15,11],[15,12.5],[14.962,12.691],[14.854,12.854],[14.691,12.962],[14.5,13]],[[0,1,2,3],[4,5,6,7,8,9,10,11,12,13,14,15]]],[[[3,21],[21,21],[21,17],[3,17]],[[0,1,2,3]]]]],
  ["general/package-variant-closed", 1, [[[[21,7.5],[20.934,7.141],[20.75,6.839],[20.47,6.62],[12.57,2.18],[12.304,2.045],[12,2],[11.696,2.045],[11.43,2.18],[3.53,6.62],[3.25,6.839],[3.066,7.141],[3,7.5],[3,16.5],[3.066,16.859],[3.25,17.161],[3.53,17.38],[11.43,21.82],[11.696,21.955],[12,22],[12.304,21.955],[12.57,21.82],[20.47,17.38],[20.75,17.161],[20.934,16.859],[21,16.5],[5,8.09],[11,4.71],[11,11.42],[5,14.79],[19,8.09],[19,14.79],[13,11.42],[13,4.71],[6.04,16.5],[12,13.15],[13.96,14.25],[8.08,17.65],[12,19.85],[10.11,18.78],[16,15.39],[17.96,16.5]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25],[26,27,28,29],[30,31,32,33],[34,35,36,37],[38,39,40,41]]]]],
  ["general/grid", 1, [[[[4,22],[20,22],[20.518,21.932],[21,21.732],[21.414,21.414],[21.732,21],[21.932,20.518],[22,20],[22,4],[21.932,3.482],[21.732,3],[21.414,2.586],[21,2.268],[20.518,2.068],[20,2],[4,2],[3.549,2.053],[3.131,2.204],[2.759,2.441],[2.447,2.751],[2.208,3.122],[2.054,3.543],[2,4],[2,20],[2.068,20.518],[2.268,21],[2.586,21.414],[3,21.732],[3.482,21.932],[10,20],[10,16],[14,16],[14,20],[16,20],[16,16],[20,16],[20,20],[16,14],[16,10],[20,10],[20,14],[16,8],[16,4],[20,4],[20,8],[14,4],[14,8],[10,8],[10,4],[8,4],[8,8],[4,8],[4,4],[8,10],[8,14],[4,14],[4,10],[8,16],[8,20],[4,20],[4,16],[10,10],[14,10],[14,14],[10,14]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28],[29,30,31,32],[33,34,35,36],[37,38,39,40],[41,42,43,44],[45,46,47,48],[49,50,51,52],[53,54,55,56],[57,58,59,60],[61,62,63,64]]]]],
  ["general/dots-grid", 9, [[[[12,14],[12.457,13.947],[12.878,13.796],[13.249,13.559],[13.559,13.249],[13.796,12.878],[13.947,12.457],[14,12],[13.947,11.543],[13.796,11.122],[13.559,10.751],[13.249,10.441],[12.878,10.204],[12.457,10.053],[12,10],[11.543,10.053],[11.122,10.204],[10.751,10.441],[10.441,10.751],[10.204,11.122],[10.053,11.543],[10,12],[10.053,12.457],[10.204,12.878],[10.441,13.249],[10.751,13.559],[11.122,13.796],[11.543,13.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[6,14],[6.457,13.947],[6.878,13.796],[7.249,13.559],[7.559,13.249],[7.796,12.878],[7.947,12.457],[8,12],[7.947,11.543],[7.796,11.122],[7.559,10.751],[7.249,10.441],[6.878,10.204],[6.457,10.053],[6,10],[5.543,10.053],[5.122,10.204],[4.751,10.441],[4.441,10.751],[4.204,11.122],[4.053,11.543],[4,12],[4.053,12.457],[4.204,12.878],[4.441,13.249],[4.751,13.559],[5.122,13.796],[5.543,13.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[12,20],[12.457,19.947],[12.878,19.796],[13.249,19.559],[13.559,19.249],[13.796,18.878],[13.947,18.457],[14,18],[13.947,17.543],[13.796,17.122],[13.559,16.751],[13.249,16.441],[12.878,16.204],[12.457,16.053],[12,16],[11.543,16.053],[11.122,16.204],[10.751,16.441],[10.441,16.751],[10.204,17.122],[10.053,17.543],[10,18],[10.053,18.457],[10.204,18.878],[10.441,19.249],[10.751,19.559],[11.122,19.796],[11.543,19.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[6,8],[6.457,7.947],[6.878,7.796],[7.249,7.559],[7.559,7.249],[7.796,6.878],[7.947,6.457],[8,6],[7.947,5.543],[7.796,5.122],[7.559,4.751],[7.249,4.441],[6.878,4.204],[6.457,4.053],[6,4],[5.543,4.053],[5.122,4.204],[4.751,4.441],[4.441,4.751],[4.204,5.122],[4.053,5.543],[4,6],[4.053,6.457],[4.204,6.878],[4.441,7.249],[4.751,7.559],[5.122,7.796],[5.543,7.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[18,14],[18.457,13.947],[18.878,13.796],[19.249,13.559],[19.559,13.249],[19.796,12.878],[19.947,12.457],[20,12],[19.947,11.543],[19.796,11.122],[19.559,10.751],[19.249,10.441],[18.878,10.204],[18.457,10.053],[18,10],[17.543,10.053],[17.122,10.204],[16.751,10.441],[16.441,10.751],[16.204,11.122],[16.053,11.543],[16,12],[16.053,12.457],[16.204,12.878],[16.441,13.249],[16.751,13.559],[17.122,13.796],[17.543,13.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[6,20],[6.457,19.947],[6.878,19.796],[7.249,19.559],[7.559,19.249],[7.796,18.878],[7.947,18.457],[8,18],[7.947,17.543],[7.796,17.122],[7.559,16.751],[7.249,16.441],[6.878,16.204],[6.457,16.053],[6,16],[5.543,16.053],[5.122,16.204],[4.751,16.441],[4.441,16.751],[4.204,17.122],[4.053,17.543],[4,18],[4.053,18.457],[4.204,18.878],[4.441,19.249],[4.751,19.559],[5.122,19.796],[5.543,19.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[18,20],[18.457,19.947],[18.878,19.796],[19.249,19.559],[19.559,19.249],[19.796,18.878],[19.947,18.457],[20,18],[19.947,17.543],[19.796,17.122],[19.559,16.751],[19.249,16.441],[18.878,16.204],[18.457,16.053],[18,16],[17.543,16.053],[17.122,16.204],[16.751,16.441],[16.441,16.751],[16.204,17.122],[16.053,17.543],[16,18],[16.053,18.457],[16.204,18.878],[16.441,19.249],[16.751,19.559],[17.122,19.796],[17.543,19.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[12,8],[12.457,7.947],[12.878,7.796],[13.249,7.559],[13.559,7.249],[13.796,6.878],[13.947,6.457],[14,6],[13.947,5.543],[13.796,5.122],[13.559,4.751],[13.249,4.441],[12.878,4.204],[12.457,4.053],[12,4],[11.543,4.053],[11.122,4.204],[10.751,4.441],[10.441,4.751],[10.204,5.122],[10.053,5.543],[10,6],[10.053,6.457],[10.204,6.878],[10.441,7.249],[10.751,7.559],[11.122,7.796],[11.543,7.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]],[[[18,8],[18.457,7.947],[18.878,7.796],[19.249,7.559],[19.559,7.249],[19.796,6.878],[19.947,6.457],[20,6],[19.947,5.543],[19.796,5.122],[19.559,4.751],[19.249,4.441],[18.878,4.204],[18.457,4.053],[18,4],[17.543,4.053],[17.122,4.204],[16.751,4.441],[16.441,4.751],[16.204,5.122],[16.053,5.543],[16,6],[16.053,6.457],[16.204,6.878],[16.441,7.249],[16.751,7.559],[17.122,7.796],[17.543,7.947]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27]]]]],
  ["general/puzzle", 1, [[[[20.5,13],[19,13],[19,17],[18.947,17.46],[18.796,17.882],[18.559,18.253],[18.249,18.562],[17.878,18.798],[17.457,18.947],[17,19],[13,19],[13,20.5],[12.937,21.056],[12.752,21.585],[12.455,22.059],[12.059,22.455],[11.585,22.752],[11.056,22.937],[10.5,23],[9.944,22.937],[9.415,22.752],[8.941,22.455],[8.545,22.059],[8.248,21.585],[8.063,21.056],[8,20.5],[8,19],[4,19],[3.482,18.932],[3,18.732],[2.586,18.414],[2.268,18],[2.068,17.518],[2,17],[2,13.2],[3.5,13.2],[3.94,13.165],[4.357,13.063],[4.745,12.9],[5.098,12.682],[5.413,12.412],[5.682,12.098],[5.9,11.745],[6.063,11.357],[6.165,10.94],[6.2,10.5],[6.165,10.06],[6.063,9.643],[5.9,9.255],[5.682,8.902],[5.412,8.588],[5.098,8.318],[4.745,8.1],[4.357,7.937],[3.94,7.835],[3.5,7.8],[2,7.8],[2,4],[2.068,3.482],[2.268,3],[2.586,2.586],[3,2.268],[3.482,2.068],[4,2],[7.8,2],[7.8,3.5],[7.835,3.94],[7.937,4.357],[8.1,4.745],[8.318,5.098],[8.588,5.412],[8.902,5.682],[9.255,5.9],[9.643,6.063],[10.06,6.165],[10.5,6.2],[10.94,6.165],[11.357,6.063],[11.745,5.9],[12.098,5.682],[12.412,5.413],[12.682,5.098],[12.9,4.745],[13.063,4.357],[13.165,3.94],[13.2,3.5],[13.2,2],[17,2],[17.518,2.068],[18,2.268],[18.414,2.586],[18.732,3],[18.932,3.482],[19,4],[19,8],[20.5,8],[21.056,8.063],[21.585,8.248],[22.059,8.545],[22.455,8.941],[22.752,9.415],[22.937,9.944],[23,10.5],[22.937,11.056],[22.752,11.585],[22.455,12.059],[22.059,12.455],[21.585,12.752],[21.056,12.937]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108]]]]],
  ["general/music-note", 1, [[[[12,21],[12,10.45],[11.636,10.638],[11.251,10.79],[10.849,10.904],[10.432,10.975],[10,11],[9.533,10.973],[9.083,10.894],[8.651,10.767],[8.241,10.594],[7.855,10.377],[7.498,10.122],[7.171,9.829],[6.878,9.502],[6.623,9.145],[6.406,8.759],[6.233,8.349],[6.106,7.917],[6.027,7.467],[6,7],[6.027,6.533],[6.106,6.083],[6.233,5.651],[6.406,5.241],[6.623,4.855],[6.878,4.498],[7.171,4.171],[7.498,3.878],[7.855,3.623],[8.241,3.406],[8.651,3.233],[9.083,3.106],[9.533,3.027],[10,3],[10.467,3.027],[10.917,3.106],[11.349,3.233],[11.759,3.406],[12.145,3.623],[12.502,3.878],[12.829,4.171],[13.122,4.498],[13.377,4.855],[13.594,5.241],[13.767,5.651],[13.894,6.083],[13.973,6.533],[14,7],[14,17],[18,17],[18,21]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51]]]]],
  ["general/gamepad-variant", 1, [[[[7,18],[17,18],[17.523,17.977],[18.042,17.909],[18.553,17.796],[19.052,17.638],[19.536,17.438],[20,17.196],[20.441,16.915],[20.857,16.596],[21.243,16.243],[21.596,15.857],[21.915,15.441],[22.196,15],[22.438,14.536],[22.638,14.052],[22.796,13.553],[22.909,13.042],[22.977,12.523],[23,12],[22.977,11.477],[22.909,10.958],[22.796,10.447],[22.638,9.948],[22.438,9.464],[22.196,9],[21.915,8.559],[21.596,8.143],[21.243,7.757],[20.857,7.404],[20.441,7.085],[20,6.804],[19.536,6.562],[19.052,6.362],[18.553,6.204],[18.042,6.091],[17.523,6.023],[17,6],[16.519,6.019],[16.05,6.075],[15.592,6.166],[15.148,6.291],[14.719,6.448],[14.306,6.637],[13.91,6.856],[13.533,7.103],[13.177,7.377],[12.842,7.676],[12.53,8],[11.47,8],[11.158,7.676],[10.823,7.377],[10.467,7.103],[10.09,6.856],[9.694,6.637],[9.281,6.448],[8.852,6.291],[8.408,6.166],[7.95,6.075],[7.481,6.019],[7,6],[6.477,6.023],[5.958,6.091],[5.447,6.204],[4.948,6.362],[4.464,6.562],[4,6.804],[3.559,7.085],[3.143,7.404],[2.757,7.757],[2.404,8.143],[2.085,8.559],[1.804,9],[1.562,9.464],[1.362,9.948],[1.204,10.447],[1.091,10.958],[1.023,11.477],[1,12],[1.023,12.523],[1.091,13.042],[1.204,13.553],[1.362,14.052],[1.562,14.536],[1.804,15],[2.085,15.441],[2.404,15.857],[2.757,16.243],[3.143,16.596],[3.559,16.915],[4,17.196],[4.464,17.438],[4.948,17.638],[5.447,17.796],[5.958,17.909],[6.477,17.977],[6,15],[6,13],[4,13],[4,11],[6,11],[6,9],[8,9],[8,11],[10,11],[10,13],[8,13],[8,15],[15.5,12],[14.926,11.886],[14.439,11.561],[14.114,11.074],[14,10.5],[14.114,9.926],[14.439,9.439],[14.926,9.114],[15.5,9],[16.074,9.114],[16.561,9.439],[16.886,9.926],[17,10.5],[16.886,11.074],[16.561,11.561],[16.074,11.886],[18.5,15],[17.926,14.886],[17.439,14.561],[17.114,14.074],[17,13.5],[17.114,12.926],[17.439,12.439],[17.926,12.114],[18.5,12],[19.074,12.114],[19.561,12.439],[19.886,12.926],[20,13.5],[19.886,14.074],[19.561,14.561],[19.074,14.886]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95],[96,97,98,99,100,101,102,103,104,105,106,107],[108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123],[124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139]]]]],
  ["household/silverware-fork-knife", 2, [[[[11,15],[9,15],[9,22],[7,22],[7,15],[5,15],[5,22],[3,22],[3,15],[3.025,14.552],[3.098,14.119],[3.217,13.704],[3.378,13.309],[3.579,12.936],[3.818,12.588],[4.091,12.269],[4.397,11.98],[4.731,11.723],[5.093,11.503],[5.478,11.321],[5.884,11.18],[6.309,11.082],[6.75,11.03],[6.75,2],[9.25,2],[9.25,11.03],[9.691,11.082],[10.116,11.18],[10.522,11.321],[10.907,11.503],[11.269,11.723],[11.603,11.98],[11.909,12.269],[12.182,12.588],[12.421,12.936],[12.622,13.309],[12.783,13.704],[12.902,14.119],[12.975,14.552],[13,15],[13,22],[11,22]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41]]],[[[16,18],[16,10],[18.5,10],[18.5,2],[21,2],[21,22],[20.489,21.974],[19.993,21.9],[19.514,21.782],[19.054,21.622],[18.617,21.427],[18.205,21.198],[17.82,20.942],[17.465,20.66],[17.142,20.358],[16.854,20.039],[16.604,19.708],[16.393,19.367],[16.225,19.023],[16.102,18.677],[16.026,18.335]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20]]]]],
  ["household/coffee", 2, [[[[20,21],[4,21],[4,11],[4.034,10.478],[4.136,9.965],[4.304,9.469],[4.536,9],[4.827,8.565],[5.172,8.172],[5.565,7.827],[6,7.536],[6.469,7.304],[6.965,7.136],[7.478,7.034],[8,7],[14,7],[14.522,7.034],[15.035,7.136],[15.531,7.304],[16,7.536],[16.435,7.827],[16.828,8.172],[17.173,8.565],[17.464,9],[17.696,9.469],[17.864,9.965],[17.966,10.478],[18,11],[18,14],[20,14],[20.518,14.068],[21,14.268],[21.414,14.586],[21.732,15],[21.932,15.482],[22,16],[22,19],[21.947,19.46],[21.796,19.882],[21.559,20.253],[21.249,20.562],[20.878,20.798],[20.457,20.947],[20,16],[18,16],[18,19],[20,19]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42],[43,44,45,46]]],[[[2,3],[20,3],[20,5],[2,5]],[[0,1,2,3]]]]],
  ["household/cup", 1, [[[[3,22],[5,3.77],[5.098,3.357],[5.273,2.982],[5.517,2.654],[5.821,2.382],[6.176,2.176],[6.572,2.046],[7,2],[17,2],[17.419,2.046],[17.811,2.176],[18.166,2.382],[18.473,2.654],[18.722,2.982],[18.901,3.357],[19,3.77],[21,22],[18.32,16],[5.67,16],[5.23,20],[18.77,20]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17],[18,19,20,21]]]]],
  ["household/pot-steam", 3, [[[[19,5],[18.947,4.54],[18.798,4.118],[18.562,3.747],[18.253,3.438],[17.882,3.202],[17.46,3.053],[17,3],[7,3],[6.543,3.053],[6.122,3.202],[5.751,3.438],[5.441,3.747],[5.204,4.118],[5.053,4.54],[5,5],[5,12],[3,12],[3,14],[21,14],[21,12],[19,12]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21]]],[[[8,22.5],[7.545,22.469],[7.109,22.38],[6.696,22.237],[6.309,22.043],[5.953,21.802],[5.631,21.519],[5.348,21.197],[5.107,20.841],[4.913,20.454],[4.77,20.041],[4.681,19.605],[4.65,19.15],[4.681,18.695],[4.77,18.259],[4.913,17.846],[5.107,17.459],[5.348,17.103],[5.631,16.781],[5.953,16.498],[6.309,16.257],[6.696,16.063],[7.109,15.92],[7.545,15.831],[8,15.8],[9.53,15.8],[9.912,15.767],[10.274,15.667],[10.61,15.5],[12.63,15.5],[12.385,15.877],[12.088,16.216],[11.745,16.515],[11.361,16.769],[10.942,16.973],[10.494,17.124],[10.021,17.218],[9.53,17.25],[8,17.25],[7.583,17.307],[7.196,17.468],[6.852,17.716],[6.563,18.035],[6.342,18.407],[6.2,18.818],[6.15,19.25],[6.2,19.668],[6.342,20.043],[6.563,20.367],[6.852,20.632],[7.196,20.831],[7.583,20.957],[8,21]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52]]],[[[12.85,22],[12.8,21.583],[12.658,21.196],[12.437,20.852],[12.148,20.563],[11.804,20.342],[11.417,20.2],[11,20.15],[11,18.65],[11.472,18.622],[11.928,18.542],[12.363,18.411],[12.775,18.233],[13.161,18.012],[13.519,17.75],[13.844,17.451],[14.135,17.117],[14.388,16.752],[14.6,16.358],[14.768,15.94],[14.89,15.5],[16.42,15.5],[16.327,15.951],[16.2,16.387],[16.04,16.807],[15.849,17.21],[15.627,17.594],[15.376,17.957],[15.098,18.299],[14.795,18.616],[14.467,18.909],[14.116,19.175],[13.743,19.412],[13.35,19.62],[13.639,19.944],[13.885,20.301],[14.082,20.69],[14.229,21.105],[14.319,21.543],[14.35,22]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39]]]]],
  ["household/spray-bottle", 3, [[[[15,12],[14.541,12.519],[14.157,13.065],[13.844,13.625],[13.593,14.185],[13.397,14.731],[13.25,15.25],[13.145,15.727],[13.074,16.148],[13.031,16.5],[13.009,16.769],[13.001,16.94],[13,17],[9,17],[9,15],[8.992,14.504],[8.936,14.152],[8.784,13.848],[8.488,13.496],[8,13],[7.512,12.408],[7.216,11.864],[7.064,11.416],[7.008,11.112],[7,11],[7,4],[7.053,3.543],[7.204,3.122],[7.441,2.751],[7.751,2.441],[8.122,2.204],[8.543,2.053],[9,2],[13,2],[13.457,2.053],[13.878,2.204],[14.249,2.441],[14.559,2.751],[14.796,3.122],[14.947,3.543],[15,4]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40]]],[[[16.72,13.57],[16.336,13.999],[15.999,14.465],[15.706,14.959],[15.453,15.472],[15.238,15.997],[15.057,16.525],[14.908,17.046],[14.788,17.554],[14.694,18.039],[14.622,18.493],[14.57,18.907],[14.535,19.274],[14.514,19.584],[14.503,19.828],[14.5,20],[13,20],[13,18],[9,18],[9,20],[7,20],[7.053,20.457],[7.204,20.878],[7.441,21.249],[7.751,21.559],[8.122,21.796],[8.543,21.947],[9,22],[16,22],[16,21],[16.001,20.927],[16.006,20.747],[16.018,20.474],[16.04,20.12],[16.075,19.7],[16.125,19.224],[16.195,18.707],[16.286,18.162],[16.402,17.601],[16.545,17.037],[16.719,16.483],[16.927,15.953],[17.171,15.459],[17.454,15.013],[17.78,14.63]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44]]],[[[17,22],[17,20],[18,20],[18,22]],[[0,1,2,3]]]]],
  ["household/broom", 2, [[[[5.93,6.43],[5.562,6.811],[5.213,7.201],[4.882,7.598],[4.57,8.002],[4.277,8.412],[4.004,8.827],[3.749,9.246],[3.514,9.669],[3.298,10.094],[3.102,10.522],[2.926,10.95],[2.77,11.379],[2.634,11.807],[2.519,12.234],[2.424,12.658],[2.35,13.08],[7.23,15.17],[14.67,7.73],[12.58,2.85],[12.158,2.924],[11.734,3.019],[11.307,3.134],[10.879,3.27],[10.45,3.426],[10.022,3.602],[9.594,3.798],[9.169,4.014],[8.746,4.249],[8.327,4.504],[7.912,4.777],[7.502,5.07],[7.098,5.382],[6.701,5.713],[6.311,6.062]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34]]],[[[19.36,21.28],[20.78,19.86],[15.06,14.15],[15.329,13.723],[15.552,13.285],[15.728,12.84],[15.856,12.393],[15.937,11.948],[15.969,11.509],[15.952,11.081],[15.885,10.667],[15.768,10.273],[15.6,9.903],[15.38,9.56],[9.06,15.88],[9.403,16.1],[9.773,16.268],[10.167,16.385],[10.581,16.452],[11.009,16.469],[11.448,16.437],[11.893,16.356],[12.34,16.228],[12.785,16.052],[13.223,15.829],[13.65,15.56]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25]]]]],
  ["household/bucket-outline", 1, [[[[3,20],[21,20],[21,17],[20,17],[17.5,3],[6.5,3],[4,17],[3,17],[17.97,17],[6.03,17],[8.15,5],[15.85,5]],[[0,1,2,3,4,5,6,7],[8,9,10,11]]]]],
  ["household/washing-machine", 2, [[[[6,22],[18,22],[18.518,21.932],[19,21.732],[19.414,21.414],[19.732,21],[19.932,20.518],[20,20],[20,4],[19.932,3.482],[19.732,3],[19.414,2.586],[19,2.268],[18.518,2.068],[18,2],[6,2],[5.482,2.068],[5,2.268],[4.586,2.586],[4.268,3],[4.068,3.482],[4,4],[4,20],[4.068,20.518],[4.268,21],[4.586,21.414],[5,21.732],[5.482,21.932],[12,16],[11.477,15.977],[10.958,15.909],[10.447,15.796],[9.948,15.638],[9.464,15.438],[9,15.196],[8.559,14.915],[8.143,14.596],[7.757,14.243],[7.404,13.857],[7.085,13.441],[6.804,13],[6.562,12.536],[6.362,12.052],[6.204,11.553],[6.091,11.042],[6.023,10.523],[6,10],[6.023,9.477],[6.091,8.958],[6.204,8.447],[6.362,7.948],[6.562,7.464],[6.804,7],[7.085,6.559],[7.404,6.143],[7.757,5.757],[8.143,5.404],[8.559,5.085],[9,4.804],[9.464,4.562],[9.948,4.362],[10.447,4.204],[10.958,4.091],[11.477,4.023],[12,4],[12.523,4.023],[13.042,4.091],[13.553,4.204],[14.052,4.362],[14.536,4.562],[15,4.804],[15.441,5.085],[15.857,5.404],[16.243,5.757],[16.596,6.143],[16.915,6.559],[17.196,7],[17.438,7.464],[17.638,7.948],[17.796,8.447],[17.909,8.958],[17.977,9.477],[18,10],[17.977,10.523],[17.909,11.042],[17.796,11.553],[17.638,12.052],[17.438,12.536],[17.196,13],[16.915,13.441],[16.596,13.857],[16.243,14.243],[15.857,14.596],[15.441,14.915],[15,15.196],[14.536,15.438],[14.052,15.638],[13.553,15.796],[13.042,15.909],[12.523,15.977],[7,20],[6.617,19.924],[6.293,19.707],[6.076,19.383],[6,19],[6.076,18.617],[6.293,18.293],[6.617,18.076],[7,18],[7.383,18.076],[7.707,18.293],[7.924,18.617],[8,19],[7.924,19.383],[7.707,19.707],[7.383,19.924],[10,20],[9.617,19.924],[9.293,19.707],[9.076,19.383],[9,19],[9.076,18.617],[9.293,18.293],[9.617,18.076],[10,18],[10.383,18.076],[10.707,18.293],[10.924,18.617],[11,19],[10.924,19.383],[10.707,19.707],[10.383,19.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27],[28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99],[100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115],[116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131]]],[[[14.83,12.83],[15.14,12.481],[15.403,12.107],[15.618,11.711],[15.785,11.299],[15.904,10.873],[15.976,10.439],[16,10],[15.976,9.561],[15.904,9.127],[15.785,8.701],[15.618,8.289],[15.403,7.893],[15.14,7.519],[14.83,7.17],[14.481,6.86],[14.107,6.597],[13.711,6.382],[13.299,6.215],[12.873,6.096],[12.439,6.024],[12,6],[11.561,6.024],[11.127,6.096],[10.701,6.215],[10.289,6.382],[9.893,6.597],[9.519,6.86],[9.17,7.17]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28]]]]],
  ["household/tshirt-crew", 1, [[[[16,3],[8,3],[7.617,3.076],[7.293,3.293],[7.076,3.617],[7,4],[7,11.93],[5.7,10.93],[5.37,10.711],[4.995,10.637],[4.62,10.711],[4.29,10.93],[1.46,13.71],[1.241,14.04],[1.167,14.415],[1.241,14.79],[1.46,15.12],[7.34,21],[9,21],[9.048,20.642],[9.187,20.304],[9.409,19.993],[9.705,19.713],[10.066,19.472],[10.484,19.274],[10.952,19.126],[11.46,19.032],[12,19],[12.54,19.032],[13.048,19.126],[13.516,19.274],[13.934,19.472],[14.295,19.713],[14.591,19.993],[14.813,20.304],[14.952,20.642],[15,21],[16.66,21],[22.54,15.12],[22.759,14.79],[22.832,14.415],[22.759,14.04],[22.54,13.71],[19.71,10.88],[19.38,10.666],[19.005,10.595],[18.63,10.666],[18.3,10.88],[17,11.88],[17,4],[16.924,3.617],[16.707,3.293],[16.383,3.076]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52]]]]],
  ["household/toothbrush", 2, [[[[3,3.43],[4.43,2],[14.5,12.1],[16.63,12.81],[21.4,17.57],[21.687,17.931],[21.878,18.336],[21.973,18.766],[21.973,19.204],[21.878,19.634],[21.687,20.039],[21.4,20.4],[15.55,14.56],[13.43,13.85]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13]]],[[[12.91,17.57],[15.03,15.45],[16.09,16.5],[15.03,17.57],[17.86,20.4],[18.92,19.34],[20,20.4],[17.86,22.5]],[[0,1,2,3,4,5,6,7]]]]],
  ["household/pill", 1, [[[[4.22,12.71],[11.29,19.78],[11.635,20.098],[11.998,20.385],[12.377,20.64],[12.77,20.862],[13.175,21.053],[13.59,21.213],[14.013,21.34],[14.443,21.436],[14.878,21.499],[15.316,21.531],[15.754,21.531],[16.192,21.499],[16.627,21.436],[17.057,21.34],[17.48,21.213],[17.895,21.053],[18.3,20.862],[18.693,20.64],[19.072,20.385],[19.435,20.098],[19.78,19.78],[20.098,19.436],[20.385,19.074],[20.64,18.696],[20.862,18.304],[21.053,17.9],[21.213,17.485],[21.34,17.061],[21.436,16.631],[21.499,16.196],[21.531,15.758],[21.531,15.319],[21.499,14.881],[21.436,14.446],[21.34,14.016],[21.213,13.592],[21.053,13.176],[20.862,12.771],[20.64,12.377],[20.385,11.998],[20.098,11.635],[19.78,11.29],[12.71,4.22],[12.365,3.902],[12.002,3.615],[11.623,3.36],[11.229,3.138],[10.824,2.947],[10.408,2.787],[9.984,2.66],[9.554,2.564],[9.119,2.501],[8.681,2.469],[8.242,2.469],[7.804,2.501],[7.369,2.564],[6.939,2.66],[6.515,2.787],[6.1,2.947],[5.696,3.138],[5.304,3.36],[4.926,3.615],[4.564,3.902],[4.22,4.22],[3.902,4.565],[3.615,4.928],[3.36,5.307],[3.138,5.7],[2.947,6.105],[2.787,6.52],[2.66,6.943],[2.564,7.373],[2.501,7.808],[2.469,8.246],[2.469,8.684],[2.501,9.122],[2.564,9.557],[2.66,9.987],[2.787,10.41],[2.947,10.825],[3.138,11.23],[3.36,11.623],[3.615,12.002],[3.902,12.365],[5.64,11.29],[5.316,10.928],[5.044,10.537],[4.824,10.123],[4.656,9.69],[4.54,9.245],[4.476,8.791],[4.465,8.334],[4.506,7.878],[4.6,7.43],[10.59,13.41],[14.83,9.17],[18.36,12.71],[18.672,13.058],[18.937,13.432],[19.153,13.827],[19.321,14.239],[19.441,14.664],[19.513,15.097],[19.538,15.535],[19.513,15.973],[19.441,16.406],[19.321,16.831],[19.153,17.243],[18.937,17.638],[18.672,18.012],[18.36,18.36],[18.012,18.672],[17.638,18.937],[17.243,19.153],[16.831,19.321],[16.406,19.441],[15.973,19.513],[15.535,19.538],[15.097,19.513],[14.664,19.441],[14.239,19.321],[13.827,19.153],[13.432,18.937],[13.058,18.672],[12.71,18.36]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85],[86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126]]]]],
  ["household/bandage", 1, [[[[17.73,12],[21.71,15.96],[21.929,16.293],[22.003,16.672],[21.929,17.048],[21.71,17.37],[17.37,21.71],[17.048,21.929],[16.673,22.003],[16.293,21.929],[15.96,21.71],[12,17.73],[8,21.71],[7.667,21.926],[7.29,22],[6.918,21.926],[6.59,21.71],[2.25,17.37],[2.031,17.048],[1.958,16.672],[2.031,16.293],[2.25,15.96],[6.23,12],[2.25,8],[2.031,7.673],[1.958,7.302],[2.031,6.928],[2.25,6.59],[6.59,2.25],[6.928,2.031],[7.303,1.957],[7.673,2.031],[8,2.25],[12,6.23],[15.96,2.25],[16.293,2.03],[16.67,1.96],[17.047,2.034],[17.38,2.25],[21.72,6.59],[21.939,6.928],[22.012,7.303],[21.939,7.673],[21.72,8],[7.29,13.04],[3.66,16.66],[7.29,20.29],[10.91,16.67],[16.66,3.66],[13.03,7.28],[16.66,10.91],[20.28,7.29],[12,15],[12.383,14.924],[12.707,14.707],[12.924,14.383],[13,14],[12.924,13.617],[12.707,13.293],[12.383,13.076],[12,13],[11.617,13.076],[11.293,13.293],[11.076,13.617],[11,14],[11.076,14.383],[11.293,14.707],[11.617,14.924],[10,11],[9.617,11.076],[9.293,11.293],[9.076,11.617],[9,12],[9.076,12.383],[9.293,12.707],[9.617,12.924],[10,13],[10.383,12.924],[10.707,12.707],[10.924,12.383],[11,12],[10.924,11.617],[10.707,11.293],[10.383,11.076],[12,9],[11.617,9.076],[11.293,9.293],[11.076,9.617],[11,10],[11.076,10.383],[11.293,10.707],[11.617,10.924],[12,11],[12.383,10.924],[12.707,10.707],[12.924,10.383],[13,10],[12.924,9.617],[12.707,9.293],[12.383,9.076],[14,13],[14.383,12.924],[14.707,12.707],[14.924,12.383],[15,12],[14.924,11.617],[14.707,11.293],[14.383,11.076],[14,11],[13.617,11.076],[13.293,11.293],[13.076,11.617],[13,12],[13.076,12.383],[13.293,12.707],[13.617,12.924]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43],[44,45,46,47],[48,49,50,51],[52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67],[68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83],[84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99],[100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115]]]]],
  ["household/medical-bag", 1, [[[[10,21],[8,19],[8,17],[5,17],[4.533,16.942],[4.122,16.778],[3.768,16.528],[3.475,16.207],[3.248,15.834],[3.088,15.426],[3,15],[2,5],[1.992,4.627],[2.057,4.266],[2.195,3.928],[2.407,3.625],[2.694,3.369],[3.055,3.172],[3.49,3.045],[4,3],[20,3],[20.51,3.045],[20.945,3.172],[21.306,3.369],[21.593,3.625],[21.805,3.928],[21.943,4.266],[22.008,4.627],[22,5],[21,15],[20.907,15.426],[20.736,15.834],[20.496,16.207],[20.194,16.528],[19.839,16.778],[19.438,16.942],[19,17],[16,17],[16,19],[14,21],[11,14],[13,14],[13,11],[16,11],[16,9],[13,9],[13,6],[11,6],[11,9],[8,9],[8,11],[11,11],[10,19],[14,19],[14,17],[10,17]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39],[40,41,42,43,44,45,46,47,48,49,50,51],[52,53,54,55]]]]],
  ["household/needle", 1, [[[[3.08,5],[6.2,8.11],[4.08,10.23],[13.97,20.13],[16.1,18],[17.5,19.42],[16.1,20.84],[17.5,22.25],[21.75,18],[20.34,16.6],[18.92,18],[17.5,16.6],[19.63,14.47],[9.73,4.58],[7.61,6.7],[3.08,2.16],[11.15,8.82],[9.73,10.23],[11.15,11.65],[12.56,10.23],[13.97,11.65],[12.56,13.06],[13.97,14.47],[15.39,13.06],[16.8,14.47],[13.97,17.3],[6.9,10.23],[9.73,7.4]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],[16,17,18,19,20,21,22,23,24,25,26,27]]]]],
  ["household/water", 1, [[[[12,4],[11.477,4.023],[10.958,4.091],[10.447,4.204],[9.948,4.362],[9.464,4.562],[9,4.804],[8.559,5.085],[8.143,5.404],[7.757,5.757],[7.404,6.143],[7.085,6.559],[6.804,7],[6.562,7.464],[6.362,7.948],[6.204,8.447],[6.091,8.958],[6.023,9.477],[6,10],[6.024,10.455],[6.094,10.93],[6.206,11.422],[6.356,11.928],[6.541,12.445],[6.757,12.97],[7.001,13.5],[7.268,14.033],[7.556,14.565],[7.859,15.093],[8.176,15.616],[8.502,16.129],[8.833,16.63],[9.167,17.116],[9.498,17.584],[9.824,18.031],[10.141,18.455],[10.444,18.852],[10.732,19.219],[10.999,19.554],[11.243,19.854],[11.459,20.116],[11.644,20.336],[11.794,20.513],[11.906,20.643],[11.976,20.723],[12,20.75],[12.024,20.723],[12.094,20.643],[12.206,20.513],[12.356,20.336],[12.541,20.116],[12.757,19.854],[13.001,19.554],[13.268,19.219],[13.556,18.852],[13.859,18.455],[14.176,18.031],[14.502,17.584],[14.833,17.116],[15.167,16.63],[15.498,16.129],[15.824,15.616],[16.141,15.093],[16.444,14.565],[16.732,14.033],[16.999,13.5],[17.243,12.97],[17.459,12.445],[17.644,11.928],[17.794,11.422],[17.906,10.93],[17.976,10.455],[18,10],[17.977,9.477],[17.909,8.958],[17.796,8.447],[17.638,7.948],[17.438,7.464],[17.196,7],[16.915,6.559],[16.596,6.143],[16.243,5.757],[15.857,5.404],[15.441,5.085],[15,4.804],[14.536,4.562],[14.052,4.362],[13.553,4.204],[13.042,4.091],[12.523,4.023]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89]]]]],
  ["household/candle", 2, [[[[10,13],[9.617,12.924],[9.293,12.707],[9.076,12.383],[9,12],[9,4],[7,4],[6.617,4.076],[6.293,4.293],[6.076,4.617],[6,5],[6,6],[5.924,6.383],[5.707,6.707],[5.383,6.924],[5,7],[4.617,6.924],[4.293,6.707],[4.076,6.383],[4,6],[4,5],[4.046,4.479],[4.181,3.974],[4.402,3.5],[4.702,3.072],[5.072,2.702],[5.5,2.402],[5.974,2.181],[6.479,2.046],[7,2],[19,2],[19.383,2.076],[19.707,2.293],[19.924,2.617],[20,3],[19.924,3.383],[19.707,3.707],[19.383,3.924],[19,4],[16,4],[16,12],[15.924,12.383],[15.707,12.707],[15.383,12.924],[15,13]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44]]],[[[12.5,22],[12.15,21.951],[11.811,21.81],[11.487,21.589],[11.179,21.299],[10.89,20.951],[10.622,20.555],[10.377,20.122],[10.158,19.665],[9.966,19.193],[9.804,18.717],[9.675,18.249],[9.579,17.8],[9.52,17.38],[9.5,17],[9.546,16.479],[9.681,15.974],[9.902,15.5],[10.202,15.072],[10.572,14.702],[11,14.402],[11.474,14.181],[11.979,14.046],[12.5,14],[13.021,14.046],[13.526,14.181],[14,14.402],[14.428,14.702],[14.798,15.072],[15.098,15.5],[15.319,15.974],[15.454,16.479],[15.5,17],[15.48,17.38],[15.421,17.8],[15.325,18.249],[15.196,18.717],[15.034,19.193],[14.842,19.665],[14.623,20.122],[14.378,20.555],[14.11,20.951],[13.821,21.299],[13.513,21.589],[13.189,21.81],[12.85,21.951],[12.5,17.5],[12.883,17.424],[13.207,17.207],[13.424,16.883],[13.5,16.5],[13.424,16.117],[13.207,15.793],[12.883,15.576],[12.5,15.5],[12.117,15.576],[11.793,15.793],[11.576,16.117],[11.5,16.5],[11.576,16.883],[11.793,17.207],[12.117,17.424]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45],[46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61]]]]],
  ["household/lamp", 2, [[[[8,22],[16,22],[20,10],[4,10]],[[0,1,2,3]]],[[[11,9],[13,9],[13,4],[18,4],[18,2],[6,2],[6,4],[11,4]],[[0,1,2,3,4,5,6,7]]]]],
  ["household/lightbulb-on", 7, [[[[12,18],[12.523,17.977],[13.042,17.909],[13.553,17.796],[14.052,17.638],[14.536,17.438],[15,17.196],[15.441,16.915],[15.857,16.596],[16.243,16.243],[16.596,15.857],[16.915,15.441],[17.196,15],[17.438,14.536],[17.638,14.052],[17.796,13.553],[17.909,13.042],[17.977,12.523],[18,12],[17.982,11.529],[17.928,11.068],[17.84,10.618],[17.718,10.18],[17.566,9.757],[17.383,9.349],[17.171,8.957],[16.932,8.584],[16.667,8.23],[16.378,7.897],[16.065,7.586],[15.73,7.299],[15.374,7.036],[15,6.8],[15,5],[14.924,4.617],[14.707,4.293],[14.383,4.076],[14,4],[10,4],[9.617,4.076],[9.293,4.293],[9.076,4.617],[9,5],[9,6.8],[8.626,7.036],[8.27,7.299],[7.935,7.586],[7.622,7.897],[7.333,8.23],[7.068,8.584],[6.829,8.957],[6.617,9.349],[6.434,9.757],[6.282,10.18],[6.16,10.618],[6.072,11.068],[6.018,11.529],[6,12],[6.023,12.523],[6.091,13.042],[6.204,13.553],[6.362,14.052],[6.562,14.536],[6.804,15],[7.085,15.441],[7.404,15.857],[7.757,16.243],[8.143,16.596],[8.559,16.915],[9,17.196],[9.464,17.438],[9.948,17.638],[10.447,17.796],[10.958,17.909],[11.477,17.977]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74]]],[[[14,3],[14,2],[13.924,1.617],[13.707,1.293],[13.383,1.076],[13,1],[11,1],[10.617,1.076],[10.293,1.293],[10.076,1.617],[10,2],[10,3]],[[0,1,2,3,4,5,6,7,8,9,10,11]]],[[[16.95,18.37],[19.07,20.5],[20.5,19.07],[18.37,16.95]],[[0,1,2,3]]],[[[4.92,20.5],[7.05,18.36],[5.63,16.95],[3.5,19.07]],[[0,1,2,3]]],[[[20,13],[23,13],[23,11],[20,11]],[[0,1,2,3]]],[[[1,13],[4,13],[4,11],[1,11]],[[0,1,2,3]]],[[[13,23],[13,20],[11,20],[11,23]],[[0,1,2,3]]]]],
  ["household/bottle-tonic", 2, [[[[19,11],[19,2],[5,2],[5,11],[5.02,11.455],[5.081,11.898],[5.179,12.329],[5.313,12.744],[5.482,13.143],[5.683,13.523],[5.915,13.883],[6.176,14.221],[6.465,14.535],[6.779,14.824],[7.117,15.085],[7.477,15.317],[7.857,15.518],[8.256,15.687],[8.671,15.821],[9.102,15.919],[9.545,15.98],[10,16],[10,18],[9,18],[9,19],[15,19],[15,18],[14,18],[14,16],[14.455,15.98],[14.898,15.919],[15.329,15.821],[15.744,15.687],[16.143,15.518],[16.523,15.317],[16.883,15.085],[17.221,14.824],[17.535,14.535],[17.824,14.221],[18.085,13.883],[18.317,13.523],[18.518,13.143],[18.687,12.744],[18.821,12.329],[18.919,11.898],[18.98,11.455]],[[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45]]],[[[13,20],[11,20],[10,22],[14,22]],[[0,1,2,3]]]]]
];


// ----------------------- lib/icons.scad -----------------------
// Icons for labels and plaques: 115 filled pictograms in 8 categories (tools, diy, electronics, arduino, 3dprint,
// screws, general, household), drawn as exact polygons (no SVG import, so the browser engine draws them the same).
// Use:  use <../../lib/icons.scad>
// Frame: XY plane, the icon centred on the origin and fitted into a size x size square, y up.
// Data: icons/icons_data.scad (Pictogrammers Material Design Icons, Apache 2.0, see icons/README.md).

// all icon names ("category/icon"); copy into a Customizer option list with "none" in front
function icon_names() = concat([for (r=icons_table()) r[0]], ["screws/washer"]);
function _icon_row(name) = let(t = icons_table(), i = search([name], t, 1, 0)[0]) is_num(i) ? t[i] : undef;
function icon_exists(name) = name == "screws/washer" || !is_undef(_icon_row(name));
// separate solids of an icon (for a parts table's pieces=)
function icon_pieces(name) = name == "screws/washer" ? 1 : let(r = _icon_row(name)) is_undef(r) ? 0 : r[1];

// the icon, size mm square, centred
module icon_2d(name, size=10) {
    if (name == "screws/washer") difference() { circle(d=size*0.92, $fn=64); circle(d=size*0.4, $fn=40); }
    else {
        r = _icon_row(name);
        if (!is_undef(r)) scale(size/24) translate([-12, -12]) for (g=r[2]) polygon(g[0], g[1]);
    }
}


// ----------------------- lib/label.scad -----------------------
// Slide-in label plates: a holder (two side rails with lips + a bottom stop) built onto a host wall, and a flat
// plate with raised text and an optional icon that slides into it from the top.
// Use:  use <../../lib/label.scad>   (text through fonts.scad, icons through icons.scad)
//
// Frame: the host wall's outer face is the XY plane at z = 0, outside is +Z, x runs along the wall (left to right as
// seen from outside), y is up. The plate's lower edge rests at y = 0 and it is centred on x = 0; the holder reaches
// label_holder_below() under that (stop + its 45 degree underside, so it prints upright on a wall without support).
// Plate sizes come from the text size in points: label_h(pt) is the plate height for one line, label_auto_w() the
// width that holds the text (and icon). label_fit_pt() gives the largest size that fits a given width / height.
//
//   label_holder(w, h)                     the holder for a w x h plate (add it to the host; give the host a solid
//                                          area of label_holder_size() behind it, e.g. a container plain zone)
//   label_plate(w, h)                      the plate alone
//   label_text(txt, w, h, pt, font, icon_side)   raised text on the plate (its own part for a 2nd colour, or union it)
//   label_icon(name, w, h, pt, icon_side)        raised icon (a separate part, e.g. for a second colour)
// font = a font string (font_for("sans bold") from fonts.scad). icon_side: "none", "left" or "right"; the icon is as tall as one line of text and reserves its square at that end.

LABEL_ICON_SIDES = ["none", "left", "right"];

LABEL_T = 1.6;          // plate thickness
LABEL_CLEAR = 0.3;      // play per side in the holder
LABEL_LIP = 1.5;        // how far the lips reach over the plate's edges
LABEL_LIP_T = 1.2;      // lip thickness
LABEL_RAIL = 2.4;       // rail width beside the plate
LABEL_STOP = 2;         // height of the bottom stop
LABEL_PAD = 1.2;        // plain margin round the text, inside the lips
LABEL_RELIEF = 0.6;     // raised text / icon height
LABEL_CORNER = 12;      // the bottom stop is two corner pieces, each at most this long under the plate; the gap
                        // between them saves material and lets you push the plate up and out

function label_em(pt) = pt*25.4/72;                                     // 1 pt = 1/72 inch: the em in mm
function label_h(pt) = LABEL_LIP + 2*LABEL_PAD + label_em(pt);          // plate height for one line of text
function label_pt_for_h(h) = max(0, (h - LABEL_LIP - 2*LABEL_PAD))*72/25.4;
function label_size(pt, font) = label_em(pt)/font_em(font);             // OpenSCAD text size
function label_text_w(txt, pt, font) = len(txt) == 0 ? 0 : text_len(txt, label_size(pt, font), font);
// separate solids of the raised text (for a parts table's pieces=): one per glyph, two for i j ! ? : = ", three for %
function label_text_pieces(txt) = len([for (c=txt) if (c != " ") c]) + len([for (c=txt) if (len(search(c, "ij!?:=\"")) > 0) c])
                                  + 2*len([for (c=txt) if (c == "%") c]);
function label_icon_w(pt, icon_side, txt="x") = icon_side == "none" ? 0 : label_em(pt) + (len(txt) > 0 ? LABEL_PAD : 0);
// width of a plate that just holds the text (and the icon)
function label_auto_w(txt, pt, font, icon_side="none") =
    label_text_w(txt, pt, font) + label_icon_w(pt, icon_side, txt) + 2*(LABEL_LIP + LABEL_PAD) + (len(txt) > 0 ? 1 : 0);
// largest text size <= pt whose plate fits into width w (0 = no limit) and height h (0 = no limit)
function label_fit_pt(txt, pt, font, icon_side, w=0, h=0) = let(
    aw = label_auto_w(txt, pt, font, icon_side),
    fixed = aw - label_text_w(txt, pt, font) - (icon_side == "none" ? 0 : label_em(pt)),       // the part that does not scale with pt
    kw = w <= 0 || aw <= w + 0.01 ? 1 : max(0, w - fixed)/max(0.01, aw - fixed),
    ph = h <= 0 ? pt : label_pt_for_h(h))
    min(pt*kw, ph);
// the holder round a w x h plate: [width, height below the plate's lower edge, height above it], thickness
function label_slot_t(t=LABEL_T, clear=LABEL_CLEAR) = t + clear;
function label_holder_depth(t=LABEL_T, clear=LABEL_CLEAR) = label_slot_t(t, clear) + LABEL_LIP_T;
function label_holder_below(t=LABEL_T, clear=LABEL_CLEAR) = LABEL_STOP + label_holder_depth(t, clear);
function label_holder_size(w, h, t=LABEL_T, clear=LABEL_CLEAR) = [w + 2*clear + 2*LABEL_RAIL, label_holder_below(t, clear), h];

module label_holder(w, h, t=LABEL_T, clear=LABEL_CLEAR, sink=0.2) {
    sw = w + 2*clear; st = label_slot_t(t, clear); d = st + LABEL_LIP_T; c = min(0.8, LABEL_RAIL/2);
    // side rails (profile in x-z, extruded along y): spacer beside the plate + lip over its edge, outer edge chamfered
    prof = [[sw/2 - LABEL_LIP, st], [sw/2 - LABEL_LIP, d], [sw/2 + LABEL_RAIL - c, d],          // [x, depth]
            [sw/2 + LABEL_RAIL, d - c], [sw/2 + LABEL_RAIL, -sink], [sw/2, -sink], [sw/2, st]];
    for (s=[-1, 1]) translate([0, -LABEL_STOP, 0]) rotate([-90, 0, 0]) linear_extrude(h + LABEL_STOP)
        polygon([for (p=prof) [s*p[0], -p[1]]]);
    // bottom stop with a 45 degree underside and a lip over the plate's lower edge, only at the two corners
    cl = min(LABEL_CORNER, max(LABEL_LIP + 2, sw/4));             // stop length under the plate at each corner
    pw = sw - 2*cl;
    difference() {
        rotate([90, 0, 90]) translate([0, 0, -(sw/2 + LABEL_RAIL)]) linear_extrude(sw + 2*LABEL_RAIL)
            polygon([[-LABEL_STOP - d, -sink], [-LABEL_STOP, d], [LABEL_LIP, d], [LABEL_LIP, st], [0, st], [0, -sink]]);
        if (pw > 2) translate([-pw/2, -LABEL_STOP - d - 1, st - 0.01]) cube([pw, LABEL_STOP + d + LABEL_LIP + 2, d]);
        if (pw > 2) translate([-pw/2, -LABEL_STOP - d - 1, -sink - 1]) cube([pw, LABEL_STOP + d + 1, d + sink + 2]);
    }
}

module label_plate_2d(w, h) { translate([-w/2, 0]) offset(r=1, $fn=24) offset(delta=-1) square([w, h]); }
module label_plate(w, h, t=LABEL_T) { linear_extrude(t) label_plate_2d(w, h); }

// the window inside the lips: [x0, x1], [y0, y1]
function _label_win(w, h) = [[-w/2 + LABEL_LIP + LABEL_PAD, w/2 - LABEL_LIP - LABEL_PAD], [LABEL_LIP + LABEL_PAD, h - LABEL_PAD]];
module label_text_2d(txt, w, h, pt, font, icon_side="none") {
    win = _label_win(w, h); iw = label_icon_w(pt, icon_side);
    x0 = win[0][0] + (icon_side == "left" ? iw : 0); x1 = win[0][1] - (icon_side == "right" ? iw : 0);
    sz = label_size(pt, font); cap = sz*font_cap(font);
    if (len(txt) > 0) translate([(x0 + x1)/2, (win[1][0] + win[1][1])/2 - cap/2])
        text(txt, size=sz, font=font, halign="center", valign="baseline", $fn=24);
}
// txt = the plate's text: without text the icon sits in the middle of the plate
module label_icon_2d(name, w, h, pt, icon_side="left", txt="x") {
    win = _label_win(w, h); s = label_em(pt);
    if (icon_side != "none" && name != "none")
        translate([len(txt) == 0 ? 0 : icon_side == "left" ? win[0][0] + s/2 : win[0][1] - s/2, (win[1][0] + win[1][1])/2]) icon_2d(name, s);
}
module label_text(txt, w, h, pt, font, icon_side="none", t=LABEL_T, relief=LABEL_RELIEF) {
    translate([0, 0, t - 0.01]) linear_extrude(relief + 0.01) label_text_2d(txt, w, h, pt, font, icon_side);
}
module label_icon(name, w, h, pt, icon_side="left", t=LABEL_T, relief=LABEL_RELIEF, txt="x") {
    translate([0, 0, t]) linear_extrude(relief) label_icon_2d(name, w, h, pt, icon_side, txt);
}


// ----------------------- lib/stack.scad -----------------------
// Stacking: boxes of one outline stand on each other and cannot slide off. Three ways (STACK_STYLES):
//   foot   - the bottom steps in at 45 degrees (a hollow foot: the wall carries on round it, the floor stays at the
//            bottom) and drops into the box below, whose inner rim edge is chamfered into a seat for that step.
//            Outer size unchanged; like Gridfinity's stacking lip, but with the step on the box itself.
//   collar - a low collar round the rim, flaring out at 45 degrees, holds the flat bottom of the box above.
//            The bottom stays flat (floor patterns and plates under the floor keep working); the top is wider.
//   pegs   - pegs on posts in the top corners go into sockets in posts in the bottom corners.
// Every way prints without support. Clearance STACK_CLR per side (Gridfinity uses 0.25).
// Use:  use <../../lib/stack.scad>   (builds on shell.scad)
//
// Frame: as container.scad: the outline `pts` (counter-clockwise) is the outer face of the walls in plan, the
// floor's underside is z = 0 and the rim is flat at height h (stacking needs a flat rim).
//
//   st = stack_spec("foot", wall_t);              // or "collar" / "pegs", see its parameters
//   stack_box(st, pts, h, floor_t) box();         // box() = floor + walls + ...: adds / cuts what the style needs
//   stack_pitch(st, h)                            // how much higher each box above stands
//   stack_free(st, h)                             // highest point for anything inside (dividers, lid top)
//   stack_bands(st)                               // [bottom, top] plain wall the style builds on (give walls at least these bands)
//   stack_outside(st)                             // [bottom, top] heights of the outer wall face the style takes (labels keep off)
// Open walls: pass keep = [[e0, e1], ...] (the outline edges that stand) and the foot ring and collar follow only
// those; peg_keep = 4 booleans for the posts at the corners in the order of STACK_CORNERS.

STACK_STYLES = ["none", "foot", "collar", "pegs"];
STACK_CORNERS = ["back_right", "back_left", "front_left", "front_right"];
STACK_CLR = 0.3;        // play per side
STACK_STEP = 0.2;       // 45 degree faces are built in steps of one print layer
STACK_GAP = 0.6;        // foot: flat land left on the rim of the box below (less STACK_STEP: the shadow line between two boxes)
STACK_LEAD = 0.6;       // foot: 45 degree lead-in round its lower edge (and no elephant's foot)
STACK_POST_HEAD = 1.6;  // pegs: height of the top post's cylinder above its 45 degree underside

// spec: [style, h, clearance, wall_t, collar_t, peg_d, peg_h, peg_n]
// h = foot height (how far it reaches below the box's own rim line) or collar height above the rim
function stack_spec(style="foot", wall_t=2.4, h=5, clearance=STACK_CLR, collar_t=1.6, peg_d=5, peg_h=4, peg_n=4) =
    let(s = wall_t + clearance)
    [style, style == "foot" ? max(h, s + STACK_LEAD + 0.4) : h, clearance, wall_t, collar_t, peg_d, peg_h, peg_n == 2 ? 2 : 4];
function stack_on(st) = !is_undef(st) && st[0] != "none";
function stack_inset(st) = st[3] + st[2];                              // foot: how far it steps in
function stack_seat(st) = max(0, st[3] - min(STACK_GAP, st[3]/2));    // foot: chamfer on the inner rim edge
// how deep the box above reaches in: the seat is cut one step deeper than the foot's slope, so their layer steps never overlap
function stack_engage(st) = st[0] == "foot" ? st[1] - (st[3] - stack_seat(st)) + STACK_STEP : 0;
function stack_pitch(st, h) = stack_on(st) ? h - stack_engage(st) : h;
function stack_free(st, h) = !stack_on(st) ? h : st[0] == "foot" ? h - stack_engage(st) - st[2] : h;
function stack_out(st) = stack_on(st) && st[0] == "collar" ? st[2] + st[4] : 0;           // collar: wider per side
function stack_post_r(st) = st[5]/2 + 2;
function stack_post_h(st, floor_t) = floor_t + st[6] + 0.4 + 1.2;    // bottom posts (with the socket)
function stack_bands(st, floor_t=2) = !stack_on(st) ? [0, 0] :
    st[0] == "foot" ? [st[1], stack_seat(st) + 0.6] :
    st[0] == "collar" ? [0, stack_out(st) + 0.6] :
    [stack_post_h(st, floor_t), STACK_POST_HEAD + stack_post_r(st)];
function stack_outside(st) = !stack_on(st) ? [0, 0] : st[0] == "foot" ? [st[1], 0] : st[0] == "collar" ? [0, stack_out(st)] : [0, 0];
// the four post centres in plan (STACK_CORNERS order): towards the corners of the bounding box, touching the
// inside of the wall (a round corner keeps them clear of both sides)
function stack_peg_pts(st, pts) = let(b = shell_bounds(pts), a0 = atan2(b[1][1], b[1][0]), d = st[3] + stack_post_r(st) - 0.6)
    [for (a=[a0, 180 - a0, 180 + a0, -a0]) shell_fit_along(pts, a, d)*[cos(a), sin(a)]];
function stack_peg_keep(st, keep=[true, true, true, true]) = st[7] == 2 ? [keep[0], false, keep[2], false] : keep;

// keep ranges [[e0, e1], ...] from one flag per outline edge (true = the foot ring / collar runs there); a run may
// wrap past the last edge (e1 >= n, read modulo n). All true = undef (nothing to clip).
function stack_keep(flags) = let(n = len(flags), on = [for (f=flags) if (f) 1])
    len(on) == n ? undef : len(on) == 0 ? [] : let(
    st = [for (i=[0:n-1]) if (flags[i] && !flags[(i + n - 1)%n]) i])
    [for (a=st) [a, a + _stack_run(flags, a, n) - 1]];
function _stack_run(flags, a, n, k=0) = k < n && flags[(a + k)%n] ? _stack_run(flags, a, n, k + 1) : k;

// ---------- slices: 45 degree faces in print-layer steps ----------
// ring between the outline moved in by a(z) and by b(z) (b undef = solid), from z0 to z1; below = the first
// slice reaches that much lower (a cutter that must clear a face at z0)
module _stack_ring(pts, z0, z1, a, b, below=0) {
    n = max(1, ceil((z1 - z0)/STACK_STEP - 0.01));
    for (i=[0:n-1]) let(za = z0 + i*(z1 - z0)/n, zb = z0 + (i + 1)*(z1 - z0)/n, zm = (za + zb)/2, lo = i == 0 ? below : 0)
        translate([0, 0, za - lo]) linear_extrude(zb - za + lo + (i < n - 1 ? 0.01 : 0)) difference() {
            offset(delta=-a(zm)) polygon(pts);
            if (!is_undef(b)) offset(delta=-b(zm)) polygon(pts);
        }
}
// plan area within w of the standing outline edges (open walls: the parts of foot ring and collar that stay)
module stack_keep_2d(pts, keep, w=10) {
    n = len(pts);
    for (k=keep) for (e=[k[0]:1:k[1]]) let(A = pts[e%n], B = pts[(e + 1)%n], m = shell_edge_normal(pts, e%n)) {
        polygon([A - m*w, B - m*w, B + m*w, A + m*w]);
        if (e < k[1]) let(m2 = shell_edge_normal(pts, (e + 1)%n)) { polygon([B, B + m*w, B + m2*w]); polygon([B, B - m2*w, B - m*w]); }
    }
}
module _stack_clip(pts, keep, z0, z1, w) {
    if (is_undef(keep)) children();
    else intersection() { children(); translate([0, 0, z0 - 1]) linear_extrude(z1 - z0 + 2) stack_keep_2d(pts, keep, w); }
}

// ---------- the parts each style adds and cuts ----------
function _stack_foot_x(st) = let(d = st[1], s = stack_inset(st), L = STACK_LEAD)
    function(z) z < L ? s + L - z : z < d - s ? s : max(0, d - z);
// foot: everything outside the stepped-in outline (cutter)
module stack_foot_cut(st, pts) { _stack_ring(pts, 0, st[1], function(z) -1e3, _stack_foot_x(st), below=1); }
// foot: the wall round it (the box's own floor, cut to the foot, closes it)
module stack_foot_ring(st, pts, keep) {
    x = _stack_foot_x(st);
    _stack_clip(pts, keep, 0, st[1], stack_inset(st) + st[3] + 1) _stack_ring(pts, 0, st[1], x, function(z) x(z) + st[3]);
}
// foot: the seat chamfered into the inner rim edge (cutter)
module stack_seat_cut(st, pts, h) {
    c = stack_seat(st) + STACK_STEP; w = st[3];
    if (c > 0) _stack_ring(pts, h - c, h + 1, function(z) w - min(c, z - (h - c)));
}
// collar: 45 degree flare under it and the collar on the rim, with a lead-in on its inner top edge
module stack_collar(st, pts, h, keep) {
    o = stack_out(st); clr = st[2]; d = st[1]; lc = st[4]/2; w = st[3];
    _stack_clip(pts, keep, h - o, h + d, o + w + 1) {
        _stack_ring(pts, h - o, h, function(z) -(z - (h - o)), function(z) w/2);
        _stack_ring(pts, h - 0.01, h + d, function(z) -o + max(0, z - (h + d - 0.4)), function(z) -clr - max(0, z - (h + d - lc)));
    }
}
// pegs: posts with pegs at the top, posts with sockets at the bottom (keep: 4 booleans, STACK_CORNERS order)
module stack_pegs(st, pts, h, floor_t, keep=[true, true, true, true]) {
    R = stack_post_r(st); pd = st[5]; ph = st[6]; hb = stack_post_h(st, floor_t); k = stack_peg_keep(st, keep);
    P = stack_peg_pts(st, pts);
    for (i=[0:3]) if (k[i]) translate(P[i]) {
        translate([0, 0, h - STACK_POST_HEAD - R]) cylinder(r1=0.01, r2=R, h=R + 0.01);          // 45 degree underside
        translate([0, 0, h - STACK_POST_HEAD]) cylinder(r=R, h=STACK_POST_HEAD);
        translate([0, 0, h - 0.01]) { cylinder(d=pd, h=ph - 0.8 + 0.01); translate([0, 0, ph - 0.8]) cylinder(d1=pd, d2=pd - 1.6, h=0.8); }
        cylinder(r=R, h=hb - 1);                                                                  // bottom post
        translate([0, 0, hb - 1 - 0.01]) cylinder(r1=R, r2=R - 1, h=1.01);
    }
}
module stack_sockets(st, pts, keep=[true, true, true, true]) {           // cutter
    d = st[5] + 2*st[2]; k = stack_peg_keep(st, keep); P = stack_peg_pts(st, pts);
    for (i=[0:3]) if (k[i]) translate(P[i]) {
        translate([0, 0, -0.01]) cylinder(d=d, h=st[6] + 0.4 + 0.01);
        translate([0, 0, -0.01]) cylinder(d1=d + 1.2, d2=d, h=0.6);
    }
}

// The box (children) with what the style adds and cuts. keep / peg_keep: open walls, see the top of the file.
module stack_box(st, pts, h, floor_t=2, keep, peg_keep=[true, true, true, true]) {
    s = stack_on(st) ? st[0] : "none";
    if (s == "foot") {
        difference() { children(); stack_foot_cut(st, pts); stack_seat_cut(st, pts, h); }
        stack_foot_ring(st, pts, keep);
    }
    else if (s == "collar") { children(); stack_collar(st, pts, h, keep); }
    else if (s == "pegs") difference() { union() { children(); stack_pegs(st, pts, h, floor_t, peg_keep); } stack_sockets(st, pts, peg_keep); }
    else children();
}
// plan outline of what an inset lid must leave free (pegs: the posts), for the lid's 2D shape
module stack_lid_cut_2d(st, pts, clr=0.3, keep=[true, true, true, true]) {
    if (stack_on(st) && st[0] == "pegs") let(k = stack_peg_keep(st, keep), P = stack_peg_pts(st, pts))
        for (i=[0:3]) if (k[i]) translate(P[i]) circle(r=stack_post_r(st) + clr, $fn=32);
}


// ======================= custombox.scad: the rest =======================
/* [Hidden] */
$fn = 48;
all = !is_undef($all_parts) && $all_parts;       // the tools ask for every part the model can have (configurator part list)
dt = divider_t > 0 ? divider_t : wall_t;                // divider thickness
from_cells = size_from == "compartments";
bw = from_cells ? compart_cols*compart_w + (compart_cols - 1)*dt + 2*wall_t : width;     // outer size used
bd = from_cells ? compart_rows*compart_d + (compart_rows - 1)*dt + 2*wall_t : depth;
size = [bw, bd];
size_note = from_cells && (compart_layout != "" || compart_sizes != "")
    ? "size from compartments: compart_layout and compart_sizes are ignored, the grid compart_rows x compart_cols is used" : "";
st0 = stack_spec(stack, wall_t, stack_h, stack_clearance, collar_t, peg_d, peg_h, stack_pegs);
bw_top = bw + 2*stack_out(st0); bd_top = bd + 2*stack_out(st0);   // the collar makes the top wider
bed_note = bed_size > 0 && max(bw_top, bd_top) > bed_size + 0.01
    ? str("the box is ", bw_top, " x ", bd_top, " mm, larger than the ", bed_size, " mm bed: it will not print in one piece") : "";
boxy = shape == "box";
// ---------- open walls (box shape: each side can be left out) ----------
all_walls = front_wall && back_wall && left_wall && right_wall;
any_open = boxy && !all_walls;
open_n = any_open ? len([for (w=[front_wall, back_wall, left_wall, right_wall]) if (!w) 1]) : 0;
function side_on(n) = !any_open || (n == "front" ? front_wall : n == "back" ? back_wall : n == "left" ? left_wall : n == "right" ? right_wall : true);
// a corner stays while one of its two walls does
function run_on(n) = !any_open || (n == "corner_fr" ? front_wall || right_wall : n == "corner_br" ? back_wall || right_wall :
    n == "corner_bl" ? back_wall || left_wall : n == "corner_fl" ? front_wall || left_wall : side_on(n));
m_face0 = mount_face == "floor" ? "bottom" : mount_face;      // container_mount's name for it
mount_moved = attach_type != "none" && !side_on("back") && container_face(attach_type, m_face0) == "back";
m_face = mount_moved ? "bottom" : m_face0;                    // no back wall: the sockets go under the floor
open_note = str(!boxy && !all_walls ? "open walls need shape = box: the round shapes keep all their walls" : "",
    mount_moved ? "the back wall is open: the mounting sockets moved under the floor" : "",
    any_open && lid == "inset" ? str(mount_moved ? "; " : "", "no lid on a box with an open wall") : "");
split = boxy && corner_fill == "solid";               // every wall its own panel, plain corners
round_fn = max(3, ceil(corner_r*PI/2/facet));         // facets per round corner
on_back = container_face(attach_type, m_face) == "back";
want_att = attach_type != "none" && on_back;          // on the back: a straight back wall, or a pad on a curved one
side_n = side_wave > 0 ? max(2, ceil(max(bw, bd)/facet)) : (split || want_att || any_open ? 1 : 2);   // one facet per side: a straight back holds the mount
n_curve = max(24, ceil(PI*(bw + bd)/2/facet/4)*4);

// ---------- outline ----------
runs0 = shell_rect_runs(size, corners, corner_r, round_fn, side_n);
r_off = [for (i=[0:len(runs0)-1]) if (!run_on(runs0[i][0])) i];
runs = any_open ? [for (i=[0:len(runs0)-1]) runs0[(i + r_off[0])%len(runs0)]] : runs0;   // open: the outline starts at a missing wall
run_edges = shell_runs_edges(runs);
curve_pts = shape == "ellipse" ? shell_ellipse_pts(size, n_curve) : shell_squircle_pts(size, squareness, n_curve);   // starts at the back
base_pts = !boxy ? (want_att ? shell_start_at(curve_pts, n_curve/2) : curve_pts)                       // mounted: seam at the front
         : split || any_open ? shell_runs_pts(runs)
         : want_att ? container_box_pts(runs)                                                        // mounted: seam in the back left corner
         : shell_start_at(shell_runs_pts(runs), shell_run(run_edges, "back")[1] + floor(side_n/2));   // seam in the middle of the back
pts = shell_wavy_pts(base_pts, side_wave, side_wave_count);
// the walls that stand, as stretches of outline edges [e0, e1] (the outline starts at an open run, so none wraps)
function run_end(i) = i + 1 < len(run_edges) && run_on(run_edges[i + 1][0]) ? run_end(i + 1) : i;
chains = [for (i=[1:1:len(run_edges) - 1]) if (run_on(run_edges[i][0]) && !run_on(run_edges[i - 1][0])) [run_edges[i][1], run_edges[run_end(i)][2]]];
perimeter = shell_len(pts);

// ---------- rim ----------
raise = [rise_front, rise_back, rise_left, rise_right];
waves = [[rim_wave_x_amp, rim_wave_x_count], [rim_wave_y_amp, rim_wave_y_count]];
min_wall_h = floor_t + base_band + rim_band + 3;                                     // lowest a wall or divider may get
rng0 = shell_rim_range(size, height, raise, waves);                                 // without notches
open_sides = any_open ? [for (n=["front", "back", "left", "right"]) if (!side_on(n)) n] : [];
slope_room = len(open_sides) == 0 ? 0 : max(0, rng0[0] - min_wall_h)/len(open_sides);   // every wall keeps its bands
slope_drop = min(open_drop, slope_room);
slope_note = open_drop > 0 && len(open_sides) == 0 ? "open_drop needs an open wall (box shape): no slope"
    : open_drop > slope_room + 0.01 ? str("open-side slope limited to ", round(slope_drop*10)/10, " mm: deeper would cut into the floor and bands") : "";
function opposite(s) = s == "front" ? "back" : s == "back" ? "front" : s == "left" ? "right" : "left";
// two opposite open sides each slope over half the box (full-length slopes from both ends would add up to a flat rim)
function slope_run(s) = open_slope_len > 0 || side_on(opposite(s)) ? open_slope_len : (s == "front" || s == "back" ? bd : bw)/2;
function rim_slope(p) = len(open_sides) == 0 || slope_drop <= 0 ? 0 : [for (s=open_sides) shell_rim_slope(p, size, s, slope_drop, slope_run(s), open_slope_style)]*[for (s=open_sides) 1];
notch_max = max(0, rng0[0] - slope_drop*len(open_sides) - min_wall_h);                                            // deepest notch that still leaves a wall
notch_ask = [["front", notch_front, notch_front_w], ["back", notch_back, notch_back_w],
             ["left", notch_left, notch_left_w], ["right", notch_right, notch_right_w]];
notches = [for (n=notch_ask) if (n[1] > 0 && side_on(n[0])) [n[0], min(n[1], notch_max), n[2]]];
notch_note = len([for (n=notch_ask) if (n[1] > notch_max + 0.01) 1]) > 0 ? str("rim notches limited to ", notch_max, " mm deep: deeper ones would cut into the floor and bands") : "";
rim = function(p) shell_rim(p, size, height, raise, waves, rim_wave_phase, notches) - rim_slope(p);
rng = shell_rim_range(size, height, raise, waves, notches);
h_ref = rng[1];                                     // nothing is higher than this
h_low = rng[0] - slope_drop*len(open_sides);        // nothing is lower than this
rim_flat = rng[0] == rng[1] && slope_drop <= 0;
assert(h_low >= floor_t + base_band + rim_band + 3, str("the rim dips to ", h_low, " mm: too low for the floor (", floor_t,
    ") plus the bands (", base_band, " + ", rim_band, "). Raise the height or reduce the slope / waves."));

// ---------- stacking ----------
st_bands = stack_bands(st0, floor_t);
st_room = h_low >= floor_t + st_bands[0] + st_bands[1] + 3 + (stack == "foot" ? base_band : 0);
st_want = stack != "none" && rim_flat && st_room;
bands = st_want ? [max(base_band + floor_t, st_bands[0] + (stack == "foot" ? base_band : 0)), max(rim_band, st_bands[1])]   // plain wall the stacking builds on
                : [base_band + floor_t, rim_band];

// ---------- patterns ----------
function opts_for(name, h) =
    name == "hex_honeycomb" ? [["orient", hex_orient]] :
    name == "basket_weave" || name == "tri_weave" ? [["style", strand_style]] :
    name == "voronoi" ? [["round", voronoi_round]] :
    name == "sandy" ? pattern_sandy_opts(sandy_holes, sandy_hole_min, sandy_hole_max, sandy_cavities, sandy_cavity_size, sandy_pores, sandy_rough, sandy_basins, sandy_depth_min, sandy_grain, sandy_grain_size, sandy_steps) :
    name == "flowing_waves" ? [["amplitude", wave_amplitude], ["wavelength", wave_length]] :
    name == "concentric_ripples" ? [["spokes", ripple_spokes]] :
    name == "cube_rosette" ? [["cubes", cube_density]] :
    name == "fluted" ? [["style", flute_style], ["orient", flute_orient]] : [];
function spec_for(name, c, st, ang, seed, h) =
    pattern_sized(name, 1, c, st, ang, seed, opts_for(name, h), min_strut=min_strut, min_opening=min_opening);
function safe_mode(m, s) = container_safe_mode(m, s);     // a pattern that would fall apart when cut through is raised instead

wall_spec0 = spec_for(wall_pattern, wall_cell, wall_strut, wall_angle, wall_seed, wall_t);
wall_spec = !split && !any_open && fit_cells ? pattern_wrapped(wall_spec0, perimeter) : wall_spec0;      // closes without a seam (the library does the same)
front_name = front_pattern == "same" ? wall_pattern : front_pattern;
back_name = back_pattern == "same" ? wall_pattern : back_pattern;
function side_spec(name) = spec_for(name, wall_cell, wall_strut, wall_angle, wall_seed, wall_t);
function side_name(run) = run == "front" ? front_name : run == "back" ? back_name : wall_pattern;
function side_mode(run) = run == "front" && front_pattern != "same" ? front_mode : run == "back" && back_pattern != "same" ? back_mode : wall_mode;
floor_spec = spec_for(floor_pattern, floor_cell, floor_strut, floor_angle, wall_seed, floor_t);
lid_spec = spec_for(lid_pattern, lid_cell, lid_strut, 0, wall_seed, lid_t);
bb = shell_bounds(pts);
plan = [2*max(abs(bb[0][0]), abs(bb[1][0])) + 2, 2*max(abs(bb[0][1]), abs(bb[1][1])) + 2];   // covers the outline, centred

// ---------- mounting ----------
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, fin_len=fin_len, fin_w=fin_w, fin_t=fin_t, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
mount = want_att || (attach_type != "none" && !on_back) ? container_mount(pts, attach_type, attach_size, attach_count, rim, wall_t, bands, floor_t, m_face, mount_margin) : undef;   // solid zone + sockets in the back wall
has_att = !is_undef(mount);
mount_note = container_mount_note(mount, attach_type, attach_size, attach_count, m_face);    // "" or what had to be reduced / left out

// a mounting zone that reaches down to the floor leaves no room for a foot
st_mount_hit = st_want && stack == "foot" && has_att && on_back && !container_mount_curved(mount) && mount[4] < st_bands[0] + 0.01;
st_on = st_want && !st_mount_hit;
st = st_on ? st0 : stack_spec("none");
stack_note = stack == "none" || st_on ? "" : !rim_flat ? "stacking left out: it needs a flat rim (no slopes, waves or notches)"
    : st_mount_hit ? "stacking foot left out: the mounting zone reaches down to the floor (a taller box lifts it; collar or pegs work)"
    : "stacking left out: the box is too low for it (raise the height or lower stack_h)";
st_outside = stack_outside(st);
st_free = stack_free(st, h_ref);                    // dividers and the lid stay below this
// stacking on open walls / round a back mount: the foot ring and the collar follow only these outline edges
function edge_stands(e) = !any_open || len([for (c=chains) if (e >= c[0] && e <= c[1]) 1]) > 0;
st_collar_back = stack == "collar" && has_att && on_back;       // the collar stays off the back: it would push the box off its plates
st_keep = stack_keep([for (e=[0:len(pts)-1]) edge_stands(e) && !(st_collar_back && shell_edge_normal(pts, e)[1] > 0.5)]);
st_peg_keep = [run_on("corner_br"), run_on("corner_bl"), run_on("corner_fl"), run_on("corner_fr")];

// ---------- lid ----------
has_lid = lid == "inset" && rim_flat && !any_open;
ledge_w = 1.6;                                        // ledge the lid rests on (printed as a 45 degree step)
lid_z = min(height - lid_drop, st_free) - lid_t;      // underside of the lid (under the foot of a box stacked on it)

// ---------- compartments ----------
layout = from_cells ? container_layout("", compart_rows, compart_cols, "") : container_layout(compart_layout, compart_rows, compart_cols, compart_sizes);
grid = container_grid(pts, wall_t, layout[0], layout[1], compart_order, dt);
has_div = len(grid[1]) > 0;
drop_max = max(0, h_low - min_wall_h);                                       // dividers keep at least the bands
drop = min(divider_drop, drop_max);
div_top = min(has_lid ? lid_z - 0.4 : 1e4, st_on && stack == "foot" ? st_free : 1e4);   // under the lid and the foot of a box above
div_hf = function(p) min(rim(p) - drop, div_top);
div_notes = [for (x=[layout[2], grid[2], divider_drop > drop_max + 0.01 ? str("dividers lowered by ", drop, " mm instead of ", divider_drop, ": they keep the floor and bands") : ""]) if (x != "") x];
div_note = len(div_notes) == 0 ? "" : str(div_notes[0], len(div_notes) > 1 ? str("; ", div_notes[1]) : "", len(div_notes) > 2 ? str("; ", div_notes[2]) : "");
function div_style(run) = let(                                               // [pattern, mode] of the dividers along a wall
    wn = split ? side_name(run) : wall_pattern, wm = split ? side_mode(run) : wall_mode,
    name = divider_pattern == "match" || divider_pattern == "solid" ? wn : divider_pattern,
    mode = divider_pattern == "solid" ? "solid" : divider_mode == "match" ? wm : divider_mode,
    sp = side_spec(name))
    [sp, safe_mode(mode, sp)];
div_plain = has_div ? container_grid_plain(pts, grid, dt, post_w) : [];


// ---------- label: a holder on a straight wall, the plate slides in from the top ----------
lb_font = font_for(label_font);
lb_split = str_split(label_text, ";");
lb_n = label_count;
lb_txt = [for (i=[0:1:lb_n - 1]) i < len(lb_split) ? str_trim(lb_split[i]) : ""];
lb_side = label_icon == "none" ? "none" : label_icon_side;
lb_want = label_wall != "none";
lb_wall_ok = lb_want && boxy && side_wave == 0 && side_on(label_wall);
lb_run = [for (r=runs0) if (r[0] == label_wall) r];
lb_run_len = len(lb_run) > 0 ? norm(lb_run[0][1][len(lb_run[0][1]) - 1] - lb_run[0][1][0]) : 0;   // straight part of the wall
lb_along_x = label_wall == "front" || label_wall == "back";
lb_inner = min((lb_along_x ? bw : bd) - 2*wall_t, lb_run_len);      // over equal compartments (square corners), else the straight part
// u = along the wall, right as seen from outside -> plan point on the wall's outer face
function lb_plan(u) = label_wall == "front" ? [u, -bd/2] : label_wall == "back" ? [-u, bd/2] : label_wall == "left" ? [-bw/2, -u] : [bw/2, u];
lb_cs = [for (i=[0:1:lb_n - 1]) lb_n == 1 ? label_shift : -lb_inner/2 + (i + 0.5)*lb_inner/lb_n];
lb_extra = label_holder_size(0, 0, label_t, label_clearance)[0];   // rails and play beside the plate
lb_below = label_holder_below(label_t, label_clearance);
lb_wmax = min([for (c=lb_cs) 2*(lb_run_len/2 - abs(c)) - lb_extra - 1]);
lb_wmax2 = lb_n > 1 ? min(lb_wmax, lb_inner/lb_n - lb_extra - 2) : lb_wmax;   // a gap between neighbours
lb_hspan = function(c, w) min([for (k=[0:8]) rim(lb_plan(c + (k/8 - 0.5)*(w + lb_extra)))]);   // lowest rim over a holder
lb_wlim = label_width > 0 ? min(label_width, lb_wmax2) : lb_wmax2;
lb_zhi0 = lb_wall_ok ? min([for (c=lb_cs) lb_hspan(c, max(10, lb_wlim))]) - 0.5 - st_outside[1] : 0;   // under a collar
lb_zlo = 0.3 + st_outside[0];                       // above a foot
lb_pt = lb_wall_ok && lb_wlim > 0 ? min([for (t=lb_txt) label_fit_pt(t, label_pt, lb_font, lb_side, lb_wlim, lb_zhi0 - lb_zlo - lb_below)]) : 0;
lb_w = label_width > 0 ? lb_wlim : min(lb_wlim, max([for (t=lb_txt) label_auto_w(t, lb_pt, lb_font, lb_side)]));
lb_h = label_h(lb_pt);
lb_zhi = lb_wall_ok ? min([for (c=lb_cs) lb_hspan(c, lb_w)]) - 0.5 - st_outside[1] : 0;
lb_y_lo = lb_zlo + lb_below; lb_y_hi = lb_zhi - lb_h;
lb_y_ask = (label_pos == "bottom" ? lb_y_lo : label_pos == "top" ? lb_y_hi : (lb_y_lo + lb_y_hi)/2) + label_offset;
lb_y0 = max(lb_y_lo, min(lb_y_hi, lb_y_ask));
// a mounting zone in the same wall wins
lb_mount_hit = lb_wall_ok && has_att && mount[16] == "back" && label_wall == "back" && len([for (c=lb_cs) let(
    x0 = -c - (lb_w + lb_extra)/2, x1 = -c + (lb_w + lb_extra)/2, mx = mount[3][0] + mount[11])
    if (x1 > mx - mount[5]/2 && x0 < mx + mount[5]/2 && lb_y0 + lb_h > mount[4] && lb_y0 - lb_below < mount[4] + mount[6]) 1]) > 0;
has_label = lb_wall_ok && lb_pt >= 4 && lb_w >= 10 && !lb_mount_hit;
lb_text_n = sum([for (t=lb_txt) label_text_pieces(t)]);
has_label_icon = has_label && lb_side != "none" && icon_exists(label_icon);
label_note = !lb_want ? "" :
    !boxy || side_wave > 0 ? "label left out: it needs a straight wall (shape = box, side_wave = 0)" :
    !side_on(label_wall) ? str("label left out: the ", label_wall, " wall is open") :
    lb_mount_hit ? "label left out: the mounting zone takes that part of the back wall (move it with label_pos / label_offset or use another wall)" :
    !has_label ? str("label left out: the ", label_wall, " wall has no room for a plate (", round(lb_wlim), " mm wide, ", round(lb_zhi0 - lb_zlo - lb_below), " mm high)") :
    str(lb_pt < label_pt - 0.01 ? str("label text reduced from ", label_pt, " to ", round(lb_pt*10)/10, " pt to fit the wall") : "",
        label_width > lb_wlim + 0.01 ? str(lb_pt < label_pt - 0.01 ? "; " : "", "label width reduced from ", label_width, " to ", round(lb_wlim), " mm") : "",
        abs(lb_y0 - lb_y_ask) > 0.01 ? str(lb_pt < label_pt - 0.01 || label_width > lb_wlim + 0.01 ? "; " : "", "label_offset limited: the holder stays on the wall") : "",
        lb_side != "none" && !icon_exists(label_icon) ? "; unknown label_icon, no icon" : "");
// the holders need solid wall behind them (no pattern openings)
lb_plain = has_label ? [for (c=lb_cs) [container_u(pts, lb_plan(c)), lb_y0 - lb_below - 1, lb_w + lb_extra + 3, lb_h + lb_below + 2, 2, true]] : [];   // snaps to the ribs
wall_plain = concat(div_plain, lb_plain);
module lb_frame(c) {
    p = lb_plan(c);
    translate([p[0], p[1], 0]) rotate([90, 0, label_wall == "front" ? 0 : label_wall == "back" ? 180 : label_wall == "left" ? -90 : 90])
        translate([0, lb_y0, 0]) children();
}

// tables read by the tools
feat = pattern_features(split ? side_spec(wall_pattern) : wall_spec);
// face up on the bed whichever wall it hangs on (print=auto stands it on end: a filament change in every layer)
lb_print = str("print=", label_wall == "back" ? "x90" : label_wall == "left" ? "y90" : label_wall == "right" ? "y270" : "x270");
parts = [
  ["box", "Box", "PETG", [0,0,0], COL_TAN],
  ["lid", "Lid", "PETG", [0,0,30], COL_BRASS],
  each container_attach_rows(attach_type, mount, attach_joint, opts=a_opts),
  if (has_label || all) ["label", "Label plate", "PETG", [0,0,0], COL_WHITE, str("pieces=", lb_n), "plate=label", lb_print],
  if ((has_label && lb_text_n > 0) || all) ["label_text", "Label text", "PETG, 2nd colour", [0,0,0], COL_INK, str("pieces=", lb_text_n), "plate=label", lb_print],
  if (has_label_icon || all) ["label_icon", "Label icon", "PETG, 2nd colour", [0,0,0], COL_INK, str("pieces=", lb_n*icon_pieces(label_icon)), "plate=label", lb_print]
];
checks = concat(has_lid ? [["lid", "box", "clear"]] : [], has_att ? [["attach", "box", "clear"]] : [], has_label ? [["label", "box", "clear"]] : []);
report = [["perimeter", perimeter], ["wall cell used", is_list(wall_spec[1]) ? wall_spec[1][0] : wall_spec[1]],
          ["wall rib width", feat[0]], ["wall opening", feat[1]], ["lowest rim", h_low], ["highest rim", h_ref],
          ["lid fitted", has_lid ? 1 : 0],
          ["wall pattern cut as asked", safe_mode(wall_mode, wall_spec) == wall_mode ? 1 : 0],
          ["mounting plates fitted", container_mount_count(mount)], ["mounting as asked", mount_note == "" ? 1 : 0],
          ["compartments", len(grid[0])], ["smallest compartment x", grid[3][0]], ["smallest compartment y", grid[3][1]],
          ["divider drop", drop], ["compartments as asked", div_note == "" ? 1 : 0], ["rim notches as asked", notch_note == "" ? 1 : 0],
          ["open walls", open_n], ["open-side slope", slope_drop], ["labels fitted", has_label ? lb_n : 0], ["label size pt", has_label ? round(lb_pt*10)/10 : 0],
          ["label plate", has_label ? str(round(lb_w*10)/10, " x ", round(lb_h*10)/10) : "-"], ["label as asked", label_note == "" ? 1 : 0], ["outer width", bw], ["outer depth", bd],
          ["stacking", st_on ? stack : "none"], ["stack pitch", round(stack_pitch(st, h_ref)*100)/100], ["stacking as asked", stack_note == "" ? 1 : 0], ["width at the collar", bw_top], ["fits the bed", bed_note == "" ? 1 : 0]];

// ---------- how to print it: docs/printing.md (calculated starting values) ----------
airy = len([for (r=split ? ["front", "back", "left"] : ["left"]) let(sp = side_spec(side_name(r)))
    if (pattern_airy(sp, safe_mode(side_mode(r), sp))) 1]) > 0;      // wide window tops (large cells), or ribs whose lowest points start in mid-air
print_settings = [
  // upright, no supports: feet, collars, ledges and pads are 45 degrees, the patterns' own bridges are short;
  // the default 3 loops make walls up to 2.6 mm solid
  // but: the mounting sockets' ceilings, or every overhang where a pattern cannot print in the air (airy).
  // Snug columns stand in the opening itself, where tree branches would reach out to the next part on the plate
  if (has_att) each container_mount_print("box", mount),                                         // solid zone; support pulls out of the open socket
  if (airy) ["box", "enable_support=1", "support_type=normal(auto)", "support_style=snug", "support_top_z_distance=0.2"],
  if (airy && st_on && stack == "pegs") for (p=stack_peg_pts(st, pts))
      ["box", "block", [p[0] - peg_d/2 - 1, p[1] - peg_d/2 - 1, 0], [peg_d + 2, peg_d + 2, stack_post_h(st, floor_t)]],   // peg sockets: short bridges, keep them clean
  if (max(bw_top, bd_top) <= bed_size - 20 && (h_ref > 3*min(bw, bd) || (boxy && corners == "square" && max(bw, bd) > 150)))
      ["box", "brim_type=outer_only", "brim_width=5"],                                           // slim and tall, or long with sharp corners that lift
  ["lid", str("color=", COL_TAN)],                                                               // flat, no supports; same filament and plate as the box
  each attach_print(is_undef(mount) ? "none" : attach_type, attach_joint, a_opts, COL_TAN)       // hidden behind the box: its filament, its plate
];

// ---------- 2D shapes ----------
module plan_2d() { polygon(pts); }
module inner_2d(extra=0) { offset(delta=-wall_t - extra) plan_2d(); }
module lid_2d() {
    difference() { inner_2d(lid_clearance); if (lid_grip == "hole") circle(d=min(22, min(bw, bd)/3)); stack_lid_cut_2d(st, pts, lid_clearance, st_peg_keep); }
}

// ---------- solids ----------
// one stretch of wall (edges e0..e1 of the outline) as a patterned panel bent round the outline
module wall_run(e0, e1, spec, m, side_border) {
    mode = safe_mode(m, spec);
    container_wall(pts, e0, e1, wall_t, h_ref, rim, spec, mode, [side_border, bands[0], bands[1]],
                   mode == "overlay" ? min(wall_relief, 0.4) : wall_relief, wall_relief, mount=mount, fit=fit_cells, plain=wall_plain,
                   anchor=!split && !any_open && want_att ? [0, -bd/2] : undef);
}
module walls() {
    if (split) { for (r=run_edges) if (run_on(r[0])) {
        if (container_is_corner(r[0])) wall_run(r[1], r[2], side_spec(wall_pattern), "solid", 0);
        else wall_run(r[1], r[2], side_spec(side_name(r[0])), side_mode(r[0]), post_w);
    } }
    else if (any_open) for (c=chains) wall_run(c[0], c[1], wall_spec, wall_mode, post_w);   // plain posts at the free ends
    else wall_run(0, len(pts) - 1, wall_spec, wall_mode, 0);
}
module floor_plate() {
    container_floor(pts, floor_t, floor_spec, safe_mode(floor_mode, floor_spec), wall_t + floor_margin,
                    floor_mode == "overlay" ? min(floor_relief, 0.4) : floor_relief, floor_relief, mount=mount);
}
module box_body() {
    floor_plate();
    walls();
    if (has_lid) container_ledge(pts, wall_t, lid_z - 0.03, ledge_w);
    if (has_label) for (c=lb_cs) lb_frame(c) label_holder(lb_w, lb_h, label_t, label_clearance);
    if (has_div) container_dividers(pts, grid, dt, h_ref, div_hf, [div_style("front"), div_style("left")],
        bands, post_w, wall_relief, wall_relief, [divider_notch, divider_notch_w], floor_t, mount);
}
// the box with its stacking foot / collar / pegs
module box_full() { stack_box(st, pts, h_ref, floor_t, st_keep, st_peg_keep) box_body(); }
module box_lid() {
    m = safe_mode(lid_mode, lid_spec);
    translate([0, 0, lid_z]) {
        pattern_panel(m, lid_spec, plan, t=lid_t, depth=m == "overlay" ? 0.4 : 0.6, border=3, lining_t=0.6) lid_2d();
        if (lid_grip == "knob") {
            linear_extrude(lid_t) circle(d=18);
            translate([0, 0, lid_t - 0.01]) { cylinder(d1=9, d2=14, h=8); translate([0, 0, 8]) cylinder(d=14, h=2); }
        }
    }
}

// ---------- assembly ----------
attach_note(mount_note);
attach_note(notch_note);
attach_note(div_note);
attach_note(size_note);
attach_note(bed_note);
attach_note(open_note);
attach_note(label_note);
attach_note(slope_note);
attach_note(stack_note);
pick("box") box_full();
if (part == "all") for (k=[1:1:st_on ? stack_show : 0]) translate([0, 0, k*stack_pitch(st, h_ref)]) color(COL_TAN) box_full();   // preview of a stack
if (has_lid) pick("lid") box_lid();
if (has_label) pick("label") for (c=lb_cs) lb_frame(c) translate([0, 0.15, label_clearance/2]) label_plate(lb_w, lb_h, label_t);
if (has_label && lb_text_n > 0) pick("label_text") for (i=[0:1:lb_n - 1]) lb_frame(lb_cs[i]) translate([0, 0.15, label_clearance/2])
    label_text(lb_txt[i], lb_w, lb_h, lb_pt, lb_font, lb_side, label_t, label_relief);
if (has_label_icon) pick("label_icon") for (i=[0:1:lb_n - 1]) lb_frame(lb_cs[i]) translate([0, 0.15, label_clearance/2])
    label_icon(label_icon, lb_w, lb_h, lb_pt, lb_side, label_t, label_relief, lb_txt[i]);
container_attach(part, mount, a_opts, 0, h_ref, attach_joint);

