// Tilted rows on a back plate: top-open trays stacked on a wall or the inside of a door, each leaning out by the
// same angle (top away from the wall), so tools taller than the tray stand in it at little depth. A row moves up
// until it just clears the row below: its slanted floor runs parallel over the tools below, or, when the tilt
// leaves room, the whole tray sits in the wedge between the row below and the wall.
// Use:  use <../../lib/rack.scad>   (builds on attach.scad)
//
// Frame: the plate's back face (on the wall) is y = 0, everything stands in front of it (y < 0), +Z is up, x runs
// along the rows. A row's own frame (rack_row): its back outer face is y = 0, it reaches to y = -D (front), its
// floor's underside is z = 0; rack_row() leans it out by the angle and puts its back bottom edge on the plate.
//
//   rows = [[D, E, hb, hr], ...]  top row first: outer depth, height it keeps clear along its tilt (walls, or the
//                              floor plus its tools, the larger), height of its back wall (its lowest rim), its highest rim
//   rk = rack_spec(angle, rows, headroom, plate_t);
//   rack_row(rk, k) tray(k);                      // each tray built upright in its own frame
//   rack_back(rk, w, xs_cheek, ...);              // plate (a ladder: rails, a band per row, pads round the sockets),
//                                                 // cheeks and a wedge strip tying each tray to it, sockets cut
//   rack_attach_frame() attach_all(...);          // plates in the sockets (attach frame on the plate's back face)
use <attach.scad>

RACK_BAND = 10;      // plate band and wedge strip along each row's back bottom edge (height on the plate)
RACK_RAIL = 8;       // width of the plate's upright rails behind the cheeks
RACK_GAP = 1;        // clearance between a tray and the row below it when it sits in their wedge

// vertical step from the upper row's back bottom edge down to the lower row's: either the upper floor runs over
// the lower row's tools (E + headroom along the tilt), or (tilt > 0) the upper tray fits whole in the wedge
// behind the lower row, above its back wall. The smaller one that works.
// Returns that vertical step (z, mm).
function rack_step(a, upper, lower, headroom) = let(
    over = (lower[1] + headroom)/cos(a),                                                  // floor over the tools
    behind = a <= 0 ? 1e9 : max((upper[0] + RACK_GAP)/sin(a), (lower[2] + RACK_GAP)/cos(a)) // whole tray in the wedge
)
    min(over, behind);
function _rack_cum(s, k) = k <= 0 ? 0 : _rack_cum(s, k - 1) + s[k - 1];
// spec: [angle, rows, z of each row's back bottom edge (lowest point of the rack at z = 0), plate_t, headroom,
//        steps, overlap of each row over the opening of the row below (mm along that row's depth; 0 = none),
//        [height, depth of the structure, depth with the tools]]
// headroom may be a single number (same for every row) or an array with one value per row (top row first);
// the step from row k to row k+1 uses the lower row's headroom
function rack_spec(a, rows, headroom=10, plate_t=5.2) = let(
    n = len(rows),
    hr = is_undef(len(headroom)) ? [for (k=[0:1:n - 1]) headroom] : headroom,
    steps = [for (k=[0:1:n - 2]) rack_step(a, rows[k], rows[k + 1], hr[k + 1])],
    z0 = [for (k=[0:1:n - 1]) -_rack_cum(steps, k)],
    low = min(concat([for (k=[0:1:n - 1]) z0[k] - rows[k][0]*sin(a)], [z0[n - 1] - 1])),   // front bottom corners, plate foot
    zs = [for (z=z0) z - low],
    // the upper floor in the lower row's frame starts (back) at y = step*sin(a): it covers the lower opening by D - that
    over = [for (k=[0:1:n - 2]) max(0, rows[k][0] - steps[k]*sin(a))],
    top = max([for (k=[0:1:n - 1]) zs[k] + rows[k][3]*cos(a)]),
    // front extent: the tray's front top corner (at its highest rim, an upper bound) and with its tools (E)
    d_tray = plate_t + max([for (r=rows) r[0]*cos(a) + r[3]*sin(a)]),
    d_tools = plate_t + max([for (r=rows) r[0]*cos(a) + r[1]*sin(a)]))
    [a, rows, zs, plate_t, headroom, steps, over, [top, d_tray, d_tools]];
function rack_z(rk, k) = rk[2][k];
function rack_size(rk) = rk[7];                  // [height, depth of the trays, depth with the tools]
function rack_overlap(rk) = rk[6];
// a row's frame (see the top of this file); its back bottom edge sinks 0.1 mm into the plate (a joint, not an edge)
module rack_row(rk, k) { translate([0, -rk[3] + 0.1, rk[2][k]]) rotate([rk[0], 0, 0]) children(); }
// the attach frame (attach.scad: back face z = 0, body z > 0, +Y up) on the plate's back face
module rack_attach_frame() { rotate([90, 0, 0]) children(); }

// the wedge between a tray's back wall (up to height h along it) and the plate, as a 2D (y, z) profile, row k.
// It reaches `lap` into the back wall and the plate (strips and cheeks use different laps: no faces in line)
module _rack_wedge_2d(rk, k, h, lap=0.6) {
    a = rk[0]; t = rk[3]; z = rk[2][k];
    i = [-cos(a), -sin(a)];                       // into the tray's back wall (along its floor)
    u = [-sin(a), cos(a)];                        // up the back wall
    polygon([[-t + lap/2, z], [-t + lap/2, z + h*cos(a)], [-t - h*sin(a), z + h*cos(a)] + lap*i, [-t, z] + lap*i + 0.3*u]);
}
module _rack_yz(x0, w) { multmatrix([[0, 0, 1, x0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) linear_extrude(w) children(); }
// plate pieces (x, z rectangles) with chamfered edges
module _rack_rect(x0, x1, z0, z1, t, c=1) {
    translate([x0, 0, z0]) rotate([90, 0, 0]) attach_chamfer_box([x1 - x0, z1 - z0, t], min(c, (x1 - x0)/3, (z1 - z0)/3));
}
// Pads round the sockets, as [x0, x1, z0, z1] rectangles: sockets of `size` at x positions xs, in the rows `mrows`,
// each pad starting at the row's back bottom edge and growing up by the socket and `margin` all round.
function rack_pads(rk, size, xs, mrows, margin=4) = [for (k=mrows) for (x=xs) let(z0 = rk[2][k] - 1)
    [x - attach_socket_w(size)/2 - margin, x + attach_socket_w(size)/2 + margin, z0, z0 + attach_socket_len(size) + 2*margin]];
// attach y (up) of the sockets in row k's pads (centre of socket + pry notch)
function rack_socket_y(rk, size, k, margin=4) = rk[2][k] - 1 + margin + attach_socket_len(size)/2 + (attach_socket_len(size) - attach_dims(size)[1])/2;
// height range of the plate's rails: [bottom, top]. Uses the highest rim (hr)
// so the rail extends above the tallest tray element, leaving room for the top
// screw hole above row 1.
function rack_rail_z(rk) = let(n = len(rk[1]), a = rk[0])
    [min(rk[2]) - 1, max([for (k=[0:1:n - 1]) rk[2][k] + rk[1][k][3]*cos(a)])];
// x centres of the rails (behind the cheeks, kept inside the plate's width w)
function rack_rail_xs(w, cheeks) = [for (x=cheeks) let(x0 = max(-w/2, x - RACK_RAIL/2), x1 = min(w/2, x + RACK_RAIL/2)) (x0 + x1)/2];
// z range each tray takes in front of the plate (its leaned box up to its highest rim, plus the wedge behind it):
// a screwdriver from the front cannot reach the plate there
function rack_tray_z(rk, k) = let(a = rk[0], z = rk[2][k], D = rk[1][k][0], h = rk[1][k][3])
    [min(z, z - D*sin(a)), max(z + h*cos(a), z - D*sin(a) + h*cos(a))];
// Screw holes on the vertical rails: first hole at the top of the rail (above row 1),
// then at the vertical center between each adjacent pair of rows, none at the bottom.
// screw = [shank d, head d (0 = plain hole)]
function rack_screw_r(screw) = max(screw[0], screw[1])/2 + 2;     // half the room a hole needs (with its rim)
function rack_screw_lip(screw) = 2*rack_screw_r(screw) > RACK_RAIL; // the hole gets a lip (wider than the rail)
function rack_screw_z(rk, w, cheeks, screw, pads=[]) = let(
    n = len(rk[1]),
    zs = [for (z=rk[2]) z],                          // row back bottom edges, top row first
    zt = rack_rail_z(rk)[1],
    zb = rack_rail_z(rk)[0],
    r = rack_screw_r(screw),
    clr = max(screw[0], screw[1])/2 + 3,
    xs = rack_rail_xs(w, cheeks),
    zscrew = concat([zt],                    // first screw: at top of rail, above row 1's tray
                   [for (k=[0:1:n - 2]) (zs[k] + zs[k+1]) / 2]))  // between-row centers
    [for (z=zscrew) if (z >= zb + r && z <= zt + 0.01
        && len([for (k=[0:1:n - 1]) let(b = rack_tray_z(rk, k)) if (z > b[0] - clr && z < b[1]) k]) == 0
        && len([for (q=pads) for (x=xs) if (x > q[0] - r && x < q[1] + r && z > q[2] - r && z < q[3] + r) 1]) == 0) z];
// lip round a hole when it needs more room than the rail is wide: a disc that meets the rail with 45° flanks
// (prints in any direction), in the plate's (x, z) plane
// (the 45° tangent to the circle meets the rail's edge at r*sqrt(2) - rail/2 from the centre); clipped to the plate
module _rack_screw_lip(x, z, r, t, w) {
    intersection() {
        translate([x, 0, z]) rotate([90, 0, 0]) linear_extrude(t)
            hull() { circle(r=r, $fn=40); square([RACK_RAIL - 0.02, 2*(r*sqrt(2) - RACK_RAIL/2)], center=true); }
        translate([-w/2, -t - 1, z - 2*r]) cube([w, t + 2, 4*r]);
    }
}
// the hole: shank through the plate, countersink (90°) from the front face; head d 0 = plain hole
module _rack_screw_hole(x, z, t, d, head) {
    hd = min(head, d + 2*(t - 1));                 // keep 1 mm of the shank's wall at the back
    translate([x, 0, z]) rotate([90, 0, 0]) {
        translate([0, 0, -1]) cylinder(d=d, h=t + 2, $fn=24);
        if (head > d) translate([0, 0, t - (hd - d)/2]) cylinder(d1=d, d2=hd + 0.02, h=(hd - d)/2 + 0.01, $fn=32);
        if (head > d) translate([0, 0, t]) cylinder(d=hd + 0.02, h=1, $fn=32);
    }
}
// Plate, cheeks and wedge strips. w = width (x, centred), cheeks = x centres of the cheeks (wall_t thick),
// cheek_t = their thickness, span = [x0, x1] where each tray's back wall is straight (the wedge strip runs there),
// pads = rack_pads(...), sockets: [type, size, xs, [attach y, ...]],
// screws = [shank d, head d] or [] (none): holes along the rails at rack_screw_z(), lips where needed
module rack_back(rk, w, cheeks, cheek_t, span, pads=[], sockets=["none", "S", [], []], screws=[]) {
    n = len(rk[1]); t = rk[3]; a = rk[0];
    zt = rack_rail_z(rk)[1];
    zb = rack_rail_z(rk)[0];
    sz = len(screws) == 2 ? rack_screw_z(rk, w, cheeks, screws, pads) : [];
    sr = len(screws) == 2 ? rack_screw_r(screws) : 0;
    sxs = rack_rail_xs(w, cheeks);
    difference() {
        union() {
            for (x=cheeks) _rack_rect(max(-w/2, x - RACK_RAIL/2), min(w/2, x + RACK_RAIL/2), zb, zt, t);   // rails
            for (k=[0:1:n - 1]) _rack_rect(-w/2, w/2, rk[2][k] - 1, min(rk[2][k] + RACK_BAND, zt), t);   // bands
            for (p=pads) _rack_rect(max(-w/2, p[0]), min(w/2, p[1]), max(zb, p[2]), p[3], t);
            for (k=[0:1:n - 1]) {
                hb = rk[1][k][2];
                for (x=cheeks) _rack_yz(x - cheek_t/2, cheek_t) _rack_wedge_2d(rk, k, hb);
                _rack_yz(span[0], span[1] - span[0]) _rack_wedge_2d(rk, k, min(RACK_BAND, hb) - 0.05, 0.5);
            }
            // a lip round each screw hole that needs more room than the rail is wide
            if (len(screws) == 2 && rack_screw_lip(screws)) for (x=sxs) for (z=sz) _rack_screw_lip(x, z, sr, t, w);
        }
        if (sockets[0] != "none") rack_attach_frame() for (y=sockets[3]) attach_sockets(sockets[0], sockets[1], sockets[2], y);
        for (x=sxs) for (z=sz) _rack_screw_hole(x, z, t, screws[0], screws[1]);
    }
}
