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

/* [Runner] */
// add a runner: a second rail that slides out on this one (telescopic, e.g. for a drawer under a desk); the plate rides on the runner
runner = "no"; // [no, yes]
// length of the runner (mm; 0 = the rail's length minus the clearance below, in as many pieces as the rail, joined with the same tab / socket joints); a set length is one piece, at most the longest piece above
runner_len = 0; // [0:5:1000]
// runner length 0: how much shorter the runner is than the rail (mm)
runner_clear = 10; // [0:1:500]
// how far the runner slides out (mm; 0 = half its length); an end stop in the rail holds it there
runner_travel = 0; // [0:5:1000]
// snap points made on the rail for the runner: it clicks in when pushed in, pulled out, both or neither (it also clicks at the snap points above)
runner_clicks = "closed + open"; // [none, closed, open, closed + open]
// back end of the runner's own rail: closed = an end stop for the plate on the runner
runner_end_start = "closed"; // [open, closed]
// front end of the runner's own rail: open = the plate slides on here
runner_end_end = "open"; // [open, closed]
// snap points on the runner's own rail for the plate riding on it
runner_detent_count = 0; // [0:1:30]
// distance between the runner's snap points (mm; 0 = spread evenly)
runner_detent_spacing = 0; // [0:5:1000]

/* [Test plate] */
// also print a slide plate to check the fit (your own project exports its plate together with the host)
test_plate = "yes"; // [yes, no]

/* [Hidden] */
$fn = 48;
all = !is_undef($all_parts) && $all_parts;       // the tools ask for every part the model can have
RAIL_OFFER = 16;                                  // rail pieces the configurators offer: the longest rail at the default max_piece
runner_open = 0;                                  // how far the runner is drawn pulled out (0 .. 1, pictures)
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
function _d_ok(d, kept, lo, hi, jz) = let(z = slide_detent_zones(d, plate_size))
    z[0][0] >= lo + 3 - 0.01 && z[1][1] <= hi - 3 + 0.01 && d >= lo + Lc/2 - 0.01 && d <= hi - Lc/2 + 0.01 &&
    len([for (j=jz, q=z) if (q[0] < j + j_len + 2 && q[1] > j - 2) 1]) == 0 &&
    len([for (k=kept) if (abs(d - k) < z[1][1] - z[0][0] + 1) 1]) == 0;     // no springs under a seated plate
function _d_keep(w, lo, hi, jz=[], i=0, kept=[]) = i >= len(w) ? kept : _d_keep(w, lo, hi, jz, i + 1, _d_ok(w[i], kept, lo, hi, jz) ? concat(kept, [w[i]]) : kept);

// runner on the rail, back end at lo when pushed in; it stops `travel` further out (tooth in the rail).
// runner_len = 0: the rail's length minus runner_clear, in as many pieces as the rail; else one piece.
run_on = runner == "yes";
run_split = runner_len <= 0;
run_q = slide_runner_q(plate_size); run_g = slide_latch_offset(); lz = slide_latch_zone();
// the runner pulls out towards the open end: towards end_end, or towards end_start when only end_end is closed.
// Runner values are worked out in its own frame (x from the closed end along the pull) and mapped onto the rail.
run_dir = closed[1] && !closed[0] ? -1 : 1;
function to_rail(x) = run_dir > 0 ? x : length - x;                  // the same mapping both ways
cr = run_dir > 0 ? closed : [closed[1], closed[0]];
outer_r = run_dir > 0 ? outer : [outer[1], outer[0]];               // the rail's outer joints at the runner's back / front
function run_joints(i) = [i > 0 ? "socket" : run_split ? outer_r[0] : "none", i < n_run - 1 ? "tab" : run_split ? outer_r[1] : "none"];
lo_r = cr[0] ? e_len : 0; hi_r = length - (cr[1] ? e_len : 0);
// runner length: never longer than the room between the rail's closed ends (it starts at lo_r when pushed in)
run_room = hi_r - lo_r;
run_L = !run_split ? min(runner_len, max_piece) : min(run_room, max(40, length - runner_clear));
run_note = runner_len > max_piece + 0.01 ? str("the runner is one piece: ", runner_len, " mm is longer than the longest piece, made ", max_piece, " mm")
         : run_split && length - runner_clear < 40 - 0.01 ? str("runner clearance ", runner_clear, " mm leaves less than 40 mm of runner: made ", run_L, " mm") : "";
n_run = run_split ? max(1, min(n_pieces, floor(run_L/40 + 0.01))) : 1;   // pieces of at least 40 mm (end blocks, joints)
run_n_note = run_split && n_run < n_pieces ? str("a ", run_L, " mm runner makes pieces under 40 mm: made ", n_run, " piece(s) instead of ", n_pieces) : "";
seg_run = run_L/n_run;                                               // runner piece length
run_jz = concat([for (i=[1:1:n_run - 1]) i*seg_run], run_joints(0)[0] == "socket" ? [0] : [], run_joints(n_run - 1)[1] == "socket" ? [run_L - j_len] : []);
run_ends = [runner_end_start == "closed" && run_joints(0)[0] == "none", runner_end_end == "closed" && run_joints(n_run - 1)[1] == "none"];   // a joint replaces a closed end
jz_r = run_dir > 0 ? joint_zones : [for (j=joint_zones) length - j - j_len];
t_lim = min(hi_r - 2 - lz[1] - lo_r - run_g, run_L - run_g - 3 - 2.5);   // the tongue stays on the rail, the tooth under the runner
t_want = runner_travel > 0 ? runner_travel : run_L/2;
click_open = runner_clicks == "open" || runner_clicks == "closed + open";
// what moves with the travel (from the runner's back end when fully out): the tongue, the springs of the "open" snap point
t_zones = concat([[run_g + lz[0], run_g + lz[1]]], click_open ? [[run_q - Lc/2 - 16, run_q - Lc/2 + 0.6], [run_q + Lc/2 - 0.6, run_q + Lc/2 + 16]] : []);
click_gap = runner_clicks == "closed + open" ? 2*Lc/2 + 2*16 + 1 : 0;   // the two snap points of the runner must not overlap
function _t_ok(t) = t >= click_gap && len([for (j=jz_r, z=t_zones) if (lo_r + t + z[0] < j + j_len + 2 && lo_r + t + z[1] > j - 2) 1]) == 0;
// the travel nearest to the wanted one that keeps the tongue and the springs off the joints (1 mm steps)
t_try = [for (k=[0:1:ceil(max(0, t_lim))]) for (t=[min(t_want, t_lim) - k, min(t_want, t_lim) + k]) if (t >= 0 && t <= t_lim && _t_ok(t)) t];
latch_ok = len(t_try) > 0;                                           // else: no room for the end stop
run_T = !run_on ? 0 : latch_ok ? t_try[0] : max(0, min(t_want, t_lim));
run_T_note = run_on && runner_travel > 0 && abs(run_T - t_want) > 0.01 ? str("runner travel ", t_want, " mm does not fit (end stop on the rail, joints, snap points): made ", run_T, " mm") : "";
latch_r = lo_r + run_T + run_g; latch_x = to_rail(latch_r);           // stop face of the tooth on the rail
run_want = !run_on ? [] : [for (x=concat(runner_clicks == "closed" || runner_clicks == "closed + open" ? [lo_r + run_q] : [],
                                 runner_clicks == "open" || runner_clicks == "closed + open" ? [lo_r + run_T + run_q] : [])) to_rail(x)];
detents = _d_keep(concat(run_want, d_want), lo, hi, joint_zones);
run_clicks_at = [for (d=detents) let(p = to_rail(d) - run_q) if (p >= lo_r - 0.01 && p <= lo_r + run_T + 0.01) round((p - lo_r)*10)/10];   // mm pulled out
run_clicks_lost = len([for (d=run_want) if (len([for (k=detents) if (abs(k - d) < 0.01) 1]) == 0) 1]);
// the runner's own rail
r_lo = run_ends[0] ? e_len : 0; r_hi = run_L - (run_ends[1] ? e_len : 0);
r_ta = r_lo + Lc/2; r_tb = r_hi - Lc/2;
r_step = runner_detent_spacing > 0 ? runner_detent_spacing : (r_tb - r_ta)/max(1, runner_detent_count);
r_detents = !run_on ? [] : _d_keep([for (i=[0:1:runner_detent_count - 1]) (r_ta + r_tb)/2 + (i - (runner_detent_count - 1)/2)*r_step], r_lo, r_hi, run_jz);
d_zones = [for (d=detents, q=slide_detent_zones(d, plate_size)) q];
latch_zone = !run_on || !latch_ok ? [] : run_dir > 0 ? [[latch_x + lz[0], latch_x + lz[1]]] : [[latch_x - lz[1], latch_x - lz[0]]];
d_strain = slide_detent_strain(detent_depth, fit);

// screw holes per piece: evenly spread, off the snap springs; a snap point's centre gets a hole instead
function _h_free(x) = len([for (q=concat(d_zones, latch_zone)) if (x > q[0] - s_hd/2 - 1 && x < q[1] + s_hd/2 + 1) 1]) == 0;
function piece_holes(i) = let(x0 = i*seg, a = x0 + hole_margin, b = x0 + seg - hole_margin,
        n = hole_count > 0 ? hole_count : b - a <= 0 ? 1 : max(2, ceil((b - a)/hole_spacing) + 1),
        want = n == 1 || b - a <= 0 ? [x0 + seg/2] : [for (k=[0:n - 1]) a + k*(b - a)/(n - 1)])
    concat(_h_uniq([for (x=want) let(m = _h_move(x, x0 + hole_margin*0.5, x0 + seg - hole_margin*0.5)) if (!is_undef(m)) m]), [for (d=detents) if (d > x0 + s_hd/2 + 3 && d < x0 + seg - s_hd/2 - 3 && _h_free_latch(d)) d]);
function _h_ok(x) = _h_free(x) && len([for (d=detents) if (abs(x - d) < s_hd + 2) 1]) == 0;
// a hole that lands on a spring or the runner's tongue moves to the nearest free place (up to 30 mm, inside the piece)
function _h_move(x, a, b) = let(c = [for (k=[0:1:30]) for (t=[x + k, x - k]) if (t >= a && t <= b && _h_ok(t)) t]) len(c) > 0 ? c[0] : undef;
function _h_uniq(xs, i=0, acc=[]) = i >= len(xs) ? acc : _h_uniq(xs, i + 1, len([for (y=acc) if (abs(y - xs[i]) < s_hd + 4) 1]) > 0 ? acc : concat(acc, [xs[i]]));
function _h_free_latch(x) = len([for (q=latch_zone) if (x > q[0] - s_hd/2 - 1 && x < q[1] + s_hd/2 + 1) 1]) == 0;
holes = [for (i=[0:n_pieces - 1]) piece_holes(i)];
few_holes = [for (i=[0:n_pieces - 1]) if (len(holes[i]) < 2) i + 1];

// stopper grooves: every stop_pitch mm (groups of stop_group, stop_gap apart) where a stopper fits, off the screw
// holes, joints and snap springs
function stop_ok(x) = x - stopper_len/2 >= lo + 1 && x + stopper_len/2 <= hi - 1 &&
    len([for (h=holes, y=h) if (abs(x - y) < s_hd/2 + 2) 1]) == 0 &&
    len([for (j=joint_zones) if (x > j - 3 && x < j + j_len + 3) 1]) == 0 &&
    len([for (q=d_zones) if (x + stopper_len/2 > q[0] - 0.5 && x - stopper_len/2 < q[1] + 0.5) 1]) == 0;
function stop_at(k) = stop_pitch + k*stop_pitch + (stop_group > 0 ? floor(k/stop_group)*max(0, stop_gap - stop_pitch) : 0);   // a gap shorter than the pitch = no gap
stops = stop_pitch <= 0 || run_on ? [] : [for (k=[0:1:ceil(length/stop_pitch)]) let(x = stop_at(k)) if (x < length - 1 && stop_ok(x)) x];

// where the plate and the stoppers are drawn: the plate on the first snap point (or the middle), stoppers in the
// first free places from the left, the rest beside the rail
n_stop = run_on ? 0 : stopper_count > 0 ? stopper_count : all ? 1 : 0;   // the runner covers the rail: no stoppers
plate_on = test_plate == "yes" || all;
plate_x = len(detents) > 0 ? detents[0] : tb < ta ? -Lc/2 - 10 : length/2;   // beside the rail if it does not fit
run_x = lo_r + runner_open*run_T;                                    // where the runner's back end is drawn (runner frame)
// pockets in the runner: one pair centred on run_q (it clicks in at every snap point), and one under each snap point
// it covers when pushed in, so it rests there with no bump pressed
run_pk = [for (c=concat([run_q], [for (d=detents) to_rail(d) - lo_r])) if (c - Lc/2 - 8 < run_L && c + Lc/2 + 8 > 0) c];
run_pockets = [for (i=[0:1:len(run_pk) - 1]) if (len([for (j=[0:1:i - 1]) if (abs(run_pk[j] - run_pk[i]) < 1) 1]) == 0) run_pk[i]];
plate_rx = len(r_detents) > 0 ? r_detents[0] : r_tb < r_ta ? -Lc/2 - 10 : (r_ta + r_tb)/2;   // beside the runner if it does not fit      // plate on the runner (runner frame)
blocked = concat(d_zones, plate_on ? [[plate_x - Lc/2 - 1, plate_x + Lc/2 + 1]] : [], [[-100, lo + 1], [hi - 1, length + 100]]);
function _s_free(x) = len([for (q=blocked) if (x - stopper_len/2 < q[1] && x + stopper_len/2 > q[0]) 1]) == 0;
function _s_place(n, i=0, acc=[]) = n == 0 || i >= len(stops) ? acc :
    _s_free(stops[i]) && (len(acc) == 0 || stops[i] - acc[len(acc) - 1] >= stopper_len + 4) ? _s_place(n - 1, i + 1, concat(acc, [stops[i]])) : _s_place(n, i + 1, acc);
s_on = _s_place(n_stop);                                             // at stopper grooves
stop_xs = concat(s_on, [for (k=[0:1:n_stop - len(s_on) - 1]) length + 15 + stopper_len/2 + k*(stopper_len + 5)]);

flex_on = run_on && (latch_ok || len(r_detents) > 0);

parts = concat(
  // the configurators get rows for RAIL_OFFER pieces (their part list is fixed when the page is built)
  [for (i=[0:(all ? max(n_pieces, RAIL_OFFER) : n_pieces) - 1]) [str("rail", i + 1), n_pieces == 1 && !all ? "Rail" : str("Rail piece ", i + 1), "PETG", [0, 0, -10], COL_BRASS, "pieces=1",
      run_on ? "print=x0" : "print=x180"]],   // with a runner the end stop's tooth stands on the top face: printed back down
  n_stop > 0 ? [["stopper", "Stopper", "PETG", [0, 0, 20], COL_SILVER, str("pieces=", n_stop), "print=x0"]] : [],
  all || (run_on && n_run == 1) ? [["runner", "Runner", "PETG", [0, 0, 15], "#c98a2e", "pieces=1", "print=x180"]] : [],   // one piece (a set runner_len); channel up: its sliding faces and the end stop's groove need no supports
  [for (i=[0:1:(all ? max(n_run, RAIL_OFFER) : run_on && n_run > 1 ? n_run : 0) - 1]) [str("runner", i + 1), str("Runner piece ", i + 1), "PETG", [0, 0, 15], "#c98a2e", "pieces=1", "print=x180"]],   // split like the rail
  plate_on ? [["plate", "Slide plate (fit test)", "PETG", [0, 0, 30], COL_FIXTURE, "pieces=1", "print=x180"]] : [],
  all || flex_on ? [["hw_flex", "Room the end stop's tongue and the runner's springs bend in (check only, not a part)", "-", [0, 0, 0], COL_CLEAR]] : []);
checks = !flex_on ? [] : concat([for (i=[0:n_pieces - 1]) ["hw_flex", str("rail", i + 1), ">=", 0.01]],
  [for (i=[0:1:n_run - 1]) ["hw_flex", n_run == 1 ? "runner" : str("runner", i + 1), ">=", 0.01]]);
report = concat([["pieces", n_pieces], ["pieces the configurators can export", min(n_pieces, RAIL_OFFER)], ["piece length", seg], ["holes per piece", [for (h=holes) len(h)]], ["screw", sc[0]],
    ["screw length at least", H + spacer_h + 25], ["snap points", detents], ["snap spring strain %", round(d_strain*1000)/10],
    ["stand-off from the wall", spacer_h + H + dims[4]], ["room behind the rail", spacer_h], ["stopper grooves", len(stops)], ["stopper clip strain %", round(slide_clip_strain()*1000)/10]],
    head_note != "" ? [["screw head", head_note]] : [],
    len(detents) < detent_count ? [["snap points left out", detent_count - len(detents)]] : [],
    len(few_holes) > 0 ? [["pieces with fewer than 2 holes", few_holes]] : [],
    run_on ? [["runner length", run_L], ["runner pieces", n_run], ["runner piece length", seg_run], ["runner joints (back, front)", [run_joints(0)[0], run_joints(n_run - 1)[1]]], ["runner travel", run_T], ["runner pulls out towards", run_dir > 0 ? "end_end" : "end_start"], ["runner pushed in: overhang at the front", max(0, lo_r + run_L - length)],
              ["runner fully out: overlap with the rail", hi_r - lo_r - run_T], ["runner clicks at (mm out)", run_clicks_at], ["runner's snap points", r_detents],
              ["runner end stop: tongue strain %", round(slide_latch_strain(fit)*1000)/10], ["stand-off of the host on the runner", spacer_h + slide_runner_h() + H + dims[4]]] : [],
    run_note != "" ? [["runner", run_note]] : [], run_on && run_n_note != "" ? [["runner pieces", run_n_note]] : [], run_on && !latch_ok ? [["runner end stop", "left out: no room on the rail"]] : [], run_on && spacer_h > 0 ? [["print", "rail back down: supports under the spacers"]] : [], run_T_note != "" ? [["runner travel", run_T_note]] : [],
    run_on && cr[1] ? [["runner", "both rail ends are closed: open the front end to slide the runner on"]] : [],
    run_on && !cr[0] ? [["runner", "both rail ends are open: nothing stops the runner when pushed in, close the back end"]] : []);

// how the parts are printed (docs/printing.md). A box from a to b along the rail (in the runner's frame: r = true), w wide, z .. z + h above the rail's back:
function print_box(a, b, w, z, h, r=false) = [[r ? min(to_rail(a), to_rail(b)) : a, -w/2, spacer_h + z], [b - a, w, h]];
print_settings = concat(
  // solid round the screws, the springs all walls along their length; one colour = no filament changes; a brim leaves burrs on sliding edges and in slots
  [[str("rail*", n_stop > 0 ? " stopper" : "", plate_on ? " plate" : "", run_on || all ? " runner*" : ""), str("color=", COL_BRASS), "wall_loops=5", "sparse_infill_density=40%", "brim_type=no_brim", "support_top_z_distance=0.2"]],
  // the runner's shoulders beside its own rail (and its joint tabs) hang 4.5 mm over the bed: supports there peel off sideways
  run_on || all ? [["runner*", "enable_support=1", "support_type=normal(auto)", "support_on_build_plate_only=1"]] : [],
  // print the first piece with the plate and the stoppers, check the fit, then print the rest
  plate_on && (n_pieces > 1 || run_on) ? [[str("rail1 plate", n_stop > 0 ? " stopper" : ""), "group=Fit test"]] : [],
  // rail printed top down: a joint tab starts 0.8 mm above the bed
  run_on ? [] : [for (i=[0:n_pieces - 1], e=[0, 1]) if ((i == 0 && e == 0 && outer[0] == "tab") || (e == 1 && (i < n_pieces - 1 || outer[1] == "tab")))
      concat([str("rail", i + 1), "enforce"], print_box((i + e)*seg - (e == 0 ? j_len : 0), (i + e)*seg + (e == 1 ? j_len : 0), dims[1], H - 1.5, 1.5))],
  // but none in the slots of its snap springs, nor above the shoulders (the channel's flanks lean only 34 degrees)
  run_on ? [for (i=[0:n_run - 1], q=[[dims[1] + 1, slide_runner_h() - 1, H + 1, 0], [2*dims[0], 0, slide_runner_h() - 1, j_len + 1]])
      concat([n_run == 1 ? "runner" : str("runner", i + 1), "block"], print_box(run_x + i*seg_run - q[3], run_x + (i + 1)*seg_run + q[3], q[0], q[1], q[2], true))] : [],
  // rail printed back down: the end stop's tongue (2 mm thick) hangs 2.5 mm over the bed; the rail's back is open there, so its support comes out from below
  run_on && latch_ok ? [concat([str("rail", floor(latch_x/seg) + 1), "enforce"], print_box(latch_r + lz[0] + 0.5, latch_r + lz[1] - 1, 5, H - fit - 3, 1.5, true))] : [],
  // with wall spacers the rail's back hangs over the bed
  run_on && spacer_h > 0 ? [["rail*", "enable_support=1", "support_type=normal(auto)", "support_on_build_plate_only=1"]] : []);

if (head_note != "") echo(str("WARNING: ", head_note));
if (n_pieces > RAIL_OFFER) echo(str("WARNING: ", n_pieces, " rail pieces: the configurators offer only the first ", RAIL_OFFER, ", raise max_piece or build the rest with build.py"));
if (len(detents) < detent_count) echo(str("WARNING: ", detent_count - len(detents), " of ", detent_count, " snap points left out (they need room for their springs, off the ends, joints and each other)"));
if (len(few_holes) > 0) echo(str("WARNING: rail pieces ", few_holes, " have fewer than 2 screw holes"));
if (tb < ta) echo(str("WARNING: the rail is shorter than the plate (", Lc, " mm)"));
if (run_on && r_tb < r_ta) echo(str("WARNING: the runner is shorter than the plate (", Lc, " mm): the plate cannot ride on it"));
if (run_on && run_n_note != "") echo(str("WARNING: ", run_n_note));
if (run_note != "") echo(str("WARNING: ", run_note));
if (run_on && !latch_ok) echo("WARNING: no room on the rail for the runner's end stop (rail too short or joints in the way): left out, the runner can slide off");
if (run_on && spacer_h > 0) echo("WARNING: with a runner the rail is printed back down (the end stop's tooth is on its top face): the wall spacers need supports");
if (run_T_note != "") echo(str("WARNING: ", run_T_note));
if (run_on && cr[1]) echo("WARNING: both rail ends are closed: the runner cannot be slid on (open the end it pulls out to)");
if (run_on && !cr[0]) echo("WARNING: both rail ends are open: nothing stops the runner when it is pushed in (close the back end)");
if (run_clicks_lost > 0) echo(str("WARNING: ", run_clicks_lost, " runner snap point(s) left out (no room for their springs)"));
if (run_on && len(r_detents) < runner_detent_count) echo(str("WARNING: ", runner_detent_count - len(r_detents), " of the runner's snap points left out"));
assert(slide_latch_strain(fit) <= 0.02, "the runner's end stop tongue would bend more than 2%");
assert(d_strain <= 0.02, "snap springs would bend more than 2%");
assert(slide_clip_strain() <= 0.02, "stopper clips would bend more than 2%");

// ---------- assembly: rail on the wall (z = 0), pieces joined left to right ----------
translate([0, 0, spacer_h]) {
  for (i=[0:n_pieces - 1]) pick(str("rail", i + 1)) translate([i*seg, 0, 0])
    slide_rail(seg, [for (x=holes[i]) x - i*seg], s_d, s_hd, sc[3], s_hh,
               [i == 0 && closed[0], i == n_pieces - 1 && closed[1]], [i > 0 ? "socket" : outer[0], i < n_pieces - 1 ? "tab" : outer[1]],
               [for (d=detents) let(z = slide_detent_zones(d, plate_size)) if (z[1][1] > i*seg && z[0][0] < (i + 1)*seg) d - i*seg], plate_size, detent_depth, spacer_h, spacer_d, fit,
               [for (x=stops) if (x > i*seg && x < (i + 1)*seg) x - i*seg], run_on && latch_ok && latch_x > i*seg && latch_x < (i + 1)*seg ? [latch_x - i*seg, run_dir] : undef);
  pick("stopper") for (i=[0:1:len(stop_xs) - 1]) translate([stop_xs[i], 0, 0]) rotate(180*(i % 2)) slide_stopper(stopper_len, fit);   // either flank
  if (run_on) for (i=[0:1:n_run - 1]) pick(n_run == 1 ? "runner" : str("runner", i + 1)) translate([to_rail(run_x), 0, 0]) mirror([run_dir < 0 ? 1 : 0, 0, 0]) translate([i*seg_run, 0, 0])
    slide_runner(seg_run, plate_size, detent_depth, [i == 0 && run_ends[0], i == n_run - 1 && run_ends[1]],
                 [for (d=r_detents) let(z = slide_detent_zones(d, plate_size)) if (z[1][1] > i*seg_run && z[0][0] < (i + 1)*seg_run) d - i*seg_run], fit,
                 [for (c=run_pockets) c - i*seg_run], run_joints(i), i*seg_run);
  if (part == "hw_flex" && flex_on) translate([to_rail(0), 0, 0]) mirror([run_dir < 0 ? 1 : 0, 0, 0]) {
    if (latch_ok) translate([latch_r + lz[0] + 0.1, -2.5, 0]) cube([lz[1] - lz[0] - 0.2, 5, H - fit - 2.05]);                // behind the tongue
    for (d=r_detents, z=slide_detent_zones(d, plate_size), s=[-1, 1]) translate([run_x + z[0] + 0.1, s*4.1 - 1, slide_runner_h() + 0.05]) cube([z[1] - z[0] - 0.2, 2, 0.5]);   // under the springs
  }
  if (plate_on) pick("plate") translate(run_on ? [to_rail(run_x + plate_rx), 0, slide_runner_h() + dims[2] + dims[4]] : [plate_x, 0, dims[2] + dims[4]])
    attach_plate("slide", plate_size, slide_axis="horizontal");
}
