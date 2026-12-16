// Tape mount: a half-moon hook that a roll of tape hangs on by its core, on a plate that sits against a wall,
// or on a web under a shelf (top) or on a desk (bottom). Presets for common EU tape rolls, or your own sizes.
// Mounts with the snap-in attachment plates from lib/attach.scad (sockets in the plate's back or in the flange).
// Frame: the back plate lies in XY with its back on z = 0, the hook points to +z, +y is up; the roll's axis is z.
include <../../lib/core.scad>
use <../../lib/attach.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Tape roll] */
// tape roll (EU sizes: 76 mm / 3" core for duct, masking, packing and double-sided tape, 38 mm for electrical, 25 mm / 1" for office and washi tape; outer diameters are estimates from length x thickness: measure yours or use custom)
preset = "duct tape 50 mm x 50 m"; // [duct tape 50 mm x 50 m, duct tape 50 mm x 25 m, painter's tape 50 mm x 50 m, painter's tape 38 mm x 50 m, painter's tape 30 mm x 50 m, painter's tape 25 mm x 50 m, painter's tape 19 mm x 50 m, FrogTape 36 mm x 41 m, packing tape 48 mm x 66 m, double-sided tape 50 mm x 25 m, electrical tape 19 mm x 20 m, electrical tape 15 mm x 10 m, office tape 19 mm x 33 m, office tape 15 mm x 10 m, washi tape 15 mm x 10 m, custom]
// custom roll: tape width (mm)
custom_width = 50; // [5:1:200]
// custom roll: inner diameter of the core (mm)
custom_core_d = 76; // [15:0.5:160]
// custom roll: outer diameter of the full roll (mm)
custom_outer_d = 120; // [20:1:400]
// play between the hook and the core (mm, radial)
hook_clearance = 1.5; // [0.5:0.1:5]
// extra room along the hook beyond the tape width (mm)
width_clearance = 3; // [0:0.5:20]

/* [Hook] */
// depth of the half-moon at its middle (mm; 0 = a depth that suits the core)
hook_depth = 0; // [0:0.5:40]
// how far the lip at the front end stands up, so the roll does not walk off (mm; 0 = none; lowered if the roll could not be lifted over it)
lip_h = 2.5; // [0:0.1:10]
// length of the lip's flat top (mm)
lip_len = 2; // [0:0.5:10]
// 45° flare where the hook meets the plate (mm; makes the root stronger)
root_flare = 3; // [0:0.5:8]

/* [Plate] */
// where the mounting sockets go: back = the plate on a wall; top = a flange over the roll (under a shelf or cabinet); bottom = a flange under the roll (stands on a desk or shelf)
mount_face = "back"; // [back, top, bottom]
// plate diameter behind the roll (mm; 0 = automatic: round the hook and the sockets)
plate_d = 0; // [0:1:400]
// plate thickness (mm; 5.2 or more for sockets in the back)
plate_t = 6; // [3:0.5:15]
// top / bottom: gap between the roll and the flange (mm)
roll_gap = 5; // [1:1:50]
// top / bottom: flange thickness (mm; 5.2 or more for sockets)
flange_t = 6; // [5.2:0.2:15]

/* [Mounting] */
// how it mounts: plates snap into sockets in the back of the plate, or in the flange (none = no sockets)
attach_type = "magnet"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:4]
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
$fn = 96;
// [width, core inner diameter, outer diameter] of a roll; outer diameters estimated from length x thickness
function preset_roll(n) =
    n == "duct tape 50 mm x 50 m" ? [50, 76, 160] : n == "duct tape 50 mm x 25 m" ? [50, 76, 120] :
    n == "painter's tape 50 mm x 50 m" ? [50, 76, 119] : n == "painter's tape 38 mm x 50 m" ? [38, 76, 119] :
    n == "painter's tape 30 mm x 50 m" ? [30, 76, 119] : n == "painter's tape 25 mm x 50 m" ? [25, 76, 119] :
    n == "painter's tape 19 mm x 50 m" ? [19, 76, 119] : n == "FrogTape 36 mm x 41 m" ? [36, 76, 114] :
    n == "packing tape 48 mm x 66 m" ? [48, 76, 100] : n == "double-sided tape 50 mm x 25 m" ? [50, 76, 135] :
    n == "electrical tape 19 mm x 20 m" ? [19, 38, 73] : n == "electrical tape 15 mm x 10 m" ? [15, 38, 58] :
    n == "office tape 19 mm x 33 m" ? [19, 25, 52] : n == "office tape 15 mm x 10 m" ? [15, 25, 36] :
    n == "washi tape 15 mm x 10 m" ? [15, 25, 41] : [custom_width, custom_core_d, max(custom_outer_d, custom_core_d + 2)];
roll = preset_roll(preset);
tape_w = roll[0]; core_d = roll[1]; outer_d = roll[2];
R = core_d/2 - hook_clearance;                                  // hook's outer radius (the core rests on its top)
hd = min(hook_depth > 0 ? hook_depth : max(5, min(20, 0.4*R)), 0.8*R);   // half-moon depth at the middle
// how far the roll can be lifted before its core hits the half moon's horns or belly: the lip may stand that high
// (the lip stays inside the hook circle lifted by its height, which the lifted core always clears)
moon_rb = 1.3*R; moon_yb = R - hd - moon_rb;                   // lower circle of the half moon
moon_yh = (R*R - moon_rb*moon_rb + moon_yb*moon_yb)/(2*moon_yb); // height of the horn tips
moon_pts = concat(
    [for (i=[0:20]) let(a=asin(moon_yh/R) + (90 - asin(moon_yh/R))*i/20) R*[cos(a), sin(a)]],
    [for (i=[0:20]) let(a0=atan2(moon_yh - moon_yb, sqrt(R*R - moon_yh*moon_yh)), a=a0 + (90 - a0)*i/20) [0, moon_yb] + moon_rb*[cos(a), sin(a)]]);
function lift_ok(d) = max([for (p=moon_pts) norm(p - [0, d - hook_clearance])]) <= core_d/2 - 0.05;
function lift_max(d=0) = d > 40 || !lift_ok(d + 0.1) ? d : lift_max(d + 0.1);
lip = min(lip_h, lift_max());
lip_note = lip < lip_h - 0.01 ? str("lip lowered from ", lip_h, " to ", lip, " mm: lifted higher, the core would hit the half moon's horns") : "";
flare = root_flare;
t = plate_t;
z_roll = t + flare;                                            // the roll's back face
z_lip = z_roll + tape_w + width_clearance;                     // lip starts here
z_end = z_lip + (lip > 0 ? lip + lip_len + lip : 1);           // hook's front end
roll_y = -hook_clearance;                                      // roll axis when it hangs on the hook
// mounting
face = mount_face;
sq_need = max(attach_socket_len(attach_size) + 4, attach_count*attach_socket_w(attach_size) + (attach_count - 1)*6 + 4);   // square the sockets need
pd_min = 2*R + 2*flare + 4;                                     // the plate must carry the whole hook root
pd_ask = plate_d > 0 ? plate_d : face == "back" && attach_type != "none" ? max(2*R + 12, sq_need*sqrt(2)) : 2*R + 12;
pd = max(pd_ask, pd_min);
pd_note = pd > pd_ask + 0.01 ? str("plate enlarged from ", pd_ask, " to ", pd, " mm: it must carry the whole hook") : "";
sq = pd/sqrt(2);                                               // square inside the round plate (sockets go there)
gap = face == "top" ? max(roll_gap, lip + 1) : roll_gap;          // over the roll: room to lift it over the lip
gap_note = gap > roll_gap + 0.01 ? str("roll_gap raised from ", roll_gap, " to ", gap, " mm: the roll is lifted ", lip, " mm over the lip") : "";
y_fl = face == "top" ? roll_y + outer_d/2 + gap : roll_y - outer_d/2 - gap;   // flange face next to the roll
fl_w = max(pd, face == "back" ? 0 : sq_need);                  // flange width (x)
fl_d = z_end;                                                  // flange depth (z): over the whole roll
a_fit = face == "back" ? attach_fit(attach_type, attach_size, sq, thickness=t) : attach_fit(attach_type, attach_size, fl_d, thickness=flange_t);
a_type = a_fit[0]; a_size = a_fit[1];
a_x = attach_xs(attach_count, face == "back" ? sq : fl_w, a_type, size=a_size);
a_y = attach_y(face == "back" ? 0 : fl_d/2);
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
// flange frame: the attach frame (sockets in its z = 0 face, body z > 0, +y along the hook) placed on the flange
function fl_frame() = face == "top"
    ? [[1, 0, 0, 0], [0, 0, -1, y_fl + flange_t], [0, 1, 0, 0], [0, 0, 0, 1]]
    : [[-1, 0, 0, 0], [0, 0, 1, y_fl - flange_t], [0, 1, 0, 0], [0, 0, 0, 1]];
gus = min(8, gap - 1, fl_d - t - 1);                      // 45° gusset between web and flange

parts = [
  ["mount", "Tape mount", "PETG or PLA, printed on its back (plate on the bed)", [0,0,0], COL_GREY_DARK],
  each attach_rows(a_type, len(a_x), attach_joint, opts=a_opts),
  ["hw_roll", "Tape roll (reference)", "your tape", [0,0,60], COL_SAGE],
  ["hw_lift", "Core lifted over the lip (check only, not a part)", "-", [0,0,0], COL_CLEAR, "flex=hw_roll"]
];
checks = concat([["hw_roll", "mount", ">=", 0], ["hw_lift", "mount", ">=", 0]], a_type == "none" ? [] : [["attach", "mount", "clear"]]);
report = [["tape width", tape_w], ["core diameter", core_d], ["roll diameter", outer_d], ["hook radius", R],
          ["hook depth", hd], ["lip height", lip], ["hook length", z_end - t], ["plate diameter", pd],
          ["plate hidden behind the roll", pd <= outer_d - 2*hook_clearance ? 1 : 0],
          ["mounting plates fitted", a_type == "none" ? 0 : len(a_x)], ["mounting as asked", a_fit[2] == "" ? 1 : 0], ["plate as asked", pd_note == "" ? 1 : 0], ["roll gap as asked", gap_note == "" ? 1 : 0]];

// ---------- 2D shapes ----------
// half moon: the top of a circle of radius r minus a larger circle below, horn tips rounded, top flat by 0.4 mm
module moon_2d(r=R, h=hd) {
    rb = 1.3*r;
    offset(r=1.2) offset(delta=-1.2) difference() {
        circle(r=r);
        translate([0, r - h - rb]) circle(r=rb, $fn=144);
    }
}
// the lip: the half moon grown by d, but only inside the hook circle lifted by d (the lifted core clears it)
module lip_2d(d) {
    union() {
        moon_2d();
        intersection() { offset(delta=d) moon_2d(); translate([0, d]) circle(r=R); }
    }
}
module web_2d() {
    hull() {
        circle(d=pd);
        if (face != "back") translate([-fl_w/2, face == "top" ? y_fl : y_fl - 0.01]) square([fl_w, 0.01]);
    }
}

// ---------- solids ----------
st = 0.4;                                                       // step height of the 45° slopes (a print layer or two)
module hook() {
    nf = max(1, ceil(flare/st));
    for (i=[0:1:nf-1]) slab(t - 0.01 + i*flare/nf, t + (i + 1)*flare/nf) offset(delta=flare*(1 - (i + 0.5)/nf)) moon_2d();
    slab(z_roll - 0.01, z_lip + 0.01) moon_2d();
    if (lip > 0) {
        nl = max(1, ceil(lip/st));
        for (i=[0:1:nl-1]) slab(z_lip + i*lip/nl, z_lip + (i + 1)*lip/nl + 0.01) lip_2d(lip*(i + 0.5)/nl);           // back slope
        slab(z_lip + lip, z_lip + lip + lip_len + 0.01) lip_2d(lip);
        for (i=[0:1:nl-1]) slab(z_lip + lip + lip_len + i*lip/nl, z_lip + lip + lip_len + (i + 1)*lip/nl + (i < nl - 1 ? 0.01 : 0))
            lip_2d(lip*(1 - (i + 0.5)/nl));                                                                            // front chamfer
    } else {
        slab(z_lip, z_end - 0.5) moon_2d();
        slab(z_end - 0.51, z_end) offset(delta=-0.5) moon_2d();
    }
}
// plate (web) with its front edge chamfered by 1 mm
module web() {
    c = 1;
    hull() { slab(0, t - c) web_2d(); slab(t - c - 0.01, t) offset(delta=-c) web_2d(); }
}
// flange (top / bottom) with its sockets, and a 45° gusset to the web
module flange() {
    multmatrix(fl_frame()) difference() {
        translate([-fl_w/2, 0, 0]) attach_chamfer_box([fl_w, fl_d, flange_t], 1);
        attach_sockets(a_type, a_size, a_x, a_y);
    }
    s = face == "top" ? 1 : -1;
    if (gus > 0) hull() {
        translate([-fl_w/2 + 1, y_fl - (s > 0 ? gus : 0), 0]) cube([fl_w - 2, gus, t]);
        translate([-fl_w/2 + 1, y_fl - (s > 0 ? 0.01 : 0), 0]) cube([fl_w - 2, 0.01, t + gus]);
    }
}

pick("mount") {
    difference() {
        web();
        if (face == "back") attach_sockets(a_type, a_size, a_x, a_y);
    }
    hook();
    if (face != "back") flange();
}
pick("hw_roll") translate([0, roll_y, z_roll + width_clearance/2]) difference() {
    cylinder(d=outer_d, h=tape_w);
    translate([0, 0, -1]) cylinder(d=core_d, h=tape_w + 2);
}
// the core lifted by the lip height: it must clear hook and lip, or the roll cannot be put on or taken off
if (part == "hw_lift") translate([0, roll_y + lip, z_roll]) difference() {
    cylinder(d=core_d + 4, h=z_end - z_roll + 1);
    translate([0, 0, -1]) cylinder(d=core_d, h=z_end - z_roll + 3);
}
attach_note(a_fit[2]);
for (n=[lip_note, pd_note, gap_note]) if (n != "") echo(str("WARNING: ", n));
if (face == "back") attach_all(part, a_type, a_size, a_x, a_y, a_opts, -pd/2, pd/2, attach_joint);
else multmatrix(fl_frame()) attach_all(part, a_type, a_size, a_x, a_y, a_opts, 0, fl_d, attach_joint);
