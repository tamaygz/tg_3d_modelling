// Your own firework: copy this file, change the numbers, open it in OpenSCAD (F5 = preview, F6 = render).
// Any setting of ../firework_burst_lamp.scad can be added below; what you leave out keeps its default.
include <../firework_burst_lamp.scad>

burst_preset = "custom";
mounting = "wall";                                      // wall = screwed to a wall, stand = stands by itself
view = "assembly";                                      // assembly, exploded, connectors, cables, kit

// arms, from the right (0 degrees) over the top (90) to the left (180)
radial_arm_count = 6;
radial_burst_angle = 160;
radial_arm_lengths = "240, 330, 200, 380, 260, 310";    // tube lengths in mm; a shorter list repeats
radial_arm_angles = "";                                 // e.g. "5, 38, 60, 97, 131, 170" instead of an even spread
vertical_stem_length = 700;

// your tubes, measured with a caliper
tube_width = 12;
tube_height = 12;
tube_wall_thickness = 1;
tube_clearance = 0.2;                                   // from the fit test

// sparkles in % of each arm; "/" starts the next arm, b = the second kind
sparkle_layout = "97, 50b / 97b";
sparkle_style = "star";
sparkle_b_style = "crackle";
