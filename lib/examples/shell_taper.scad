// lib/README.md picture: tapered walls (container_wall_taper): a flared pot with a raised band above a wavy bead,
// an urn with a fluted band under a rolled lip, a hexagonal pot with a petal rim cut through
use <../shell.scad>
use <../patterns.scad>
use <../container.scad>

module pot(pts, s, H, rim, lf, p, mode, line, lip=[0, 0]) color("#c56a45") {
    rng = H + 6;
    container_wall_taper(pts, s, H, 2, rng, rim, p, mode, [0, 2, 4], 1, 0.6, lf=lf, zones=[[1.5, 3], [shell_len(pts) - 1.5, 3]], line=line, lip=lip);
    linear_extrude(2) offset(delta=-0.05) polygon(pts);
}
pot(shell_ngon_pts(26, 40), 1.35, 60, function(p) 60, function(p) shell_rim_round(p, 30, [0, 90], [3, 5, "wave", 0]),
    pattern_spec("hex_honeycomb", 8, 1.2), "raised", ["bead", 1.6, 0.8]);
translate([75, 0, 0]) pot(shell_ngon_pts(30, 40), 0.8, 60, function(p) 60, function(p) 28,
    pattern_spec("fluted", 5, 5, opts=[["style", "reeded"]]), "raised", ["groove", 1.2, 0.6], [8, 2]);
translate([150, 0, 0]) pot(let(c = [for (j=[0:5]) let(a = -60 + 60*j) 26*[cos(a), sin(a)]]) [for (j=[0:5]) for (k=[0:3]) c[j] + (c[(j+1)%6] - c[j])*k/4],
    1.3, 60, function(p) shell_rim_round(p, 60, [0, 90], [4, 6, "petal", 0]), function(p) 32,
    pattern_spec("triangular_lattice", 9, 1.4), "through_cut", ["none", 1, 1]);
