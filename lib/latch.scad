// Latches for things that must stay pushed or pulled: a push-push heart track (push to lock, push again to open)
// and a gate-slot wedge (a handle goes up a slot, sideways into a notch; a wedge behind it drives a pusher).
//   use <../../lib/latch.scad>
// Frames are given per helper. tools/check_latch.py walks a pin round the heart track: run it after changing it.

// ---------- push-push heart track ----------
// Track for the centre of a free-swinging pin (1.75 mm filament on an arm with no spring), in (s, u): s across
// the push, u along it (u < 0 = pushed in), the pin at rest at the origin. L = lock depth (>= latch_heart_lock_min()).
// Pushed, the island's top sends the pin to one side; let go, it slides up into the notch at u = -L (locked);
// pushed again (latch_heart_over() past the lock) the floor under the notch sends it to the other side; let go,
// it runs back to the start. Every slope the pin slides on is 35° or steeper (friction 0.3 needs 16.7°).
function latch_heart_lock_min() = 5.2;          // the track needs this much travel to the notch
function latch_heart_over() = 3.1;              // pushed this much past the lock to switch
function latch_heart_halfw() = 4;               // the groove reaches 4 mm either side of the push axis
function latch_heart_out(L) = [[-0.4,0],[0.4,0],[0.4,-0.4],[3,-2.22],[3,-L-3.1],[-0.3,-L-0.8],[-1.2,-L-2.46],[-3,-L-1.2],[-3,-2.22],[-0.4,-0.4]];
function latch_heart_island(L) = [[0.8,-1.2],[2,-2.04],[2,-L-1.4],[0,-L],[-2,-L-1.4],[-2,-3.16]];
// the groove (2D) in the part's side, for a 1.75 mm pin: drawn with the push along -X (x = u, y = -s), the pin's
// rest position at the origin; cut it about 1.4 mm deep
module latch_heart_2d(L=5.2) {
    offset(r=1, $fn=24) difference() {
        polygon([for (p=latch_heart_out(L)) [p[1], -p[0]]]);
        polygon([for (p=latch_heart_island(L)) [p[1], -p[0]]]);
    }
}

// ---------- gate slot ----------
// The handle's path seen from the front: from p0 up by `rise`, sideways by `notch` (+ = right, - = left), then down
// by `drop` into the notch (locked). latch_gate_2d = the slot for a handle of diameter d (add the clearance to d).
function latch_gate_pts(p0, rise, notch, drop) = [p0, p0 + [0, rise], p0 + [notch, rise], p0 + [notch, rise - drop]];
module latch_gate_2d(p0, rise, notch, drop, d) {
    pts = latch_gate_pts(p0, rise, notch, drop);
    for (i=[0:2]) hull() { translate(pts[i]) circle(d=d); translate(pts[i + 1]) circle(d=d); }
}
// ---------- wedge ----------
// a ramp at `angle` from the direction it slides in moves a pusher across by `travel` over this much slide
function latch_wedge_rise(travel, angle) = travel/tan(angle);
// hand force / pusher force while the ramp pushes, with friction mu
function latch_wedge_force(angle, mu=0.3) = tan(angle + atan(mu));
// a ramp this steep or flatter holds on friction alone (16.7° at mu 0.3)
function latch_wedge_holds(angle, mu=0.3) = angle <= atan(mu) + 0.01;
