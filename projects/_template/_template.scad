// Project template: a plaque with a raised title and attachment sockets
// Copy this folder to projects/<name>/, rename the files to <name>.*, and replace the model. See ../../README.md.
// Library files. Keep include/use lines free of trailing comments (the web export tool only reads bare lines).
// core: pick(), slab(), palette (include, because it reads `part` and `parts`); shapes: plaque outlines, routed
// edges, grooves; attach: snap-in mounting plates and sockets; fonts: bundled fonts, font_for("serif bold")
include <../../lib/core.scad>
use <../../lib/shapes.scad>
use <../../lib/attach.scad>
use <../../lib/fonts.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Size] */
// plaque width (mm)
width = 120; // [60:5:1000]
// plaque height (mm)
height = 60; // [40:5:1000]
// plaque thickness (mm; 6 or more for attachment sockets)
thickness = 6; // [3:0.5:12]

/* [Style] */
// outline
shape = "rounded"; // [rect, rounded, chamfered, notched, arched, wave, scalloped]
// routed top edge
edge = "roundover"; // [flat, roundover, chamfer, cove, ogee]
// decorative groove
groove = "single"; // [none, single, double]
// title text
title = "TITLE";
// font of the title
font_style = "serif bold"; // [serif, serif bold, sans, sans bold, book serif bold, round sans bold]

/* [Attachment] */
// how it mounts: plates snap into sockets in the back (none = plain back)
attach_type = "keyhole"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 2; // [1:1:4]
// ball joint between the host and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the host along it) or vertically (drop the host onto it)
slide_axis = "horizontal"; // [horizontal, vertical]
// wall, keyhole, roof, slide track: screw shank diameter (mm)
screw_d = 4.5; // [2.5:0.5:6]
// wall, roof, slide track: countersunk screw head diameter (mm)
screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height of the round magnets glued into the plate (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door the hook goes over (mm)
hook_gap = 6; // [2:0.5:40]
// stand: how far the host leans back (degrees)
stand_angle = 15; // [5:1:30]
// stand: how far behind the host the foot rests (mm)
stand_depth = 40; // [20:5:120]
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

/* [Hidden] */
$fn = 48;
// derived values, one comment each
text_size = min(height*0.35, width/max(1, len(title))*1.1);   // title cap height
a_fit = attach_fit(attach_type, attach_size, height, thickness=thickness);   // what fits: [type, size, note] (smaller plate or none, with a note)
a_type = a_fit[0]; a_size = a_fit[1];
a_x = attach_xs(attach_count, width, a_type, size=a_size);   // socket x positions (fewer if they don't fit)
a_y = attach_y(0);                                            // plate centre y
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);                  // per-type options, passed on to the plates

// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
parts = [
  ["plaque", "Plaque", "PETG", [0,0,-10], COL_WOOD, "plate=plaque"],
  ["title",  "Title",  "PETG", [0,0,10],  COL_TAN, str("pieces=", len([for (c=title) if (c != " ") c])), "plate=plaque", "mat=PETG tan"],
  each attach_rows(a_type, len(a_x), attach_joint, opts=a_opts)
];
checks = a_type == "none" ? [] : [["attach", "plaque", "clear"]];
// how to print it, for the configurators' 3MF export: ["part ids", "key=value", ...]; every key: docs/printing.md
print_settings = [
  ["plaque", "sparse_infill_density=15%"],                     // decorative
  each attach_socket_print("plaque", a_type, a_size, a_x, a_y, thickness),   // the sockets carry the weight: denser, their ceilings supported
  each attach_print(a_type, attach_joint, a_opts)
];
report = [["width", width], ["height", height], ["text size", text_size]];

// 2D shapes first, then solids, then the assembly at the bottom
module outline_2d() { plaque_2d([width, height], shape, r=6); }

pick("plaque") difference() {
  profiled_slab(thickness, edge, 2) outline_2d();
  outline_groove(thickness, 4, 0.6, 0.6, groove) outline_2d();
  attach_sockets(a_type, a_size, a_x, a_y);
}
pick("title") slab(thickness, thickness + 0.8)
  text(title, size=text_size, font=font_for(font_style), halign="center", valign="center");
attach_note(a_fit[2]);                                         // warn if the attachment was reduced or left out
attach_all(part, a_type, a_size, a_x, a_y, a_opts, -height/2, height/2, attach_joint);     // plates, tracks, ball joint: every attachment part
