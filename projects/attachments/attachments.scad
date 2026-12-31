// Attachment plates: test coupon + one plate + lock key
// Print the coupon and a plate first to check the snap fit, then use the same plate on any project.
include <../../lib/core.scad>
use <../../lib/attach.scad>

part = "all";                    // which part to export ("all" = assembly)

/* [Plate] */
// what the plate mounts to
attach_type = "wall"; // [wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, fin, clamp, pipe]
// plate size: S 30x30, M 45x40, L 60x50 mm
attach_size = "M"; // [S, M, L]
// ball joint between the host and the plate: turn and tilt freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]

/* [Options] */
// wall: screw hole diameter
screw_d = 4.5;
// wall: countersunk head diameter
head_d = 8.5;
// magnet: [diameter, height] of the round magnets
magnet = [8, 2];
// hook: thickness of the rod, rail or door it hangs on
hook_gap = 6;
// stand: plate centre to the host's bottom edge
stand_reach = 40;
// stand: lean back from vertical (degrees)
stand_angle = 15; // [5:1:30]
// stand: foot distance behind the host
stand_depth = 40;
// roof: plate centre up to the ceiling
roof_reach = 60;
// roof: angle between the host and the ceiling (90 = hangs straight down)
roof_angle = 90; // [45:5:135]
// roof: ceiling flange depth
roof_depth = 40;
// slide: the track runs horizontally (slide the host along) or vertically (drop the host onto it)
slide_axis = "horizontal"; // [horizontal, vertical]
// slide: track length (0 = a length that suits the plate)
track_len = 0; // [0:5:250]
// fin: how far the blade reaches (mm)
fin_len = 120; // [30:5:250]
// fin: width of the blade (mm)
fin_w = 80; // [30:5:240]
// fin: thickness of the blade (mm)
fin_t = 4; // [2:0.5:10]
// ball joint: ball diameter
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

/* [Test coupon] */
// solid rim around the socket (mm); the coupon's corners are rounded by the same, like the mounting zones in the hosts
coupon_margin = 4; // [1:0.5:30]
// the host wall the coupon is cut from: flat, or curved (a pad with 45 degree sides brings the socket out to a flat face)
coupon_wall = "flat"; // [flat, cylinder_vertical, cylinder_horizontal, sphere]
// curved wall: its outer radius (mm), e.g. half the diameter of a round pot or box
coupon_radius = 50; // [15:1:500]
// curved wall: its thickness (mm)
coupon_wall_t = 2; // [0.8:0.1:6]

/* [Hidden] */
// probe for checks: 0 = off; 1 = half way in (arms must bend ~0.6 mm); 2 = seated (must be clear); 3 = seated, pulled back 0.4 mm (bumps must catch); 4 = ball at the mouth of the cup
probe = 0;
D  = attach_dims(attach_size);
cw = attach_socket_w(attach_size) + 2*coupon_margin;     // coupon width
cl = attach_socket_len(attach_size) + 2*coupon_margin;   // coupon length
ct = attach_host_t();                            // coupon thickness
cy = -3/2;                                       // coupon centre y (the socket has a pry notch below)
curved = coupon_wall != "flat";
c_lo = [-cw/2, cy - cl/2]; c_hi = [cw/2, cy + cl/2];                                         // the flat face holding the socket
function c_drop(R) = attach_curve_drop(coupon_wall, R, attach_curve_gap(coupon_wall_t));    // the curved wall behind the face
// a wall that falls away faster than 45 degrees under the pad cannot hold it: the smallest radius that can is used instead
function c_fit(R) = R > coupon_radius + 2000 || attach_pad_reach(c_lo, c_hi, c_drop(R)) < 1e3 ? R : c_fit(R + 5);
c_r = curved ? c_fit(coupon_radius) : coupon_radius;
c_note = c_r > coupon_radius ? str("coupon: a ", coupon_radius, " mm ", coupon_wall, " falls away too fast under an ", attach_size, " plate; radius ", c_r, " mm used") : "";
c_reach = curved ? attach_pad_reach(c_lo, c_hi, c_drop(c_r)) : 0;

a_opts = attach_opts(screw_d, head_d, magnet, hook_gap, stand_angle, stand_depth, roof_reach - D[1]/2, roof_angle, roof_depth,
                     slide_axis, track_len, fin_len, fin_w, fin_t, ball_d, clamp_gap, clamp_reach, clamp_screw, pipe_d, pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
rows = attach_rows(attach_type, 1, attach_joint, [0,0,-25], COL_FIXTURE, opts=a_opts);
parts = [
  ["coupon", "Test coupon",  "PETG", [0,0,25],  COL_WOOD, curved ? "print=x0" : "print=x180"],
  ["plate",  "Attachment plate", "PETG", [0,0,-25], COL_FIXTURE, rows[0][6]],
  each [for (i=[1:1:len(rows)-1]) rows[i]],
  ["hw_arms", "Room the snap arms bend in (check only, not a part)", "-", [0,0,0], COL_CLEAR]
];
checks = concat([["plate", "coupon", "clear"], ["hw_arms", "plate", ">=", 0]],
  attach_joint == "ball" ? [["hw_arms", "attach_ball", ">=", 0]] : [], attach_joint == "angle" ? [["hw_arms", "attach_angle", ">=", 0]] : [],
  attach_type == "slide" || attach_type == "fin" ? [["attach_track", "plate", ">=", 0]] : [],
  attach_type == "clamp" ? [["attach_screw", "plate", "clear"]] : [],
  attach_joint == "ball" ? [["attach_ball", "coupon", "clear"], ["attach_ball", "attach_joint", "clear"], ["plate", "attach_joint", "clear"], ["attach_ring", "attach_ball", ">=", 0]] : [],
  attach_joint == "angle" ? [["attach_angle", "coupon", ">=", 0], ["plate", "attach_angle", "clear"]] : []);
report = [ ["plate w", D[0]], ["plate l", D[1]], ["socket length", attach_socket_len(attach_size)],
           ["ball joint: cup strain %", ball_strain(ball_d)*100], ["ball joint: tilt each way (deg)", ball_tilt(ball_d)],
           ["ball joint: stand-off", -ball_joint_back(attach_size, ball_d)], ["slide: stand-off", slide_standoff()],
           ["pipe claw: strain % when snapped on", pipe_strain(pipe_d)*100], ["pipe claw: opening", pipe_open(pipe_d)*pipe_d],
           ["angle joint: angle used (deg)", angle_used(attach_angle)],
           ["angle joint: wedge thin end", angle_span(attach_size, attach_angle, attach_angle_axis)[0]],
           ["angle joint: wedge thick end", angle_span(attach_size, attach_angle, attach_angle_axis)[1]],
           ["curved coupon: radius used", c_r], ["curved coupon: pad depth at its edge", c_reach] ];
print_settings = [
  ["coupon", "group=Fit test", "wall_loops=4"],                              // print it first; walls like a host's mounting zone
  if (curved) ["coupon", "enable_support=1", "support_type=normal(auto)", "support_top_z_distance=0.2", "support_on_build_plate_only=1"],   // printed face down: the socket's ceiling
  for (r=attach_print(attach_type, attach_joint, a_opts, COL_FIXTURE)) concat([r[0] == "attach" ? "plate" : r[0]], [for (i=[1:len(r)-1]) r[i]])   // here the plate is called `plate`
];
attach_note(c_note);

zj = attach_joint == "ball" ? ball_joint_back(attach_size, ball_d) : 0;      // with a joint the plate sits on the adapter
module seat() {                                    // where the plate sits: host, ball adapter or tilted angle adapter
  if (attach_joint == "angle") angle_frame(attach_size, attach_angle, attach_angle_axis) children();
  else translate([0, 0, zj]) children();
}
module plate() {
  seat() attach_plate(attach_type, attach_size, screw_d=screw_d, head_d=head_d, magnet=magnet, hook_gap=hook_gap,
               stand_reach=stand_reach, stand_angle=stand_angle, stand_depth=stand_depth,
               roof_reach=roof_reach, roof_angle=roof_angle, roof_depth=roof_depth, slide_axis=slide_axis,
               clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw, pipe_d=pipe_d, pipe_axis=pipe_axis);
}
// curved: a patch of the wall with its pad, cut along the line where the pad's 45 degree skirt meets the wall,
// so it prints face down without support; its back is the wall's inside
module curved_coupon() {
  R = c_r; zc = attach_curve_gap(coupon_wall_t) + R;                 // centre of the curve
  difference() {
    attach_pad(c_lo, c_hi, c_drop(R), deep=coupon_wall_t + 0.5*R);
    if (coupon_wall == "sphere") translate([0, 0, zc]) sphere(r=R - coupon_wall_t, $fn=128);
    else rotate(coupon_wall == "cylinder_vertical" ? [90, 0, 0] : [0, 90, 0]) translate(coupon_wall == "cylinder_vertical" ? [0, zc, 0] : [-zc, 0, 0])
      cylinder(r=R - coupon_wall_t, h=4*max(cw, cl), center=true, $fn=128);
    attach_socket(attach_size);
  }
}
module coupon() {                                 // rounded by the margin, edges chamfered 0.6 mm
  r = min(coupon_margin, cw/2 - 0.1, cl/2 - 0.1);
  difference() {
    translate([0, cy, 0]) hull() for (z=[0, ct - 0.6]) translate([0, 0, z])
      linear_extrude(0.6) offset(r=r - (z == 0 ? 0 : 0.6), $fn=48) offset(delta=-r) square([cw, cl], center=true);
    attach_socket(attach_size);
  }
}

if (probe == 0) {
  pick("coupon") if (curved) curved_coupon(); else coupon();
  pick("plate") plate();
  if (part == "hw_arms") { translate([0, 0, -0.02]) attach_arm_room(attach_size, 0.5); if (attach_joint != "none") seat() translate([0, 0, -0.02]) attach_arm_room(attach_size, 0.5); }   // under the arms of every core
  attach_all(part == "plate" ? "none" : part, attach_type, attach_size, [0], 0, a_opts, joint=attach_joint, skip_plates=true);   // track / fin / ball joint parts
} else if (probe == 4) {
  // ball joint: the ball at the mouth of the cup; the overlap is how far the petals must bend (ball_petal_bend)
  intersection() { ball_adapter(attach_size, ball_d); translate([0, 0, ball_centre_z(ball_d) + ball_d/2*sin(20)]) sphere(d=ball_d, $fn=64); }
} else {
  intersection() { coupon(); translate([0, 0, probe == 1 ? -2.3 : probe == 3 ? -0.4 : 0]) attach_core(attach_size); }
}
