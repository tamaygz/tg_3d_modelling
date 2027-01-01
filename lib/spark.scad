// Sparkles: small clear or translucent shapes that sit on a light (an LED strip behind a tube, a track) and throw its
// light out sideways into rays and forwards from their tips. No electronics of their own.
// Use:  use <../../lib/spark.scad>
// Frame: the light enters through the flat face z = 0 round the origin, the sparkle's front looks to +Z.
// How it works (clear PETG, n = 1.57, total reflection above 39.6 degrees from the normal):
//   1. a 45 degree pit in the front face above the light turns the light sideways into the rays (one facet per ray),
//   2. the back of every ray is a 45 degree bevel that turns it forwards again, strongest at the edge and the tips.
// Printed layers blur the mirrors, so part of the light scatters and the whole shape glows. Print it front face down:
// pit, bevels and seat are all 45 degrees or steeper, no support.
use <core.scad>

SPARK_STYLES = ["star", "burst", "glint", "petal", "crackle"];   // pointed star / long and short rays / thin curved rays / flower / uneven rays

function _spark_rays(style, n) = style == "burst" ? 2*n : n;
function _spark_reach(style, k) = style == "burst" ? (k%2 == 0 ? 1 : 0.62) : style == "crackle" ? [1, 0.66, 0.88, 0.55, 0.95, 0.72, 0.82][k%7] : 1;
// outline, first ray along +Y; d = tip to tip, n = rays, inner = waist (part of the radius), tips rounded by `tip`
module spark_2d(style="star", d=40, n=8, inner=0.4, tip=0.6) {
    R = d/2; m = _spark_rays(style, n); s = 360/m; ri = R*inner*(style == "burst" ? 0.8 : 1);
    if (style == "petal") polygon([for (a=[0:3:359]) polar(R*(1 - (1 - inner)*(1 - cos(n*a))/2), a + 90)]);
    else if (style == "glint") offset(r=tip, $fn=16) offset(delta=-tip)     // the hair-thin ends are cut: a little under d
        polygon([for (k=[0:m - 1]) each let(p = qbez(polar(R, 90 + k*s), polar(ri*0.6, 90 + (k + 0.5)*s), polar(R, 90 + (k + 1)*s), 12)) [for (i=[0:11]) p[i]]]);
    else for (k=[0:m - 1]) hull() {
        translate(polar(R*_spark_reach(style, k) - tip, 90 + k*s)) circle(r=tip, $fn=16);
        polygon([[0, 0], polar(ri, 90 + (k - 0.5)*s), polar(ri, 90 + (k + 0.5)*s)]);
    }
}
// height of the front face above the light
function spark_front(t=5, rise=0) = rise + t;
// the pit's radius that fits: at least 0.8 mm of material stays under its tip
function spark_pit_r(pit_d, t=5, rise=0) = max(0, min(pit_d/2, spark_front(t, rise) - 0.8));
// the whole sparkle: slab t thick with bevelled back, `rise` mm in front of the light on a light guide that starts as
// `seat` = [x, y] at z = 0; pit_d = diameter of the pit
module spark(style="star", d=40, n=8, inner=0.4, t=5, rise=0, seat=[10, 14], pit_d=9, rim=0.8, step=0.2) {
    zf = spark_front(t, rise); c = t - rim; m = _spark_rays(style, n); r = spark_pit_r(pit_d, t, rise);
    col = min(seat[0], seat[1], max(pit_d, 6));                         // light guide's width on a stem
    k = min(zf - 1, (max(seat) - col)/2);                               // 45 degrees from the seat to the guide
    difference() {
        union() {
            translate([0, 0, zf - rim]) linear_extrude(rim) spark_2d(style, d, n, inner);
            for (i=[1:1:round(c/step)]) translate([0, 0, zf - rim - i*step]) linear_extrude(step + 0.01) offset(delta=-i*step) spark_2d(style, d, n, inner);
            if (rise > 0) {
                hull() {
                    linear_extrude(0.6) square(seat, center=true);
                    translate([0, 0, 0.6 + k - 0.01]) linear_extrude(0.01) square([min(seat[0], col), min(seat[1], col)], center=true);
                }
                translate([0, 0, 0.3]) linear_extrude(zf - 0.31) square([min(seat[0], col), min(seat[1], col)], center=true);
            } else hull() {
                linear_extrude(max(0.6, t - 1.5)) square(seat, center=true);
                linear_extrude(t - 0.01) square([max(1, seat[0] - 3), max(1, seat[1] - 3)], center=true);
            }
        }
        if (r > 0) translate([0, 0, zf - r]) rotate(90 + 180/m) cylinder(r1=0, r2=r + 0.02, h=r + 0.02, $fn=m);
    }
}
