// Slide rail for the slide attachment plate: length, screws, closed ends, snap points, stoppers, wall spacers
// The rail has the dovetail of lib/attach.scad's slide track, so the slide plate of any project rides on it.
include <../../lib/core.scad>
use <../../lib/attach.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Rail] */
// rail length (mm); a rail longer than the longest piece is printed in pieces that join end to end
length = 300; // [40:5:3000]
// longest piece your printer takes (mm): longer rails are split into equal pieces with puzzle joints
max_piece = 240; // [60:5:1000]
// left end: open = plates and stoppers slide on here, closed = an end stop that keeps the plate on, tab / socket = puzzle joint to another rail (a tab fits any socket)
end_start = "open"; // [open, closed, tab, socket]
// right end: open = plates and stoppers slide on here, closed = an end stop that keeps the plate on, tab / socket = puzzle joint to another rail (a tab fits any socket)
end_end = "closed"; // [open, closed, tab, socket]
// extra play per side for your printer (mm; + = plates and stoppers slide more easily)
fit = 0; // [-0.2:0.05:0.4]

/* [Screws] */
// screw type (custom = the sizes below)
screw = "wood 4 mm"; // [wood 3.5 mm, wood 4 mm, wood 4.5 mm, M3 countersunk, M4 countersunk, M3 pan head, M4 pan head, #6 wood, #8 wood, custom]
// custom: hole diameter for the screw's shank (mm)
screw_d = 4.5; // [2:0.1:6]
// custom: diameter of the screw head (mm)
screw_head_d = 8.5; // [4:0.1:12]
// custom: head shape (countersunk = flush 90 degree cone, pan = flat head in a counterbore)
screw_head = "countersunk"; // [countersunk, pan]
// custom: height of a pan head (mm)
screw_head_h = 2.6; // [1:0.1:3.5]
// screw holes per piece (0 = automatic from the spacing below)
hole_count = 0; // [0:1:40]
// automatic holes: largest distance between two holes (mm)
hole_spacing = 80; // [20:5:400]
// distance of the first and the last hole from the ends of a piece (mm)
hole_margin = 15; // [6:1:100]

/* [Wall spacers] */
// stand the rail off the wall (mm; 0 = flat on the wall): a spacer behind each screw hole leaves room for cables
spacer_h = 0; // [0:0.5:40]
// diameter of the spacers at the wall (mm)
spacer_d = 14; // [10:0.5:30]

/* [Snap points] */
// number of snap points: the plate clicks in between two spring bumps and a soft push moves it on
detent_count = 0; // [0:1:30]
// distance between snap points (mm; 0 = spread evenly over the rail)
detent_spacing = 0; // [0:5:3000]
// height of the bumps (mm; more = firmer click)
detent_depth = 0.7; // [0.4:0.05:1.2]
// size of the slide plate on the rail (sets where the bumps go): S 30, M 45, L 60 mm long
plate_size = "M"; // [S, M, L]

/* [Stoppers] */
// stoppers: a low jaw beside the rail that clips into a stopper groove in the rail's back
stopper_count = 2; // [0:1:10]
// distance between the stopper grooves along the rail (mm; 0 = no grooves, no stoppers)
stop_pitch = 10; // [0:1:100]
// grooves in a group: after this many comes a gap (0 = no gaps, grooves all along)
stop_group = 0; // [0:1:50]
// length of the gap between two groups (mm, from the last groove of a group to the first of the next)
stop_gap = 40; // [0:1:500]
// length of a stopper along the rail (mm)
stopper_len = 14; // [8:1:40]

/* [Test plate] */
// also print a slide plate to check the fit (your own project exports its plate together with the host)
test_plate = "yes"; // [yes, no]

/* [Hidden] */
$fn = 48;
all = !is_undef($all_parts) && $all_parts;       // the tools ask for every part the model can have
dims = slide_dims(); H = dims[2];                   // [track width, wall width, height, play, plate gap]
// [name, shank hole, head diameter, head shape, pan head height]
SCREWS = [["wood 3.5 mm", 3.8, 7.2, "countersunk", 0], ["wood 4 mm", 4.5, 8.5, "countersunk", 0],
          ["wood 4.5 mm", 5.0, 9.5, "countersunk", 0], ["M3 countersunk", 3.4, 6.4, "countersunk", 0],
          ["M4 countersunk", 4.5, 8.4, "countersunk", 0], ["M3 pan head", 3.4, 6.0, "pan", 2.0],
          ["M4 pan head", 4.5, 8.0, "pan", 2.6], ["#6 wood", 3.8, 7.6, "countersunk", 0], ["#8 wood", 4.5, 9.0, "countersunk", 0]];
sc_l = [for (s=SCREWS) if (s[0] == screw) s];
sc = len(sc_l) > 0 ? sc_l[0] : ["custom", screw_d, screw_head_d, screw_head, screw_head_h];   // the screw used
s_d = min(sc[1], 6);                                                 // shank hole
s_hd = sc[3] == "pan" ? min(sc[2], 12) : min(sc[2], s_d + 2*(H - 0.8));   // a countersink leaves 0.8 mm under it
s_hh = min(sc[4], H - 1.2);                                          // counterbore leaves 1.2 mm floor
head_note = sc[3] == "pan" && sc[4] > H - 1.2 ? str("the pan head is ", sc[4], " mm high, the rail takes ", H - 1.2, ": it stands out and the plate will catch on it; use a countersunk screw")
          : sc[3] != "pan" && sc[2] > s_hd + 0.01 ? str("head ", sc[2], " mm is too big for the rail's countersink: made for ", s_hd, " mm") : "";

e_len = slide_end_len(); j_len = slide_joint_len();
closed = [end_start == "closed", end_end == "closed"];
outer = [for (e=[end_start, end_end]) e == "tab" || e == "socket" ? e : "none"];   // puzzle joints to other rails
n_pieces = max(1, ceil(length/(max_piece - j_len*(outer[0] == "tab" ? 2 : 1))));   // a tab adds j_len to a piece
seg = length/n_pieces;                                               // piece length between joints
joint_xs = [for (i=[1:1:n_pieces - 1]) i*seg];
joint_zones = concat(joint_xs, outer[0] == "socket" ? [0] : [], outer[1] == "socket" ? [length - j_len] : []);   // where a socket is cut in
Lc = slide_carriage_len(plate_size);                                 // plate length along the rail
lo = closed[0] ? e_len : 0; hi = length - (closed[1] ? e_len : 0);  // where the plate can go
ta = lo + Lc/2; tb = hi - Lc/2;                                      // range of the plate's centre

// snap points: wanted positions, then those whose springs fit (inside the ends, off the joints, not overlapping)
d_step = detent_spacing > 0 ? detent_spacing : (tb - ta)/max(1, detent_count);
d_want = [for (i=[0:1:detent_count - 1]) (ta + tb)/2 + (i - (detent_count - 1)/2)*d_step];
function _d_ok(d, kept) = let(z = slide_detent_zones(d, plate_size))
    z[0][0] >= lo + 3 && z[1][1] <= hi - 3 && d >= ta - 0.01 && d <= tb + 0.01 &&
    len([for (j=joint_zones, q=z) if (q[0] < j + j_len + 2 && q[1] > j - 2) 1]) == 0 &&
    len([for (k=kept) if (abs(d - k) < z[1][1] - z[0][0] + 1) 1]) == 0;     // no springs under a seated plate
function _d_keep(w, i=0, kept=[]) = i >= len(w) ? kept : _d_keep(w, i + 1, _d_ok(w[i], kept) ? concat(kept, [w[i]]) : kept);
detents = _d_keep(d_want);
d_zones = [for (d=detents, q=slide_detent_zones(d, plate_size)) q];
d_strain = slide_detent_strain(detent_depth, fit);

// screw holes per piece: evenly spread, off the snap springs; a snap point's centre gets a hole instead
function _h_free(x) = len([for (q=d_zones) if (x > q[0] - s_hd/2 - 1 && x < q[1] + s_hd/2 + 1) 1]) == 0;
function piece_holes(i) = let(x0 = i*seg, a = x0 + hole_margin, b = x0 + seg - hole_margin,
        n = hole_count > 0 ? hole_count : b - a <= 0 ? 1 : max(2, ceil((b - a)/hole_spacing) + 1),
        want = n == 1 || b - a <= 0 ? [x0 + seg/2] : [for (k=[0:n - 1]) a + k*(b - a)/(n - 1)])
    concat([for (x=want) if (_h_free(x)) x], [for (d=detents) if (d > x0 + s_hd/2 + 3 && d < x0 + seg - s_hd/2 - 3) d]);
holes = [for (i=[0:n_pieces - 1]) piece_holes(i)];
few_holes = [for (i=[0:n_pieces - 1]) if (len(holes[i]) < 2) i + 1];

// stopper grooves: every stop_pitch mm (groups of stop_group, stop_gap apart) where a stopper fits, off the screw
// holes, joints and snap springs
function stop_ok(x) = x - stopper_len/2 >= lo + 1 && x + stopper_len/2 <= hi - 1 &&
    len([for (h=holes, y=h) if (abs(x - y) < s_hd/2 + 2) 1]) == 0 &&
    len([for (j=joint_zones) if (x > j - 3 && x < j + j_len + 3) 1]) == 0 &&
    len([for (q=d_zones) if (x + stopper_len/2 > q[0] - 0.5 && x - stopper_len/2 < q[1] + 0.5) 1]) == 0;
function stop_at(k) = stop_pitch + k*stop_pitch + (stop_group > 0 ? floor(k/stop_group)*max(0, stop_gap - stop_pitch) : 0);   // a gap shorter than the pitch = no gap
stops = stop_pitch <= 0 ? [] : [for (k=[0:1:ceil(length/stop_pitch)]) let(x = stop_at(k)) if (x < length - 1 && stop_ok(x)) x];

// where the plate and the stoppers are drawn: the plate on the first snap point (or the middle), stoppers in the
// first free places from the left, the rest beside the rail
n_stop = stopper_count > 0 ? stopper_count : all ? 1 : 0;
plate_on = test_plate == "yes" || all;
plate_x = len(detents) > 0 ? detents[0] : tb < ta ? -Lc/2 - 10 : length/2;   // beside the rail if it does not fit
blocked = concat(d_zones, plate_on ? [[plate_x - Lc/2 - 1, plate_x + Lc/2 + 1]] : [], [[-100, lo + 1], [hi - 1, length + 100]]);
function _s_free(x) = len([for (q=blocked) if (x - stopper_len/2 < q[1] && x + stopper_len/2 > q[0]) 1]) == 0;
function _s_place(n, i=0, acc=[]) = n == 0 || i >= len(stops) ? acc :
    _s_free(stops[i]) && (len(acc) == 0 || stops[i] - acc[len(acc) - 1] >= stopper_len + 4) ? _s_place(n - 1, i + 1, concat(acc, [stops[i]])) : _s_place(n, i + 1, acc);
s_on = _s_place(n_stop);                                             // at stopper grooves
stop_xs = concat(s_on, [for (k=[0:1:n_stop - len(s_on) - 1]) length + 15 + stopper_len/2 + k*(stopper_len + 5)]);

parts = concat(
  [for (i=[0:n_pieces - 1]) [str("rail", i + 1), n_pieces == 1 ? "Rail" : str("Rail piece ", i + 1), "PETG / PLA", [0, 0, -10], COL_BRASS, "pieces=1", "print=x180"]],
  n_stop > 0 ? [["stopper", "Stopper", "PETG", [0, 0, 20], COL_SILVER, str("pieces=", n_stop), "print=x0"]] : [],
  plate_on ? [["plate", "Slide plate (fit test)", "PLA", [0, 0, 30], COL_FIXTURE, "pieces=1", "print=x180"]] : []);
checks = [];
report = concat([["pieces", n_pieces], ["piece length", seg], ["holes per piece", [for (h=holes) len(h)]], ["screw", sc[0]],
    ["screw length at least", H + spacer_h + 25], ["snap points", detents], ["snap spring strain %", round(d_strain*1000)/10],
    ["stand-off from the wall", spacer_h + H + dims[4]], ["room behind the rail", spacer_h], ["stopper grooves", len(stops)], ["stopper clip strain %", round(slide_clip_strain()*1000)/10]],
    head_note != "" ? [["screw head", head_note]] : [],
    len(detents) < detent_count ? [["snap points left out", detent_count - len(detents)]] : [],
    len(few_holes) > 0 ? [["pieces with fewer than 2 holes", few_holes]] : []);

if (head_note != "") echo(str("WARNING: ", head_note));
if (len(detents) < detent_count) echo(str("WARNING: ", detent_count - len(detents), " of ", detent_count, " snap points left out (they need room for their springs, off the ends, joints and each other)"));
if (len(few_holes) > 0) echo(str("WARNING: rail pieces ", few_holes, " have fewer than 2 screw holes"));
if (tb < ta) echo(str("WARNING: the rail is shorter than the plate (", Lc, " mm)"));
assert(d_strain <= 0.02, "snap springs would bend more than 2%");
assert(slide_clip_strain() <= 0.02, "stopper clips would bend more than 2%");

// ---------- assembly: rail on the wall (z = 0), pieces joined left to right ----------
translate([0, 0, spacer_h]) {
  for (i=[0:n_pieces - 1]) pick(str("rail", i + 1)) translate([i*seg, 0, 0])
    slide_rail(seg, [for (x=holes[i]) x - i*seg], s_d, s_hd, sc[3], s_hh,
               [i == 0 && closed[0], i == n_pieces - 1 && closed[1]], [i > 0 ? "socket" : outer[0], i < n_pieces - 1 ? "tab" : outer[1]],
               [for (d=detents) let(z = slide_detent_zones(d, plate_size)) if (z[1][1] > i*seg && z[0][0] < (i + 1)*seg) d - i*seg], plate_size, detent_depth, spacer_h, spacer_d, fit,
               [for (x=stops) if (x > i*seg && x < (i + 1)*seg) x - i*seg]);
  pick("stopper") for (i=[0:1:len(stop_xs) - 1]) translate([stop_xs[i], 0, 0]) rotate(180*(i % 2)) slide_stopper(stopper_len, fit);   // either flank
  if (plate_on) pick("plate") translate([plate_x, 0, dims[2] + dims[4]]) attach_plate("slide", plate_size, slide_axis="horizontal");
}
