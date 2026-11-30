// Pads for sockets on curved walls (lib/README.md, attachment plates): a flat face just behind the wall's highest
// point and a 45 degree skirt down to the curve. Left to right: vertical cylinder, horizontal cylinder, sphere.
use <../attach.scad>
t = 2; size = "M";
w = attach_socket_w(size) + 4; l = attach_socket_len(size) + 4;
lo = [-w/2, -l/2 - 1.5]; hi = [w/2, l/2 - 1.5];
for (k=[0:2]) let(c = ["cylinder_vertical", "cylinder_horizontal", "sphere"][k], R = [80, 80, 110][k], zc = attach_curve_gap(t) + R)
    translate([130 - k*130, 0, 0]) rotate([90, 0, 0]) {             // the host stands upright, the plate faces -Y
        color("#c9a77c") difference() {
            union() {
                attach_pad(lo, hi, attach_curve_drop(c, R, attach_curve_gap(t)), deep=t + 1);
                intersection() {                                     // a piece of the wall
                    translate([0, 0, zc]) if (c == "sphere") sphere(r=R, $fn=96);
                        else rotate(c == "cylinder_vertical" ? [90, 0, 0] : [0, 90, 0]) cylinder(r=R, h=110, center=true, $fn=96);
                    translate([-55, -55, 0]) cube([110, 110, 40]);
                }
            }
            translate([0, 0, zc]) if (c == "sphere") sphere(r=R - t, $fn=96);
                else rotate(c == "cylinder_vertical" ? [90, 0, 0] : [0, 90, 0]) cylinder(r=R - t, h=200, center=true, $fn=96);
            attach_socket(size);
        }
        color("#4d6170") attach_plate("wall", size);
    }
