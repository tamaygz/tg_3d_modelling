// Custom box: a fully configurable container, from square and modern to round and flowing
// Walls, floor and lid each take any pattern from lib/patterns.scad; the outline, the corners, the rim (slopes and
// waves) and the mounting are all settings. Built with lib/shell.scad, lib/patterns.scad and lib/attach.scad.
include <../../lib/core.scad>
use <../../lib/shell.scad>
use <../../lib/patterns.scad>
use <../../lib/attach.scad>
use <../../lib/container.scad>
use <../../lib/strings.scad>
use <../../lib/fonts.scad>
use <../../lib/label.scad>
use <../../lib/icons.scad>
use <../../lib/stack.scad>
use <../../lib/rack.scad>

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

/* [Tilted rows] */
// tilted rows for a wall or the inside of a cupboard door: top-open trays stacked on a back plate, each leaning out
// (top away from the wall) so tools taller than the tray stand in it at little depth; every row tucks up into the
// room the tilt leaves under the row above. Width, depth, compartments, lid, label and stacking of the plain box
// are not used; walls, rim, floor and mounting are
rack = false;
// ready-made rows: custom = the settings below; measuring_tools = laser measures, tape measures, caliper, folding
// ruler, line laser (sizes looked up or estimated: check them against your own tools)
rack_preset = "custom"; // [custom, measuring_tools]
// how far every row leans out (degrees; 0 = upright)
rack_angle = 20; // [0:1:45]
// slots of each row, top row first: their inside widths in mm separated by ",", rows by "/". Rows narrower than the
// widest are stretched to its width
rack_slots = "60, 60 / 40, 40, 40";
// inside depth of the slots of each row (mm), top row first, separated by "/" (one number = every row)
rack_slot_d = "40";
// height of the tools in each row (mm), top row first (one number = every row): the row above clears them
rack_item_h = "80";
// wall height of each row (mm, before the rim's raises and waves), top row first; 0 = the box height (height),
// but not higher than the tools
rack_wall_h = "0";
// room above the tools to lift them out where the row above covers them (mm), top row first, separated by "/"
// (one number = every row)
rack_headroom = "10"; // [0:1:100]
// draw the tools as see-through blocks (assembly preview only, not a part to print)
rack_show_items = true;
// screw holes in the two upright beams of the back plate that tie the rows together, to screw the rack straight
// to the door (with or without the attachment plates). One hole at the top of each beam, then one at the vertical
// center between each pair of rows. A driver must reach them: heights a tray covers are skipped.
rack_screws = false;
// screw shank diameter (mm); a hole wider than the beam allows gets a round lip
rack_screw_d = 4; // [2:0.5:8]
// countersunk head diameter (mm; 0 = plain hole, no countersink)
rack_screw_head_d = 8; // [0:0.5:16]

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
lb_want = label_wall != "none" && !rack;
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

// ---------- tilted rows (rack): trays leaning out, stacked on a back plate ----------
// presets: [slots, slot depths, tool heights, wall heights, corner radius] (tool sizes looked up or estimated, 2 mm play in width).
// measuring_tools: top = caliper 236 x 78 x 16, line laser PLL 1 P 154 x 30 x 24, folding ruler 232 x 36 x 16;
// middle = laser measures PLR 15 100 x 36 x 23 and PLR 25 104 x 58 x 36, sewing tape roll; bottom = two 3 m tapes
RACK_PRESETS = [["measuring_tools", ["84, 34, 42 / 40, 62, 66 / 76, 68", "28 / 40 / 44", "236 / 104 / 70", "55 / 45 / 32", 6]]];
rk_pre = [for (q=RACK_PRESETS) if (q[0] == rack_preset) q[1]];
rk_src = len(rk_pre) > 0 ? rk_pre[0] : [rack_slots, rack_slot_d, rack_item_h, rack_wall_h];
rk_slots0 = [for (g=str_groups(rk_src[0])) let(v = [for (x=g) if (x > 0) x]) if (len(v) > 0) v];
rk_slots = len(rk_slots0) > 0 ? rk_slots0 : [[60]];
rk_n = len(rk_slots);
// one value per row from text like "40 / 30": the first number of each "/" group; rows past the end repeat the last
function rk_list(text) = let(g = [for (v=str_groups(text)) v[0]]) [for (k=[0:1:rk_n - 1]) len(g) == 0 ? 0 : g[min(k, len(g) - 1)]];
rk_in_d = [for (d=rk_list(rk_src[1])) max(5, d)];                  // inside depth per row
rk_item = [for (h=rk_list(rk_src[2])) max(1, h)];                   // tool height per row
rk_wall0 = rk_list(rk_src[3]);
rk_wall = [for (k=[0:1:rk_n - 1]) max(min_wall_h, rk_wall0[k] > 0 ? rk_wall0[k] : min(height, floor_t + rk_item[k]))];
rk_headroom = [for (h=rk_list(rack_headroom)) max(0, h)];
rk_row_w = [for (g=rk_slots) g*[for (x=g) 1] + (len(g) - 1)*dt];   // inside width each row asks for
rk_w = max(rk_row_w) + 2*wall_t;                                   // outer width of every tray
rk_d = [for (d=rk_in_d) d + 2*wall_t];                             // outer depth per row
rk_r = corners == "square" ? 0 : max(0, min(len(rk_pre) > 0 ? rk_pre[0][4] : corner_r, min(rk_d)/2 - 0.5));   // corner radius, the same on every tray (small in the presets: rectangular tools)
function rk_size(k) = [rk_w, rk_d[k]];
function rk_pts(k) = container_box_pts(shell_rect_runs(rk_size(k), corners, rk_r, max(3, ceil(rk_r*PI/2/facet)), 1));
// rim notches of a row: no deeper than its walls allow
function rk_notches(k) = let(lo = shell_rim_range(rk_size(k), rk_wall[k], raise, waves)[0], mx = max(0, lo - min_wall_h))
    [for (n=notch_ask) if (n[1] > 0) [n[0], min(n[1], mx), n[2]]];
function rk_rim(k) = function(p) shell_rim(p, rk_size(k), rk_wall[k], raise, waves, rim_wave_phase, rk_notches(k));
function rk_range(k) = shell_rim_range(rk_size(k), rk_wall[k], raise, waves, rk_notches(k));
rk_rows = [for (k=[0:1:rk_n - 1]) let(rg = rk_range(k)) [rk_d[k], max(rg[1], floor_t + rk_item[k]), rg[0], rg[1]]];
rk_bands = [base_band + floor_t, rim_band];                       // plain wall at the floor and the rim
rk_plate_t = attach_host_t();                                      // sockets fit anywhere in the plate
rk = rack_spec(rack_angle, rk_rows, rk_headroom, rk_plate_t);
rk_cheeks = [-1, 1]*(rk_w/2 - rk_r - wall_t/2 - (rk_r > 0 ? 0.5 : 0));   // on the straight back wall
rk_span = [-rk_w/2 + rk_r + 0.5, rk_w/2 - rk_r - 0.5];
// mounting: sockets in the top row's band and, with more rows, the bottom row's
rk_fit = attach_fit(attach_type == "fin" ? "none" : attach_type, attach_size, 1e3, thickness=rk_plate_t);
rk_a_type = rk_fit[0]; rk_a_size = rk_fit[1];
rk_a_x = rk_a_type == "none" ? [] : attach_xs(attach_count, rk_w - 2*mount_margin, rk_a_type, size=rk_a_size);
rk_mrows = rk_n > 1 ? [0, rk_n - 1] : [0];
rk_pads = rk_a_type == "none" ? [] : rack_pads(rk, rk_a_size, rk_a_x, rk_mrows, mount_margin);
rk_a_y = [for (k=rk_mrows) rack_socket_y(rk, rk_a_size, k, mount_margin)];
rk_sz = rack_size(rk);
// container_grid splits the inside width by the slot widths as weights: a narrower row's slots grow in proportion
rk_wide = [for (k=[0:1:rk_n - 1]) if (rk_row_w[k] < max(rk_row_w) - 0.01) k + 1];
// screw holes in the rails: [shank, head] (head 0 = plain), heights that a driver can reach
rk_screw = rack_screws ? [rack_screw_d, rack_screw_head_d > rack_screw_d ? rack_screw_head_d : 0] : [];
rk_screw_z = len(rk_screw) == 2 ? rack_screw_z(rk, rk_w, rk_cheeks, rk_screw, rk_pads) : [];
rack_note = !rack ? "" : str(
    attach_type == "fin" ? "tilted rows: no fin (it hangs under a floor), no mounting; " : rk_fit[2] != "" ? str(rk_fit[2], "; ") : "",
    len(rk_wide) > 0 ? str("tilted rows: the slots of row(s) ", rk_wide, " are stretched to the widest row (", max(rk_row_w), " mm inside); ") : "",
    shape != "box" || lid != "none" || stack != "none" || label_wall != "none" || !all_walls ? "tilted rows: shape, lid, stacking, label and open walls are not used; " : "",
    rack_angle > 0 && max(rk_sz[0], rk_sz[1]) > bed_size + 0.01 && bed_size > 0 ? str("the rack's side view is ", round(rk_sz[0]), " x ", round(rk_sz[1]), " mm, larger than the bed (it prints lying on its side); ") : "",
    rk_w > bed_size + 0.01 && bed_size > 0 ? str("the rack is ", round(rk_w), " mm wide, taller than the bed allows when printed on its side; ") : "",
    rack_screws && len(rk_screw_z) == 0 ? "tilted rows: no screw holes fit, the trays cover the beams everywhere (try a smaller angle or a shorter pitch); " : "");
// the tray of row k, upright in the row frame (back outer face y = 0, front y = -D, floor underside z = 0)
module rk_tray(k) {
    P = rk_pts(k); D = rk_d[k]; hr = rk_range(k)[1]; hf = rk_rim(k);
    spec = fit_cells ? pattern_wrapped(wall_spec0, shell_len(P)) : wall_spec0;
    lay = [[rk_slots[k]], [1]];
    g = container_grid(P, wall_t, lay[0], lay[1], "rows", dt);
    translate([0, -D/2, 0]) {
        container_floor(P, floor_t, floor_spec, safe_mode(floor_mode, floor_spec), wall_t + floor_margin,
                        floor_mode == "overlay" ? min(floor_relief, 0.4) : floor_relief, floor_relief);
        container_wall(P, 0, len(P) - 1, wall_t, hr, hf, spec, safe_mode(wall_mode, spec), [0, rk_bands[0], rk_bands[1]],
                       wall_mode == "overlay" ? min(wall_relief, 0.4) : wall_relief, wall_relief,
                       plain=len(g[1]) > 0 ? container_grid_plain(P, g, dt, post_w) : [], fit=fit_cells);
        if (len(g[1]) > 0) container_dividers(P, g, dt, hr, function(p) hf(p) - min(divider_drop, max(0, rk_range(k)[0] - min_wall_h)),
            [div_style("front"), div_style("left")], rk_bands, post_w, wall_relief, wall_relief, [divider_notch, divider_notch_w], floor_t);
    }
}
// the tools as blocks in their slots (width as asked, centred in the slot)
module rk_items(k) {
    P = rk_pts(k); D = rk_d[k];
    g = container_grid(P, wall_t, [rk_slots[k]], [1], "rows", dt);
    // a round corner takes room from the end slots: the blocks show what fits there
    translate([0, -D/2, 0]) intersection() {
        for (i=[0:1:len(g[0]) - 1]) let(c = g[0][i], w = min(rk_slots[k][i] - 2, c[1][0] - c[0][0] - 1))
            translate([(c[0][0] + c[1][0])/2 - w/2, c[0][1] + 1, floor_t + 0.05]) cube([w, c[1][1] - c[0][1] - 2, rk_item[k] - 0.05]);
        linear_extrude(floor_t + rk_item[k] + 1) offset(delta=-wall_t - 1) polygon(P);
    }
}
module rk_full() {
    for (k=[0:1:rk_n - 1]) rack_row(rk, k) rk_tray(k);
    rack_back(rk, rk_w, rk_cheeks, wall_t, rk_span, rk_pads, [rk_a_type, rk_a_size, rk_a_x, rk_a_y], rk_screw);
}

// tables read by the tools
feat = pattern_features(split ? side_spec(wall_pattern) : wall_spec);
parts = [
  ["box", rack ? "Rack (tilted rows)" : "Box", rack ? "PLA / PETG, printed lying on its side" : "PLA / PETG", [0,0,0], COL_TAN, if (rack) "print=y90"],
  // the configurators evaluate the table once for every setting ($all_parts): they must still offer the plain box's lid
  if (!rack || all) ["lid", "Lid", "PLA / PETG", [0,0,30], COL_BRASS],
  each (rack ? attach_rows(rk_a_type, len(rk_a_x)*len(rk_mrows), attach_joint, pull=[0, 40, 0], frame="back", opts=a_opts)
             : container_attach_rows(attach_type, mount, attach_joint, opts=a_opts)),
  if ((rack && rack_show_items) || all) ["hw_items", "Tools (reference)", "your tools", [0,0,0], COL_CLEAR],
  if (has_label || all) ["label", "Label plate", "PLA / PETG", [0,0,0], COL_WHITE, str("pieces=", lb_n), "plate=label", "print=auto"],
  if ((has_label && lb_text_n > 0) || all) ["label_text", "Label text", "PLA / PETG, 2nd colour", [0,0,0], COL_INK, str("pieces=", lb_text_n), "plate=label", "print=auto"],
  if (has_label_icon || all) ["label_icon", "Label icon", "PLA / PETG, 2nd colour", [0,0,0], COL_INK, str("pieces=", lb_n*icon_pieces(label_icon)), "plate=label", "print=auto"]
];
// rack: plates clear the rack, and the tool blocks (hw_items) keep a distance >= 0 from it, i.e. every tool fits its
// slot and clears the row above (this caught round corners that took room from the end slots)
checks = rack ? concat(rk_a_type != "none" ? [["attach", "box", "clear"]] : [], rack_show_items ? [["hw_items", "box", ">=", 0]] : [])
    : concat(has_lid ? [["lid", "box", "clear"]] : [], has_att ? [["attach", "box", "clear"]] : [], has_label ? [["label", "box", "clear"]] : []);
report = [["perimeter", perimeter], ["wall cell used", is_list(wall_spec[1]) ? wall_spec[1][0] : wall_spec[1]],
          ["wall rib width", feat[0]], ["wall opening", feat[1]], ["lowest rim", h_low], ["highest rim", h_ref],
          ["lid fitted", has_lid ? 1 : 0],
          ["wall pattern cut as asked", safe_mode(wall_mode, wall_spec) == wall_mode ? 1 : 0],
          ["mounting plates fitted", container_mount_count(mount)], ["mounting as asked", mount_note == "" ? 1 : 0],
          ["compartments", len(grid[0])], ["smallest compartment x", grid[3][0]], ["smallest compartment y", grid[3][1]],
          ["divider drop", drop], ["compartments as asked", div_note == "" ? 1 : 0], ["rim notches as asked", notch_note == "" ? 1 : 0],
          ["open walls", open_n], ["open-side slope", slope_drop], ["labels fitted", has_label ? lb_n : 0], ["label size pt", has_label ? round(lb_pt*10)/10 : 0],
          ["label plate", has_label ? str(round(lb_w*10)/10, " x ", round(lb_h*10)/10) : "-"], ["label as asked", label_note == "" ? 1 : 0], ["outer width", bw], ["outer depth", bd],
          ["stacking", st_on ? stack : "none"], ["stack pitch", round(stack_pitch(st, h_ref)*100)/100], ["stacking as asked", stack_note == "" ? 1 : 0], ["width at the collar", bw_top], ["fits the bed", bed_note == "" ? 1 : 0],
          ["rack rows", rack ? rk_n : 0], ["rack width", rack ? round(rk_w*10)/10 : 0], ["rack height", rack ? round(rk_sz[0]*10)/10 : 0],
          ["rack depth", rack ? round(rk_sz[1]*10)/10 : 0], ["rack depth with the tools", rack ? round(rk_sz[2]*10)/10 : 0],
          ["rack row steps", rack ? [for (x=rk[5]) round(x*10)/10] : "-"], ["rack rows covered by the row above (mm)", rack ? [for (x=rack_overlap(rk)) round(x*10)/10] : "-"],
          ["rack plates fitted", rack ? len(rk_a_x)*len(rk_mrows) : 0],
          ["rack screw holes", rack ? 2*len(rk_screw_z) : 0], ["rack screw hole heights", rack && len(rk_screw_z) > 0 ? [for (z=rk_screw_z) round(z*10)/10] : "-"],
          ["rack screw lips", rack && len(rk_screw) == 2 && rack_screw_lip(rk_screw) ? 2*len(rk_screw_z) : 0],
          ["rack as asked", rack_note == "" ? 1 : 0]];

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
if (rack) {
    attach_note(rack_note);
    pick("box") rk_full();
    if (rack_show_items) pick("hw_items") for (k=[0:1:rk_n - 1]) rack_row(rk, k) rk_items(k);
    rack_attach_frame() for (y=rk_a_y) attach_all(part, rk_a_type, rk_a_size, rk_a_x, y, a_opts, 0, rk_sz[0], attach_joint);
} else {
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
}
