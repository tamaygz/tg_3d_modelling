// Folding bottle tray for a fridge water dispenser whose recess is too short for bottles.
// A base slab lies on the drip tray and snaps under the front lip (optional thumb screws clamp it). A cradle hangs
// from it on two parallelogram link pairs: swung forward it drops below the lip and stays level, so a bottle stands
// in it leaning back on the base's front edge with its mouth under the spout. Swung back over the top it folds into
// a pocket in the base, flush with its top: one flat surface, nothing sticking out. The lower links rest on the
// pocket floor's front edge when open: that edge is the stop.
// Frame: X across the fridge, Y forward (+ = towards you), Z up. Z = 0 is the drip tray top, Y = 0 the lip's front face.
// Sizes of the fridge are assumptions (LG GSXE90EVDD: no published dispenser drawing): measure yours.
include <../../lib/core.scad>
use <../../lib/thread.scad>
use <../../lib/shapes.scad>
use <../../lib/label.scad>
use <../../lib/icons.scad>
use <../../lib/fonts.scad>
use <../../lib/pins.scad>
use <../../lib/linkage.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Fridge] */
// width of the base plate (mm; at most the drip tray's width)
tray_w = 200; // [80:1:600]
// depth of the dispenser recess: front edge of the drip tray to the back wall (mm; the plate reaches the wall)
tray_d = 100; // [40:1:300]
// height of the spout tip above the drip tray (mm)
spout_h = 205; // [60:1:500]
// how far the spout's centre sits behind the front edge (mm)
spout_y = 45; // [0:1:200]
// height of the top edge of the dispenser opening above the drip tray (mm)
opening_h = 250; // [60:1:600]
// height of the front face below the drip tray edge (mm; the snap arm reaches down it)
lip_h = 40; // [10:0.5:150]
// height of the gap (step) under that face (mm; the hook goes in there)
step_h = 12; // [3:0.5:60]
// how far the step goes in behind the front face (mm)
step_d = 8; // [2:0.5:40]

/* [Bottle] */
// bottle diameter (mm)
bottle_d = 72; // [30:1:200]
// bottle height (mm)
bottle_h = 260; // [50:1:600]
// gap between the bottle top and the spout tip (mm)
spout_gap = 10; // [0:1:60]
// how far the cradle floor sits below the drip tray (mm; 0 = automatic: the bottle top ends spout_gap under the spout)
drop = 0; // [0:1:300]

/* [Cradle] */
// tilt of the cradle floor, rising to the front (degrees; -1 = automatic: the bottle's lean, so its bottom sits flat; 0 = level)
tray_angle = -1; // [-1:1:60]
// height of the lip at the front of the cradle floor (mm; 0 = none)
tray_lip = 15; // [0:1:80]
// angle of the links below horizontal when open (degrees; 0 = automatic: the folded cradle just fits on the plate)
deploy_angle = 0; // [0:1:65]
// thickness of the plate and the snap arm (mm)
wall = 3; // [2:0.5:6]
// width of the links (mm)
link_w = 10; // [6:0.5:20]
// thickness of the links (mm)
link_t = 5; // [3:0.5:10]
// pivot screws (M3 = 3 mm; the holes are tapped by the screw)
pin_d = 3; // [2:0.5:5]
// pivots: screws (M3 by default, they tap the holes) or printed pegs (5 mm) pressed into the links: no hardware, hard to take apart
pivots = "screws"; // [screws, printed pegs]
// radius of the rounded edges and corners (mm; 0 = sharp; thin walls round by at most half their thickness)
round_r = 2; // [0:0.5:6]
// clamp: snap = the arm clicks under the lip (a short lip only allows a shallow hook); snap + screw = two printed thumb screws also press up into the step; bolts = the front stays smooth: two printed screws go into tunnels on the back of the arm from the step side, their heads hook under the lip (turn them out to reach deeper)
clip = "snap"; // [snap, snap + screw, bolts]
// thumb screw size (it has to fit into the step's depth)
clamp_screw = "M6"; // [M6, M8, M10]

/* [Emblem] */
// raised design centred on the front face that hangs down the lip: none, text and icon, or your own STL file
emblem = "none"; // [none, text and icon, stl, svg]
// text (empty = the icon alone, centred)
emblem_text = "WATER";
// text size (pt; 0 = as large as the face allows)
emblem_pt = 0; // [0:1:200]
// font
emblem_font = "sans bold"; // [serif, serif bold, sans, sans bold, book serif bold, round sans bold]
// icon beside the text: none, left or right
emblem_icon_side = "left"; // [none, left, right]
// the icon (category/name)
emblem_icon = "household/water"; // [none, tools/wrench, tools/hammer, tools/screwdriver, tools/pliers, tools/hammer-wrench, tools/tools, tools/toolbox, tools/hand-saw, tools/saw-blade, tools/axe, tools/tape-measure, tools/ruler, tools/ruler-square-compass, tools/knife, diy/brush, diy/format-paint, diy/spray, diy/pencil, diy/scissors-cutting, diy/paperclip, diy/pin, diy/magnet, diy/shovel, diy/bucket, diy/layers, diy/shape, diy/flower, diy/sprout, electronics/chip, electronics/memory, electronics/integrated-circuit-chip, electronics/resistor, electronics/fuse, electronics/led-on, electronics/led-strip-variant, electronics/electric-switch, electronics/battery, electronics/battery-charging, electronics/power-plug, electronics/lightning-bolt, electronics/sine-wave, electronics/soldering-iron, electronics/cable-data, electronics/sd, electronics/micro-sd, electronics/antenna, electronics/wifi, electronics/bluetooth, electronics/fan, electronics/speaker, electronics/thermometer, electronics/gauge, arduino/developer-board, arduino/expansion-card, arduino/led-outline, arduino/usb, arduino/usb-port, 3dprint/printer-3d, 3dprint/printer-3d-nozzle, 3dprint/cube-outline, 3dprint/cube, 3dprint/layers-triple, 3dprint/hexagon-multiple, screws/screw-flat-top, screws/screw-round-top, screws/screw-lag, screws/screw-machine-flat-top, screws/screw-machine-round-top, screws/bolt, screws/nut, screws/nail, general/home, general/tag, general/star, general/heart, general/flag, general/key, general/lock, general/lightbulb, general/gift, general/map-marker, general/clock, general/timer, general/book-open-variant, general/camera, general/headphones, general/glasses, general/paw, general/archive, general/package-variant-closed, general/grid, general/dots-grid, general/puzzle, general/music-note, general/gamepad-variant, household/silverware-fork-knife, household/coffee, household/cup, household/pot-steam, household/spray-bottle, household/broom, household/bucket-outline, household/washing-machine, household/tshirt-crew, household/toothbrush, household/pill, household/bandage, household/medical-bag, household/needle, household/water, household/candle, household/lamp, household/lightbulb-on, household/bottle-tonic, screws/washer]
// your STL file (stl mode): drawn in XY, centred on the origin, raised along +Z; it is scaled to the face's height
emblem_stl = "";
// your SVG file (svg mode): scaled to the face's height and centred
emblem_svg = "";
// height of the raised design (mm)
emblem_relief = 1; // [0.4:0.1:4]

/* [Preview] */
// how far folded: 0 = open (bottle in), 1 = folded into the base (the studio page plays it)
fold = 0; // [0:0.01:1]
// grey stand-ins for the fridge and a bottle (preview only, never exported)
ghosts = "fridge and bottle"; // [none, fridge, fridge and bottle]

/* [Hidden] */
$fn = 40;
probe = 0;   // 1 = plate pressed onto the lip with the hook level with the face edge (snap deflection check)
all = !is_undef($all_parts) && $all_parts;                     // the tools list every optional part
t = wall; pt = t; ta = t;                                      // plate thickness = plate top; snap arm thickness = its front face
D = tray_d - 1;                                                // plate depth (1 mm short of the back wall)
ft = 3;                                                        // cradle floor thickness
g = 0.5;                                                       // gap between moving parts side by side
pw = 5; ct = 6;                                                // cradle side wall, cheek thickness
pegs = pivots == "printed pegs";
pe = pegs ? 5 : pin_d;                                         // pivot diameter (printed pegs need 5 mm to be strong enough)
pin_tap = pegs ? pin_peg_hole_d(pe) : pin_hole_d(pin_d, "tap"); // the peg is pressed / the screw taps into this hole
pin_clr = pin_hole_d(pe, "turn");                              // and turns in this one
lw = max(link_w, pe + 4);                                      // at least 2 mm of link round the pin
r = lw/2;                                                      // link end radius
// X layout from the middle out: cup, side wall, lower link, upper link, cheek. The two links of a pair turn in
// planes side by side: on the way over the top they pass each other (the parallelogram's dead point)
ci = bottle_d/2 + 4;                                           // (the cradle screw heads sit inside the cup)
x_lo = ci + pw + g;                                            // inner face of a lower link
x_up = x_lo + link_t + g;                                      // inner face of an upper link
x_cheek = x_up + link_t + g;                                   // inner face of a cheek
x_out = x_cheek + ct;                                          // outer face of a cheek
W = max(tray_w, 2*(x_out + (pegs ? 1.6 + 1 : pe + 1.5)));                       // plate width (raised to hold the cradle; outside the cheeks only room for the pivot screw heads)
// the bottle leans on C; its back bottom edge stands on the floor (top at Zf); solve the lean phi so the mouth is under the spout
function bisect(fn, lo, hi, n=40) = n == 0 ? (lo + hi)/2 : let(m = (lo + hi)/2)
  (fn(m) > 0) == (fn(lo) > 0) ? bisect(fn, m, hi, n - 1) : bisect(fn, lo, m, n - 1);
// gf can dip below 0 and rise again: take the first 1° step where it turns negative, then refine in that step
function phi_for(dr) = let(gf = function(p) ta + (pt + dr)*tan(p) + bottle_d/2*cos(p) - bottle_h*sin(p) + spout_y,
                           p0 = [for (p=[1:1:70]) if (gf(p) <= 0) p][0])
  is_undef(p0) ? 70 : bisect(gf, p0 - 1, p0);
function top_for(dr) = let(p = phi_for(dr)) -dr + bottle_d/2*sin(p) + bottle_h*cos(p);   // height of the bottle top
target = spout_h - spout_gap;
dr_auto = top_for(5) <= target ? 5 : bisect(function(d) top_for(d) - target, 5, 400);
Dr = drop > 0 ? drop : dr_auto;                                // floor top below the drip tray
phi = phi_for(Dr);                                             // bottle lean from vertical
Yk = ta + (pt + Dr)*tan(phi);                                  // back bottom edge of the bottle (on the floor)
top_z = top_for(Dr);
front_y = Yk + bottle_d*cos(phi);                              // front bottom edge
th = tray_angle < 0 ? phi : tray_angle;                        // tray tilt when open, rising to the front
// The cradle is a frame (two side walls on the link pins + a cross bar) and a tray hinged to it at the front. The
// links keep the frame level all the way; the tray hangs from its hinge and tips back until its front lip block meets
// the cross bar at th (open), and lies flat when the folded cradle rests on the plate (the plate pushes it level).
// Cradle frame: origin at the lower link pin Q2, hinge H at [yH, 0]. Tray frame: origin at the hinge pin, u forward
// along the floor, floor top at v = -vh; the lip block spans u = -4..4 round the pin.
vh = 4;                                                        // hinge pin above the tray's floor top
lip_top = max(tray_lip, vh + 4);                               // front lip height above the floor (holds the hinge pin)
seat_h = 8;                                                    // wedge in front of the bottle's back edge (tray flatter than the bottle)
uK = -6 - bottle_d*cos(phi - th);                              // bottle's back bottom edge on the tray (2 mm in front of the lip)
u0_full = uK - 3;                                              // tray's back end, the whole bottle bottom on it
R = function(p, an) [p[0]*cos(an) - p[1]*sin(an), p[0]*sin(an) + p[1]*cos(an)];   // rotate a 2D point
dK = R([uK, -vh], th);                                         // back edge from the hinge, open
// pivots on the cheeks: the lower link rests on the plate's front edge C = [ta, pt] when open
P2z = pt + 0.5 + vh + ft;                                      // folded, the flat tray and the frame clear the plate by 0.5
rt = max(0, min(round_r, min(t, ft)/2 - 0.05));               // rounding of the thin walls (plate, arm, tray floor, lip block)
Fc = R([4 - rt, -vh - ft + rt], th);                           // centre of the lip block's rounded front bottom corner at th
Fs = Fc + [rt, 0];                                             // its foremost point: the stop touches it here
q2z = -Dr - dK[1];                                             // open lower pin height: puts the bottle's back edge at -Dr
// folded, the cradle reaches from its open position back by L*(1 + cos(a)); the automatic angle puts its front 1 mm
// behind the plate's front edge, or, when the cradle is longer than the plate, its back 1 mm in front of the back wall
// a tray longer than the plate is cut at the back so it folds into the recess (the bottle's back edge then rests on the
// tray's cut end and leans on the plate edge); at least 30 mm of floor stays
u0 = min(-30, max(u0_full, Fs[0] + 5.05 - (D + ta - 2)));
fold_span = Fs[0] + 5.05 - u0;                                 // folded cradle length: cross bar front to tray back
fold_front_aim = max(ta - 1, -D + 1 + fold_span);
a_auto = 2*atan((P2z - q2z)/(Yk - dK[0] + Fs[0] + 5.05 - fold_front_aim));
a = deploy_angle > 0 ? deploy_angle : min(65, max(15, a_auto));
// pin spacing in a pair (vertical): the screw that crosses the other link's plane must miss that link when open
s = plink_spacing(r, pe, a);
P1z = P2z + s;
// pivot Y: the open lower link touches C's rounded corner (centre [ta - rt, pt - rt], radius rt)
py = ta - rt - ((P2z - pt + rt)*cos(a) - (r + rt + 0.05))/sin(a);
L = plink_len(P2z - q2z, a);                                   // link length
open_q2 = plink_end([py, P2z], L, -a);                         // lower cradle pin, open
fold_q2 = plink_end([py, P2z], L, 180);                        // and folded
yH = Yk - open_q2[0] - dK[0];                                  // hinge, forward of the lower pin
yc0 = yH + Fs[0] + 0.05; yc1 = yc0 + 5;                        // cross bar (stop) in front of the lip block
zb = -vh - ft;                                                 // frame and flat tray bottom
rb = max(0, min(round_r, 2.4, Fc[1] - zb - 0.1, -1 - Fc[1] - 0.1));   // cross bar rounding: the lip lands on its flat back face
H_fold = P2z + max(s + r, -vh + lip_top);                      // folded cradle top above the drip tray
Hb = ceil((H_fold + 0.5)*2)/2;                                         // base slab height: the folded cradle sits 0.5 below its top
rs = max(0, min(round_r, Hb/2 - 0.05));                         // rounding of the slab beside the pocket
acc_d = pe*2 + 1.5;                                         // bore from the slab's side to the pivot screw heads
ang = plink_angle(-a, 180 + a, fold);                          // link angle about the cheek pivots
q2 = plink_end([py, P2z], L, ang);                             // lower cradle pin
tt = th*(1 - fold);                                            // tray tilt (shown flattening evenly while it folds)
// motion tags for the studio page's animation (from this pose to fully folded): links turn about their pivots,
// the cradle swings round with the lower pin without turning, the tray as well and turns flat about its hinge
sw = 180 + a;
orb = plink_orbit_tag([py, P2z], sw, q2);
tray_mo = [orb, plink_turn_tag([q2[0] + yH, q2[1]], -th)];
configurator = [["animate", "fold"], ["upload", "emblem_stl", "mid", "mid", "min"], ["upload", "emblem_svg", "svg", "", ""]];   // file button: centred, raised along +Z
// links: id, side, inner face x, pivot height, label
LINKS = [["link_lower_left", -1, x_lo, P2z, "Lower link, left"], ["link_lower_right", 1, x_lo, P2z, "Lower link, right"],
         ["link_upper_left", -1, x_up, P1z, "Upper link, left"], ["link_upper_right", 1, x_up, P1z, "Upper link, right"]];
screw_l = function(n) pin_screw_len(n);                            // stock length (even mm) that stays inside: n = flush length
// pegs: [length, countersunk] each pair; heads where the screw heads were, pressed through the whole link / 9.5 mm into the tray
PEGS = [[ct + g + link_t, false], [ct + 2*g + 2*link_t, false], [pw + g + link_t - pe*0.55, true], [pw + 2*g + 2*link_t - pe*0.55, true], [pw + g + 9.5 - pe*0.55, true]];   // countersunk: the head sits in the wall
// pivot screws: [length, mm of thread in the part it taps into, what]; each ends 0.5 mm short of that part's far face
SCREWS = [[screw_l(ct + g + link_t - 0.5), ct + g, "cheek -> upper link"], [screw_l(ct + 2*g + 2*link_t - 0.5), ct + 2*g + link_t, "cheek -> lower link"],
          [screw_l(pw + g + link_t - 0.5), pw + g, "cradle -> lower link"], [screw_l(pw + 2*g + 2*link_t - 0.5), pw + g*2 + link_t, "cradle -> upper link"],
          [screw_l(pw + g + 9.5), pw + g, "cradle -> tray hinge, countersunk"]];
short_thread = [for (k=SCREWS) if (k[0] - k[1] < 3 - 0.01) k[2]];
screws = pegs ? str("10 printed ", pe, " mm pegs (the pegs part), pressed into the links and the tray; no screws")
  : str("M", pin_d, " screws, 2 each: ", [for (k=SCREWS) str(k[0], " (", k[2], ")")]);
fold_front = fold_q2[0] + yc1;                                 // folded cradle front (Y)
fold_back = fold_q2[0] + min(yH + u0, -r);
tray_back_y = open_q2[0] + yH + R([u0, -vh + seat_h], th)[0];  // open, the tray's back end stays in front of the fridge
// snap arm: a cantilever from the plate down the front face; bend it 2% at most. Its length is the lip height,
// so a short lip leaves only a shallow hook: bolts (screws through the arm, nothing bends) work for any lip
La = lip_h + pt;
sc_d = thread_d(clamp_screw);
// bolts: a threaded tunnel block behind the arm, tl long; the screw goes in from the step side and its head is the hook.
// The block is rigid, so the plate goes on tilted (back raised): the block clears the lip's underside by bc, enough to
// turn a lip_h block in jaws that reach tl behind it (sqrt(tl^2 + lip_h^2) - lip_h)
tl = min(14, step_d - 6.5);                                    // tunnel length; the head (6 mm) ends 0.5 short of the step's back
brb = sc_d/2 + 2.5;                                            // half height of the tunnel block
bc = sqrt(tl*tl + lip_h*lip_h) - lip_h + 0.5;                  // block top below the lip's underside
bhd = 2*max(sc_d + 2, bc + brb - 0.5);                         // head: at least the knob size, and reaching up to the lip
bz = -lip_h - max(bc + brb, bhd/2 + 0.5);                      // bolt axis: block clears the lip by bc, the head's top by 0.5
bolts = clip == "bolts" && tl >= 6 - 0.01 && bz - bhd/2 >= -lip_h - step_h + 0.5 - 0.01;
hook_t0 = bolts ? bc + brb + max(brb, bhd/2) + 2 : clip == "snap" ? 3 : 8;
hook_t = bolts ? hook_t0 : min(hook_t0, step_h - 1);
hook_d0 = bolts ? 0 : step_d - 0.5;
hook_d = bolts ? 0 : min(hook_d0, 0.02*La*La/(1.5*t));
strain = 1.5*t*hook_d/(La*La)*100;
screw_ok = bolts || (clip == "snap + screw" && hook_d >= sc_d + 1.5 - 0.01 && hook_t >= 6 - 0.01);
sc_x = W/2 - 12;                                               // thumb screws near both ends
knob_d = bolts ? bhd : min(sc_d*2 + 4, 2*(step_d - hook_d/2) - 1);          // the knob stays in front of the step's back wall
bed = 250;                                                     // printer bed: the plate prints on its side, W tall
// bottle top must not hit the opening's top edge (front surface where it passes Y = 0)
tf = (front_y)/sin(phi);                                       // distance up the bottle's front surface to Y = 0
z_at_opening = -Dr + bottle_d*sin(phi) + tf*cos(phi);
// emblem on the snap arm's front face (y = ta): a window between the hook's bottom and the plate top, kept low
// enough that the leaning bottle clears the raised design
em_z0 = -lip_h - hook_t + 3;
em_z1 = pt - max(3, (emblem_relief + 1)/tan(max(phi, 5)));
em_w = W - 2*(round_r + 6);
em_h = em_z1 - em_z0;
em_font = font_for(emblem_font);
em_side = emblem_icon == "none" ? "none" : len(emblem_text) == 0 ? "left" : emblem_icon_side;
em_pt = label_fit_pt(emblem_text, emblem_pt > 0 ? emblem_pt : 1000, em_font, em_side, em_w, em_h);
em_pw = min(em_w, label_auto_w(emblem_text, em_pt, em_font, em_side)); em_ph = label_h(em_pt);   // virtual label plate
has_em_text = emblem == "text and icon" && em_h > 5 && (len(emblem_text) > 0 || em_side != "none");
has_em_stl = emblem == "stl" && emblem_stl != "" && em_h > 5;
has_em_svg = emblem == "svg" && emblem_svg != "" && em_h > 5;
has_em = has_em_text || has_em_stl || has_em_svg;
em_pieces = has_em_stl || has_em_svg ? 1 : label_text_pieces(emblem_text) + (em_side != "none" ? icon_pieces(emblem_icon) : 0);
notes = concat(
  W > tray_w + 0.01 ? [str("plate widened from ", tray_w, " to ", W, " mm to hold the cradle")] : [],
  hook_d < hook_d0 - 0.01 ? [str("hook depth reduced from ", hook_d0, " to ", round(hook_d*10)/10, " mm: the ", La, " mm snap arm would bend more than 2%",
    "; for the full depth use clip = bolts")] : [],
  clip == "bolts" && !bolts ? [str("bolts left out (snap hook instead): a ", clamp_screw, " needs a step 12.5 mm deep and ", ceil(bc + brb + bhd/2 + 0.5), " mm high (step ", step_d, " x ", step_h, ")")] : [],
  hook_t < hook_t0 - 0.01 ? [str("hook thickness reduced to ", hook_t, " mm to fit the ", step_h, " mm step")] : [],
  clip == "snap + screw" && !screw_ok ? [str("thumb screws left out: a ", clamp_screw, " needs a step ", sc_d + 2, " mm deep and 7 mm high (step ", step_d, " x ", step_h, ")")] : [],
  phi >= 69.9 ? ["the bottle cannot lean far enough to reach the spout: move the spout setting or lower the cradle"] : [],
  top_z > spout_h + 0.01 ? [str("the bottle top (", round(top_z), " mm) is above the spout tip (", spout_h, "): set drop to ", ceil(dr_auto), " or more")] : [],
  tf < bottle_h && z_at_opening > opening_h ? [str("the bottle would hit the top edge of the opening (", round(z_at_opening), " mm > ", opening_h, ")")] : [],
  fold_back < -D - 0.01 ? [str("folded, the cradle reaches ", round(-fold_back), " mm back: deeper than the ", D, " mm plate (lower deploy_angle or drop)")] : [],
  th > phi + 1 ? [str("the tray (", round(th), "°) is tilted more than the bottle leans (", round(phi), "°): the bottle stands on its front edge")] : [],
  emblem == "stl" && emblem_stl == "" ? ["emblem stl needs a file in emblem_stl: no emblem drawn"] : [],
  emblem == "svg" && emblem_svg == "" ? ["emblem svg needs a file in emblem_svg: no emblem drawn"] : [],
  emblem != "none" && em_h <= 5 ? ["the front face is too short for an emblem: left out"] : [],
  tray_back_y < ta + 0.5 + (has_em ? emblem_relief : 0) ? [str("the open tray's back end reaches the fridge's front face: tilt it less")] : [],
  tray_lip > 0 && lip_top > tray_lip + 0.01 ? [str("front lip raised from ", tray_lip, " to ", lip_top, " mm to hold the hinge pin")] : [],
  !pegs && len(short_thread) > 0 ? [str("pivot screws with under 3 mm of thread in the part: ", short_thread, ": use thicker links or a wider pin_d")] : [],
  lw > link_w + 0.01 ? [str("links widened from ", link_w, " to ", lw, " mm: 2 mm round the ", pe, " mm pin")] : [],
  u0 > u0_full + 0.01 ? [str("tray cut ", round(u0 - u0_full), " mm short at the back to fold into the ", tray_d, " mm recess: the bottle's back edge overhangs it")] : [],
  fold_front > ta + 0.01 ? [str("folded, the cradle sticks out ", round(fold_front - ta), " mm in front of the plate", fold_span > D + ta - 2 + 0.01 ? str(": the tray for a ", bottle_d, " mm bottle is ", round(fold_span), " mm long, the recess ", tray_d, " mm deep") : "")] : [],
  W > bed + 0.01 ? [str("the plate prints on its side ", W, " mm tall: more than a ", bed, " mm printer")] : []);
for (n=notes) echo(str("WARNING: ", n));

// the snap arm bends when it clips on: base on its side, layers along the arm. Bolts bend nothing: smooth front face down,
// threads upright, no supports. Only when that face is flat: an emblem stands out of it, and so do the pivot bosses when py lies far forward
base_down = bolts && !has_em && py + r + 1.5 <= ta + 0.01;
base_print = base_down ? "print=x-90" : "print=y90";
// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
parts = concat([
  ["plate", "Base", str("PETG, printed ", base_down ? "on its front face" : "on its side (the snap arm bends along the layers)", "; the cradle folds into its pocket"), [0,0,0], COL_FIXTURE, base_print, "mat=PETG", "plate=base"],
  if (has_em || all) ["emblem", "Emblem", "PETG; raised on the base's front face (2nd colour, or the same as the base)", [0,12,0], COL_INK, base_print, "mat=PETG", "plate=base", str("pieces=", max(1, em_pieces))],
  ["cradle", "Cradle frame", "PETG; side walls on the link pins, cross bar = the tray's stop", [0,40,0], COL_BRASS, "mat=PETG", orb],
  ["tray", "Tray", str("PETG, printed flat; the bottle stands on it; ", pegs ? "2 countersunk printed pegs" : str("2 M", pin_d, " x ", SCREWS[4][0], " countersunk screws"), " as hinge pins"), [0,60,10], COL_GOLD, str("print=x", -round(tt*10)/10), "mat=PETG", tray_mo[0], tray_mo[1]],
  for (k=LINKS) [k[0], k[4], pegs ? "PETG; the pegs press into both holes" : str("PETG; the M", pin_d, " screws tap into both holes"), [k[1]*12, 20, 0], COL_SILVER, "print=y90", "mat=PETG", plink_turn_tag([py, k[3]], sw)]],
  pegs ? [] : [for (i=[0:4]) let(k = SCREWS[i]) [str("hw_screws", i + 1),   // bought: in the BOM, not drawn
    str("M", pin_d, " x ", k[0], i >= 2 ? " countersunk" : " pan head", " screw (", k[2], ")"), "", [0, 0, 0], "pieces=2"]],
  pegs || all ? [["pegs", "Pivot pegs", str("PETG, 10 printed ", pe, " mm pegs standing on their heads; push them in through the side slots / from inside the cradle"), [0,-20,0], COL_SILVER, "pieces=10", "mat=PETG"]] : [],
  screw_ok || all ? [["screws", "Thumb screws", bolts ? str("PETG, 2 printed ", clamp_screw, " screws into the tunnels behind the arm; the heads hook under the lip") : str("PETG, 2 printed ", clamp_screw, " screws pressing up into the step"),
    [0,0,-20], COL_GREY, "pieces=2", "mat=PETG", if (bolts) "print=x90"]] : []);
checks = [];
report = concat([["plate", str(W, " x ", D, " mm")], ["cradle drop", str(round(Dr*10)/10, " mm below the drip tray")],
  ["link length", round(L*10)/10], ["deploy angle", str(round(a*10)/10, "°")], ["bottle lean", str(round(phi*10)/10, "°")], ["bottle top", str(round(top_z), " mm (spout ", spout_h, ")")],
  ["tray tilt", str(round(th*10)/10, "° open, flat folded")], ["base height", str(Hb, " mm (cradle folded inside)")], bolts ? ["bolt head reach", str(tl + 6, " to ", min(step_d - 0.5, 2*tl), " mm into the step (screwed in / out)")] : ["hook depth", round(hook_d*10)/10], ["snap strain %", round(strain*100)/100], ["thumb screws", screw_ok ? 2 : 0], ["emblem", has_em_stl || has_em_svg ? str(emblem, ", ", round(em_h), " mm high") : has_em_text ? str(round(em_pt), " pt, ", round(em_pw), " x ", round(em_ph), " mm") : "none"], ["pivot screws", screws]],
  [for (n=notes) ["note", n]]);
// one print colour for all moving parts: the preview colours only tell them apart, and the parts then share a plate
print_settings = [
  ["plate", "wall_loops=4", "sparse_infill_density=15%"],         // 4 walls fill the 3 mm floor, arm and hook; the thick sides stay light
  for (sg=[-1, 1]) ["plate", "modify", [sg < 0 ? -x_out : x_cheek, py - acc_d, P2z - acc_d], [ct, 2*acc_d, s + 2*acc_d], "wall_loops=6", "sparse_infill_density=100%"],   // cheeks: the pivots carry the bottle
  if (!base_down) ["plate", "brim_type=outer_only", "brim_width=5"],                                         // W tall on a slim edge
  if (!base_down) ["plate", "enforce", [-x_cheek - 2, -D - 1, pt], [4, D + ta + 2, Hb + 2 - pt]],            // the upper side hangs over the pocket; bores and slots stay free
  if (bolts && !base_down) for (sg=[-1, 1]) ["plate", "enforce", [sg*sc_x + brb - 2, -tl - 1, bz - brb - 1], [4, tl + 1, 2*brb + 2]],   // tunnel blocks stand out of the arm
  if (has_em || all) ["emblem", str("color=", COL_FIXTURE), "wall_loops=2"],                              // base colour: a 2nd one changes filament in every layer the emblem spans
  ["cradle", str("color=", COL_GOLD), "wall_loops=6"],            // 5 mm side walls and stop bar: solid
  ["tray", str("color=", COL_GOLD), "wall_loops=5", "top_shell_layers=8", "bottom_shell_layers=8"],   // 3 mm floor hangs from its front edge: solid; 5 walls round the hinge threads
  ["link_*", str("color=", COL_GOLD), "wall_loops=6"],            // solid round the tapped pivot holes
  if (pegs || all) ["pegs", str("color=", COL_GOLD), "wall_loops=6", "brim_type=outer_only", "brim_width=3"],          // slim and upright, sheared across the layers: solid
  if (screw_ok || all) ["screws", str("color=", COL_GOLD), "wall_loops=6", "sparse_infill_density=40%"]                    // thread cores solid, upright
];

// ---------- 2D profiles (Y, Z) ----------
module plate_2d() {
  translate([-D, 0]) square([D + ta, pt]);                         // plate on the drip tray
  translate([0, -lip_h - hook_t]) square([ta, lip_h + hook_t + pt]);   // snap arm down the front face
  c = min(hook_d, hook_t)*0.6;                                     // lead-in: slides down the face when clipping on
  if (hook_d > 0.01) polygon([[0.01, -lip_h - 0.2], [-hook_d, -lip_h - 0.2], [-hook_d, -lip_h - hook_t + c], [-hook_d + c, -lip_h - hook_t], [0.01, -lip_h - hook_t]]);
}
module side_2d() hull() {                                          // slab beside the pocket; carries both pivots
  for (z=[P1z, P2z]) translate([py, z]) circle(r=r + 1.5);
  translate([-D, 0]) square([D + ta, Hb]);
}
module link_2d() plink_link_2d(L, r, pin_tap);                    // pin to pin along +X; both holes tapped by the screws
module wall_2d() hull() {                                          // frame side wall: both link pins, the hinge, the stop bar
  translate([0, s]) circle(r=r); circle(r=r);
  translate([yH, 0]) circle(r=r);
  translate([min(0, yH) - r, zb]) square([max(yc1, yH + r) - min(0, yH) + r, 1]);   // flat bottom (prints on it)
  translate([yc0, zb]) square([yc1 - yc0, -1 - zb]);
}// drain slot seen from above: narrow in Y, pointed along X (prints as a self-supporting hole on the plate's side)
module slot_2d() { polygon([[-7, 0], [-5.5, -1.5], [5.5, -1.5], [7, 0], [5.5, 1.5], [-5.5, 1.5]]); }

// ---------- solids ----------
module yz(x0, w) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(w) children();   // 2D (Y, Z) -> slab from x0, w wide
module yzr(x0, w, r2d, r=round_r) translate([x0, 0, 0]) rotate([90, 0, 90]) rounded_extrude(w, r, r2d) children();   // same, every edge rounded
module plate() difference() {
  union() {
    yz(-x_cheek - round_r - 0.1, 2*(x_cheek + round_r + 0.1)) round_2d(rt) plate_2d();   // pocket floor + arm; ends hidden in the sides
    for (sg=[-1, 1]) yzr(sg < 0 ? -W/2 : x_cheek, W/2 - x_cheek, 0)   // sides of the pocket, rounded all round
      round_2d(rt) union() { plate_2d(); round_2d(rs) side_2d(); }
    if (bolts) for (sg=[-1, 1]) yzr(sg*sc_x - brb, 2*brb, rt)   // tunnel blocks behind the arm (the front stays smooth)
      round_2d(rt) translate([-tl, bz - brb]) square([tl + ta/2, 2*brb]);
  }
  for (sg=[-1, 1]) for (z=[P1z, P2z]) translate([sg < 0 ? -x_out - 1 : x_cheek - 1, py, z]) rotate([0, 90, 0]) cylinder(d=pin_clr, h=ct + 2);
  // access bores from the side faces to the pivot screw heads at the cheeks' outer faces
  for (sg=[-1, 1]) hull() for (z=[P1z, P2z]) translate([sg < 0 ? -W/2 - 1 : x_out, py, z]) rotate([0, 90, 0]) cylinder(d=acc_d, h=W/2 - x_out + 1);   // one slot: two bores would touch
  // drain slots through the pocket floor and the slab, clear of the cheeks and the screw bores
  for (x=[-W/2 + 14:18:W/2 - 14], y=[-D + 7:8:-6])
    if (abs(x) + 7 < x_cheek - 2 || (abs(x) - 7 > x_out + 2 && abs(y - py) > acc_d/2 + 3))
      translate([x, y, -1]) linear_extrude(Hb + 2) slot_2d();
  if (screw_ok && !bolts) for (sg=[-1, 1]) translate([sg*sc_x, -hook_d/2, -lip_h - hook_t - 0.2]) thread_cutter(clamp_screw, hook_t + 0.4);
  if (bolts) for (sg=[-1, 1]) translate([sg*sc_x, -tl, bz]) rotate([-90, 0, 0]) thread_cutter(clamp_screw, tl + ta - 2);   // blind: 1.3 mm front skin
}
module link() rotate([90, 0, 90]) rounded_extrude(link_t, round_r, 0) link_2d();   // in the YZ plane from x = 0, along +Y
module cradle() difference() {                                     // frame; origin at the lower pin
  union() {
    for (sg=[-1, 1]) yzr(sg < 0 ? -ci - pw : ci, pw, min(round_r, 2.4)) wall_2d();
    yz(-ci - 0.01, 2*ci + 0.02) round_2d(rb) translate([yc0, zb]) square([yc1 - yc0, -1 - zb]);   // cross bar: the tray's stop
  }
  for (sg=[-1, 1]) for (z=[0, s]) translate([sg < 0 ? -ci - pw - 1 : ci - 1, 0, z]) rotate([0, 90, 0]) cylinder(d=pin_clr, h=pw + 2);   // screws from inside the cup
  for (sg=[-1, 1]) for (z=[0, s]) translate([sg*ci, 0, z]) rotate([0, sg*90, 0])   // countersunk: the heads stay clear of the tray
    pin_csk_cutter(pe);
  for (sg=[-1, 1]) translate([0, yH, 0]) rotate([0, sg*90, 0]) {                          // hinge: countersunk screw from outside
    cylinder(d=pin_clr, h=ci + pw + 1);
    translate([0, 0, ci + pw - pe*0.55]) cylinder(d1=pin_clr, d2=pe*2 + 0.4, h=pe*0.55 + 0.01);
  }
}
module tray() difference() {                                       // tray frame: origin at the hinge pin
  tw = ci - g;                                                     // half width (side walls of the frame either side)
  yzr(-tw, 2*tw, rt, rt) {                                         // ends round less: the hinge screws tap in there
    translate([u0, -vh - ft]) square([4 - u0, ft]);                                       // floor
    translate([-4, -vh - ft]) square([8, ft + lip_top]);                                  // front lip, holds the hinge pin
    // wedge in front of the bottle's back edge when the tray is flatter than the bottle: its bottom rests on it
    if (phi - th > 1) translate([0, -vh - 0.01]) intersection() {   // a near-upright bottle makes a long wedge: end it at the lip
      polygon([[uK, 0], [uK + seat_h/tan(phi - th), seat_h], [uK + seat_h/tan(phi - th) + seat_h, 0]]);
      translate([u0, 0]) square([-4 - u0, seat_h]);
    }
  }
  for (sg=[-1, 1]) translate([0, 0, 0]) rotate([0, sg*90, 0]) translate([0, 0, tw - 10]) cylinder(d=pin_tap, h=11);   // hinge holes (tapped)
  for (u=[u0 + 6:10:-10], x=[-tw + 8:12:tw - 8]) translate([x, u, -vh - ft - 1]) cylinder(d=5, h=ft + 2);   // drain holes
}
module screw(len=hook_t + 1.2) {                                   // knob below, tip up against the step ceiling
  thread_knob(d=knob_d, h=6, style="knurl");
  translate([0, 0, 6 - 0.01]) thread_rod(clamp_screw, len);
}

module peg(len, cs) pin_peg(pe, len, cs);                         // head down: flat, or countersunk to match the cradle's hinge holes
module screw_ref(len, cs) {                                        // bought screw (BOM): head below z = 0, shank up; thinner than the hole
  if (cs) cylinder(d1=pin_d*2 - 0.4, d2=pin_d - 0.3, h=pin_d*0.55, $fn=24); else translate([0, 0, -2]) cylinder(d=pin_d*1.8, h=2, $fn=24);
  cylinder(d=pin_d - 0.3, h=len, $fn=16);
}
module emblem() multmatrix([[-1, 0, 0, 0], [0, 0, 1, ta - 0.01], [0, 1, 0, 0], [0, 0, 0, 1]]) {   // 2D (x, z) on the front face, raised to +Y
  if (has_em_stl) translate([0, (em_z0 + em_z1)/2, 0.01]) resize([0, em_h, emblem_relief], auto=[true, false, false]) import(emblem_stl);
  // SVG: resize, not the file's own units (desktop and browser OpenSCAD read SVG sizes differently)
  else if (has_em_svg) translate([0, (em_z0 + em_z1)/2, 0]) linear_extrude(emblem_relief + 0.01)
    resize([0, em_h], auto=[true, false]) import(emblem_svg, center=true);
  else if (has_em_text) translate([0, em_z0 + (em_h - em_ph)/2, 0]) linear_extrude(emblem_relief + 0.01) {
    label_text_2d(emblem_text, em_pw, em_ph, em_pt, em_font, em_side);
    if (em_side != "none") label_icon_2d(emblem_icon, em_pw, em_ph, em_pt, em_side, emblem_text);
  }
}

// ---------- ghosts (preview only) ----------
module ghosts() {
  %union() {                                                       // fridge: lip, step, lower face, recess back wall, spout
    yz(-W/2 - 60, W + 120) polygon([[0, 0], [0, -lip_h], [-step_d, -lip_h], [-step_d, -lip_h - step_h], [0, -lip_h - step_h - 45],
      [0, -lip_h - step_h - 160], [-tray_d - 30, -lip_h - step_h - 160], [-tray_d - 30, opening_h + 30], [-tray_d, opening_h + 30],
      [-tray_d, -6], [-1, -6], [-1, 0]]);
    translate([0, -spout_y, spout_h]) cylinder(d=24, h=25);
    translate([-W/2 - 60, -20, opening_h]) cube([W + 120, 20, 25]);   // top edge of the opening
  }
  if (ghosts == "fridge and bottle" && fold == 0)                 // bottle on its back edge, leaning on the plate's front edge
    %translate([0, Yk, -Dr]) rotate([phi, 0, 0]) translate([0, bottle_d/2, 0]) cylinder(d=bottle_d, h=bottle_h, $fn=48);
}

// ---------- assembly ----------
if (probe == 1) intersection() {                                 // overlap depth in Y = how far the snap arm bends
  translate([0, 0, hook_t + 0.2]) plate();
  yz(-W/2, W) translate([-step_d - 5, -lip_h]) square([step_d + 5, lip_h]);   // the lip's 40 mm face block
} else {
pick("plate") plate();
if (has_em) pick("emblem") emblem();
pick("cradle") translate([0, q2[0], q2[1]]) cradle();
pick("tray") translate([0, q2[0] + yH, q2[1]]) rotate([tt, 0, 0]) tray();
for (k=LINKS) pick(k[0]) translate([k[1] < 0 ? -k[2] - link_t : k[2], py, k[3]]) rotate([ang, 0, 0]) link();
// bought pivot screws in place (BOM rows hw_screws1..5): cheek -> upper / lower link, cradle -> lower / upper link, hinge
if (!pegs) for (sg=[-1, 1]) {
  for (i=[0, 1]) pick(str("hw_screws", i + 1)) translate([sg*x_out, py, i == 0 ? P1z : P2z]) rotate([0, -sg*90, 0]) screw_ref(SCREWS[i][0], false);
  for (i=[2, 3]) pick(str("hw_screws", i + 1)) translate([sg*ci, q2[0], q2[1] + (i == 2 ? 0 : s)]) rotate([0, sg*90, 0]) screw_ref(SCREWS[i][0], true);
  pick("hw_screws5") translate([sg*(ci + pw), q2[0] + yH, q2[1]]) rotate([0, -sg*90, 0]) screw_ref(SCREWS[4][0], true);
}
if (pegs || (all && part == "pegs")) pick("pegs") translate([-45, -D - 15, 0])   // print set behind the plate
  for (i=[0:9]) translate([(i%5)*11 + floor(i/5)*55, 0, 0]) peg(PEGS[i%5][0], PEGS[i%5][1]);
if (screw_ok || (all && part == "screws")) pick("screws") for (sg=[-1, 1])
  if (bolts) translate([sg*sc_x, -tl - 6 - 0.3, bz]) rotate([-90, 0, 0]) screw(tl + ta - 2.8);   // screwed fully in
  else translate([sg*sc_x, -hook_d/2, -lip_h - hook_t - 0.2 - 6 - 0.3]) screw();
if (ghosts != "none" && part == "all" && $preview) ghosts();
}
