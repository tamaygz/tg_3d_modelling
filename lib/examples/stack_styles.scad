// The three stacking styles of lib/stack.scad, two boxes each, cut open at the front (lib/README.md):
// foot (steps in, sits in a seat in the rim), collar (round the rim), pegs (on corner posts)
use <../shell.scad>
use <../patterns.scad>
use <../container.scad>
use <../stack.scad>
size = [56, 40]; t = 2; H = 30; F = 2;
pat = pattern_spec("hex_honeycomb");
pts = shell_runs_pts(shell_rect_runs(size, "round", 8, 4));
rim = function(p) H;
module box(st) {
    b = stack_bands(st, F);
    stack_box(st, pts, H, F) {
        container_floor(pts, F, pat, "solid");
        container_walls(pts, t, H, rim, pat, "solid", bands=[max(4, b[0]), max(3, b[1])]);
    }
}
for (i=[0:2]) let(s = ["foot", "collar", "pegs"][i], st = stack_spec(s, t)) translate([i*75, 0, 0])
    difference() {
        union() {
            color("#3d4a54") box(st);
            color("#d9822b") translate([0, 0, stack_pitch(st, H)]) box(st);
        }
        translate([-50, -50, -1]) cube([100, 50 + (s == "pegs" ? stack_peg_pts(st, pts)[2][1] : 0), 100]);   // cut open (pegs: through the front posts)
    }
