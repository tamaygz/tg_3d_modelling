// Rectangular tubes (cable tubes, trunking, aluminium box section) joined by printed parts: sockets, retaining
// screws, straight sleeves, end caps, snap-on clips, and how stiff the tube is.
// Use:  use <../../lib/tube.scad>
// Frame: a tube runs along +X from x = 0, centred on y = 0 and z = 0; its width lies along Y, its height along Z,
// its front (the face that shows, or lights up) is +Z. Cutters are subtracted from a host drawn round that frame.
//   T = tube_spec(w, h, wall, clr)    w, h = the tube's MEASURED outside size, clr = play per side in a socket
use <core.scad>
use <pins.scad>

TUBE_RETAIN = ["clamp screw", "through screw", "none"];   // screw taps the printed wall and presses the tube / countersunk screw into a hole drilled in the tube
TUBE_CAPS = ["flat", "point"];
TUBE_MATERIALS = ["PVC", "acrylic", "polycarbonate", "aluminium", "steel", "carbon", "fibreglass"];

function tube_spec(w=12, h=12, wall=1, clr=0.2) = [w, h, wall, clr];
function tube_pocket_size(T) = [T[0] + 2*T[3], T[1] + 2*T[3]];
function tube_bore(T) = [max(0.1, T[0] - 2*T[2]), max(0.1, T[1] - 2*T[2])];

// 2D (u = across Y, v = up Z) children swept along +X, from x = 0 to len
module tube_along(len) { rotate([90, 0, 90]) linear_extrude(len) children(); }
module _tube_rect(size, r=0) { if (r > 0) offset(r=r, $fn=24) square([size[0] - 2*r, size[1] - 2*r], center=true); else square(size, center=true); }
// the tube itself (drawings, fit checks)
module tube_solid(T, len) { tube_along(len) difference() { square([T[0], T[1]], center=true); square(tube_bore(T), center=true); } }
module _tube_hull(x0, s0, x1, s1) {
    hull() { translate([x0, 0, 0]) tube_along(0.01) square(s0, center=true); translate([x1, 0, 0]) tube_along(0.01) square(s1, center=true); }
}

// ---------- sockets ----------
// cutter: a socket whose stop face is x = 0 and whose mouth (with a lead-in chamfer) is x = depth; it runs on past the
// mouth. Behind the stop a window as wide as the tube's bore leads the wires on, flared so nothing rubs an edge.
module tube_pocket(T, depth, stop=2.4, lead=0.6, flare=1, past=4) {
    p = tube_pocket_size(T); b = tube_bore(T); e = [1, 1];
    tube_along(depth + past) square(p, center=true);
    _tube_hull(depth - lead, p, depth, p + 2*lead*e);
    translate([depth, 0, 0]) tube_along(past) square(p + 2*lead*e, center=true);
    if (stop > 0) {
        translate([-stop - 1, 0, 0]) tube_along(stop + 1.01) square(b, center=true);
        _tube_hull(-stop + flare, b, -stop, b + 2*flare*e);
        translate([-stop - 1, 0, 0]) tube_along(1.01) square(b + 2*flare*e, center=true);
    }
}
// cutter: the retaining screw at x through the wall (thickness `wall`) behind the tube (-Z side)
module tube_retain_cut(T, mode="clamp screw", x=10, wall=3, d=3, head_d=6.6) {
    translate([x, 0, -tube_pocket_size(T)[1]/2]) mirror([0, 0, 1]) {
        if (mode == "clamp screw") translate([0, 0, -1]) cylinder(d=pin_hole_d(d, "tap"), h=wall + 2, $fn=24);
        else if (mode == "through screw") csk_hole(wall, pin_hole_d(d, "clear"), head_d, (head_d - d)/2);
    }
}

// ---------- parts ----------
// straight connector: two sockets back to back, the stop is centred on x = 0
module tube_sleeve(T, depth=25, wall=3, stop=2.4, mode="clamp screw", d=3, head_d=6.6) {
    p = tube_pocket_size(T); L = 2*depth + stop;
    difference() {
        translate([-L/2, 0, 0]) tube_along(L) _tube_rect(p + 2*wall*[1, 1], 1.5);
        for (s=[0, 1]) mirror([s, 0, 0]) translate([stop/2, 0, 0]) {
            tube_pocket(T, depth, stop/2, flare=0.01);
            tube_retain_cut(T, mode, depth*0.6, wall, d, head_d);
        }
    }
}
// end cap over a tube that ends at x = 0 (tube at x < 0); style "point" adds a pyramid
module tube_cap(T, depth=10, wall=1.6, style="flat", t=1.6) {
    p = tube_pocket_size(T); o = p + 2*wall*[1, 1];
    difference() {
        union() {
            translate([-depth, 0, 0]) tube_along(depth + t) _tube_rect(o, 1);
            if (style == "point") _tube_hull(t - 0.01, o - [1, 1], t + min(o)*0.6, o*0.12);
        }
        mirror([1, 0, 0]) tube_pocket(T, depth, 0);
    }
}

// ---------- snap-on clips ----------
// A clip slips over the front (+Z) of an envelope E = [width, height] (the tube, or the tube with a strip on it),
// centred like the tube; two legs reach round the sides and a bead on each hooks behind the back edge.
// The legs bend like cantilevers: strain = 1.5 * wall * deflection / length^2, kept at `strain` or less by the bead.
TUBE_CLIP_CLR = 0.15;
function tube_clip_clr() = TUBE_CLIP_CLR;
function tube_clip_bead(E, wall=1.6, strain=0.015) = TUBE_CLIP_CLR + min(1, strain*E[1]*E[1]/(1.5*wall));
function tube_clip_strain(E, wall=1.6, strain=0.015) = 1.5*wall*(tube_clip_bead(E, wall, strain) - TUBE_CLIP_CLR)/(E[1]*E[1]);
function tube_clip_w(E, wall=1.6) = E[0] + 2*(TUBE_CLIP_CLR + wall);
function tube_clip_back(E, wall=1.6) = let(b = tube_clip_bead(E, wall)) E[1]/2 - TUBE_CLIP_CLR + 0.05 + 2.2*b + 0.4;   // how far the legs reach behind the centre
// cross-section (u across, v towards the front); front = thickness of the front plate
module tube_clip_2d(E, wall=1.6, front=1.6) {
    c = TUBE_CLIP_CLR; b = tube_clip_bead(E, wall); yi = E[0]/2 + c; za = -E[1]/2 + c - 0.05; zf = E[1]/2 + c;
    translate([-yi - wall, zf]) square([2*(yi + wall), front]);
    for (s=[0, 1]) mirror([s, 0]) polygon([[yi, zf + 0.01], [yi, za], [yi - b, za - b], [yi - b, za - b - 0.4], [yi, za - 2.2*b - 0.4],
        [yi + wall, za - 2.2*b - 0.4], [yi + wall, zf + 0.01]]);
}
// clip `len` long, centred on x = 0
module tube_clip(E, len=8, wall=1.6, front=1.6) { translate([-len/2, 0, 0]) tube_along(len) tube_clip_2d(E, wall, front); }
// clip with an open cable channel `ch` = [width, depth] behind its plate: the plate sits against the tube's BACK, the
// channel (with lips that keep the cables in) faces away from the tube. Prints standing on its end.
module tube_cable_clip(E, ch=[10, 5], len=12, wall=1.6, front=1.6) {
    z0 = E[1]/2 + TUBE_CLIP_CLR + front - 0.01; w = ch[0]; lip = min(1.5, w*0.2);
    mirror([0, 0, 1]) translate([-len/2, 0, 0]) tube_along(len) {
        tube_clip_2d(E, wall, front);
        translate([-w/2 - wall, z0 - front + 0.01]) square([w + 2*wall, front]);
        for (s=[0, 1]) mirror([s, 0]) polygon([[w/2, z0 - 0.01], [w/2, z0 + ch[1]], [w/2 - lip, z0 + ch[1] + lip],
            [w/2 - lip, z0 + ch[1] + lip + 0.6], [w/2 + wall, z0 + ch[1] + lip + 0.6], [w/2 + wall, z0 - 0.01]]);
    }
}
function tube_cable_clip_z(E, ch, front=1.6) = -(E[1]/2 + TUBE_CLIP_CLR + front + ch[1]/2);   // middle of the channel

// ---------- stiffness (N, mm, MPa; typical values) ----------
function tube_material(m) =      // [Young's modulus MPa, density g/cm3]
    m == "aluminium" ? [69000, 2.7] : m == "steel" ? [200000, 7.85] : m == "carbon" ? [120000, 1.6] : m == "fibreglass" ? [38000, 1.9] :
    m == "acrylic" ? [3000, 1.19] : m == "polycarbonate" ? [2300, 1.2] : [2700, 1.4];
function tube_area(T) = T[0]*T[1] - tube_bore(T)[0]*tube_bore(T)[1];
// bending stiffness EI of the tube about its weaker axis, and of a round rod
function tube_ei(T, m="PVC") = let(b = tube_bore(T)) tube_material(m)[0]*min(T[0]*pow(T[1], 3) - b[0]*pow(b[1], 3), T[1]*pow(T[0], 3) - b[1]*pow(b[0], 3))/12;
function tube_rod_ei(d, m="steel") = tube_material(m)[0]*PI*pow(d, 4)/64;
function tube_kg_m(T, m="PVC") = tube_area(T)*tube_material(m)[1]/1000;
function tube_rod_kg_m(d, m="steel") = PI*d*d/4*tube_material(m)[1]/1000;
// load on top (N) at which an upright pole of length L, held only at its foot, buckles (Euler)
function tube_pole_load(ei, L) = PI*PI*ei/(4*L*L);
