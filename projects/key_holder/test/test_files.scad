// Sample "uploaded" files for the tests (print frame: Z up, front towards -Y, wall side at y = 0, bottom z = 0)
// openscad -D 'what="pot"' -o pot_test.stl test_files.scad  (likewise head, tentacle)
what = "pot";
$fn = 24;
if (what == "pot") difference() {             // a tall cylinder cut in half at the wall, with a thick rim
    intersection() { translate([0, 0, 0]) cylinder(r=58, h=62); translate([-60, -60, 0]) cube([120, 60, 62]); }
    translate([0, 0, 3]) cylinder(r=55, h=70);
}
if (what == "head") translate([0, -24, 26]) scale([1, 0.9, 1.05]) sphere(25);   // a ball, back at y = 0 (touching), bottom at z = 1
if (what == "tentacle") hull() { translate([7, -7, 7]) sphere(7); translate([45, -5, 22]) sphere(3); }   // root left, rising to the right
