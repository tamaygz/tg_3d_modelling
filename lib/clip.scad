// Snap-on C-clips round a round body (a pipe, a dispenser band, a rod): the ring, its opening with a 45° lead-in,
// an inner grip bead, the bending check, and anti-twist jaws that wedge into the clip's ends either side of a beam
// or rib the body hangs from.
//   use <../../lib/clip.scad>
// Frame: the ring's axis is Z, its bottom edge at z = 0, the opening faces +Y. r_in = inside radius (the body's
// radius plus the clearance; a negative clearance grips), r_out = r_in + wall.
// The clip bends like a split ring while it is pushed on: strain = opening change * wall / (3 pi R^2), R = mean
// radius (lib/attach.scad's pipe claw uses the same numbers). Keep it at 2% or less.
use <shapes.scad>

CLIP_JAW_CLR = 0.15;                               // jaw to clip end, each side
CLIP_JAW_TONGUE = [2.0, 1.0];                      // jaw tongue: width along the clip end, height into the groove

// bending strain while a clip of inside diameter d_in (default d) and wall `wall` is pushed onto a body of
// diameter d through `opening`; `bead` = how far a grip bead stands in (it passes the body too)
function clip_strain(d, opening, wall, d_in=-1, bead=0) =
    let(di = d_in < 0 ? d : d_in, R = (di + wall)/2) (d - opening - min(0, di - d) + 2*bead)*wall/(3*PI*R*R);
// the opening that bends the clip by `strain` (no squeeze, no bead)
function clip_open_for(d, wall, strain=0.015) = let(R = (d + wall)/2) d - strain*3*PI*R*R/wall;
// widest opening that still holds the clip on: 0.88 of the diameter
function clip_open_max(d) = 0.88*d;
// where the opening (half width a) meets the inside circle
function clip_open_y(r_in, a) = sqrt(max(0, r_in*r_in - a*a));

// grip bead fitted to its width: never deeper than half its width (no sharp edge), centre at least w/2 + 0.5 up
function clip_bead_depth(depth, w) = min(depth, w/2);
function clip_bead_z(z, depth, w) = clip_bead_depth(depth, w) > 0 ? max(z, w/2 + 0.5) : z;
// clip height that holds the bead (at least h)
function clip_height(h, bead_z, depth, w) = let(bd = clip_bead_depth(depth, w))
    bd > 0 ? max(h, clip_bead_z(bead_z, depth, w) + w/2 + 1) : h;

// the closed ring (cut the opening with clip_opening_cutter): chamfer c outside, 0.5 mm lead-in chamfers inside,
// and an inner grip bead `bead` = [z of its middle, depth, width] as a smooth arc (depth 0 = none)
module clip_ring(r_in, wall, h, bead=[0, 0, 3], c=0.6, fn=180) {
    r_out = r_in + wall;
    bd = clip_bead_depth(bead[1], bead[2]); bz = clip_bead_z(bead[0], bead[1], bead[2]); bw = bead[2];
    bR = bd > 0 ? (bw*bw/4 + bd*bd)/(2*bd) : 0;
    rotate_extrude($fn=fn) {
        polygon([[r_in + 0.5, 0], [r_out - c, 0], [r_out, c], [r_out, h - c], [r_out - c, h], [r_in + 0.5, h],
                 [r_in, h - 0.5], [r_in, 0.5]]);
        if (bd > 0) intersection() {
            translate([r_in - bd + bR, bz]) circle(r=bR, $fn=360);
            translate([r_in - bd - 0.01, bz - bw/2]) square([bd + 0.5, bw]);
        }
    }
}
// cutter: the opening (half width a) with its ends flaring out at 45° as a lead-in, through z = -1 .. h + 1
module clip_opening_cutter(r_in, wall, a, h) {
    r_out = r_in + wall; y = clip_open_y(r_in, a);
    translate([0, 0, -1]) linear_extrude(h + 2)
        polygon([[-a, y], [a, y], [a + 3*r_out, y + 3*r_out], [-a - 3*r_out, y + 3*r_out]]);
}

// ---- anti-twist jaws: two blocks wedged into the clip's 45° ends, either side of a beam `beam_w` wide that
// leaves the body through the opening. A torque on the clip presses an end onto a jaw and the jaw onto the beam,
// so the clip cannot turn round the body. Each jaw slides up from below into a groove in its end (the groove
// narrows towards the top: the jaw wedges in and stays). Left jaw = the right one mirrored. ----
// the right end's face: from p0 on the inside circle along u (45°) to the outside circle, length clip_end_len
function _clip_p0(r_in, a) = [a, clip_open_y(r_in, a)];
function clip_end_len(r_in, wall, a) = let(p = _clip_p0(r_in, a), u = [1, 1]/sqrt(2), r = r_in + wall,
    b = p*u, cc = p*p - r*r) -b + sqrt(max(0, b*b - cc));
// gap between a jaw and the beam's side (the jaw's inner face)
function clip_jaw_x(beam_w) = beam_w/2 + 0.2;
// width of a jaw where it meets the inside circle (0 when the beam leaves no room)
function clip_jaw_w(r_in, a, beam_w) = a - CLIP_JAW_CLR - clip_jaw_x(beam_w);
// jaws fit: a beam, at least 2 mm of jaw beside it, a clip end long enough for the groove
function clip_jaws_ok(r_in, wall, a, beam_w) = beam_w > 0 && clip_jaw_w(r_in, a, beam_w) >= 2 - 0.01
    && clip_end_len(r_in, wall, a) >= CLIP_JAW_TONGUE[0] + 1.5 - 0.01;
// the right jaw's outline (2D, the clip's frame); it reaches `back` mm behind the clip's outside
module clip_jaw_2d(r_in, wall, a, beam_w, back=3) {
    p = _clip_p0(r_in, a); u = [1, 1]/sqrt(2); n = [1, -1]/sqrt(2); L = clip_end_len(r_in, wall, a);
    y1 = p[1] + L/sqrt(2) + back; xj = clip_jaw_x(beam_w); m = p + u*L/2; tw = CLIP_JAW_TONGUE;
    difference() {
        union() {
            intersection() {   // inside the V of the two ends, less the clearance; right of the beam
                polygon([p - n*CLIP_JAW_CLR, [p[0] + (y1 - p[1]), y1] - n*CLIP_JAW_CLR, [xj, y1], [xj, p[1] - 5]]);
                translate([xj, p[1] - 5]) square([a + y1, y1 - p[1] + 5]);
            }
            translate(m) rotate(45) translate([-tw[0]/2, CLIP_JAW_CLR - tw[1]]) square([tw[0], tw[1] + 0.02]);   // tongue (local +y = out of the end)
        }
        circle(r=r_in + 0.5, $fn=180);   // clear of the body
    }
}
// the right jaw, h tall (the tongue stops 1.2 below its top so it seats against the groove's end)
module clip_jaw(r_in, wall, a, beam_w, h, back=3, c=0.4) {
    p = _clip_p0(r_in, a); L = clip_end_len(r_in, wall, a); m = p + [1, 1]/sqrt(2)*L/2; tw = CLIP_JAW_TONGUE;
    difference() {
        chamfer_extrude_steps(h, c) clip_jaw_2d(r_in, wall, a, beam_w, back);
        translate([0, 0, h - 1.2]) linear_extrude(2) translate(m) rotate(45)   // the tongue ends 1.2 below the top
            translate([-tw[0], CLIP_JAW_CLR - tw[1] - 1]) square([2*tw[0], tw[1] + 1]);
    }
}
// cutter: the grooves in both clip ends (open at the bottom, closed 1 mm below the top, 0.4 mm narrower at the top)
module clip_jaw_grooves(r_in, wall, a, h) {
    p = _clip_p0(r_in, a); L = clip_end_len(r_in, wall, a); m = p + [1, 1]/sqrt(2)*L/2; tw = CLIP_JAW_TONGUE;
    for (s=[-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) translate([m[0], m[1], 0]) rotate(45) hull() {
        translate([-(tw[0] + 0.3)/2, CLIP_JAW_CLR - tw[1] - 0.3, -1]) cube([tw[0] + 0.3, tw[1] - CLIP_JAW_CLR + 0.3 + 0.01, 0.01]);
        translate([-(tw[0] - 0.1)/2, CLIP_JAW_CLR - tw[1] - 0.3, h - 1 - 0.01]) cube([tw[0] - 0.1, tw[1] - CLIP_JAW_CLR + 0.3 + 0.01, 0.01]);
    }
}
