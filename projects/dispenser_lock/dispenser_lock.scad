// Fridge water dispenser lock: a clamp ring round the dispenser head carries a bar beside the push paddle and a
// lock that holds the paddle pressed. Two mechanisms (`mechanism`):
// wedge (default): a handle in a gate slot. Push it up and sideways into the notch (`notch_side`): a wedge rises behind a pusher and
//   drives it onto the paddle (the last mm of the ramp is flat, so the paddle cannot push it back). Right and down
//   releases. Nothing turns, so the clip takes no twist. Parts: ring (clip + bar + housing), wedge, pusher, handle.
// cam: turn a knob one way round: from right over the bottom to the left the cam's presser slides onto the paddle
//   (locked, it clicks), on over the top it slides off and clicks at the right (open). Parts: ring, cam, shaft
//   (D-shaft with a flange), knob (with the click dimples), pinned to the shaft with 1.75 mm filament.
// Frame: Z up along the dispenser's axis, the ring's bottom edge (= bottom of the dispenser band) at z = 0;
// X to the right, Y from the front (-) to the back (+, towards the fridge). The paddle is pressed towards +Y.
include <../../lib/core.scad>
use <../../lib/pins.scad>
use <../../lib/clip.scad>
use <../../lib/latch.scad>
use <../../lib/shapes.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Dispenser] */
// diameter of the round band the ring clamps onto (mm)
head_d = 91; // [40:0.5:200]
// height of the clamp ring (mm; at most the band's height)
ring_h = 14; // [6:1:40]
// room inside the clip (mm on the diameter; below 0 the clip is smaller than the band and grips it)
ring_clear = -0.6; // [-2:0.1:2]
// ring wall thickness (mm)
ring_wall = 4; // [2:0.5:8]
// grip bead inside the clip that snaps into a dent in the dispenser: height of its middle above the clip's bottom edge (mm; the clip grows taller if needed)
bead_z = 11.5; // [0:0.5:60]
// how far the bead stands in from the clip's inside (mm; 0 = no bead)
bead_depth = 0.8; // [0:0.1:4]
// bead width, bottom to top (mm)
bead_w = 3; // [1:0.5:15]
// width of the clip's opening at the back = wider than the beam that joins the dispenser to the fridge (mm)
opening = 50; // [10:1:200]
// width of that beam, for the anti-twist jaws: two blocks pushed up into the clip's ends either side of the beam, so the clip cannot turn round the band (mm; 0 = no jaws)
beam_w = 0; // [0:0.5:200]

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
// move the bar (where the lock hangs from the clip) front / back (mm; + = towards the fridge, 0 = just in front of the paddle; kept on the ring and on the lock)
bar_offset = 0; // [-80:0.5:80]
// lock mechanism: wedge = handle up and sideways into a notch (no twist on the clip); push = push to lock, push again to open (heart-track latch); cam = turning knob
mechanism = "wedge"; // [wedge, push, cam]
// wedge: ramp angle (degrees; smaller = less hand force, longer handle travel; 16.7 or less holds on friction alone)
wedge_angle = 15; // [8:1:30]
// wedge: how far the handle moves sideways into the notch (mm)
notch_len = 6; // [4:0.5:15]
// wedge: which way the handle moves into the notch at the top (the way back to open is the other way)
notch_side = "left"; // [left, right]
// wedge: move the whole lock box right (+) or left (-), e.g. clear of parts under the dispenser (mm; the pusher stays on the paddle)
lock_shift = 0; // [-60:0.5:60]
// wedge: lower the lock box below parts under the dispenser (mm; the bar grows down to it)
box_drop = 0; // [0:0.5:80]
// wedge: wall of the housing round the wedge and pusher, every side (mm; the housing grows round the lock wherever the paddle is)
housing_wall = 2.5; // [1.5:0.5:8]
// cam: height of the axle below the ring's bottom (mm; lowered automatically so the cam clears the dispenser)
lock_drop = 22; // [5:0.5:120]
// cam: x of the axle (mm; 0 = automatic: just right of the paddle)
axle_x = 0; // [-100:0.5:100]
// how far the presser (cam) or pusher (wedge) reaches onto the paddle from its right edge (mm)
reach = 10; // [4:0.5:40]
// cam: width of the arm (mm)
cam_w = 16; // [8:0.5:40]
// cam: knob diameter (mm)
knob_d = 28; // [18:1:60]
// cam: clicks at the locked and open positions
clicks = true;

/* [Preview] */
// cam position in the preview (degrees: 180 = locked, pointing left; 0 = open, pointing right)
turn = 180; // [0:5:355]
// wedge lock in the preview: locked (handle up and in the notch) or open
show_locked = true;
// grey stand-ins for the dispenser, paddle and walls (preview only, never exported)
ghosts = true;

/* [Hidden] */
$fn = 64;
probe = 0;   // 1 = knob turned off a click: the intersection with the bar is the click tongue's deflection
// ---- ring ----
r_in = (head_d + ring_clear)/2;                                     // ring inside radius
r_out = r_in + ring_wall;
// grip bead: a round arc across its width (never deeper than half its width: no sharp edge; printed upside down its
// upper flank is a small overhang, about 34° from flat at the default 0.8 / 3 mm)
bd = clip_bead_depth(bead_depth, bead_w);                           // fitted depth (lib/clip.scad)
bz = clip_bead_z(bead_z, bead_depth, bead_w);                       // fitted height (stays above the bottom edge)
hr = clip_height(ring_h, bead_z, bead_depth, bead_w);               // clip height (grows to hold the bead)
op_max = clip_open_max(head_d);                                     // wider and the clip no longer holds
// ---- cam stack (front to back: knob, bar, cam, paddle) ----
hub_r = 8;                                                          // cam hub radius
sh_d = 6; sh_flat = 0.8;                                            // D-shaft: diameter, depth of the flat
fl_d = 11; fl_h = 2;                                                // shaft flange (seated in the cam's back face)
fl_flat = fl_d/2 - sh_d/2 + sh_flat;                                // flange flat in the shaft's plane: it prints lying on both
cam_t = 5;                                                          // cam body thickness
bar_t = 5;                                                          // bar thickness
kn_t = 3;                                                           // knob disc thickness
kn_hub = [12, 9];                                                   // knob boss in front: diameter, length
pin_d = filament_d();                                                  // filament pin
ax = 0.2;                                                           // axial play: knob - bar and bar - cam
cl = 0.8;                                                           // cam body in front of the paddle at rest
a_x = axle_x != 0 ? axle_x : paddle_edge + hub_r + 1.5;             // axle x
d_edge = a_x - paddle_edge;                                         // axle to the paddle's edge
hp = press + cl;                                                    // presser height behind the cam body
// presser: a hull from the cam body up to a ball (rounded base outline, so no edges where it can touch the paddle).
// The paddle's edge first meets its flank; the ball is the largest that keeps that flank at 40° or less.
// Printed ball-up as the top surface: print it with fine layers (0.12 mm) and sand it smooth.
p_c = d_edge + 0.5 + reach/2;                                       // presser centre, from the axle (middle of the reach)
p_w = min(cam_w/2 - 0.5, reach/2 + 0.5);                            // half the base, on the narrower side
flank = function(r) let(h = hp - r, d = sqrt(h*h + p_w*p_w)) min(90, atan2(h, p_w) + asin(min(1, r/d)));   // flank angle (deg)
fit_r = function(lo, hi, n=20) n == 0 ? lo : let(m = (lo + hi)/2) flank(m) <= 40 ? fit_r(m, hi, n - 1) : fit_r(lo, m, n - 1);
p_rmax = max(1, min(p_w - 0.5, hp));
p_r = flank(p_rmax) <= 40 || flank(1) > 40 ? p_rmax : fit_r(1, p_rmax);   // ball radius (no 40° flank possible: the fattest ball, never a point)
p_h = hp - p_r;                                                     // ball centre's height above the cam body's back face
slope = flank(p_r);                                                 // over ~50° it pushes hard on the paddle's edge
lobe = d_edge + reach;                                              // axle to the presser's tip
L = lobe - cam_w/2;                                                 // axle to the tip circle's centre
drop = max(lock_drop, lobe + 1.5, paddle_top + cam_w/2 + 1);      // cam clears the dispenser at the top; presser below the paddle's top
a_z = -drop;                                                        // axle z
cam = mechanism == "cam";
push = mechanism == "push";                                          // push-push: plunger with a heart track, free-swinging follower arm
wedge = !cam && !push;
q_w = 8; q_h = 12;                                                  // push: plunger section (X, Z)
// ---- wedge mechanism (front to back: handle, housing front wall with the gate slot, wedge, pusher, paddle) ----
w_gap = 0.5;                                                        // pusher tip in front of the paddle when open
w_T = press + w_gap;                                                // pusher travel
w_S = latch_wedge_rise(w_T, wedge_angle);                           // wedge rise along the ramp
w_dwell = 3;                                                        // flat at the ramp's foot: locked, no back-push
w_drop = 1;                                                         // the handle drops this much into the notch
w_rise = w_S + w_drop + 0.5;                                        // top of the slot (rise from open)
w_lock = w_rise - w_drop;                                           // rise when locked (inside the dwell)
wall = housing_wall; cw = 0.3;                                      // housing wall, sliding clearance
pu_w = 8; p_hh = 6;                                                 // pusher body width (X), height (Z)
p_x0 = paddle_edge - max(reach/2, pu_w/2 + 1);                       // pusher x without a shift: on the paddle, near its right edge
p_x = min(p_x0 + lock_shift, paddle_edge - 1);                      // pusher x (its centre stays 1 mm on the paddle)
y_hb1 = paddle_front - 1;                                           // housing back face (clear of the paddle); the pusher runs out through it
y_pf = y_hb1 - 11;                                                  // pusher's front (rounded, on the ramp) when open
y_pe = paddle_front - 0.2;                                          // pusher's back end (dome on the paddle) when open; 0.3 more slack at the ramp
w_wt = 4;                                                           // wedge thickness at its thin top
y_wf = y_pf - 2*tan(wedge_angle) - w_wt;                            // wedge front face
y_ff = push ? y_hb1 - 34 : y_wf - cw - wall;                                          // housing front face
w_w = pu_w + notch_len + 1.5;                                        // wedge width (covers the pusher in both x positions)
n_s = notch_side == "right" ? 1 : -1;                               // direction into the notch
w_xc = p_x - n_s*notch_len/2;                                       // wedge centre x when open (the far side from the notch)
w_cx0 = w_xc - w_w/2 - (n_s < 0 ? notch_len : 0) - cw;              // wedge cavity: left, width
w_cw = w_w + notch_len + 2*cw;
z_ht = -1 - box_drop;                                               // housing top (just under the dispenser, or lower)
p_z = push ? min(z_ht - wall - cw - q_h/2, -paddle_top - 4) : min(z_ht - wall - cw - w_rise - 2, -paddle_top - p_hh/2 - 3); // pusher axis z (wedge top at full rise under the roof, pusher below the paddle's top)
w_top = p_z + 2;                                                    // wedge top when open
w_bot = p_z - w_S - w_dwell - 2;                                    // wedge bottom when open
w_hz = (w_top + w_bot)/2;                                           // handle axis z when open
h_d = 6; h_len = 14; h_ball = 12;                                   // handle stick diameter, length in front, knob
hx0 = push ? p_x - q_w/2 - cw - wall : w_cx0 - wall;                                                // housing left
hz0 = push ? p_z - q_h/2 - cw - wall : w_bot - 1;                                                  // housing bottom (the cavity is open below)
w_force = latch_wedge_force(wedge_angle, 0.3);                      // hand force / paddle force while the ramp pushes (friction 0.3)
y_cb = paddle_front - cl;                                           // cam body back face
y_bmax = r_out - 3;                                                 // the bar must stay over the ring wall
y_bb_auto = min(y_cb - cam_t - ax, y_bmax);                         // bar back face without an offset
y_bb_lo = -(r_out - 2) + bar_t;                                     // front limit: over the ring (the wedge's housing grows forward to meet it)
y_bb_hi = min(y_bmax, cam ? y_cb - cam_t - ax : y_hb1 - 0.5);       // back limit: the cam's thinnest body / the housing's back
y_bb = max(y_bb_lo, min(y_bb_auto + bar_offset, y_bb_hi));          // bar back face
c_t = y_cb - y_bb - ax;                                             // fitted cam body thickness (thicker if the paddle is far back)
y_bf = y_bb - bar_t;                                                // bar front face
y_hf = min(y_ff, y_bf - 1);                                         // wedge housing front (grows forward to the bar; the handle gets longer)
// ---- push-push: the paddle's own spring pushes the plunger back; a free-swinging follower arm carries a
// filament pin that runs round the heart track in the plunger's side (no spring of its own) ----
q_lock = max(w_T, latch_heart_lock_min());                          // plunger travel to the locked notch (the track needs 5.2)
q_over = latch_heart_over();                                        // pushed this much past the lock to switch
y_pin = y_hb1 - 8;                                                  // track pin (fixed in the housing, on the arm's tip)
y_pv = y_ff + 5;                                                    // arm's pivot (filament pin across the housing)
y_qe = paddle_front + press - q_lock;                               // plunger's back end (dome) at rest
y_q0 = y_hf - q_lock - q_over - 3;                                  // plunger body's front at rest (stays out of the housing)
fil = filament_d();                                                    // filament pins
y_kb = y_bf - ax;                                                   // knob back face
y_kf = y_kb - kn_t;                                                 // knob disc front face
sh_len = c_t + ax + bar_t + ax + kn_t + kn_hub[1] - 1;   // flange at the cam's back face to 1 mm inside the knob's boss
pin_y = y_kf - kn_hub[1]/2;                                         // knob pin across the boss
// ---- click tongue in the bar (below the axle; bump on its front, dimples in the knob's back) ----
r_d = hub_r + 1;                                                    // bump radius from the axle
tl = 12; tw = 3; tt = 1.6; slot_w = 0.8;                            // tongue length, width, thickness, slot
bump_h = 0.7; bump_d = 2.6;
bump_x = tl - 2;                                                    // bump (at the axle's x) to the tongue's root
strain = 1.5*tt*bump_h/(bump_x*bump_x);                             // root strain, knob pressed against the bar (<= 2 %)
// ---- bar outline (front view, X / Z) ----
bz0 = cam ? a_z - r_d - tw/2 - slot_w - 2.5 : z_ht - 3;               // bar's bottom (wedge: into the housing's top)
y_near = y_bf <= 0 && y_bb >= 0 ? 0 : min(abs(y_bf), abs(y_bb));   // the bar's depth closest to the dispenser's axis
x_in = sqrt(max(0, pow(r_in + 0.3, 2) - y_near*y_near));           // above z = 0 the bar keeps right of this (out of the dispenser)
bx0 = cam ? min(a_x - hub_r - 2, a_x - tl - 2) : max(hx0, x_in + bz0 + 0.5);   // bar's left edge (cam: the tongue's root)
bx1 = cam ? max(a_x + hub_r + 2, r_out + 3) : r_out + 3;                              // bar's right edge (reaches past the ring)
// rib in front of the bar where it meets the clip: the paddle pushes the cam forward at the axle, which bends the bar
// in its thin direction. It ends 45° above the knob's sweep.
z_k = cam ? a_z + knob_d/2 + 1 : z_ht - 7;                           // lowest z of the rib (just above the knob / onto the housing)
rib_d = min(6, hr - z_k - 1);                                       // rib depth in front of the bar
rib = rib_d >= 2;
ch = 0.6;                                                           // chamfer on the outer edges of every part
// rough flex at the axle for a 10 N paddle: the neck at z = 0 as a cantilever (PETG, E = 2000 MPa)
t_neck = bar_t + (rib ? min(rib_d, max(0, -z_k)) : 0);
xb0 = p_x + q_w/2 + cw + 1.5;                                       // push: arm cavity's left side (outside the channel's thin wall)
hx1 = max(bx1, push ? xb0 + 3.6 + wall : w_cx0 + w_cw + wall);                               // housing right (past the bar if the lock needs it)
flex = 4*10*pow(cam ? drop : -p_z, 3)/(2000*(bx1 - x_in)*pow(t_neck, 3));
// ---- opening at the back: it widens 45° behind op_y (lead-in), so it must leave the ring wall where the bar joins ----
cut_x = function(a, y) a + max(0, y - sqrt(max(0, r_in*r_in - a*a)));   // half width of the cut at depth y
x_joint = sqrt(max(0, r_out*r_out - y_bb*y_bb)) - 2;               // keep the ring wall out to here at the bar's back face
fit_a = function(lo, hi, n=30) n == 0 ? lo : let(m = (lo + hi)/2) cut_x(m, y_bb) <= x_joint ? fit_a(m, hi, n - 1) : fit_a(lo, m, n - 1);
op_a = cut_x(min(opening, op_max)/2, y_bb) <= x_joint ? min(opening, op_max)/2 : fit_a(0, min(opening, op_max)/2);
op = 2*op_a;                                                        // fitted opening
op_y = clip_open_y(r_in, op_a);                                     // where the opening cuts the inside circle
clip_strain = clip_strain(head_d, op, ring_wall, 2*r_in, bd);       // bending while it snaps on (split ring)
jaws = clip_jaws_ok(r_in, ring_wall, op_a, beam_w);                 // anti-twist jaws either side of the beam
// ---- fit notes ----
tip_right = a_x + lobe;                                             // presser tip at the open position
notes = concat(
  bd < bead_depth - 0.01 ? [str("grip bead depth reduced from ", bead_depth, " to ", bd, " mm: deeper than half its width it gets a sharp edge")] : [],
  bd > 0 && bz > bead_z + 0.01 ? [str("grip bead raised from ", bead_z, " to ", bz, " mm to stay inside the clip")] : [],
  hr > ring_h + 0.01 ? [str("clip made ", hr, " mm tall (", ring_h, " asked) to hold the grip bead")] : [],
  op < min(opening, op_max) - 0.01 ? [str("opening reduced from ", opening, " to ", round(op*10)/10, " mm: a wider one cuts the clip off the bar (paddle far back)")] : [],
  opening > op_max + 0.01 ? [str("opening reduced from ", opening, " to ", op_max, " mm: a wider one does not hold the clip on")] : [],
  beam_w > 0 && !jaws ? [str("anti-twist jaws left out: a ", beam_w, " mm beam leaves ", round(clip_jaw_w(r_in, op_a, beam_w)*10)/10, " mm beside it in the ", round(op*10)/10, " mm opening (2 needed): a wider opening")] : [],
  clip_strain > 0.02 ? [str("the clip bends ", round(clip_strain*1000)/10, " % while it snaps on (over 2 %): a wider opening or a thinner wall")] : [],
  cam && drop > lock_drop + 0.01 ? [str("lock height lowered from ", lock_drop, " to ", drop, " mm so the cam clears the dispenser at the top of its turn")] : [],
  y_bf < -(r_out - 2) ? [str("the paddle is in front of the ring: the bar misses it")] : [],
  abs(y_bb - (y_bb_auto + bar_offset)) > 0.01 ? [str("bar offset ", bar_offset, " mm reduced to ", y_bb - y_bb_auto, " mm: the bar must stay on the ring" , cam ? " and leave the cam its body" : " and in front of the paddle")] : [],
  cam && c_t > cam_t + 0.01 ? [str("the paddle is far behind the ring: cam body thickened to ", c_t, " mm so the bar stays on the ring")] : [],
  cam && tip_right > side_wall - 1 + 0.01 ? [str("the cam's tip reaches x = ", tip_right, " mm when open: it hits the side wall at ", side_wall, " mm (less reach or a smaller axle x)")] : [],
  bx1 > side_wall - 0.5 + 0.01 ? [str("the bar reaches x = ", bx1, " mm, past the side wall at ", side_wall, " mm")] : [],
  cam && hp > paddle_proud - 0.5 + 0.01 ? [str("the presser goes ", hp, " mm behind the paddle's face: it rubs the wall beside the paddle (paddle stands out ", paddle_proud, " mm)")] : [],
  cam && slope > 50 ? [str("the presser's flank is ", round(slope), "° steep (over 50°): it pushes hard on the paddle's edge while turning; more reach and cam_w, or less press")] : [],
  cam && d_edge < hub_r + 0.5 - 0.01 ? [str("the axle is ", d_edge, " mm from the paddle's edge: the cam hub rubs the paddle")] : [],
  cam && strain > 0.02 ? [str("click tongue strain ", round(strain*1000)/10, " % (over 2 %)")] : [],
  flex > 0.15 ? [str("the bar flexes about ", round(flex*100)/100, " mm at the axle under a 10 N paddle: less lock_drop or a smaller knob (room for the rib)")] : [],
  wedge && !latch_wedge_holds(wedge_angle, 0.3) ? [str("wedge angle ", wedge_angle, "°: the ramp would slide back on friction alone; the notch and the flat at its foot hold it")] : [],
  !cam && hx1 > side_wall - 0.5 + 0.01 ? [str("the housing reaches x = ", hx1, " mm, past the side wall at ", side_wall, " mm (paddle_edge", wedge ? ", notch_side" : "", " or housing_wall)")] : [],
  !cam && p_x < p_x0 + lock_shift - 0.01 ? [str("lock shift reduced from ", lock_shift, " to ", p_x - p_x0, " mm: the pusher must stay on the paddle (notch_side = right puts the box's free room on the right)")] : [],
  !cam && hx0 < -paddle_edge + 0.01 ? [str("the housing reaches past the paddle's left side")] : [],
  push && q_lock > w_T + 0.01 ? [str("push-push: lock travel raised from ", w_T, " to ", q_lock, " mm (the heart track needs it): after opening, pull the button out the last ", q_lock - w_T, " mm by hand, the paddle does not push it back that far. The paddle must travel ", q_lock - w_gap + q_over, " mm for push-push without that")] : [],
  push ? [str("push-push: your paddle must travel at least ", press + q_over, " mm (press + ", q_over, "), or the second push cannot open the lock: measure it")] : []);
for (n=notes) echo(str("WARNING: ", n));

// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
all_ = !is_undef($all_parts) && $all_parts;
parts = concat([
  ["ring", "Clamp ring with bar", "PETG; snaps on from the front, open side round the beam", [0, 0, 0], COL_FIXTURE, "print=x180", "mat=PETG"]],
  jaws || all_ ? [
  ["jaws", "Anti-twist jaws", "PETG, 2 pieces; push them up into the grooves in the clip's ends, either side of the beam, until they wedge", [0, 20, -10], COL_GOLD, "pieces=2", "mat=PETG"]] : [],
  push || all_ ? [
  ["plunger", "Plunger", "PETG; slides in the housing, heart track on its right side, button in front", [0, -20, 0], COL_GOLD, "print=x90", "mat=PETG"],
  ["follower", "Follower arm", "PETG; goes up into the housing from below, swings freely on its pivot", [0, 0, -15], COL_SILVER, "print=y90", "mat=PETG"],
  ["hw_pivot", "Pivot pin", "1.75 mm filament, through the housing's side and the arm", [15, 0, 0], COL_SILVER],
  ["hw_tip", "Track pin", "1.75 mm filament, pressed into the arm's tip, runs in the track", [0, 0, -15], COL_SILVER]] : [],
  wedge || all_ ? [
  ["wedge", "Wedge", "PETG; slides up in the housing, the handle presses into its front", [0, -15, -15], COL_GOLD, "print=y90", "mat=PETG"],
  ["pusher", "Pusher", "PETG; slides in from the back of the housing, dome onto the paddle", [0, 15, 0], COL_SILVER, "print=x0", "mat=PETG"],
  ["handle", "Handle", "PETG; through the gate slot, pressed into the wedge", [0, -30, 0], COL_GOLD, "print=x0", "mat=PETG"]] : [],
  cam || all_ ? [
  ["cam", "Cam", "PETG; presser slides onto the paddle", [0, 25, 0], COL_GOLD, "print=x90", "mat=PETG"],
  ["shaft", "Shaft", "PETG; printed lying on its flat", [0, 10, 0], COL_SILVER, "print=auto", "mat=PETG"],
  ["knob", "Knob", "PETG; pinned to the shaft with 1.75 mm filament", [0, -25, 0], COL_GOLD, "print=x270", "mat=PETG"],
  ["hw_pin", "Filament pin", "1.75 mm filament, cut to length", [0, -25, 0], COL_SILVER]] : []);
checks = cam ? [["cam", "ring", "clear"], ["knob", "ring", "clear"], ["shaft", "ring", "clear"]]
       : push ? [["plunger", "ring", "clear"], ["follower", "ring", "clear"], ["plunger", "follower", "clear"], ["plunger", "hw_tip", "clear"]]
             : [["wedge", "ring", "clear"], ["pusher", "ring", "clear"], ["handle", "ring", "clear"]];
report = concat([["mechanism", mechanism], ["presses the paddle in", press]],
  cam ? [["axle x", a_x], ["axle below the ring", drop], ["cam reach onto the paddle", reach],
  ["presser ball radius", round(p_r*10)/10], ["presser flank (deg)", round(slope)], ["cam tip when open (x)", tip_right],
  ["click strain (%)", round(strain*1000)/10], ["shaft length", sh_len]]
  : push ? [["push to lock / to open: the paddle must go this far (mm)", press + q_over], ["plunger x / below the ring", str(p_x, " / ", round(-p_z*10)/10)],
  ["lock travel / extra push to switch (mm)", str(q_lock, " / ", q_over)], ["button to housing at rest (assembly, mm)", round((y_hf - y_q0 - 0.5)*10)/10]]
  : [[str("handle travel up, then ", notch_side, " (mm)"), str(round(w_rise*10)/10, " / ", notch_len)], ["pusher x / below the ring", str(p_x, " / ", round(-p_z*10)/10)],
  ["hand force while pushing, x paddle force", round(w_force*100)/100], ["holds on friction alone", latch_wedge_holds(wedge_angle, 0.3) ? "yes" : "no: the notch holds it"]],
  [["bar right edge (x)", bx1], ["bar depth (back face, from the centre; offset)", str(round(y_bb*10)/10, "; ", round((y_bb - y_bb_auto)*10)/10)]], cam ? [] : [["housing x (left / right)", str(round(hx0*10)/10, " / ", round(hx1*10)/10)]],
  [["bar flex at 10 N (mm, rough)", round(flex*100)/100], ["clip opening", round(op*10)/10], ["clip height", hr], ["grip bead (height, depth, width)", bd > 0 ? str(bz, " / ", bd, " / ", bead_w) : "none"], ["clip snap strain (%)", round(clip_strain*1000)/10], ["anti-twist jaws", jaws ? str("2, ", round(clip_jaw_w(r_in, op_a, beam_w)*10)/10, " mm wide beside a ", beam_w, " mm beam") : "none"]],
  [for (n=notes) ["note", n]]);
bar_y0 = y_bf - (rib ? rib_d : 0);                                  // front of the bar and its rib
bar_z0 = cam ? bz0 : min(z_k, z_ht - 3) - 1;                        // the box round the neck starts here (cam: the whole bar)
print_settings = [
  ["*", str("color=", COL_FIXTURE)],                                // the preview colours only tell the parts apart: one filament, one plate
  ["ring", str("wall_loops=", ceil(ring_wall/2/0.42))],             // walls fill the clip: every line runs along its bending (same rule as dispenser_gauge's test clips, so they predict its grip)
  ["ring", "modify", [x_in, bar_y0, bar_z0], [bx1 - x_in, y_bb - bar_y0, hr - bar_z0], "wall_loops=8"],   // bar and rib hang from the clip: the paddle's push bends them across the layers
  if (!cam) ["ring", "enable_support=1", "support_type=tree(auto)", "support_on_build_plate_only=1", "support_top_z_distance=0.2"],   // for the housing's flat top, 15 mm above the plate
  if (!cam) ["ring", "block", [hx0 - 5, y_hf - 5, hz0 - 5], [hx1 - hx0 + 10, y_hb1 - y_hf + 10, z_ht - 1 - hz0 + 5]],   // nothing past that face: branches lean into the channels, gate slot and pin holes
  if (cam && clicks) ["ring", "enable_support=1", "support_type=normal(manual)", "support_expansion=-0.6", "support_top_z_distance=0.2"],
  if (cam && clicks) ["ring", "enforce", [a_x + 2 - tl, y_bf + 0.4, a_z - r_d + tw/2 - 0.4], [tl, tt - 0.4, slot_w + 0.4]],   // the click tongue starts in the air, held at one end only: support in the slot beside it
  if (wedge) each [
    ["wedge", "wall_loops=5"],                                      // solid round the handle's socket
    ["pusher handle", "wall_loops=8"],                              // walls fill them
    ["handle", "enable_support=1", "support_type=tree(auto)", "support_top_z_distance=0.2", "brim_type=outer_only", "brim_width=3"]   // lies down: standing, the hand's push would split its layers
  ],
  if (push) each [
    ["plunger", "wall_loops=5", "layer_height=0.12", "brim_type=outer_only", "brim_width=5"],   // stands tall and slim on its button: no support in the track or on the sliding faces; fine layers for the track's slopes
    ["follower", "wall_loops=8"]                                    // thin arm: solid
  ],
  if (cam) each [
    ["cam", "wall_loops=5", "layer_height=0.12"],                   // solid round the D-hole; fine layers for the presser's ball
    ["knob", "wall_loops=5"],
    ["shaft", "wall_loops=8"]                                       // solid: it carries the turning force
  ],
  if (jaws) ["jaws", "wall_loops=8", "brim_type=outer_only", "brim_width=3"]                  // solid; tall on a small foot
];
// settings cheatsheet (tools/make_cheatsheet.py): views, then one arrow (or pointer) per setting in the view's plane
cheatsheet_views = [["front", "From the front (wedge, the default)", "front", ""], ["side", "From the right", "side", ""],
  ["top", "From above", "top", ""], ["cam", "mechanism = cam (turn = 0: open)", "front", "mechanism = 'cam'; turn = 0"],
  ["push", "mechanism = push, from the right", "side", "mechanism = 'push'"]];
cheatsheet = [
  ["front", "head_d", [-head_d/2, hr + 4], [head_d/2, hr + 4]],
  ["front", "ring_h", [-r_out - 5, 0], [-r_out - 5, hr]],
  ["front", "ring_wall", [-r_out + ring_wall/2, hr - 2], [-r_out + ring_wall/2, hr - 2], [-70, 20]],
  ["front", "ring_clear (- = grips)", [-r_in, 3], [-r_in, 3], [-110, -30]],
  ["front", "bead_z / bead_depth / bead_w", [-r_in + 8, 0], [-r_in + 8, bz]],
  ["front", "side_wall", [0, hr + 12], [side_wall, hr + 12]],
  ["front", "paddle_edge", [0, -paddle_top], [paddle_edge, -paddle_top]],
  ["front", "reach", [paddle_edge - reach, hz0 - 4], [paddle_edge, hz0 - 4]],
  ["front", "notch_len, notch_side", [w_xc, w_hz + w_rise + 4.5], [w_xc + n_s*notch_len, w_hz + w_rise + 4.5], [0, -20]],
  ["front", "lock_shift (pusher here)", [p_x, p_z], [p_x, p_z], [-150, -40]],
  ["front", "housing_wall", [hx1 - wall/2, hz0 + 4], [hx1 - wall/2, hz0 + 4], [30, -30]],
  ["front", "box_drop (lowers the box)", [hx1, z_ht], [hx1, z_ht], [30, 20]],
  ["side", "paddle_front", [0, -paddle_top - 3], [paddle_front, -paddle_top - 3]],
  ["side", "press", [paddle_front, p_z - 6], [paddle_front + press, p_z - 6], [0, -16]],
  ["side", "paddle_proud", [paddle_front, -paddle_top - 12], [paddle_front + paddle_proud, -paddle_top - 12], [25, 0]],
  ["side", "paddle_top", [paddle_front + 2, 0], [paddle_front + 2, -paddle_top], [45, -4]],
  ["side", "bar_offset (front / back)", [(y_bb + y_bf)/2, hr], [(y_bb + y_bf)/2, hr], [-90, 25]],
  ["side", "wedge_angle (ramp inside)", [y_pf + w_T/2, p_z - w_S/2], [y_pf + w_T/2, p_z - w_S/2], [-140, -40]],
  ["top", "opening (wider than the beam)", [-op/2, op_y], [op/2, op_y]],
  ["top", "head_d", [-head_d/2, 0], [head_d/2, 0]],
  ["top", "beam_w (anti-twist jaws)", [-op/2 + 4, op_y + 10], [op/2 - 4, op_y + 10], [0, 16]],
  ["cam", "axle_x", [0, a_z], [a_x, a_z]],
  ["cam", "lock_drop", [a_x - knob_d/2 - 4, 0], [a_x - knob_d/2 - 4, a_z]],
  ["cam", "cam_w", [a_x + L, a_z - cam_w/2], [a_x + L, a_z + cam_w/2], [30, 0]],
  ["cam", "knob_d", [a_x - knob_d/2, a_z - knob_d/2 - 3], [a_x + knob_d/2, a_z - knob_d/2 - 3], [0, -16]],
  ["cam", "clicks (tongue in the bar)", [a_x - tl/2, a_z - r_d], [a_x - tl/2, a_z - r_d], [-150, -30]],
  ["push", "button: push to lock, push to open", [y_q0 - 2, p_z], [y_q0 - 2, p_z], [-60, 40]],
  ["push", "press + 0.5 (at least 5.2) to lock", [y_qe, p_z - 9], [y_qe + q_lock, p_z - 9], [0, -16]]];

// ---------- helpers ----------
// place 2D / 3D children drawn in the front view (X right, Y up) at depth y, extruded towards the front (-Y)
module front_at(y) { translate([0, y, 0]) rotate([90, 0, 0]) children(); }
// rotation about the axle as seen from the front (a = 0 points right, 90 up)
module about_axle(a) { translate([a_x, 0, a_z]) rotate([0, -a, 0]) translate([-a_x, 0, -a_z]) children(); }
// chamfered slabs (lib/shapes.scad): cslab = convex outline in the front view, from y towards the front to y - t;
// xslab = convex profile in the side view (Y right, Z up) from x0 to x0 + w; sslab = any outline (0.2 mm steps)
module cslab(y, t, cb=ch, cf=ch) front_at(y) chamfer_extrude(t, cb, cf) children();
module xslab(x0, w, c=ch) translate([x0, 0, 0]) rotate([90, 0, 90]) chamfer_extrude(w, c, c) children();
module sslab(y, t, c=ch) front_at(y) chamfer_extrude_steps(t, c) children();
module d_2d(d, flat, c=0) { intersection() { circle(d=d + c); translate([-d, -d/2 + flat - c/2]) square([2*d, 2*d]); } }

// ---------- ring with the bar ----------
module bar_2d() {                                                   // front view, X / Z
  difference() {
    offset(r=1) offset(delta=-1) polygon([[bx0, bz0], [bx1, bz0], [bx1, hr], [x_in, hr], [x_in, 0],
      [bx0, -abs(x_in - bx0)]]);   // 45° under the dispenser (prints upside down)
    if (cam) translate([a_x, a_z]) circle(d=sh_d + 0.5);
  }
}
module tongue_slot_2d() {                                           // U-slot round the tongue (root on the left)
  zc = a_z - r_d; x1 = a_x + 2;
  difference() {
    translate([x1 - tl, zc - tw/2 - slot_w]) square([tl + slot_w, tw + 2*slot_w]);
    translate([x1 - tl - 0.01, zc - tw/2]) square([tl + 0.01, tw]);
  }
}
module rib() {                                                     // 45° bottom, chamfered front edges
  rc = ch + 0.4;                                                    // not in line with the ring's chamfer
  hull() {
    front_at(y_bf + 0.01) linear_extrude(0.01) translate([x_in, z_k]) square([bx1 - x_in, hr - z_k]);
    front_at(y_bf - rib_d + rc) linear_extrude(0.01) translate([x_in, z_k + rib_d - rc]) square([bx1 - x_in, hr - z_k - rib_d + rc]);
    front_at(y_bf - rib_d + 0.01) linear_extrude(0.01) translate([x_in + rc, z_k + rib_d]) square([bx1 - x_in - 2*rc, hr - z_k - rib_d - rc]);
  }
}
module bar() {
  difference() {
    union() { sslab(y_bb, bar_t) bar_2d(); if (rib) rib(); }
    cylinder(r=r_in + 0.3, h=hr + 1, $fn=180);   // above z = 0 only the column up the ring's outside
    if (cam && clicks) {
      front_at(y_bb + 0.01) linear_extrude(bar_t + 0.02) tongue_slot_2d();
      // thin the tongue from the back: it bends backwards while the bump rides on the knob
      front_at(y_bb + 0.01) linear_extrude(bar_t - tt + 0.01) translate([a_x + 2 - tl, a_z - r_d - tw/2 - 0.01]) square([tl + 0.01, tw + 0.02]);
    }
  }
  if (cam && clicks) translate([a_x, y_bf + 0.05, a_z - r_d]) rotate([90, 0, 0])   // click bump on the tongue's front
    cylinder(d1=bump_d, d2=bump_d - 2*bump_h*0.8, h=bump_h + 0.05);
}
module ring() {
  difference() {
    union() {
      clip_ring(r_in, ring_wall, hr, [bead_z, bead_depth, bead_w], ch);   // lead-in chamfers inside, chamfers outside, grip bead
      bar();
      if (!cam) housing();
    }
    // opening at the back with a 45° lead-in on the tips (as lib/attach.scad's pipe claw)
    if (!cam) housing_cuts();
    clip_opening_cutter(r_in, ring_wall, op_a, hr);
    if (jaws) clip_jaw_grooves(r_in, ring_wall, op_a, hr);
  }
}

// ---------- cam, shaft, knob (drawn at turn = 0: arm pointing right) ----------
module lobe_2d() { hull() { translate([a_x, a_z]) circle(r=hub_r); translate([a_x + L, a_z]) circle(d=cam_w); } }
module pad_2d() { offset(r=min(2, 0.4*p_w)) offset(delta=-min(2, 0.4*p_w)) intersection() { lobe_2d(); translate([a_x + p_c - p_w, a_z - cam_w]) square([2*p_w, 2*cam_w]); } }   // the presser's base, corners rounded
module cam() {
  difference() {
    union() {
      cslab(y_cb, c_t, 0.8) lobe_2d();                              // back edge chamfered: it passes the paddle 0.8 mm away
      intersection() {                                              // presser: smooth hull up to a ball, it rides up onto the paddle's edge
        hull() {
          front_at(y_cb - 0.8) linear_extrude(0.01) offset(delta=-0.05) pad_2d();
          translate([a_x + p_c, y_cb + p_h, a_z]) sphere(r=p_r, $fn=96);
        }
        translate([a_x - lobe - 1, y_cb - 1, a_z - lobe - 1]) cube([2*lobe + 2, hp + 1.5, 2*lobe + 2]);   // nothing in front of the body's back face
      }
    }
    front_at(y_cb + 0.01) linear_extrude(c_t + 0.02) translate([a_x, a_z]) d_2d(sh_d, sh_flat, 0.3);
    front_at(y_cb + 0.01) linear_extrude(fl_h + 0.2) translate([a_x, a_z]) d_2d(fl_d, fl_flat, 0.4);   // flange seat
  }
}
module shaft() {
  difference() {
    union() {
      front_at(y_cb) linear_extrude(sh_len) translate([a_x, a_z]) d_2d(sh_d, sh_flat);
      front_at(y_cb) linear_extrude(fl_h) translate([a_x, a_z]) d_2d(fl_d, fl_flat);
    }
    translate([a_x, pin_y, a_z]) pin_hole(pin_d, 20, "hold", center=true, fn=64);   // pin across the flat
  }
}
module knob() {
  difference() {
    union() {
      cslab(y_kb, kn_t) translate([a_x, a_z]) circle(d=knob_d);
      cslab(y_kf + 0.01, kn_hub[1] + 0.01, 0.01) translate([a_x, a_z]) circle(d=kn_hub[0]);
      // grip fin with a point at the cam's side: shows where the presser is
      cslab(y_kf + 0.01, kn_hub[1] - 1 + 0.01, 0.01) translate([a_x, a_z])
        polygon([[-knob_d/2 + 2, -3], [knob_d/2 - 5, -3], [knob_d/2 - 1, 0], [knob_d/2 - 5, 3], [-knob_d/2 + 2, 3]]);
    }
    front_at(y_kb + 0.01) linear_extrude(kn_t + kn_hub[1] - 1 + 0.01) translate([a_x, a_z]) d_2d(sh_d, sh_flat, 0.3);
    translate([a_x, pin_y, a_z]) pin_hole(pin_d, 40, "slip", center=true, fn=64);
    // click dimples: the bump sits below the axle (270°); locked = arm at 180°, open = arm at 0°
    if (clicks) for (a=[270 - 180, 270 - 0]) translate([a_x + r_d*cos(a), y_kb, a_z + r_d*sin(a)])
      rotate([90, 0, 0]) translate([0, 0, -0.01]) cylinder(d1=bump_d + 0.4, d2=bump_d + 0.4 - 2*(bump_h + 0.1)*0.8, h=bump_h + 0.1);
  }
}
module pin() { translate([a_x, pin_y, a_z]) pin_rod(pin_d, kn_hub[0] - 0.6, center=true, fn=64); }
// ---------- wedge lock (drawn open: wedge low, handle at the right) ----------
module gate_2d(d) latch_gate_2d([w_xc, w_hz], w_rise, n_s*notch_len, w_drop, d);   // the handle's path: up, sideways, down into the notch (lib/latch.scad)
module housing() { cslab(y_hb1, y_hb1 - y_hf) offset(r=1.5) offset(delta=-1.5) translate([hx0, hz0]) square([hx1 - hx0, z_ht - hz0]); }
module housing_cuts() {                                             // cut from the whole ring part (the bar may reach into them)
  if (push) union() {
    translate([p_x - q_w/2 - cw, y_hf - 1, p_z - q_h/2 - cw]) cube([q_w + 2*cw, y_hb1 - y_hf + 2, q_h + 2*cw]);   // plunger channel
    // follower: arm cavity and the window for the track pin, open at the bottom (it goes in from below); pivot hole
    translate([xb0, y_pv - 3, hz0 - 1]) cube([3.6, y_pin + 2.5 - y_pv + 3, p_z + 5.2 - hz0 + 1]);
    translate([p_x + q_w/2 - 0.1, y_pin - 1.3, hz0 - 1]) cube([xb0 - p_x - q_w/2 + 0.2, 2.6, p_z + 4.2 - hz0 + 1]);
    translate([xb0 - 1, y_pv, p_z]) rotate([0, 90, 0]) pin_hole(fil, hx1 - xb0 + 2, "snug");
    translate([xb0, y_pin, p_z]) rotate([0, 90, 0]) pin_hole(fil, hx1 - xb0 + 1, "turn");   // the track pin goes in last, through here
  } else union() {
    // wedge cavity, open at the bottom; room to the notch side
    translate([w_cx0, y_wf - cw, hz0 - 1]) cube([w_cw, y_pf + w_T + 2*cw - y_wf, z_ht - wall - hz0 + 1]);
    // pusher channel, open at the back
    translate([p_x - pu_w/2 - cw, y_wf, p_z - p_hh/2 - cw]) cube([pu_w + 2*cw, y_hb1 - y_wf + 1, p_hh + 2*cw]);
    front_at(y_wf - cw + 0.01) linear_extrude(y_wf - cw - y_hf + 0.02) gate_2d(h_d + 0.6);
  }
}
module wedge_2d() {                                                 // side view (Y, Z): thin at the top, thick (dwell) at the foot
  offset(r=0.6) offset(delta=-0.6) polygon([[y_wf, w_bot], [y_wf, w_top], [y_pf - 2*tan(wedge_angle), w_top],
    [y_pf + w_T, p_z - w_S], [y_pf + w_T, w_bot]]);
}
module wedge() {
  difference() {
    xslab(w_xc - w_w/2, w_w) wedge_2d();
    translate([w_xc, y_wf - 0.01, w_hz]) rotate([-90, 0, 0]) cylinder(d=h_d + 0.1, h=4.5);   // handle socket
  }
}
module pusher() {                                                   // rounded front on the ramp, smooth dome onto the paddle
  hull() {
    translate([p_x - pu_w/2 + 0.6, y_pf + 0.3 + p_hh/2, p_z]) rotate([0, 90, 0]) cylinder(r=p_hh/2, h=pu_w - 1.2);
    cslab(y_pe - p_hh/2, 0.01, 0.005, 0.005) translate([p_x, p_z]) offset(r=1) square([pu_w - 2, p_hh - 2], center=true);
    translate([p_x, y_pe - p_hh/2, p_z]) sphere(r=p_hh/2, $fn=48);
  }
}
module handle() {
  translate([w_xc, y_wf + 4, w_hz]) rotate([90, 0, 0]) {
    cylinder(d=h_d + 0.2, h=4 + cw + wall + (y_ff - y_hf) + h_len);
    translate([0, 0, 4 + cw + wall + (y_ff - y_hf) + h_len]) sphere(d=h_ball, $fn=48);
  }
}
// ---------- push-push (drawn at rest) ----------
// heart track for the pin (lib/latch.scad, checked by tools/check_latch.py); L = lock depth
module track_2d(L=q_lock) latch_heart_2d(L);
module plunger() {
  difference() {
    union() {
      cslab(y_qe - 3 + 0.01, y_qe - 3 - y_q0 + 0.01) translate([p_x, p_z]) offset(r=1.5) square([q_w - 3, q_h - 3], center=true);
      hull() {                                                      // smooth dome onto the paddle
        cslab(y_qe - 3 + 0.01, 0.01, 0.005, 0.005) translate([p_x, p_z]) offset(r=1.5) square([q_w - 3.2, q_h - 3.2], center=true);
        translate([p_x, y_qe - 3, p_z]) sphere(r=3, $fn=48);
      }
      cslab(y_q0 + 0.5, 5, 1, 1) translate([p_x, p_z]) circle(d=14, $fn=64);   // button
    }
    translate([p_x + q_w/2 - 1.4, 0, 0]) rotate([90, 0, 90]) linear_extrude(2) translate([y_pin, p_z]) track_2d();
  }
}
module follower() {                                                // arm on its pivot, the track pin at its tip
  difference() {
    hull() for (p=[[y_pv, 5], [y_pin, 4]]) translate([xb0 + 0.3, p[0], p_z]) rotate([0, 90, 0]) cylinder(d=p[1], h=3, $fn=32);
    translate([xb0, y_pv, p_z]) rotate([0, 90, 0]) pin_hole(fil, 4, "turn");    // swings freely
    translate([xb0, y_pin, p_z]) rotate([0, 90, 0]) pin_hole(fil, 4, "press");         // pin pressed in
  }
}
module pivot_pin() { translate([xb0 - 1, y_pv, p_z]) rotate([0, 90, 0]) pin_rod(fil, hx1 - xb0 + 1); }
module tip_pin() { translate([p_x + q_w/2 - 1, y_pin, p_z]) rotate([0, 90, 0]) pin_rod(fil, xb0 + 3.3 - p_x - q_w/2 + 1); }
module wedge_at() { if (show_locked) translate([n_s*notch_len, 0, w_lock]) children(); else children(); }

// ---------- ghosts (preview only) ----------
module ghosts() {                                                   // cut short round the lock, so the pictures show it
  gx0 = paddle_edge - 45; gz0 = -paddle_top - 70;                    // the stand-ins end here (left, bottom)
  pin_ = (cam ? abs(turn - 180) < 45 : show_locked) ? press : 0;     // paddle pressed while locked
  %cylinder(d=head_d, h=ring_h + 12, $fn=120);                      // dispenser band
  %translate([-op/2 + 4, 0, 0]) cube([op - 8, paddle_front + paddle_proud, ring_h + 12]);   // beam to the fridge
  %translate([gx0, paddle_front + pin_, gz0]) cube([paddle_edge - gx0, paddle_proud + 3, gz0 < -paddle_top ? -paddle_top - gz0 : 1]);   // paddle
  %translate([gx0, paddle_front + paddle_proud, gz0]) cube([side_wall - gx0, 2, ring_h + 12 - gz0]);   // wall behind
  %translate([side_wall, paddle_front + paddle_proud - 50, gz0]) cube([2, 52, ring_h + 12 - gz0]);     // side wall
}

// ---------- assembly ----------
if (cam && probe == 1) intersection() { ring(); about_axle(45) knob(); } else {
pick("ring") ring();
if (jaws || (all_ && part == "jaws")) pick("jaws") for (m=[0, 1]) mirror([m, 0, 0]) clip_jaw(r_in, ring_wall, op_a, max(beam_w, 1), hr);
if (cam) about_axle(turn) {
  pick("cam") cam();
  pick("shaft") shaft();
  pick("knob") knob();
  pick("hw_pin") pin();
} else if (push) {
  translate([0, show_locked ? q_lock : 0, 0]) pick("plunger") plunger();
  pick("follower") follower();
  pick("hw_pivot") pivot_pin();
  pick("hw_tip") tip_pin();
} else {
  wedge_at() { pick("wedge") wedge(); pick("handle") handle(); }
  translate([0, show_locked ? w_T - 0.3 : 0, 0]) pick("pusher") pusher();
}
if (ghosts && part == "all" && $preview) ghosts();
}
