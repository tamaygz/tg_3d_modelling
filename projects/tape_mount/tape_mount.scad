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

/* [Inner roll] */
// a second, smaller roll on its own hook below the main one, inside the main roll's core (none = off; left out with a WARNING if it does not fit)
inner_preset = "none"; // [none, electrical tape 15 mm x 10 m, office tape 19 mm x 33 m, office tape 15 mm x 10 m, washi tape 15 mm x 10 m, custom]
// custom inner roll: tape width (mm)
inner_custom_width = 15; // [5:1:200]
// custom inner roll: inner diameter of the core (mm)
inner_custom_core_d = 25; // [10:0.5:100]
// custom inner roll: outer diameter of the full roll (mm)
inner_custom_outer_d = 40; // [15:1:150]
// where the inner roll sits along its hook: front = a stop rib on its hook holds it forward until its front is flush with the main roll's (easy to grab), offset = the rib holds it inner_offset mm off the plate, wall = no rib, it slides back to the plate
inner_align = "front"; // [front, offset, wall]
// offset: distance from the main roll's back face (plate + root flare) to the inner roll (mm)
inner_offset = 15; // [0:1:200]
// how far the stop rib stands out past the inner core, so the roll's side rests on it (mm; lowered so the rib stays inside the inner roll)
inner_stop_h = 3; // [1:0.5:15]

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
function preset_roll(n, custom) =
    n == "duct tape 50 mm x 50 m" ? [50, 76, 160] : n == "duct tape 50 mm x 25 m" ? [50, 76, 120] :
    n == "painter's tape 50 mm x 50 m" ? [50, 76, 119] : n == "painter's tape 38 mm x 50 m" ? [38, 76, 119] :
    n == "painter's tape 30 mm x 50 m" ? [30, 76, 119] : n == "painter's tape 25 mm x 50 m" ? [25, 76, 119] :
    n == "painter's tape 19 mm x 50 m" ? [19, 76, 119] : n == "FrogTape 36 mm x 41 m" ? [36, 76, 114] :
    n == "packing tape 48 mm x 66 m" ? [48, 76, 100] : n == "double-sided tape 50 mm x 25 m" ? [50, 76, 135] :
    n == "electrical tape 19 mm x 20 m" ? [19, 38, 73] : n == "electrical tape 15 mm x 10 m" ? [15, 38, 58] :
    n == "office tape 19 mm x 33 m" ? [19, 25, 52] : n == "office tape 15 mm x 10 m" ? [15, 25, 36] :
    n == "washi tape 15 mm x 10 m" ? [15, 25, 41] : [custom[0], custom[1], max(custom[2], custom[1] + 2)];
roll = preset_roll(preset, [custom_width, custom_core_d, custom_outer_d]);
tape_w = roll[0]; core_d = roll[1]; outer_d = roll[2];
R = core_d/2 - hook_clearance;                                  // hook's outer radius (the core rests on its top)
function moon_depth(r) = min(hook_depth > 0 ? hook_depth : max(5, min(20, 0.4*r)), 0.8*r);   // half-moon depth at the middle
hd = moon_depth(R);
// how far a roll can be lifted before its core (diameter cd) hits the half moon's horns or belly: the lip may stand
// that high (the lip stays inside the hook circle lifted by its height, which the lifted core always clears)
function moon_pts(r, h) = let(rb = 1.3*r, yb = r - h - rb, yh = (r*r - rb*rb + yb*yb)/(2*yb), a0 = asin(yh/r), b0 = atan2(yh - yb, sqrt(r*r - yh*yh)))
    concat([for (i=[0:20]) let(a=a0 + (90 - a0)*i/20) r*[cos(a), sin(a)]],
           [for (i=[0:20]) let(a=b0 + (90 - b0)*i/20) [0, yb] + rb*[cos(a), sin(a)]]);
function lift_max(r, h, cd, d=0) = let(pts = moon_pts(r, h))
    d > 40 || max([for (p=pts) norm(p - [0, d + 0.1 - hook_clearance])]) > cd/2 - 0.05 ? d : lift_max(r, h, cd, d + 0.1);
lip = min(lip_h, lift_max(R, hd, core_d));
lip_note = lip < lip_h - 0.01 ? str("lip lowered from ", lip_h, " to ", lip, " mm: lifted higher, the core would hit the half moon's horns") : "";
flare = root_flare;
t = plate_t;
z_roll = t + flare;                                            // the roll's back face
z_lip = z_roll + tape_w + width_clearance;                     // lip starts here
z_end = hook_end(z_lip, lip);                                  // main hook's front end
roll_y = -hook_clearance;                                      // roll axis when it hangs on the hook
// inner roll: hangs on its own half moon from the plate, inside the main core, its top just under the main moon
// (room to lift it over its lip); it must stay inside the main core with 2 mm to spare even when the main roll
// is lifted over its lip, so the main roll slides on and off over it
inner_on = inner_preset != "none";
roll2 = preset_roll(inner_preset, [inner_custom_width, inner_custom_core_d, inner_custom_outer_d]);
tape_w2 = roll2[0]; core_d2 = roll2[1]; outer_d2 = roll2[2];
R2 = core_d2/2 - hook_clearance;
hd2 = moon_depth(R2);
lip2 = min(lip_h, lift_max(R2, hd2, core_d2));
gap2 = 2;                                                      // margin round the inner roll
r2_min = 4;                                                    // smaller inner hook would snap off
belly = R - hd;                                                // main moon's belly (y), the inner roll hangs under it
top2 = belly - gap2 - lip2;                                    // highest top of the inner roll (room to lift it over its lip)
// lifted main roll: its core bottom is at -core_d/2 - hook_clearance + lip; the inner roll keeps gap2 above it
outer_d2_max = top2 - gap2 - (-core_d/2 - hook_clearance + lip);   // largest inner roll that fits
has2 = inner_on && outer_d2 <= outer_d2_max + 0.01 && R2 >= r2_min - 0.01;
inner_note = !inner_on || has2 ? ""
    : R2 < r2_min - 0.01 ? str("inner roll left out: its core of ", core_d2, " mm leaves an inner hook of only ", 2*R2, " mm (", 2*r2_min, " mm at least; lower hook_clearance)")
    : str("inner roll left out: a roll of ", outer_d2, " mm does not fit inside this core (", max(0, outer_d2_max), " mm at most)");
roll2_y = (R - hd) - gap2 - lip2 - outer_d2/2;                 // inner roll axis when it hangs
hook2_y = roll2_y + hook_clearance;                            // centre of the inner hook circle
// stop rib: the inner roll's back face rests on it at z_stop (wall: no rib, the roll goes back to z_roll)
off2 = min(inner_offset, tape_w);                               // further out the inner roll would stand clear of the main one
off2_note = has2 && inner_align == "offset" && off2 < inner_offset - 0.01 ? str("inner_offset lowered from ", inner_offset, " to ", off2, " mm (the main roll's width)") : "";
z_seat = z_roll + max(0, inner_align == "front" ? tape_w - tape_w2 : inner_align == "offset" ? off2 : 0);
// the hanging core rests on the hook top, so the rib reaches hook_clearance + stop_h past the core's inside there;
// keep its top 1 mm inside the inner roll's outer diameter, so the main roll passes it
stop_h = max(0, min(inner_stop_h, (outer_d2 - core_d2)/2 - 1 - hook_clearance));
rib_w = 1.2;                                                   // flat part of the rib (its front face is the seat)
has_stop = has2 && z_seat > z_roll + 0.01;                     // rib only where the roll must stand forward
z_stop = has_stop ? z_seat : z_roll;                           // the 45° back slope is cut off at the plate face
z_lip2 = z_stop + tape_w2 + width_clearance;
z_end2 = hook_end(z_lip2, lip2);
// mounting
face = mount_face;
sq_need = max(attach_socket_len(attach_size) + 4, attach_count*attach_socket_w(attach_size) + (attach_count - 1)*6 + 4);   // square the sockets need
pd_min = max(2*R, has2 ? 2*(abs(hook2_y) + R2 + max(0, has_stop ? hook_clearance + stop_h - flare : 0)) : 0) + 2*flare + 4;   // the plate must carry the whole hook roots
pd_ask = plate_d > 0 ? plate_d : face == "back" && attach_type != "none" ? max(2*R + 12, sq_need*sqrt(2)) : 2*R + 12;
pd = max(pd_ask, pd_min);
pd_note = plate_d > 0 && pd > pd_ask + 0.01 ? str("plate enlarged from ", pd_ask, " to ", pd, " mm: it must carry the whole hook") : "";
sq = pd/sqrt(2);                                               // square inside the round plate (sockets go there)
gap = face == "top" ? max(roll_gap, lip + 1) : roll_gap;          // over the roll: room to lift it over the lip
gap_note = gap > roll_gap + 0.01 ? str("roll_gap raised from ", roll_gap, " to ", gap, " mm: the roll is lifted ", lip, " mm over the lip") : "";
y_fl = face == "top" ? roll_y + outer_d/2 + gap : roll_y - outer_d/2 - gap;   // flange face next to the roll
fl_w = max(pd, face == "back" ? 0 : sq_need);                  // flange width (x)
fl_d = max(z_end, has2 ? z_end2 : 0);                         // flange depth (z): over the whole roll and hooks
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
  ["mount", "Tape mount", "PETG, printed on its back (plate on the bed)", [0,0,0], COL_GREY_DARK],
  each attach_rows(a_type, len(a_x), attach_joint, pull=face == "back" ? [0, 0, -50] : [0, face == "top" ? 50 : -50, 0],   // away from the sockets' face; "back" = that face is upright, so the plates are turned flat
                   frame=face == "back" ? "flat" : "back", opts=a_opts),
  ["hw_roll", "Tape roll (reference)", "your tape", [0,0,60], COL_SAGE],
  ["hw_lift", "Roll lifted over the lip (check only, not a part)", "-", [0,0,0], COL_CLEAR, "flex=hw_roll"],
  each has2 ? [["hw_roll2", "Inner tape roll (reference)", "your tape", [0,0,60], COL_PETAL],
               ["hw_lift2", "Inner roll lifted over its lip (check only, not a part)", "-", [0,0,0], COL_CLEAR, "flex=hw_roll2"]] : []
];
checks = concat([["hw_roll", "mount", ">=", 0], ["hw_lift", "mount", ">=", 0]],
    has2 ? [["hw_roll2", "mount", ">=", 0], ["hw_lift2", "mount", ">=", 0]] : [], a_type == "none" ? [] : [["attach", "mount", "clear"]]);
report = [["tape width", tape_w], ["core diameter", core_d], ["roll diameter", outer_d], ["hook radius", R],
          ["hook depth", hd], ["lip height", lip], ["hook length", z_end - t], ["plate diameter", pd],
          ["plate hidden behind the roll", pd <= outer_d - 2*hook_clearance ? 1 : 0],
          ["mounting plates fitted", a_type == "none" ? 0 : len(a_x)], ["mounting as asked", a_fit[2] == "" ? 1 : 0], ["plate as asked", pd_note == "" ? 1 : 0], ["roll gap as asked", gap_note == "" ? 1 : 0],
          ["inner roll fitted", has2 ? 1 : 0], ["largest inner roll", outer_d2_max], ["inner lip height", has2 ? lip2 : 0],
          ["inner roll from the plate", has2 ? z_stop - z_roll : 0], ["inner stop rib height", has_stop ? stop_h : 0]];
// how to print the parts (docs/printing.md); calculated, starting values
print_settings = [
  // upright on its plate, no supports outside the sockets: flare, lip, stop rib and gusset are 45 degrees.
  // Hooks and flange bend across their layers: 6 walls (2.7 mm) make small hooks and the 6 mm flange nearly solid
  ["mount", "wall_loops=6"],
  if (fl_d > 2*pd) ["mount", "brim_type=outer_only", "brim_width=5"],                             // long hook on a small plate
  if (face == "back") each attach_socket_print("mount", a_type, a_size, a_x, a_y, t),             // denser round the sockets, support under their ceilings
  if (face != "back" && a_type != "none") each [
      ["mount", "enable_support=1", "support_type=normal(manual)", "support_style=snug", "support_top_z_distance=0.2"],
      for (x=a_x) ["mount", "enforce", [x - attach_dims(a_size)[0]/2, face == "top" ? y_fl + flange_t - attach_depth() : y_fl - flange_t, a_y + attach_dims(a_size)[1]/2 - 1],
                   [attach_dims(a_size)[0], attach_depth(), 1.5]]],                               // only under the socket's upper end, a 30-60 mm bridge; pulls out of the open side
  each attach_print(a_type, attach_joint, a_opts, COL_GREY_DARK)                                  // hidden behind the mount: its filament, its plate
];

// ---------- 2D shapes ----------
// half moon: the top of a circle of radius r minus a larger circle below, horn tips rounded, top flat by 0.4 mm
module moon_2d(r=R, h=hd) {
    rb = 1.3*r;
    offset(r=1.2) offset(delta=-1.2) difference() {
        circle(r=r);
        translate([0, r - h - rb]) circle(r=rb, $fn=144);
    }
}
// the lip: the half moon grown by d, but only inside the hook circle lifted by d (the lifted core clears it) and above the belly
// (shared by the main hook, the inner hook and the stop rib: a change here changes all three)
module lip_2d(d, r=R, h=hd) {
    union() {
        moon_2d(r, h);
        intersection() {                                       // never below the belly: the inner roll passes there
            offset(delta=d) moon_2d(r, h);
            translate([0, d]) circle(r=r);
            translate([-r - d, r - h]) square([2*r + 2*d, h + 2*d]);
        }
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
// a half moon of radius r and depth h from the plate, lip lp high from z = zl on
function hook_end(zl, lp) = zl + (lp > 0 ? lp + lip_len + lp : 1);
module hook(r, h, lp, zl) {
    ze = hook_end(zl, lp);
    nf = max(1, ceil(flare/st));
    for (i=[0:1:nf-1]) slab(t - 0.01 + i*flare/nf, t + (i + 1)*flare/nf) offset(delta=flare*(1 - (i + 0.5)/nf)) moon_2d(r, h);
    slab(z_roll - 0.01, zl + 0.01) moon_2d(r, h);
    if (lp > 0) {
        nl = max(1, ceil(lp/st));
        for (i=[0:1:nl-1]) slab(zl + i*lp/nl, zl + (i + 1)*lp/nl + 0.01) lip_2d(lp*(i + 0.5)/nl, r, h);                // back slope
        slab(zl + lp, zl + lp + lip_len + 0.01) lip_2d(lp, r, h);
        for (i=[0:1:nl-1]) slab(zl + lp + lip_len + i*lp/nl, zl + lp + lip_len + (i + 1)*lp/nl + (i < nl - 1 ? 0.01 : 0))
            lip_2d(lp*(1 - (i + 0.5)/nl), r, h);                                                                         // front chamfer
    } else {
        slab(zl, ze - 0.5) moon_2d(r, h);
        slab(ze - 0.51, ze) offset(delta=-0.5) moon_2d(r, h);
    }
}
// stop rib for the inner roll: a thin wall on the inner hook whose front face (z_stop) is the seat for the roll's
// side; it stands stop_h past the core's inside (+ the play), 1.2 mm flat, its back sloped 45° (prints without support)
// stop rib on a hook of radius r / depth h: flat w wide ending at zs, outline grown by d, 45° back slope in st steps,
// cut off at the plate face (where it does not fit, it stands on the plate: no overhang)
module stop_rib(zs, r, h, d, w=rib_w) {
    n = max(1, ceil(d/st));
    for (i=[0:1:n-1]) {
        lo = max(t - 0.01, zs - w - d + i*d/n - 0.01); hi = zs - w - d + (i + 1)*d/n;
        if (hi > lo) slab(lo, hi) lip_2d(d*(i + 0.5)/n, r, h);
    }
    slab(max(t - 0.01, zs - w - 0.01), zs) lip_2d(d, r, h);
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
    hook(R, hd, lip, z_lip);
    if (has2) translate([0, hook2_y]) hook(R2, hd2, lip2, z_lip2);
    if (has_stop) translate([0, hook2_y]) stop_rib(z_stop, R2, hd2, hook_clearance + stop_h);
    if (face != "back") flange();
}
pick("hw_roll") translate([0, roll_y, z_roll + width_clearance/2]) difference() {
    cylinder(d=outer_d, h=tape_w);
    translate([0, 0, -1]) cylinder(d=core_d, h=tape_w + 2);
}
// the roll lifted by the lip height, swept along the hooks: it must clear them (and the flange), or it cannot be put on or taken off
if (part == "hw_lift") translate([0, roll_y + lip, z_roll]) difference() {
    cylinder(d=outer_d, h=fl_d - z_roll + 1);                     // the whole way off, past the inner hook too
    translate([0, 0, -1]) cylinder(d=core_d, h=fl_d - z_roll + 3);
}
pick("hw_roll2") if (has2) translate([0, roll2_y, z_stop + width_clearance/2]) difference() {
    cylinder(d=outer_d2, h=tape_w2);
    translate([0, 0, -1]) cylinder(d=core_d2, h=tape_w2 + 2);
}
if (part == "hw_lift2" && has2) translate([0, roll2_y + lip2, z_stop + 0.5]) difference() {
    cylinder(d=outer_d2, h=z_end2 - z_stop + 1);
    translate([0, 0, -1]) cylinder(d=core_d2, h=z_end2 - z_roll + 3);
}
attach_note(a_fit[2]);
for (n=[lip_note, pd_note, gap_note, inner_note, off2_note]) if (n != "") echo(str("WARNING: ", n));
if (face == "back") attach_all(part, a_type, a_size, a_x, a_y, a_opts, -pd/2, pd/2, attach_joint);
else multmatrix(fl_frame()) attach_all(part, a_type, a_size, a_x, a_y, a_opts, 0, fl_d, attach_joint);
