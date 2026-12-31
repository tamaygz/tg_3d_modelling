// Measuring kit for the fridge dispenser projects (dispenser_lock, dispenser_bottle_tray): print it first and
// measure what the models can only guess.
// depth: a staircase gauge (steps depth_min .. depth_max): hold its flat bottom on the wall beside the paddle and
//   slide it until a step is level with the paddle's front = paddle_proud; press the paddle until water flows and
//   read it again: paddle_proud minus that = press (the lock's push-push mode needs about 6 mm).
// clip1..clip4: short snap-on clips round the dispenser band, one per ring_clear value in clip_clears (the number is
//   engraved on the tab): the one that snaps on and holds without forcing = ring_clear. With clip_bead on, each
//   carries the grip bead at bead_z: it clicks into the dent when the height is right.
// beam: a tapered slot (beam_min .. beam_max): push it onto the beam that joins the dispenser to the fridge until it
//   touches both sides and read the width = beam_w (the lock's anti-twist jaws).
// Frame: every part lies flat as it prints, Z up; parts are laid out in a row along X.
include <../../lib/core.scad>
use <../../lib/shapes.scad>
use <../../lib/clip.scad>
use <../../lib/fonts.scad>
use <../../lib/strings.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Depth gauge (paddle)] */
// shallowest step (mm)
depth_min = 1; // [0.5:0.5:50]
// deepest step (mm)
depth_max = 15; // [1:0.5:100]
// step between two steps (mm)
depth_step = 0.5; // [0.1:0.1:5]
// width of the gauge (mm)
depth_w = 14; // [8:1:40]

/* [Clip tests (band)] */
// diameter of the round band the clip goes round (mm)
head_d = 91; // [40:0.5:200]
// clearances to try, one test clip each (mm on the diameter; below 0 the clip grips), up to 4
clip_clears = "-1.2, -0.6, 0";
// wall of the clip (mm; as ring_wall in the lock)
ring_wall = 4; // [2:0.5:8]
// opening at the back (mm; as opening in the lock)
opening = 50; // [10:1:200]
// height of a test clip (mm; grows to hold the bead)
clip_h = 8; // [4:1:40]
// test the grip bead too (at bead_z, bead_depth, bead_w as in the lock)
clip_bead = false;
// bead: height of its middle above the clip's bottom edge (mm)
bead_z = 11.5; // [0:0.5:60]
// bead: how far it stands in (mm)
bead_depth = 0.8; // [0:0.1:4]
// bead: width (mm)
bead_w = 3; // [1:0.5:15]

/* [Beam gauge] */
// narrowest width the slot reads (mm)
beam_min = 20; // [5:1:200]
// widest width (mm)
beam_max = 60; // [10:1:250]
// length of the tapered slot (mm; longer = finer to read)
beam_len = 100; // [30:5:250]

/* [Hidden] */
$fn = 64;
t = 4;                                                             // plate thickness (depth staircase base, beam plate)
font = font_for("sans bold");
eng = 0.5;                                                         // engraving depth
ch = 0.6;                                                          // chamfer on outer edges
// ---- depth staircase ----
d_n = max(1, floor((depth_max - depth_min)/depth_step + 0.001) + 1);
d_vals = [for (i=[0:1:d_n - 1]) depth_min + i*depth_step];
d_sw = 4;                                                          // step width along X
d_len = d_n*d_sw;
// ---- clips ----
clears_all = str_nums(clip_clears);
clears = [for (i=[0:1:min(4, len(clears_all)) - 1]) clears_all[i]];
n_clip = len(clears);
c_h = clip_bead ? clip_height(clip_h, bead_z, bead_depth, bead_w) : clip_h;
c_bead = clip_bead ? [bead_z, bead_depth, bead_w] : [0, 0, bead_w];
c_bd = clip_bead ? clip_bead_depth(bead_depth, bead_w) : 0;
c_a = min(opening, clip_open_max(head_d))/2;
c_rin = function(c) (head_d + c)/2;
c_strain = function(c) clip_strain(head_d, 2*c_a, ring_wall, head_d + c, c_bd);
c_pitch = head_d + 2*ring_wall + 12;
// ---- beam taper ----
b_lo = min(beam_min, beam_max - 1);
b_side = 14;                                                       // plate beside the slot at its open end
b_W = beam_max + 2*b_side;
b_L = beam_len + 12;
b_y = function(w) (beam_max - w)/(beam_max - b_lo)*beam_len;     // depth into the slot where it is w wide
// ---- layout along X ----
x_depth = 0;
x_beam = d_len + 15 + b_W/2;
x_clip0 = x_beam + b_W/2 + 15 + c_pitch/2;
notes = concat(
  len(clears_all) > 4 ? [str("only the first 4 clearances in clip_clears are made (", len(clears_all), " given)")] : [],
  len(clears_all) == 0 ? ["clip_clears holds no numbers: no test clips"] : [],
  opening > clip_open_max(head_d) + 0.01 ? [str("opening reduced from ", opening, " to ", clip_open_max(head_d), " mm: a wider one does not hold the clip on")] : [],
  [for (c=clears) if (c_strain(c) > 0.02) str("the ", c, " test clip bends ", round(c_strain(c)*1000)/10, " % while it snaps on (over 2 %): a wider opening or a thinner wall")],
  beam_min >= beam_max ? [str("beam_min raised past beam_max: the slot reads ", b_lo, " to ", beam_max, " mm")] : [],
  d_vals[d_n - 1] < depth_max - 0.01 ? [str("deepest step ", d_vals[d_n - 1], " mm (", depth_max, " is not a whole number of steps from ", depth_min, ")")] : []);
for (n=notes) echo(str("WARNING: ", n));

all_ = !is_undef($all_parts) && $all_parts;
parts = concat([
  ["depth", "Depth gauge", "PETG, printed flat on its bottom", [0, 0, 0], COL_GOLD],
  ["beam", "Beam gauge", "PETG, printed flat", [0, 0, 0], COL_SILVER]],
  [for (i=[0:1:(all_ ? 4 : n_clip) - 1]) [str("clip", i + 1), str("Test clip ", i + 1, i < n_clip ? str(" (", clears[i], ")") : ""),
    "PETG, printed flat; snap it onto the band from the front", [0, 0, 0], COL_FIXTURE]]);
checks = [];
report = concat([["depth steps", str(d_n, " (", depth_min, " to ", d_vals[d_n - 1], " by ", depth_step, ")")],
  ["beam slot reads (mm)", str(b_lo, " to ", beam_max)], ["test clips", n_clip], ["clip height", c_h]],
  [for (c=clears) [str("clip ", c, ": snap strain (%)"), round(c_strain(c)*1000)/10]],
  [for (n=notes) ["note", n]]);
print_settings = [
  ["*", str("color=", COL_SILVER)],                                // the preview colours only tell the tools apart: one filament, light so the engraved numbers read well
  ["depth", "group=Gauges"], ["beam", "group=Gauges"],             // clips on their own plate: print them again alone when the lock's wall or opening changes
  if (len([for (v=d_vals) if (abs(v/0.2 - round(v/0.2)) > 0.01) 1]) > 0)
    ["depth", "layer_height=0.1"],                                 // steps off the 0.2 mm layer grid (1.5, 2.5 ...) would print 0.1 mm wrong
  if (all_ || n_clip > 0)
    ["clip*", "group=Test clips", str("wall_loops=", ceil(ring_wall/2/0.42))]          // walls fill the ring: every line runs round it, along the bending, none is cut short by infill
];

// ---------- 2D ----------
module depth_side_2d() {                                           // side view (X along, Z up): the steps
  polygon(concat([[0, 0], [d_len, 0]], [for (i=[d_n - 1:-1:0]) each [[(i + 1)*d_sw, d_vals[i]], [i*d_sw, d_vals[i]]]]));
}
module beam_2d() {
  difference() {
    offset(r=3) offset(delta=-3) translate([-b_W/2, 0]) square([b_W, b_L]);
    polygon([[-beam_max/2, -1], [beam_max/2, -1], [beam_max/2, 0], [b_lo/2, beam_len], [-b_lo/2, beam_len], [-beam_max/2, 0]]);
  }
}
// ---------- solids ----------
module label(s, size) linear_extrude(eng + 0.01) text(s, size=size, font=font, halign="center", valign="center");
module depth() {
  difference() {
    translate([0, depth_w, 0]) rotate([90, 0, 0]) chamfer_extrude_steps(depth_w, min(ch, depth_min/3)) depth_side_2d();
    for (i=[0:1:d_n - 1]) if (abs(d_vals[i] - round(d_vals[i])) < 0.001 && d_vals[i] >= 1.5)   // whole mm: number on the step
      translate([(i + 0.5)*d_sw, depth_w/2, d_vals[i] - eng]) rotate(90) label(str(round(d_vals[i])), 2.6);
  }
}
module beam() {
  difference() {
    chamfer_extrude_steps(t, ch) beam_2d();
    for (w=[ceil(b_lo/2)*2:2:beam_max]) let(y = b_y(w), big = w % 10 == 0) {   // a tick every 2 mm, a number every 10
      translate([w/2 + 0.8, y - 0.3, t - eng]) cube([big ? 5 : 3, 0.6, eng + 0.01]);
      if (big) translate([w/2 + 0.8 + 5 + 4, y, t - eng]) label(str(w), 2.8);
    }
  }
}
module test_clip(c) {
  r = c_rin(c);
  difference() {
    union() {
      clip_ring(r, ring_wall, c_h, c_bead, ch);
      translate([-9, -r - ring_wall - 7, 0]) chamfer_extrude(c_h, ch, ch) offset(r=2) offset(delta=-2) square([18, 9]);   // tab with the number
    }
    clip_opening_cutter(r, ring_wall, c_a, c_h);
    translate([0, -r - ring_wall - 2.5, c_h - eng]) label(str(c), 3.5);
  }
}
// ---------- assembly ----------
pick("depth") translate([x_depth, 0, 0]) depth();
pick("beam") translate([x_beam, 0, 0]) beam();
for (i=[0:1:(all_ && part != "all" ? 4 : n_clip) - 1]) pick(str("clip", i + 1))
  translate([x_clip0 + i*c_pitch, 0, 0]) test_clip(i < n_clip ? clears[i] : 0);
