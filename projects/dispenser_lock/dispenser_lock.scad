// Fridge water dispenser lock: a clamp ring round the dispenser head carries a bar beside the push paddle, and a
// cam on that bar holds the paddle pressed. Turn the knob one way round: from right over the bottom to the left the
// cam's presser slides onto the paddle (locked, it clicks), on over the top it slides off again and clicks at the
// right (open). It turns all the way round, so it opens by going on in the same direction or by turning back.
// Parts: ring (clamp ring + bar, one piece, M3 screw), cam (presser behind the bar), shaft (D-shaft with a flange),
// knob (in front of the bar, with the click dimples), pinned to the shaft with a piece of 1.75 mm filament.
// Frame: Z up along the dispenser's axis, the ring's bottom edge (= bottom of the dispenser band) at z = 0;
// X to the right, Y from the front (-) to the back (+, towards the fridge). The paddle is pressed towards +Y.
include <../../lib/core.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Dispenser] */
// diameter of the round band the ring clamps onto (mm)
head_d = 91; // [40:0.5:200]
// height of the clamp ring (mm; at most the band's height)
ring_h = 14; // [6:1:40]
// extra room inside the ring before the screw closes it (mm on the diameter)
ring_clear = 0.4; // [0:0.1:2]
// ring wall thickness (mm)
ring_wall = 3; // [2:0.5:6]
// where the clamp screw sits round the ring (degrees: 0 = right, 90 = back, 180 = left, 270 = front)
screw_angle = 225; // [0:5:355]

/* [Paddle: measure yours] */
// x of the paddle's right edge, from the dispenser's centre (mm; + = right)
paddle_edge = 33; // [-100:0.5:100]
// y of the paddle's front face (at rest), from the dispenser's centre (mm; + = towards the fridge)
paddle_front = 20; // [-20:0.5:100]
// how far the paddle must go in to dispense, at the lock's height (mm)
press = 3; // [0.5:0.5:15]
// how far the paddle stands out in front of the wall behind it, at rest (mm)
paddle_proud = 6; // [1:0.5:40]
// gap between the dispenser's bottom and the paddle's top edge (mm)
paddle_top = 3; // [0:0.5:40]
// x of the side wall to the right of the dispenser (warnings only, mm)
side_wall = 66; // [30:0.5:200]

/* [Lock] */
// height of the cam's axle below the ring's bottom (mm; raised automatically so the cam clears the dispenser)
lock_drop = 22; // [5:0.5:120]
// x of the cam's axle (mm; 0 = automatic: just right of the paddle)
axle_x = 0; // [-100:0.5:100]
// how far the cam's presser reaches onto the paddle when locked (mm)
reach = 10; // [4:0.5:40]
// width of the cam's arm (mm)
cam_w = 16; // [8:0.5:40]
// knob diameter (mm)
knob_d = 28; // [18:1:60]
// clicks at the locked and open positions
clicks = true;

/* [Preview] */
// cam position in the preview (degrees: 180 = locked, pointing left; 0 = open, pointing right)
turn = 180; // [0:5:355]
// grey stand-ins for the dispenser, paddle and walls (preview only, never exported)
ghosts = true;

/* [Hidden] */
$fn = 64;
probe = 0;   // 1 = knob turned off a click: the intersection with the bar is the click tongue's deflection
// ---- ring ----
r_in = (head_d + ring_clear)/2;                                     // ring inside radius
r_out = r_in + ring_wall;
gap = 3;                                                            // split in the ring, closed by the screw
ear_t = 6;                                                          // each screw ear's thickness (along the screw)
ear_l = 9;                                                          // how far the ears stand out of the ring
m3 = [3.4, 6.2, 3.2, 6.4, 2.6];                                     // M3: hole, head d, head h, nut across corners, nut h
// ---- cam stack (front to back: knob, bar, cam, paddle) ----
hub_r = 8;                                                          // cam hub radius
sh_d = 6; sh_flat = 0.8;                                            // D-shaft: diameter, depth of the flat
fl_d = 11; fl_h = 2;                                                // shaft flange (seated in the cam's back face)
cam_t = 5;                                                          // cam body thickness
bar_t = 5;                                                          // bar thickness
kn_t = 3;                                                           // knob disc thickness
kn_hub = [12, 9];                                                   // knob boss in front: diameter, length
pin_d = 1.75;                                                       // filament pin
ax = 0.2;                                                           // axial play: knob - bar and bar - cam
cl = 0.8;                                                           // cam body in front of the paddle at rest
a_x = axle_x != 0 ? axle_x : paddle_edge + hub_r + 1.5;             // axle x
d_edge = a_x - paddle_edge;                                         // axle to the paddle's edge
hp = press + cl;                                                    // presser height behind the cam body
ramp = min(1.2*hp, (cam_w - 4)/2, reach - 2.5);                                  // presser's sloped edges (width)
lobe = d_edge + reach;                                              // axle to the presser's tip
L = lobe - cam_w/2;                                                 // axle to the tip circle's centre
drop = max(lock_drop, lobe + 1.5, paddle_top + cam_w/2 + 1);      // cam clears the dispenser at the top; presser below the paddle's top
a_z = -drop;                                                        // axle z
y_cb = paddle_front - cl;                                           // cam body back face
y_bmax = r_out - 3;                                                 // the bar must stay over the ring wall
y_bb = min(y_cb - cam_t - ax, y_bmax);                              // bar back face
c_t = y_cb - y_bb - ax;                                             // fitted cam body thickness (thicker if the paddle is far back)
y_bf = y_bb - bar_t;                                                // bar front face
y_kb = y_bf - ax;                                                   // knob back face
y_kf = y_kb - kn_t;                                                 // knob disc front face
sh_len = fl_h + (c_t - fl_h) + ax + bar_t + ax + kn_t + kn_hub[1] - 1;   // flange at the cam's back face to 1 mm inside the knob's boss
pin_y = y_kf - kn_hub[1]/2;                                         // knob pin across the boss
// ---- click tongue in the bar (below the axle; bump on its front, dimples in the knob's back) ----
r_d = hub_r + 1;                                                    // bump radius from the axle
tl = 12; tw = 3; tt = 1.6; slot_w = 0.8;                            // tongue length, width, thickness, slot
bump_h = 0.7; bump_d = 2.6;
strain = 1.5*tt*(bump_h + ax)/(tl*tl);                              // root strain when the bump rides on the knob (<= 2 %)
// ---- bar outline (front view, X / Z) ----
y_near = y_bf <= 0 && y_bb >= 0 ? 0 : min(abs(y_bf), abs(y_bb));   // the bar's depth closest to the dispenser's axis
x_in = sqrt(max(0, pow(r_in + 0.3, 2) - y_near*y_near));           // above z = 0 the bar keeps right of this (out of the dispenser)
bx0 = min(a_x - hub_r - 2, a_x - tl - 2);                           // bar's left edge (the tongue's root)
bx1 = max(a_x + hub_r + 2, r_out + 3);                              // bar's right edge (reaches past the ring)
bz0 = a_z - r_d - tw/2 - slot_w - 2.5;                              // bar's bottom
// ---- fit notes ----
tip_right = a_x + lobe;                                             // presser tip at the open position
notes = concat(
  drop > lock_drop + 0.01 ? [str("lock height lowered from ", lock_drop, " to ", drop, " mm so the cam clears the dispenser at the top of its turn")] : [],
  y_bf < -(r_out - 2) ? [str("the paddle is in front of the ring: the bar misses it")] : [],
  c_t > cam_t + 0.01 ? [str("the paddle is far behind the ring: cam body thickened to ", c_t, " mm so the bar stays on the ring")] : [],
  tip_right > side_wall - 1 + 0.01 ? [str("the cam's tip reaches x = ", tip_right, " mm when open: it hits the side wall at ", side_wall, " mm (less reach or a smaller axle x)")] : [],
  bx1 > side_wall - 0.5 + 0.01 ? [str("the bar reaches x = ", bx1, " mm, past the side wall at ", side_wall, " mm")] : [],
  hp > paddle_proud - 0.5 + 0.01 ? [str("the presser goes ", hp, " mm behind the paddle's face: it rubs the wall beside the paddle (paddle stands out ", paddle_proud, " mm)")] : [],
  d_edge < hub_r + 0.5 - 0.01 ? [str("the axle is ", d_edge, " mm from the paddle's edge: the cam hub rubs the paddle")] : [],
  strain > 0.02 ? [str("click tongue strain ", round(strain*1000)/10, " % (over 2 %)")] : []);
for (n=notes) echo(str("WARNING: ", n));

// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
parts = [
  ["ring", "Clamp ring with bar", "PETG; M3 x 16 screw + nut close the ring", [0, 0, 0], COL_FIXTURE, "print=x180", "mat=PETG"],
  ["cam", "Cam", "PETG; presser slides onto the paddle", [0, 25, 0], COL_GOLD, "print=auto", "mat=PETG"],
  ["shaft", "Shaft", "PETG; printed lying on its flat", [0, 10, 0], COL_SILVER, "print=auto", "mat=PETG"],
  ["knob", "Knob", "PETG; pinned to the shaft with 1.75 mm filament", [0, -25, 0], COL_GOLD, "print=auto", "mat=PETG"],
  ["hw_pin", "Filament pin", "1.75 mm filament, cut to length", [0, -25, 0], COL_SILVER],
  ["hw_screw", "M3 x 16 screw", "closes the clamp ring", [0, 0, 0], COL_SILVER],
  ["hw_nut", "M3 nut", "in the trap of the back ear", [0, 0, 0], COL_SILVER]
];
checks = [["cam", "ring", "clear"], ["knob", "ring", "clear"], ["shaft", "ring", "clear"]];
report = concat([["axle x", a_x], ["axle below the ring", drop], ["cam reach onto the paddle", reach], ["presses the paddle in", press],
  ["presser slope (deg)", round(atan(hp/ramp))], ["cam tip when open (x)", tip_right], ["bar right edge (x)", bx1],
  ["click strain (%)", round(strain*1000)/10], ["shaft length", sh_len]],
  [for (n=notes) ["note", n]]);

// ---------- helpers ----------
// place 2D / 3D children drawn in the front view (X right, Y up) at depth y, extruded towards the front (-Y)
module front_at(y) { translate([0, y, 0]) rotate([90, 0, 0]) children(); }
// rotation about the axle as seen from the front (a = 0 points right, 90 up)
module about_axle(a) { translate([a_x, 0, a_z]) rotate([0, -a, 0]) translate([-a_x, 0, -a_z]) children(); }
module d_2d(d, flat, c=0) { intersection() { circle(d=d + c); translate([-d, -d/2 + flat - c/2]) square([2*d, 2*d]); } }

// ---------- ring with the bar ----------
module bar_2d() {                                                   // front view, X / Z
  difference() {
    offset(r=1) offset(delta=-1) polygon([[bx0, bz0], [bx1, bz0], [bx1, ring_h], [x_in, ring_h], [x_in, 0],
      [bx0, -abs(x_in - bx0)]]);   // 45° under the dispenser (prints upside down)
    translate([a_x, a_z]) circle(d=sh_d + 0.5);
  }
}
module tongue_slot_2d() {                                           // U-slot round the tongue (root on the left)
  zc = a_z - r_d; x1 = a_x + 2;
  difference() {
    translate([x1 - tl, zc - tw/2 - slot_w]) square([tl + slot_w, tw + 2*slot_w]);
    translate([x1 - tl - 0.01, zc - tw/2]) square([tl + 0.01, tw]);
  }
}
module bar() {
  difference() {
    front_at(y_bb) linear_extrude(bar_t) bar_2d();
    translate([0, 0, 0]) cylinder(r=r_in + 0.3, h=ring_h + 1, $fn=180);   // above z = 0 only the column up the ring's outside
    if (clicks) {
      front_at(y_bb + 0.01) linear_extrude(bar_t + 0.02) tongue_slot_2d();
      // thin the tongue from the back: it bends backwards while the bump rides on the knob
      front_at(y_bb + 0.01) linear_extrude(bar_t - tt + 0.01) translate([a_x + 2 - tl, a_z - r_d - tw/2 - 0.01]) square([tl + 0.01, tw + 0.02]);
    }
  }
  if (clicks) translate([a_x, y_bf + 0.05, a_z - r_d]) rotate([90, 0, 0])   // click bump on the tongue's front
    cylinder(d1=bump_d, d2=bump_d - 2*bump_h*0.8, h=bump_h + 0.05);
}
module screw_ears() {
  rotate(screw_angle) difference() {
    translate([r_out - 1.5, -gap/2 - ear_t, 0]) cube([ear_l + 1.5, gap + 2*ear_t, ring_h]);
    translate([r_out + ear_l/2, 0, ring_h/2]) rotate([90, 0, 0]) {
      cylinder(d=m3[0], h=40, center=true);
      translate([0, 0, gap/2 + ear_t - m3[2]]) cylinder(d=m3[1], h=10);                 // head (front ear)
      translate([0, 0, -gap/2 - ear_t - 10 + m3[4]]) rotate(30) cylinder(d=m3[3], h=10, $fn=6);   // nut (back ear)
    }
  }
}
module ring() {
  difference() {
    union() {
      rotate_extrude($fn=180) polygon([[r_in + 0.5, 0], [r_out, 0], [r_out, ring_h], [r_in + 0.5, ring_h], [r_in, ring_h - 0.5], [r_in, 0.5]]);   // lead-in chamfers inside
      screw_ears();
      bar();
    }
    rotate(screw_angle) translate([r_in - 1, -gap/2, -1]) cube([r_out - r_in + ear_l + 2, gap, ring_h + 2]);   // the split
  }
}

// ---------- cam, shaft, knob (drawn at turn = 0: arm pointing right) ----------
module lobe_2d() { hull() { translate([a_x, a_z]) circle(r=hub_r); translate([a_x + L, a_z]) circle(d=cam_w); } }
module pad_2d() { intersection() { lobe_2d(); translate([a_x + d_edge + 0.5 - ramp, a_z - cam_w]) square([lobe, 2*cam_w]); } }   // contact face starts past the paddle's edge
module cam() {
  difference() {
    union() {
      front_at(y_cb) linear_extrude(c_t) lobe_2d();
      hull() {                                                      // presser: sloped on every side, so it rides onto the paddle
        front_at(y_cb - 0.3) linear_extrude(0.01) offset(delta=-0.05) pad_2d();
        front_at(y_cb + hp) linear_extrude(0.01) offset(delta=-ramp) pad_2d();
      }
    }
    front_at(y_cb + 0.01) linear_extrude(c_t + 0.02) translate([a_x, a_z]) d_2d(sh_d, sh_flat, 0.3);
    front_at(y_cb + 0.01) linear_extrude(fl_h + 0.2) translate([a_x, a_z]) d_2d(fl_d, sh_flat, 0.4);   // flange seat
  }
}
module shaft() {
  difference() {
    union() {
      front_at(y_cb) linear_extrude(sh_len) translate([a_x, a_z]) d_2d(sh_d, sh_flat);
      front_at(y_cb) linear_extrude(fl_h) translate([a_x, a_z]) d_2d(fl_d, sh_flat);
    }
    translate([a_x, pin_y, a_z]) cylinder(d=pin_d + 0.15, h=20, center=true);   // pin across the flat
  }
}
module knob() {
  difference() {
    union() {
      front_at(y_kb) linear_extrude(kn_t) translate([a_x, a_z]) circle(d=knob_d);
      front_at(y_kf + 0.01) linear_extrude(kn_hub[1] + 0.01) translate([a_x, a_z]) circle(d=kn_hub[0]);
      // grip fin with a point at the cam's side: shows where the presser is
      front_at(y_kf + 0.01) linear_extrude(kn_hub[1] - 1 + 0.01) translate([a_x, a_z])
        polygon([[-knob_d/2 + 2, -3], [knob_d/2 - 5, -3], [knob_d/2 - 1, 0], [knob_d/2 - 5, 3], [-knob_d/2 + 2, 3]]);
    }
    front_at(y_kb + 0.01) linear_extrude(kn_t + kn_hub[1] - 1 + 0.01) translate([a_x, a_z]) d_2d(sh_d, sh_flat, 0.3);
    translate([a_x, pin_y, a_z]) cylinder(d=pin_d + 0.25, h=40, center=true);
    // click dimples: the bump sits below the axle (270°); locked = arm at 180°, open = arm at 0°
    if (clicks) for (a=[270 - 180, 270 - 0]) translate([a_x + r_d*cos(a), y_kb, a_z + r_d*sin(a)])
      rotate([90, 0, 0]) translate([0, 0, -0.01]) cylinder(d1=bump_d + 0.4, d2=bump_d + 0.4 - 2*(bump_h + 0.1)*0.8, h=bump_h + 0.1);
  }
}
module pin() { translate([a_x, pin_y, a_z]) cylinder(d=pin_d, h=kn_hub[0] - 0.6, center=true); }
module screw_hw() {
  rotate(screw_angle) translate([r_out + ear_l/2, 0, ring_h/2]) rotate([90, 0, 0]) {
    pick("hw_screw") {
      translate([0, 0, -gap/2 - ear_t + 0.2]) cylinder(d=3, h=gap + 2*ear_t - m3[2]);
      translate([0, 0, gap/2 + ear_t - m3[2] + 0.2]) cylinder(d=5.6, h=m3[2] - 0.4);
    }
    pick("hw_nut") translate([0, 0, -gap/2 - ear_t + 0.2]) difference() { rotate(30) cylinder(d=6, h=m3[4] - 0.4, $fn=6); translate([0, 0, -1]) cylinder(d=3.2, h=5); }
  }
}

// ---------- ghosts (preview only) ----------
module ghosts() {                                                   // cut short round the lock, so the pictures show it
  gx0 = paddle_edge - 45; gz0 = -paddle_top - 70;                    // the stand-ins end here (left, bottom)
  pin_ = abs(turn - 180) < 45 ? press : 0;                          // paddle pressed while the cam is on it
  %cylinder(d=head_d, h=ring_h + 12, $fn=120);                      // dispenser band
  %translate([gx0, paddle_front + pin_, gz0]) cube([paddle_edge - gx0, paddle_proud + 3, gz0 < -paddle_top ? -paddle_top - gz0 : 1]);   // paddle
  %translate([gx0, paddle_front + paddle_proud, gz0]) cube([side_wall - gx0, 2, ring_h + 12 - gz0]);   // wall behind
  %translate([side_wall, paddle_front + paddle_proud - 50, gz0]) cube([2, 52, ring_h + 12 - gz0]);     // side wall
}

// ---------- assembly ----------
if (probe == 1) intersection() { ring(); about_axle(45) knob(); } else {
pick("ring") ring();
about_axle(turn) {
  pick("cam") cam();
  pick("shaft") shaft();
  pick("knob") knob();
  pick("hw_pin") pin();
}
screw_hw();
if (ghosts && part == "all" && $preview) ghosts();
}
