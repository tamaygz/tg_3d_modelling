// Snooker Setup Guide: wall plaque showing the table, the ball positions and the points
// A multi-colour relief: every colour is its own part (one 3MF). Official geometry (WPBSA): playing area
// 3569 x 1778 mm, baulk line 737 mm from the baulk cushion, D radius 292 mm, blue on the centre spot, pink midway
// between centre spot and top cushion, black 324 mm from the top cushion, reds packed behind the pink.
include <../../lib/core.scad>
use <../../lib/shapes.scad>
use <../../lib/attach.scad>
use <../../lib/fonts.scad>

part = "all";                    // which part to export ("all" = assembly)

/* [Size] */
// length of the playing area on the print (mm); everything else scales with it
table_len = 200; // [100:5:400]
// balls drawn bigger than true scale so they read from a distance (1 = true scale)
ball_scale = 1.6; // [1:0.1:2.5]
// baulk end of the table: left (like most diagrams) or right
baulk_side = "left"; // [left, right]

/* [Points] */
// show the point value next to each ball
show_points = true;
// size of the numbers (mm)
points_size = 5; // [2:0.5:12]
// colour of the numbers: white, black, gold, or each ball's own colour
points_color = "white"; // [white, black, gold, ball colour]
// where the numbers sit relative to their ball
points_pos = "right"; // [right, left, above, below]
// numbers raised on the cloth or inlaid flush
points_style = "raised"; // [raised, inlay]
// label the reds (1)
points_reds = true;
// also label the cue ball (0)
points_cue = true;
// legend row under the table: every ball with its points, in potting order
show_legend = true;
// title above the table (empty = none)
title = "SNOOKER";
// title text size (mm)
title_size = 9; // [4:1:20]

/* [Balls] */
// show the cue ball (in hand, inside the D)
show_cue = true;
// ball relief: dome (spherical cap), hemisphere, flat (disc with a chamfered top)
ball_style = "dome"; // [dome, hemisphere, flat]
// dome / flat ball height (mm)
ball_h = 1.6;

/* [Table depth] */
// table body: base thickness (mm)
table_base_t = 3;
// rails above the cloth (mm)
rail_h = 1.6;
// cushions above the cloth (mm)
cushion_h = 0.8;
// cloth layer thickness (mm, its own colour)
cloth_t = 0.8;
// rail width (mm)
rail_w = 8;
// cushion width (mm)
cushion_w = 3;
// outline corner radius of the table (mm)
table_corner_r = 6;
// top edge of the rails
table_edge = "roundover"; // [flat, roundover, chamfer, cove, ogee]
// rounding of the rails' top edge (mm)
table_edge_r = 1.2;
// bottom finish of the table body (rounded = rounded underside edge, like the real table's apron)
table_bottom = "roundover"; // [flat, roundover, chamfer, cove, ogee]
// rounding of the table body's underside edge (mm)
table_bottom_r = 1.5;
// pocket diameter (mm)
pocket_d = 7.5;
// tan rims round the pockets
show_rims = true;
// pocket rim width (mm)
rim_w = 2.2;
// baulk line and D: line width (mm)
line_w = 0.6;

/* [Surround plate] */
// plate around the table (off = the table alone)
show_plate = true;
// plate outline
plate_shape = "rounded"; // [rect, rounded, chamfered, notched, arched, wave, scalloped]
// plate thickness (mm; 6 or more for attachment sockets)
plate_t = 6;
// margin around the table (mm)
plate_margin = 10;
// plate corner size (mm)
plate_corner_r = 8;
// plate edge profile
plate_edge = "roundover"; // [flat, roundover, chamfer, cove, ogee]
// plate edge profile size (mm)
plate_edge_r = 2;
// decorative groove round the plate
plate_groove = "single"; // [none, single, double]
// height of the wave / arch / scallops for those shapes
plate_wave = 4;

/* [Attachment] */
// how it mounts (plates snap into sockets in the back): none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide
attach_type = "keyhole"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "M"; // [S, M, L]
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
// stand: how far behind the host the foot rests (mm)
stand_depth = 40; // [20:5:120]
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
// roof: gap between the guide's top edge and the ceiling (mm)
roof_gap = 10;
// roof: angle between guide and ceiling (90 = straight down)
roof_angle = 90; // [45:5:135]
// stand: lean back from vertical (degrees)
stand_angle = 15; // [5:1:30]

/* [Hidden] */
$fn = 48;
REAL_L = 3569; REAL_W = 1778;                   // playing area (mm)
s   = table_len / REAL_L;                       // real mm -> print mm
Lc  = table_len; Wc = REAL_W*s;                 // cloth (playing area) size on the print
bd  = 52.5*s*ball_scale;                        // printed ball diameter
gap = 0.4;                                      // gap between touching balls (separate pieces)
sx  = baulk_side == "left" ? 1 : -1;            // mirror for a right-hand baulk
function P(rx, ry) = [sx*(-Lc/2 + rx*s), ry*s*sx];   // real position (from the baulk cushion, from the centre line)
BAULK = 737; DR = 292;
// [colour name, points, colour, positions]; yellow on the right of the D seen from the baulk end (= -y)
REDS  = let(d = bd + gap, apex = P(REAL_L*0.75, 0) + [sx*(bd + gap), 0])
        [for (k=[0:4], j=[0:k]) apex + [sx*k*d*sqrt(3)/2, (j - k/2)*d]];
BALLS = [
  ["red",    1, "#d81e1e", REDS],
  ["yellow", 2, "#f5c518", [P(BAULK, -DR)]],
  ["green",  3, "#0b7d4e", [P(BAULK,  DR)]],
  ["brown",  4, "#7a3e1d", [P(BAULK, 0)]],
  ["blue",   5, "#1a4fd6", [P(REAL_L/2, 0)]],
  ["pink",   6, "#f29bb5", [P(REAL_L*0.75, 0)]],
  ["black",  7, "#151515", [P(REAL_L - 324, 0)]],
  ["white",  0, "#f5f2ea", show_cue ? [P(BAULK - 0.55*DR, -0.45*DR)] : []]
];
LABEL_COL = points_color == "black" ? COL_BLACK : points_color == "gold" ? COL_TAN : "#ffffff";
TW = Lc + 2*(cushion_w + rail_w); TH = Wc + 2*(cushion_w + rail_w);   // table outline size
z0 = show_plate ? plate_t : 0;                  // table body bottom
zb = z0 + max(table_base_t, (!show_plate && attach_type != "none") ? attach_depth() + 1.5 : 0);   // cloth bottom
zc = zb + cloth_t;                              // cloth top
zr = zc + rail_h;                               // rail top
ttl = len(title) > 0;
legend = show_legend && show_plate;             // the legend sits on the surround plate
TITLE_H = ttl ? title_size + 8 : 0;             // band above the table for the title
LEG_H = legend ? max(bd, points_size) + 10 : 0;   // band below the table for the legend
PW = TW + 2*plate_margin; PH = TH + 2*plate_margin + TITLE_H + LEG_H;
PC = [0, (TITLE_H - LEG_H)/2];                // plate centre relative to the table centre (title band above, legend band below)
corner_pockets = [for (a=[-1,1], b=[-1,1]) [a*(Lc/2 + cushion_w*0.45), b*(Wc/2 + cushion_w*0.45)]];
mid_pockets = [for (b=[-1,1]) [0, b*(Wc/2 + cushion_w*0.9)]];
POCKETS = concat(corner_pockets, mid_pockets);
LEGEND_Y = -TH/2 - plate_margin/2 - LEG_H/2;
LEGEND = [for (i=[0:6]) [BALLS[i][0], BALLS[i][1], [(i - 3)*max(bd + points_size*1.6, 14), LEGEND_Y]]];
function lbl_off(d) = points_pos == "left" ? [-(d/2 + 1.2), 0] : points_pos == "above" ? [0, d/2 + 1.2 + points_size/2]
                    : points_pos == "below" ? [0, -(d/2 + 1.2 + points_size/2)] : [d/2 + 1.2, 0];
function lbl_align() = points_pos == "left" ? "right" : points_pos == "right" ? "left" : "center";
n_lbl = show_points ? 6 + (points_reds ? 1 : 0) + (show_cue && points_cue ? 1 : 0) : 0;   // labels on the table
HOST_H = show_plate ? PH : TH;                  // height available for sockets
HOST_T = show_plate ? plate_t : zb;             // material behind the sockets
A_FIT = attach_fit(attach_type, attach_size, HOST_H, 4, HOST_T);   // what fits: [type, size, note]
A_TYPE = A_FIT[0]; A_SIZE = A_FIT[1];
has_att = A_TYPE != "none";
wave   = show_plate && has_edge_wave(plate_shape) ? plate_wave : 0;
H_TOP  = show_plate ? PC[1] + PH/2 + wave : TH/2;      // guide's top edge (y)
H_BOT  = show_plate ? PC[1] - PH/2 - wave : -TH/2;     // bottom edge
A_Y = attach_y(show_plate ? PC[1] : 0);
A_X = attach_xs(attach_count, TW, A_TYPE, size=A_SIZE);   // fewer if they don't fit
A_OPTS = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);

parts = concat([
  ["plate",    "Surround plate", "PETG",           [0,0,-25], COL_WOOD_DARK, "plate=guide", "print=x0", "mat=PETG dark wood"],
  ["wood",     "Table rails",    "PETG",           [0,0,-12], COL_RAIL_WOOD, "plate=guide", "print=x0", "mat=PETG brown"],
  ["cloth",    "Cloth",          "PETG",           [0,0,-4],  "#1f8a2e", "plate=guide", "print=x0", "mat=PETG green"],
  ["cushions", "Cushions",       "PETG",           [0,0,4],   "#2fae45", "pieces=6", "plate=guide", "print=x0", "mat=PETG light green"],
  ["pockets",  "Pockets",        "PETG",           [0,0,-8],  "#111111", "pieces=6", "plate=guide", "print=x0", "mat=PETG black"],
  ["rims",     "Pocket rims",    "PETG",           [0,0,8],   COL_TAN, "pieces=6", "plate=guide", "print=x0", "mat=PETG tan"],
  ["markings", "Baulk line and D", "PETG",         [0,0,6],   COL_WHITE, "plate=guide", "print=x0", "mat=PETG white"]],
  [for (b=BALLS) [str("ball_", b[0]), str(b[0], " ball", b[0] == "red" ? "s" : ""), "PETG", [0,0,14], b[2],
                  str("pieces=", len(b[3]) + (legend && b[0] != "white" ? 1 : 0)
                       + (points_color == "ball colour" ? (b[0] == "red" ? (points_reds ? 1 : 0) + (legend ? 1 : 0)
                          : b[0] == "white" ? (show_cue && points_cue ? 1 : 0) : 1 + (legend ? 1 : 0)) : 0)),
                  "plate=guide", "print=x0", str("mat=PETG ", b[0])]],
  [["labels",   "Point numbers",  "PETG",           [0,0,20],  LABEL_COL, str("pieces=", n_lbl + (legend ? 7 : 0)), "plate=guide", "print=x0", "mat=PETG label"],
   ["title",    "Title",          "PETG",           [0,0,20],  COL_TAN, str("pieces=", len([for (c=title) if (c != " ") c])), "plate=guide", "print=x0", "mat=PETG tan"],
   each attach_rows(A_TYPE, len(A_X), attach_joint, [0,0,-45], opts=A_OPTS)]
);
report = [ ["guide width", show_plate ? PW : TW], ["guide height", show_plate ? PH : TH], ["ball diameter", bd], ["total height", zr] ];
// Filaments: 8 (two AMS units) instead of one per part. Balls, rails and cushions share their layers, so every filament saved
// there also saves changes and prime tower depth (with all 16 the tower grows into the guide and nothing slices).
// Numbers in the balls' colours: the green 3 and the brown 4 would vanish, so cloth and plate keep their own filament (10).
own = points_color == "ball colour";
print_settings = [
  ["plate wood ball_brown", str("color=", COL_RAIL_WOOD), "sparse_infill_density=15%"],          // one brown; decorative: the skins do the work
  if (own) ["plate", str("color=", COL_WOOD_DARK)],                                               // alone in its layers: one change
  ["cloth cushions ball_green", "color=#1f8a2e"],                                                // one green: the ball stands out as relief and by its 3
  if (own) ["cushions ball_green", str("color=", BALLS[2][2])],
  ["pockets ball_black", str("color=", BALLS[6][2])],
  ["rims title ball_yellow", str("color=", BALLS[1][2])],                                        // brass = the yellow ball's filament
  ["markings ball_white", str("color=", COL_WHITE)],
  ["labels", str("color=", points_color == "black" ? BALLS[6][2] : points_color == "gold" ? BALLS[1][2] : COL_WHITE)],
  each attach_socket_print(show_plate ? "plate" : "wood", A_TYPE, A_SIZE, A_X, A_Y, HOST_T),      // denser round the sockets, support under their ceilings only
  each attach_print(A_TYPE, attach_joint, A_OPTS, colour=COL_RAIL_WOOD)                          // hidden behind the guide: its brown, no ninth filament
];


// ---------- 2D shapes (table centre at the origin) ----------
module table_2d()   { offset(r=table_corner_r) offset(delta=-table_corner_r) square([TW, TH], center=true); }
module playfield_2d() { square([Lc + 2*cushion_w, Wc + 2*cushion_w], center=true); }   // cloth + cushions
module cloth_2d()   { square([Lc, Wc], center=true); }
module pockets_2d() { for (p=POCKETS) translate(p) circle(d=pocket_d); }
module rims_2d()    { intersection() { difference() { table_2d(); playfield_2d(); } for (p=POCKETS) translate(p) circle(d=pocket_d + 2*rim_w); } }
module markings_2d() {
  bx = P(BAULK, 0)[0];
  translate([bx, 0]) square([line_w, Wc], center=true);
  translate([bx, 0]) intersection() {
    difference() { circle(r=DR*s + line_w/2, $fn=96); circle(r=DR*s - line_w/2, $fn=96); }
    translate([sx < 0 ? 0 : -DR*s - 1, -DR*s - 1]) square([DR*s + 1, 2*DR*s + 2]);
  }
}
module plate_2d() { translate(PC) plaque_2d([PW, PH], plate_shape, r=plate_corner_r, amp=plate_wave, waves=2); }
module label_2d(v, at, size=points_size, al=undef) {
  translate(at) text(str(v), size=size, font=font_for("sans bold"), halign=is_undef(al) ? lbl_align() : al, valign="center");
}
// table labels: [ball index, text position]
// the reds almost touch the pink, so with numbers on the right the pink's goes above it; the reds' "1" sits
// above (or below) the triangle's back row, clear of the black
function off_above(d) = [0, d/2 + 1.2 + points_size/2];
function table_labels() = concat(
  [for (i=[1:6]) [i, BALLS[i][3][0] + (i == 5 && points_pos == (sx > 0 ? "right" : "left") ? off_above(bd) : lbl_off(bd))]],
  points_reds ? [[0, points_pos == "below" ? REDS[10] + lbl_off(bd) : REDS[14] + off_above(bd)]] : [],
  show_cue && points_cue ? [[7, BALLS[7][3][0] + lbl_off(bd)]] : []);
module labels_2d(idx=undef) {                   // numbers on the table; idx = only this ball's (ball-colour mode)
  if (show_points) for (l=table_labels()) if (is_undef(idx) || l[0] == idx) label_2d(BALLS[l[0]][1], l[1]);
}
module legend_labels_2d(idx=undef) {            // numbers in the legend row on the plate
  if (legend) for (i=[0:6]) if (is_undef(idx) || i == idx) label_2d(LEGEND[i][1], LEGEND[i][2] + [bd/2 + 1.2, 0], al="left");
}

// ---------- solids ----------
module ball(at) {
  translate([at[0], at[1], zc])
    if (ball_style == "hemisphere") intersection() { sphere(d=bd, $fn=36); translate([-bd, -bd, 0]) cube(2*bd); }
    else if (ball_style == "flat") { cylinder(d=bd, h=ball_h - 0.4, $fn=36); translate([0,0,ball_h - 0.41]) cylinder(d1=bd, d2=bd - 0.8, h=0.41, $fn=36); }
    else scale([1, 1, ball_h/(bd/2)]) intersection() { sphere(d=bd, $fn=36); translate([-bd, -bd, 0]) cube(2*bd); }
}
module legend_ball(at) { translate([0, 0, (show_plate ? plate_t : 0) - zc]) ball(at); }    // legend balls sit on the plate
module inlay_labels() { if (points_style == "inlay") slab(zc - 0.6, zc + 1) labels_2d(); }

module sockets() { attach_sockets(A_TYPE, A_SIZE, A_X, A_Y); }

if (show_plate) pick("plate") difference() {
  union() {
    profiled_slab(plate_t, plate_edge, plate_edge_r) plate_2d();
  }
  outline_groove(plate_t, 3.5, 0.6, 0.6, plate_groove) plate_2d();
  if (points_style == "inlay") slab(plate_t - 0.6, plate_t + 1) legend_labels_2d();
  sockets();
}
pick("wood") difference() {
  translate([0, 0, z0]) profiled_slab2(zr - z0, table_edge, table_edge_r, table_bottom, table_bottom_r) table_2d();
  slab(zb, zr + 1) playfield_2d();                                  // the cloth and cushions sit in here
  slab(z0 + 1, zr + 1) pockets_2d();
  if (show_rims) slab(zr - 0.6, zr + 1) rims_2d();
  if (!show_plate) sockets();
}
pick("cloth") difference() {
  slab(zb, zc) cloth_2d();
  slab(z0 + 1, zr + 2) pockets_2d();
  slab(zc - 0.4, zc + 1) markings_2d();
  if (points_style == "inlay") slab(zc - 0.6, zc + 1) labels_2d();
}
pick("cushions") difference() {
  slab(zb, zc + cushion_h) difference() { playfield_2d(); cloth_2d(); }
  slab(z0 + 1, zr + 2) pockets_2d();
}
pick("pockets") slab(z0 + 1, zb - 0.4) pockets_2d();
if (show_rims) pick("rims") slab(zr - 0.6, zr) rims_2d();
pick("markings") difference() {
  slab(zc - 0.4, zc) markings_2d();
  slab(z0 + 1, zr + 2) pockets_2d();
  if (points_style == "inlay") slab(zc - 0.6, zc + 1) labels_2d();
}
for (i=[0:len(BALLS)-1]) pick(str("ball_", BALLS[i][0])) {
  for (p=BALLS[i][3]) ball(p);
  if (legend && i < 7) legend_ball(LEGEND[i][2]);
  if (points_color == "ball colour") {
    if (points_style == "inlay") { slab(zc - 0.6, zc) labels_2d(i); slab(plate_t - 0.6, plate_t) legend_labels_2d(i); }
    else { slab(zc, zc + 0.6) labels_2d(i); slab(plate_t, plate_t + 0.6) legend_labels_2d(i); }
  }
}
if (points_color != "ball colour") pick("labels") {
  if (points_style == "inlay") { slab(zc - 0.6, zc) labels_2d(); slab(plate_t - 0.6, plate_t) legend_labels_2d(); }
  else { slab(zc, zc + 0.6) labels_2d(); slab(plate_t, plate_t + 0.6) legend_labels_2d(); }
}
if (ttl && show_plate) pick("title") slab(plate_t, plate_t + 0.8)
  translate([0, TH/2 + plate_margin/2 + TITLE_H/2]) text(title, size=title_size, font=font_for("serif bold"), halign="center", valign="center", spacing=1.15);
attach_note(A_FIT[2]);
attach_all(part, A_TYPE, A_SIZE, A_X, A_Y, A_OPTS, H_BOT, H_TOP, attach_joint);
