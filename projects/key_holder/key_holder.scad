// Key holder with presence indicator: hang your keys and the decoration moves (rising arms or a pop-up head)
// A wall pot with a key hook under it. Pulling the hook down (the weight of the keys) drives a rack and gears:
// "swing" raises two arms beside a fixed head (octopus tentacles), "popup" lifts the head out of the pot.
// The project makes the mechanics and fits the visible parts to them: the pot, head and tentacles are simple
// defaults or your own STL files, which get the sockets and clearances cut in automatically.
// Library files. Keep include/use lines free of trailing comments (the web export tool only reads bare lines).
include <../../lib/core.scad>
use <../../lib/gear.scad>
use <../../lib/attach.scad>
use <../../lib/spring.scad>
use <../../lib/patterns.scad>
use <../../lib/container.scad>
use <../../lib/hanger.scad>

part = "all";                    // which part to export ("all" = assembly); set by the build tools

/* [Mechanism] */
// how the decoration moves: swing = two arms beside a fixed head rise when keys hang; popup = the head rises out of the pot
indicator = "swing"; // [swing, popup]
// hook position shown: 0 = released (no keys), 1 = pulled down by keys (desktop OpenSCAD: View > Animate plays it)
pull = 0; // [0:0.05:1]
// hook travel (mm): how far the keys pull the hook down
stroke = 20; // [10:1:40]
// swing: arm angle with no keys (degrees above horizontal, outward; negative = drooping)
swing_rest = -10; // [-40:5:40]
// swing: how far the arms rise when the keys pull (degrees; sets the gear size)
swing_angle = 80; // [30:5:110]
// popup: gear teeth (the head always rises by the hook travel)
popup_teeth = 17; // [13:1:30]
// tooth size (gear module, mm): 1.25 or more prints well with a 0.4 mm nozzle
gear_module = 1.5; // [1:0.25:3]
// thickness of gears, racks and arms (mm)
gear_width = 6; // [4:0.5:12]
// swing: arm length from the pivot to the tentacle peg (mm)
arm_len = 28; // [15:1:80]
// clearance per side of sliding and turning parts (mm)
clearance = 0.25; // [0.1:0.05:0.5]
// clearance per side of the racks in their guide tunnels (mm); the tunnel roof gets 0.2 more for the bridge's sag
guide_clearance = 0.45; // [0.2:0.05:1]
// clearance per side of the square pegs that hold the head and tentacles (mm; glue them if loose)
peg_clearance = 0.15; // [0:0.05:0.4]
// diameter of the pins through the hook and the gear posts (1.75 = a piece of filament)
pin_d = 1.75; // [1.5:0.05:3]

/* [Hook] */
// how far the hook hangs below the pot (mm)
hook_len = 22; // [10:1:80]
// how far the hook reaches out from the wall (mm)
hook_reach = 32; // [20:1:80]
// thickness of the hook (mm)
hook_t = 8; // [5:0.5:14]
// disc magnets in the cavity above the hook's shaft (0 = none; weight, or for a reed switch)
hook_magnets = 0; // [0:1:6]
// diameter of those magnets (mm)
hook_magnet_d = 3; // [2:0.5:6]
// height of one magnet (mm)
hook_magnet_h = 2; // [1:0.5:5]

/* [Return spring] */
// a bought spring that brings the hook back up (auto = with swing: the tentacles alone are too light)
spring = "auto"; // [auto, yes, no]
// push = compression spring in a cup under the rack's arm; pull = extension spring from the arm up to a pin
spring_type = "push"; // [push, pull]
// spring outer diameter (mm)
spring_d = 10; // [6:0.5:20]
// spring wire diameter (mm)
spring_wire = 0.3; // [0.1:0.05:1.5]
// spring free length (mm; pull: between the insides of its end loops)
spring_len = 40; // [15:1:120]
// spring length fully compressed (mm; about coils x wire; push only)
spring_solid = 5; // [1:0.5:40]
// how much the spring is already compressed (push) or stretched (pull) with no keys (mm): it keeps the hook up
spring_preload = 8; // [0:1:60]
// spring rate (N/mm, from the seller; 0 = unknown): only for the force report
spring_rate = 0.008; // [0:0.001:2]

/* [Pot] */
// pot shape (stl = your own file, see pot_stl)
pot_style = "round"; // [round, bowl, box, stl, none]
// pot width (mm; 0 = automatic: just wider than the mechanism)
pot_width = 0; // [0:1:300]
// pot depth from the wall (mm; 0 = automatic: room for the head)
pot_depth = 0; // [0:1:300]
// pot height (mm; 0 = automatic: up to the arm pivots, or for popup up to the head's peg)
pot_height = 0; // [0:1:300]
// pot wall thickness (mm)
pot_wall = 2.4; // [1.2:0.2:6]
// stl: your pot file (Z up, decorated front towards -Y; the online configurator moves it into place)
pot_stl = "";
// stl: scale of your pot file
pot_scale = 1; // [0.1:0.01:10]
// stl: shift of your pot file [x, y, z] (mm, in its own frame: y = towards the wall, z = up)
pot_offset = [0, 0, 0];
// stl: turn your pot file [x, y, z] (degrees, about its origin, before the shift)
pot_rotate = [0, 0, 0];

/* [Pot pattern] */
// pattern on the pot walls (solid = none; as in custombox; bowl: cut through, recessed or raised)
pot_pattern = "solid"; // [solid, hex_honeycomb, square_grid, diamond_lattice, triangular_lattice, cube_rosette, basket_weave, tri_weave, voronoi, sandy, fish_scales, truchet_arcs, girih_star_cross, asanoha, flowing_waves, concentric_ripples, fluted]
// how the pattern is applied
pot_pattern_mode = "through_cut"; // [through_cut, open_lattice, raised, recessed, overlay]
// pattern repeat size in mm (0 = the pattern's default)
pot_cell = 0; // [0:0.5:60]
// rib / strip / line width in mm (0 = the pattern's default)
pot_strut = 0; // [0:0.1:12]
// rotation of the pattern (degrees)
pot_angle = 0; // [-90:5:90]
// seed for Voronoi, sandy and Truchet
pot_seed = 1; // [1:1:999]
// relief height (raised), engraving depth (recessed), lining thickness (overlay)
pot_relief = 0.8; // [0.2:0.1:3]
// plain band under the rim (mm)
pot_rim_band = 4; // [0:0.5:30]
// plain band above the foot (mm)
pot_base_band = 3; // [0:0.5:30]
// plain strip at the two wall ends against the back plate (mm)
pot_end_band = 4; // [0:0.5:30]
// weaves: strand cross-section
strand_style = "flat"; // [flat, rounded]
// Voronoi: corner radius of the cells
voronoi_round = 0.8; // [0:0.1:4]
// sandy: chance of a medium pit in each cell (0..1)
sandy_holes = 0.85; // [0:0.05:1]
// sandy: smallest medium pit, as a share of the pattern size
sandy_hole_min = 0.2; // [0.05:0.05:1]
// sandy: largest medium pit, as a share of the pattern size
sandy_hole_max = 0.9; // [0.1:0.05:1.5]
// sandy: chance of a big cavity in each 3 x 3 cells (0 = none)
sandy_cavities = 0.6; // [0:0.05:1]
// sandy: size of the big cavities (share of their 3-cell square)
sandy_cavity_size = 0.55; // [0.2:0.05:0.9]
// sandy: chance of a small pinhole in each half cell (0 = none)
sandy_pores = 0.5; // [0:0.05:1]
// sandy: how lumpy and uneven the hole outlines are (0 = round)
sandy_rough = 0.3; // [0:0.05:0.6]
// sandy: chance of a wide shallow dent in each 4 x 4 cells, so the surface is uneven (relief and recessed)
sandy_basins = 0.6; // [0:0.05:1]
// sandy: shallowest medium pit, as a share of the relief depth (relief and recessed)
sandy_depth_min = 0.3; // [0:0.05:1]
// sandy: grain dimples per cell on top (relief and recessed; 0 = smooth stone)
sandy_grain = 4; // [0:1:20]
// sandy: size of a grain dimple (mm)
sandy_grain_size = 1.2; // [1:0.1:4]
// sandy: depth steps (holes are bowls in this many steps; dents and grain are one step deep)
sandy_steps = 4; // [1:1:8]
// honeycomb: corners or flats pointing up
hex_orient = "pointy"; // [pointy, flat]
// cube rosette: one hexagon in three a cube (sparse), two in three (dense), all (tumbling blocks) or none
cube_density = "sparse"; // [sparse, dense, all, none]
// fluted: convex half-round ribs (reeded), concave grooves (fluted) or flat ribs
flute_style = "reeded"; // [reeded, fluted, ribbed]
// fluted: ribs upright (vertical) or lying (horizontal)
flute_orient = "vertical"; // [vertical, horizontal]
// flowing waves: wave height (mm)
wave_amplitude = 3; // [0:0.5:20]
// flowing waves: wavelength (mm)
wave_length = 30; // [8:1:120]
// ripples: radial bars tying the rings together (needed for cut-through and open lattice)
ripple_spokes = 6; // [0:1:16]
// smallest printable rib (mm; 0 = no check)
min_strut = 0.8; // [0:0.1:3]
// smallest printable opening (mm; 0 = no check)
min_opening = 1; // [0:0.1:5]

/* [Head] */
// head shape (fixed in front of the mechanism for swing, lifted by it for popup; stl = your own file)
head_style = "octopus"; // [octopus, ball, flower, stl, none]
// head width (mm)
head_size = 54; // [20:1:200]
// stl: your head file (Z up, face towards -Y)
head_stl = "";
// stl: scale of your head file
head_scale = 1; // [0.1:0.01:10]
// stl: height of the peg socket above the head's bottom (mm; 0 = 45% of head_size)
head_peg_h = 0; // [0:1:200]
// stl: shift of your head file [x, y, z] (mm, in its own frame)
head_offset = [0, 0, 0];
// stl: turn your head file [x, y, z] (degrees, about its origin, before the shift)
head_rotate = [0, 0, 0];

/* [Tentacles] */
// tentacle shape (swing only; stl = your own file)
tentacle_style = "tentacle"; // [tentacle, fin, stl, none]
// tentacle length (mm)
tentacle_len = 55; // [20:1:200]
// tentacle thickness at the root (mm); also the room kept for tentacle files in front of the arms
tentacle_d = 14; // [6:1:40]
// how far the tip curls up (degrees)
tentacle_curl = 160; // [0:10:360]
// stl: your RIGHT tentacle (Z up, face towards -Y, root at its left end); the left one is its mirror image
tentacle_stl = "";
// stl: scale of your tentacle file
tentacle_scale = 1; // [0.1:0.01:10]
// stl: shift of your tentacle file [x, y, z] (mm, in its own frame)
tentacle_offset = [0, 0, 0];
// stl: turn your tentacle [x, y, z] (degrees, about the arm's peg; z = up / down in the wall plane, + = up); the left one turns as its mirror image
tentacle_rotate = [0, 0, 0];

/* [Attachment] */
// how it mounts: plates snap into sockets in the back plate (none = plain back)
attach_type = "wall"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "M"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:4]
// joint between the host and the plate: ball = turn and tilt freely, angle = fixed tilt
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the host along it) or vertically (drop the host onto it)
slide_axis = "vertical"; // [horizontal, vertical]
// wall, keyhole, roof, slide track: screw shank diameter (mm)
screw_d = 4.5; // [2.5:0.5:6]
// wall, roof, slide track: countersunk screw head diameter (mm)
screw_head_d = 8.5; // [5:0.5:12]
// magnet: diameter and height of the round magnets glued into the plate (mm)
magnet = [8, 2];
// hook: thickness of the rod, rail or door the hook goes over (mm)
hook_gap = 6; // [2:0.5:40]
// stand: how far the host leans back (degrees)
stand_angle = 15; // [5:1:30]
// stand: how far behind the host the foot rests (mm)
stand_depth = 40; // [20:5:120]
// roof: gap between the host's top edge and the ceiling (mm)
roof_gap = 10; // [0:1:100]
// roof: angle between the host and the ceiling (90 = hangs straight down)
roof_angle = 90; // [45:5:135]
// roof: depth of the ceiling flange (mm)
roof_depth = 40; // [20:5:80]
// slide: length of the track (mm; 0 = automatic)
track_len = 0; // [0:5:250]
// ball joint: ball diameter (mm)
ball_d = 16; // [12:1:24]
// clamp: opening between the jaws = the thickest desk, shelf or bar it grips (mm)
clamp_gap = 40; // [10:1:120]
// clamp: reach from the clamp's back to the edge of the screw hole (mm)
clamp_reach = 25; // [5:1:120]
// clamp: printed screw size
clamp_screw = "M16"; // [M10, M12, M16, M20]
// pipe: outer diameter of the pipe, tube or rail the claw snaps onto (mm)
pipe_d = 20; // [6:0.5:60]
// pipe: which way the pipe runs
pipe_axis = "horizontal"; // [horizontal, vertical]

/* [Hidden] */
$fn = 48;
// Frame: the wall is z = 0 (back plate's back face), +Z out of the wall, +Y up, x = 0 the middle. The gear axles
// are at y = 0. Visible parts made in "print frame" (Z up, front towards -Y, like on a slicer bed: the default pot,
// head and uploaded STL files) are turned into this frame by rotate([-90, 0, 0]).
sw   = indicator != "popup";                       // swing mode
m    = gear_module; g = gear_width; c = clearance; pc = peg_clearance; cg = guide_clearance;
tb   = attach_host_t() + 0.8;                     // back plate thickness: sockets need attach_host_t() (6 mm)
sp   = spring == "yes" || (spring == "auto" && sw);   // return spring
spl  = sp && spring_type == "pull";              // extension spring
sp_r = spring_bore_r(spring_d);                   // spring bore radius; its axis is that far in front of the plate
sp_h = spring_cup_h(spring_d);                    // spring cup height above the plate
// back face of gears, racks and arms: with a spring the mechanism stands off the plate so the rack's plane meets the
// spring's axis (swing: and the tentacles pass 1 mm over the cup)
zb   = sp ? max(tb + c, tb + sp_r - gear_width/2, sw ? tb + sp_h + 1 - gear_width - 4 : 0) : tb + c;
zf   = zb + g;                                    // their front face
zt   = zf + cg + 0.2 + 1.6;                       // top of the guide tunnels (1.6 mm bridge over the racks)
rh   = 5;                                         // rack pitch line from the bar's centre line
bw   = rh + m;                                    // bar half width (over the tooth tips)
gw   = bw + cg + 3;                               // guide block half width (3 mm walls)
gz   = sw ? gear_teeth_for(m, stroke, swing_angle) : max(gear_min_z(), popup_teeth);   // gear teeth
rp   = gear_pitch_r(m, gz); ro = gear_outer_r(m, gz);
turn = gear_turn(m, gz, stroke);                  // degrees the gears turn over the whole stroke
gx   = rh + gear_rack_dist(m, gz);                // gear centre <-> rack bar centre (x)
sw_up = swing_rest + turn;                        // swing: arm angle with keys (degrees)
pp   = $t > 0 ? (1 - cos(360*$t))/2 : max(0, min(1, pull));   // hook position 0..1 (animation: down and up again)
s    = pp*stroke;                                 // hook travel shown
ta   = 4;                                         // arm thickness
aw   = 10;                                        // arm width
hex  = 9;                                         // gear hub: hex across flats (the arm keys onto it)
post_d = 5;                                       // gear post (on the back plate)
hub_h  = sw ? ta : 1.5;                           // hub height in front of the gear
post_top = zf + hub_h + c + pin_d + 2;            // post tip (pin hole just in front of the arm / hub)
pin_z    = zf + hub_h + c + pin_d/2 + 0.1;
// guides: tunnels the racks slide in (closed, bridged), below and above the gears
lg_len = sw ? 14 : max(14, stroke + 10);          // lower guide length (popup: the stem rises out of it otherwise)
ylg1 = -ro - 1.5;  ylg0 = ylg1 - lg_len;          // lower guide (y range); ylg0 = pot bottom = hook's up stop
yug0 = ro + 1.5;   yug1 = yug0 + 14;              // upper guide
fork_d = 12;                                      // the rack's bottom block: the hook's shaft is glued into it
hb_z0 = zb; hb_z1 = zt;                           // the block stands out in front of the rack: too thick for the tunnel (up stop)
hk_c = 0.15;                                      // glue gap per side round the shaft
hk_sx = min(hook_t - 2, 2*bw - 3.2); hk_sz = hb_z1 - hb_z0 - 3.2;   // shaft cross-section (x, z), 1.6 mm walls round it
hk_k = min(1.5, hk_sz/3);                         // its chamfered corner: the hook goes in one way only
hk_zc = (hb_z0 + hb_z1)/2;                        // shaft axis (z)
hk_mag = hook_magnets > 0 && hook_magnet_d + 0.3 <= min(hk_sx, hk_sz) + 2.4;   // magnets fit in the block
hk_ml = hk_mag ? hook_magnets*hook_magnet_h + 0.3 : 0;   // their pocket above the shaft
hk_len = max(6, fork_d - 2 - hk_ml);              // shaft length in the block
hk_note = hook_magnets > 0 && !hk_mag ? str("hook_magnets: ", hook_magnet_d, " mm magnets do not fit in the rack's block; left out. ") : "";
head_h = 5;                                       // stop at the top of the hook bar (hits the upper guide: down stop)
hook_x = sw ? 0 : -gx;                            // hook bar centre (popup: left of the gear)
stem_x = gx;                                      // popup: lifting stem centre (right of the gear)
gear_xs = sw ? [-gx, gx] : [0];
ybr0 = yug1 + 1;                                  // popup: the stem's bracket (at rest)
// return spring: a cup beside the hook rack above the upper guide (swing: above the arms' reach; popup: on the far
// side from the gear, above the pot's rim and pins); an arm on the rack's head presses a pin into the spring
sp_side = sw ? 1 : -1;
sp_x  = hook_x + sp_side*(bw + c + 0.6 + sp_r + 1.6);
sp_kp = (pot_height > 0 ? ylg0 + pot_height : ybr0 + 5) + 1;
sp_y0 = sw ? max(yug1, arm_len + aw/2 + 1.5) : max(yug1, sp_kp);   // cup floor (outer face)
sp_yb = sp_y0 + 1.6;                              // spring seat
sp_lr = max(spring_len - spring_preload, stroke + spring_solid + 0.5);   // spring length with no keys
sp_in = sp_lr - stroke;                           // spring length with keys = room in the cup
sp_pre = spring_len - sp_lr;                      // actual preload (negative: the spring is loose with no keys)
sp_hz = sp_r - (zb - tb);                         // pin: half height around the spring axis (from the rack's back face)
sp_pw = min(2.5, spring_pin_half_w(spring_d, spring_wire, sp_hz));   // pin half width
y_hd = spl ? sp_y0 + 3 + stroke : sp ? sp_yb + sp_lr : yug1 + stroke;   // underside of the rack's head (rest; pull: its arm lands on a 3 mm stop)
// pull: the arm's end loop sits in a groove in its top face; the other loop on a filament pin above (spring_hook_anchor)
sp_gr = 1.2;                                      // groove depth
sp_yt = y_hd + head_h - sp_gr + spring_len + spring_preload + pin_d/2;   // pin centre
sp_zs = zb + g/2;                                 // spring axis height
sp_loop = spring_loop_fits(spring_d, spring_wire, head_h - sp_gr, g);
sp_note = !sp ? "" : spl ? (sp_loop ? "" : str("spring: its end loop (", spring_d, " mm, wire ", spring_wire, ") is too small to go over the rack's arm. "))
        : str(sp_pre < 0 ? str("spring: ", spring_len, " mm is too short for the stroke; it is loose with no keys. ") : "",
              sp_pw < 1 ? "spring: too thin for a guide pin; it may bend sideways. " : "");
// pegs for the visible parts
peg_s = 6; peg_l = 8;
tent_z = zf + ta;                                 // tentacles' back face (on the arms)
z_hb = sw ? tent_z + tentacle_d + 1.5 : max(zt, post_top) + 1.5;   // head's back face (swing: in front of the tentacles)
y_peg = sw ? yug0 + peg_s/2 + 1 : ybr0 + 5;       // head peg height (popup: at rest)
// back plate
bx0 = max(max(sw ? gx + ro + 2 : gx + gw, gw + 22) + (sw ? 0 : 12), sp ? abs(sp_x) + sp_r + 1.6 + 3 : 0);   // half width (mechanism)
by0 = ylg0; by1 = spl ? sp_yt + 2.5 + 3 : y_hd + head_h + 3;
kp = hanger_spec(4.5, 8, 3, 6);                   // keyhole pins that hold the pot (lib/hanger.scad): neck, head, pot plate, drop
kp_drop = hanger_drop(kp);
// visible parts
hs   = head_size; hh = hs; hd = 0.85*hs;          // default head: width, height, depth
hp_h = head_style == "stl" ? (head_peg_h > 0 ? head_peg_h : 0.45*hs) : 0.45*hh;   // peg above the head's bottom
use_pot  = pot_style != "none" && !(pot_style == "stl" && pot_stl == "");
use_head = head_style != "none" && !(head_style == "stl" && head_stl == "");
use_tent = sw && tentacle_style != "none" && !(tentacle_style == "stl" && tentacle_stl == "");
ph = pot_height > 0 ? pot_height : (sw ? 0.5*ro : y_peg) - ylg0;
// pin rows: the pot's keyhole strip must lie inside the pot (one row at the bottom, a second one under the rim
// when the pot is tall enough). A pin next to a gear moves out until its head clears the gear.
kp_sy = hanger_strip_y(kp);
kp_lo = by0 - kp_sy[0] + 0.5;   // strips stop 0.5 inside the floor / rim: flush with them they met the pattern edge on edge
kp_hi = min(by1 + kp_sy[0], ylg0 + ph - kp_sy[1] - 0.5);
kp_ys = kp_hi - kp_lo >= 12 ? [kp_lo, kp_hi] : [kp_lo];
pot_eb = max(pot_end_band, 1 + tb + c + hanger_plate_t(kp) + 2);   // the pin strips sit in the wall ends (in front of the back plate): keep them solid that deep
kp_R  = ro + 1 + hanger_pin_r(kp, c) + 1;         // pin centre to gear centre, at least
function kp_x(y) = max(bx0 - 7, max([for (gxx=gear_xs) abs(y) < kp_R ? abs(gxx) + sqrt(kp_R*kp_R - y*y) : 0]));
kp_xy = [for (sx=[-1, 1]) for (y=kp_ys) [sx*kp_x(y), y]];
bx  = max(bx0, max([for (p=kp_xy) abs(p[0])]) + 7);   // back plate half width
pw_min = 2*(max([for (p=kp_xy) abs(p[0])]) + hanger_pin_r(kp, c) + 1 + pot_wall);   // the pins' keyholes inside the side walls
pw = pot_width  > 0 ? (pot_style == "stl" ? pot_width : max(pot_width, pw_min)) : 2*bx + 2*pot_wall + 16;
pw_note = pot_width > 0 && pot_style != "stl" && pot_width < pw_min - 0.01 ? str("pot_width ", pot_width, " leaves no room for the keyhole pins; made ", round(pw_min*10)/10, " wide. ") : "";
pd = pot_depth  > 0 ? pot_depth  : (use_head ? z_hb + 0.75*hd : zt + 30);
// pot pattern (round and box pots): the walls are a container_wall over the outline without its back edge
pat_on = pot_pattern != "solid" && (pot_style == "round" || pot_style == "box" || pot_style == "bowl");
function opts_for(name) =
    name == "hex_honeycomb" ? [["orient", hex_orient]] :
    name == "basket_weave" || name == "tri_weave" ? [["style", strand_style]] :
    name == "voronoi" ? [["round", voronoi_round]] :
    name == "sandy" ? pattern_sandy_opts(sandy_holes, sandy_hole_min, sandy_hole_max, sandy_cavities, sandy_cavity_size, sandy_pores, sandy_rough, sandy_basins, sandy_depth_min, sandy_grain, sandy_grain_size, sandy_steps) :
    name == "flowing_waves" ? [["amplitude", wave_amplitude], ["wavelength", wave_length]] :
    name == "concentric_ripples" ? [["spokes", ripple_spokes]] :
    name == "cube_rosette" ? [["cubes", cube_density]] :
    name == "fluted" ? [["style", flute_style], ["orient", flute_orient]] : [];
pot_spec = pat_on ? pattern_sized(pot_pattern, 1, pot_cell, pot_strut, pot_angle, pot_seed, opts_for(pot_pattern), min_strut=min_strut, min_opening=min_opening) : undef;
pot_mode0 = pot_style == "bowl" ? (pot_pattern_mode == "open_lattice" ? "through_cut" : pot_pattern_mode == "overlay" ? "raised" : pot_pattern_mode) : pot_pattern_mode;
pot_mode = pat_on ? container_safe_mode(pot_mode0, pot_spec) : "solid";
ko_g = pot_mode == "raised" || pot_mode == "overlay" ? pot_relief + 0.5 : 0;   // a raised relief standing out past a cut would leave specks: cut round the head that much wider
pat_note = pot_pattern != "solid" && !pat_on ? str("pot_pattern: a ", pot_style, " pot takes no pattern (it stays as it is). ") :
           pat_on && pot_mode != pot_pattern_mode ? str("pot_pattern: ", pot_pattern_mode, " is made as ", pot_mode, " here", pot_mode0 == pot_pattern_mode ? " (cut through, the pattern would fall apart)" : " on the bowl", ". ") : "";
// rough return check: the arms must not pass the vertical, or their weight stops pulling the hook back up
sw_note = sw && sw_up > 85 ? str("swing: the arms rise to ", round(sw_up), " degrees; above about 85 their weight no longer lifts the hook back. Lower swing_rest or swing_angle.") : "";
stl_note = str(pot_style == "stl" && pot_stl == "" ? "pot_style stl needs pot_stl (a file name); no pot drawn. " : "",
               head_style == "stl" && head_stl == "" ? "head_style stl needs head_stl; no head drawn. " : "",
               sw && tentacle_style == "stl" && tentacle_stl == "" ? "tentacle_style stl needs tentacle_stl; no tentacles drawn." : "");
// attachment plates in the back plate
a_fit = attach_fit(attach_type, attach_size, by1 - by0, thickness=tb);
a_type = a_fit[0]; a_size = a_fit[1];
a_x = attach_xs(attach_count, 2*bx, a_type, 0, undef, a_size);
a_y = attach_y((by0 + by1)/2);
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth, roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth,
                     slide_axis=slide_axis, track_len=track_len, ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
// motion tags for the configurator's animation: move = shift at full pull, turn = axis, pivot, degrees at full pull
function mv(dy) = str("move=0,", dy, ",0");
function tn(x, deg) = str("turn=0,0,1,", x, ",0,0,", deg);
all = !is_undef($all_parts) && $all_parts;        // the tools ask for every part the model can have

// browser configurator: animate the hook (no re-render), wall view, file pickers for the STL settings (each file is
// moved so that [x, y, z] side of its box is at 0: the pot and head sit on their bottom with the wall side at 0, a
// tentacle starts at its left end)
configurator = [["animate", "pull"], ["view", "wall"],
                ["upload", "pot_stl", "mid", "max", "min"], ["upload", "head_stl", "mid", "max", "min"],
                ["upload", "tentacle_stl", "min", "max", "min"]];
// tables read by the tools: parts (id, label, note, pull-apart, colour, tags), checks, report
parts = [
  ["back", "Back plate", "PLA / PETG", [0, 0, -40], COL_GREY, "print=x0"],
  ["slider", "Hook rack", "PLA / PETG", [0, 0, 25], COL_BRASS, "print=x0", mv(-stroke)],
  ["hook", "Hook", "PETG", [0, -25, 25], COL_BRASS, "print=y90", mv(-stroke)],
  ["gear1", sw ? "Gear, left" : "Gear", "PLA / PETG", [sw ? -20 : 0, 0, 35], COL_GOLD, "print=x0", tn(gear_xs[0], sw ? -turn : turn)],
  if (sw || all) ["gear2", "Gear, right", "PLA / PETG", [20, 0, 35], COL_GOLD, "print=x0", tn(gx, turn)],
  if (sw || all) ["arm1", "Arm, left", "PLA", [-25, 0, 45], COL_GOLD, "print=x0", tn(-gx, -turn)],
  if (sw || all) ["arm2", "Arm, right", "PLA", [25, 0, 45], COL_GOLD, "print=x0", tn(gx, turn)],
  if (!sw || all) ["stem", "Lifting stem", "PLA / PETG", [15, 0, 25], COL_BRASS, "print=x0", mv(stroke)],
  if (use_pot || all) ["pot", "Pot", "PLA", [0, -20, 70], COL_TAN, "print=x90"],
  if (use_head || all) ["head", "Head", "PLA", [0, 20, 90], "#6b4fc8", "print=x90", "plate=head", "mat=PLA purple", if (!sw) mv(stroke)],
  if ((use_head && (head_style == "octopus" || head_style == "flower")) || all)
    ["eyes", head_style == "flower" ? "Flower centre" : "Eyes", "PLA", [0, 20, 100], COL_WHITE, "print=x90", "plate=head", "mat=PLA white",
     str("pieces=", head_style == "flower" ? 1 : 2), if (!sw) mv(stroke)],
  if ((use_head && head_style == "octopus") || all)
    ["pupils", "Pupils", "PLA", [0, 20, 105], COL_BLACK, "print=x90", "plate=head", "mat=PLA black", "pieces=2", if (!sw) mv(stroke)],
  if (use_tent || all) ["tentacle1", "Tentacle, left", "PLA", [-35, 0, 60], "#6b4fc8", "print=x0", tn(-gx, -turn)],
  if (use_tent || all) ["tentacle2", "Tentacle, right", "PLA", [35, 0, 60], "#6b4fc8", "print=x0", tn(gx, turn)],
  each attach_rows(a_type, len(a_x), attach_joint, [0, 0, -70], opts=a_opts)
];
checks = [];
report = [["indicator", indicator], ["gear teeth", gz], ["gear pitch diameter", 2*rp],
          ["swing rest / keys (deg)", sw ? str(swing_rest, " / ", round(sw_up*10)/10) : "-"],
          ["popup rise (mm)", sw ? "-" : stroke],
          ["back plate w x h", str(2*bx, " x ", by1 - by0)], ["pot w x d x h", str(pw, " x ", pd, " x ", ph, pw_note != "" ? " (widened for the pins)" : "")],
          ["pot pins", len(kp_xy)], ["pot end band (mm)", !pat_on ? "-" : pot_eb > pot_end_band + 0.01 ? str(pot_eb, " (raised from ", pot_end_band, " for the pin strips)") : pot_eb],
          ["return spring", !sp ? "none" : spl ? str("pull, ", spring_d, " x ", spring_len, " mm, wire ", spring_wire, ": stretched ", spring_preload, " mm with no keys, ", spring_preload + stroke, " with keys")
                                         : str(spring_d, " x ", spring_len, " mm, wire ", spring_wire, ": ", round(sp_lr*10)/10, " mm long with no keys, ", round(sp_in*10)/10, " with keys")],
          ["spring force no keys / keys (g)", !sp || spring_rate <= 0 ? "-" : let(pre = spl ? spring_preload : sp_pre) str(round(spring_rate*pre/0.00981), " / ", round(spring_rate*(pre + stroke)/0.00981))], ["hook below pot / reach (mm)", str(hook_len, " / ", hook_reach)]];

// ---------- 2D shapes ----------
module rrect(x0, y0, x1, y1, r=3) { translate([x0 + r, y0 + r]) offset(r=r) square([x1 - x0 - 2*r, y1 - y0 - 2*r]); }
// a rack bar between y0 and y1 (rest position), centred on x = 0, teeth from t0 to t1 on the sides in `sides`
// (-1 = left, 1 = right)
module bar_2d(y0, y1, t0, t1, sides, phase=0) {
    difference() {
        translate([-bw, y0]) square([2*bw, y1 - y0]);
        for (sd=sides) translate([sd*(rh - 1.25*m), t0]) translate([sd > 0 ? 0 : -2.25*m - 0.5, 0]) square([2.25*m + 0.5, t1 - t0]);
    }
    for (sd=sides) translate([sd*rh, phase]) mirror([sd < 0 ? 1 : 0, 0]) rack_2d(m, t0 - phase, t1 - phase, body=0.5);
}
// half ellipse (front half: y <= 0) in print frame
module half_ellipse(a, b) { intersection() { scale([a, b]) circle(1, $fn=96); translate([-a - 1, -b - 1]) square([2*a + 2, b + 1]); } }

// ---------- back plate ----------
module guide(x, y0, y1, ztop=zt) {
    difference() {
        translate([x - gw, y0, tb - 0.01]) cube([2*gw, y1 - y0, ztop - tb + 0.01]);
        translate([x - bw - cg, y0 - 1, sp ? zb - cg : tb - 1]) cube([2*(bw + cg), y1 - y0 + 2, zf + cg + 0.2 - (sp ? zb - cg : tb - 1)]);
    }
}
module post(x) {
    translate([x, 0, tb - 0.01]) difference() {
        union() {
            cylinder(d=post_d + 3, h=zb - tb + 0.01);                                     // bearing collar
            cylinder(d=post_d, h=post_top - tb - 0.5);
            translate([0, 0, post_top - tb - 0.5]) cylinder(d1=post_d, d2=post_d - 1, h=0.5);
        }
        translate([0, 0, pin_z - tb]) rotate([0, 90, 0]) cylinder(d=pin_d + 0.2, h=post_d + 2, center=true, $fn=16);
    }
}
module back_plate() {
    difference() {
        union() {
            hull() {                                   // plate with 1 mm chamfered front edge
                linear_extrude(tb - 1) rrect(-bx, by0, bx, by1, 6);
                linear_extrude(tb) offset(delta=-1) rrect(-bx, by0, bx, by1, 6);
            }
            if (sw) {
                guide(0, ylg0, ylg1); guide(0, yug0, yug1, z_hb);                 // upper guide carries the head peg
                translate([0, y_peg, z_hb - 0.01]) peg();
            } else {
                for (x=[hook_x, stem_x]) { guide(x, ylg0, ylg1); guide(x, yug0, yug1); }
            }
            for (x=gear_xs) post(x);
            for (p=kp_xy) translate([p[0], p[1], tb - 0.01]) hanger_pin(kp, c);
            if (sp && !spl) translate([sp_x, sp_y0, tb - 0.01]) spring_cup(spring_d, sp_in);
            if (spl) {
                translate([sp_x, sp_yt, tb]) spring_hook_anchor(sp_zs - tb, pin_d, max(2, spring_wire + 1));
                translate([sp_x + sp_side*1, sp_y0, tb - 0.01]) mirror([sp_side < 0 ? 1 : 0, 0, 0]) cube([4, 3, zf - tb + 0.01]);   // down stop under the arm's end
            }
        }
        attach_sockets(a_type, a_size, a_x, a_y);
    }
}
// square peg pointing +z from z = 0, chamfered tip
module peg() {
    translate([-peg_s/2, -peg_s/2, 0]) cube([peg_s, peg_s, peg_l - 0.6]);
    hull() { translate([-peg_s/2, -peg_s/2, peg_l - 0.61]) cube([peg_s, peg_s, 0.01]); translate([-peg_s/2 + 0.6, -peg_s/2 + 0.6, peg_l - 0.01]) cube([peg_s - 1.2, peg_s - 1.2, 0.01]); }
}
// socket for the peg, into a part whose back face is z = 0 (cutter)
module peg_socket() { translate([-peg_s/2 - pc, -peg_s/2 - pc, -1]) cube([peg_s + 2*pc, peg_s + 2*pc, peg_l + 1.5]); }

// ---------- moving parts (rest position; the assembly moves them) ----------
module slider() {                                  // hook rack: teeth, stop head on top, pin hole at the bottom
    y0 = ylg0 - fork_d; y1 = y_hd + head_h;
    sides = sw ? [-1, 1] : [1];
    dx = sp_x - hook_x;                            // spring axis from the bar's centre
    difference() {
        translate([hook_x, 0, zb]) {
            linear_extrude(g) {
                bar_2d(y0, y1 - head_h + 0.01, -ro - 2, stroke + ro + 2, sides);
                translate([-gw, y1 - head_h]) square([2*gw, head_h]);
                if (sp && !spl) translate([min(-gw, dx - sp_r), y1 - head_h]) square([max(gw, dx + sp_r) - min(-gw, dx - sp_r), head_h]);   // arm over the spring
                if (spl) difference() {            // arm out to past the spring's axis, its loop in a groove on top
                    translate([min(-gw, dx - 5), y1 - head_h]) square([max(gw, dx + 5) - min(-gw, dx - 5), head_h]);
                    translate([dx - spring_wire/2 - 0.4, y1 - sp_gr]) square([spring_wire + 0.8, sp_gr + 1]);
                }
            }
            if (sp && !spl && sp_pw >= 1)          // pin into the spring (from the print bed up, around the spring's axis)
                translate([dx - sp_pw, y_hd - sp_in + 1, 0]) cube([2*sp_pw, sp_in - 1 + 0.01, min(g, 2*sp_hz)]);
        }
        hook_socket();
    }
    translate([hook_x, 0, 0]) difference() {      // the bottom block (chamfered below), with the hook's socket
        hull() {
            translate([-bw + 0.8, y0, hb_z0]) cube([2*bw - 1.6, fork_d, hb_z1 - hb_z0]);
            translate([-bw, y0 + 0.8, hb_z0]) cube([2*bw, fork_d - 0.8, hb_z1 - hb_z0]);
        }
        translate([-hook_x, 0, 0]) hook_socket();
    }
}
// shaft profile in the XZ plane round the shaft's axis (one corner chamfered: a key)
module hook_shaft_2d(d=0) offset(delta=d) polygon([[-hk_sx/2, -hk_sz/2], [hk_sx/2, -hk_sz/2], [hk_sx/2, hk_sz/2 - hk_k], [hk_sx/2 - hk_k, hk_sz/2], [-hk_sx/2, hk_sz/2]]);
// socket in the rack's bottom block (cutter): the shaft from below, the magnets above it
module hook_socket() {
    y0 = ylg0 - fork_d;
    translate([hook_x, y0 - 1, hk_zc]) rotate([-90, 0, 0]) mirror([0, 1, 0]) linear_extrude(hk_len + 1 + 0.3) hook_shaft_2d(hk_c);
    if (hk_mag) translate([hook_x, y0 + hk_len + 0.2, hk_zc]) rotate([-90, 0, 0]) cylinder(d=hook_magnet_d + 0.3, h=hk_ml, $fn=32);
}
module stem() {                                    // popup: rack rising on the right of the gear, bracket + head peg on top
    translate([stem_x, 0, zb]) linear_extrude(g) {
        bar_2d(ylg0, ybr0 + 0.01, -ro - stroke - 2, ro + 2, [-1], gz % 2 == 1 ? gear_pitch(m)/2 : 0);   // odd teeth: a gap faces the stem
        translate([-stem_x - 6, ybr0]) square([stem_x + 6 + bw, 10]);
    }
    translate([-6, ybr0, zf - 0.01]) cube([12, 10, z_hb - zf + 0.01]);
    translate([0, y_peg, z_hb - 0.01]) peg();
}
module gear_part(x) {                              // gear on its post, hub in front (hex for the arm)
    translate([x, 0, zb]) {
        linear_extrude(g) gear_2d(m, gz, bore=post_d + 2*c);
        translate([0, 0, g - 0.01]) linear_extrude(hub_h + 0.01) difference() { circle(d=hex/cos(30), $fn=6); circle(d=post_d + 2*c, $fn=32); }
    }
}
// gear orientation at rest: a tooth points at the rack (gear right of the rack: turned 180 degrees)
function gear_rot(x) = (x > hook_x ? 180 : 0);
module arm_part() {                                // right arm along +x from its pivot, at rest angle 0 (rotated by the assembly)
    translate([0, 0, zf]) difference() {
        linear_extrude(ta) hull() { circle(d=hex/cos(30) + 5); translate([arm_len, 0]) circle(d=aw); }
        translate([0, 0, -1]) linear_extrude(ta + 2) rotate(-swing_rest) circle(d=(hex + 2*0.15)/cos(30), $fn=6);   // keyed to the gear's hub at rest
    }
    translate([arm_len, 0, zf + ta - 0.01]) peg();
}
module hook_part() {                               // J hook below the rack: its shaft is glued into the rack's bottom block
    zc = hk_zc; w = 7;                             // shank centre and width (z)
    ys = ylg0 - fork_d - c;                        // top of the shank (a gap below the block)
    rj = max(4, (hook_reach - zc - w/2)/2);        // J radius
    yb = ylg0 - hook_len;                          // bottom of the shank
    module chamfered(t, cf=0.8) {
        translate([0, 0, -t/2]) {
            linear_extrude(cf) offset(delta=-cf/2) children();
            translate([0, 0, cf/2]) linear_extrude(t - cf) children();
            translate([0, 0, t - cf]) linear_extrude(cf) offset(delta=-cf/2) children();
        }
    }
    union() {
        translate([hook_x, ys - 0.01, zc]) rotate([-90, 0, 0]) mirror([0, 1, 0]) {                            // shaft, 45 degree tip
            linear_extrude(hk_len + c - 0.6) hook_shaft_2d();
            translate([0, 0, hk_len + c - 0.61]) linear_extrude(0.6, scale=[(hk_sx - 1.2)/hk_sx, (hk_sz - 1.2)/hk_sz]) hook_shaft_2d();
        }
        translate([hook_x, 0, 0]) rotate([0, 90, 0]) rotate([0, 0, 90]) {   // 2D (u = y, v = z), extruded along x
            chamfered(hook_t) union() {
                translate([yb, zc - w/2]) square([ys - yb, w]);                                                    // shank
                translate([yb, zc + rj]) difference() {                                                         // J bowl
                    circle(r=rj + w/2, $fn=64); circle(r=rj - w/2, $fn=64); translate([0, -rj - w]) square(2*(rj + w));
                }
                translate([yb, zc + 2*rj - w/2]) square([0.6*rj + 0.01, w]);                                     // tip
                translate([yb + 0.6*rj, zc + 2*rj]) circle(d=w);
            }
        }
    }
}

// ---------- visible parts in print frame (Z up, front towards -Y, back face y = 0) ----------
module pot_shape() {
    a = pw/2; b = pd; h = ph; w = pot_wall; r = min(10, h/4);
    if (pot_style == "stl") translate(pot_offset) rotate(pot_rotate) scale(pot_scale) import(pot_stl);
    else if (pot_style == "bowl") {
        if (!pat_on) bowl();
        else {                                     // a radial cutter of the pattern (lib/container.scad), see cut()
            gr = pot_relief + 1;
            if (pot_mode == "through_cut") difference() { bowl(); cut("cells"); }
            else if (pot_mode == "recessed") difference() { bowl(); intersection() { cut("lines"); difference() { ell(0.01); ell(-pot_relief); } } }
            else union() { bowl(); intersection() { cut("lines"); difference() { ell(pot_relief); ell(-0.01); } translate([-a - gr, -b - gr, 0]) cube([2*(a + gr), b + gr, h]); } }
        }
    }
    else if (!pat_on) plain();
    else {                                         // the plain pot below the walls, then the patterned walls
        pts = pot_pts(a, b);
        zlo = r + w;                               // walls start above the chamfered foot
        difference() { plain(); translate([0, 0, zlo]) linear_extrude(h) difference() { offset(delta=1) polygon(pts); offset(delta=-w + 0.01) polygon(pts); } }
        intersection() {
            container_wall(pts, 0, len(pts) - 2, w, h, function(p) h, pot_spec, pot_mode, [pot_eb, zlo + pot_base_band, pot_rim_band],
                           pot_mode == "overlay" ? min(pot_relief, 0.4) : pot_relief, pot_relief, fit=false);
            translate([-a - 10, -b - 10, zlo - 0.05]) cube([2*a + 20, b + 20, h]);   // only above the foot: below it the wall's faces lay on the foot's and left seams
        }
    }
    // the pattern's cutter in the band where the bowl is at least 80 % of its rim (there it keeps its size)
    module cut(kind) let(gr = pot_relief + 1, pts = pot_pts(a + gr, b + gr, "round"))
        container_wall_cutter(pts, 0, len(pts) - 2, h, [max(0.3*h, w + 0.15*h + pot_base_band), h - pot_rim_band], pot_spec, 0.2*a + w + gr + 2, pot_eb, kind);
    module ell(d) translate([0, 0, h]) scale([a + d, b + d, h/0.85 + d]) sphere(1, $fn=96);
    module bowl() difference() {
        intersection() { ell(0); translate([-a - 1, -b - 1, 0]) cube([2*a + 2, b + 1, h]); }
        intersection() { translate([0, 0, h]) scale([a - w, b - w, h/0.85 - w]) sphere(1, $fn=96); translate([-a, -b, w + 0.15*h]) cube([2*a, b + 1, h]); }
    }
    module plain() difference() {
        hull() { translate([0, 0, r]) linear_extrude(h - r) outline_2d(a, b, 0); linear_extrude(0.01) outline_2d(a, b, r); }
        hull() { translate([0, 0, w + r]) linear_extrude(h) outline_2d(a, b, w); translate([0, 0, w]) linear_extrude(0.01) outline_2d(a, b, w + r); }
    }
    module outline_2d(a, b, i) {
        if (pot_style == "box") translate([-a + i, -b + i]) offset(r=min(12, a - i - 1)) offset(delta=-min(12, a - i - 1)) square([2*(a - i), b - i + 1]);
        else intersection() { half_ellipse(a - i, b - i); translate([-a, -b]) square([2*a, b + 1]); }
    }
}
// the pot's outline (outer face, print frame) as points: from the back left round the front to the back right; the
// last edge (back right to back left) is the open back against the back plate
function pot_pts(a, b, style=pot_style) = style == "box"
    ? let(rr = min(12, a - 1, b - 1)) concat([[-a, 1]], [for (i=[0:6]) let(q = 180 + i*15) [-a + rr + rr*cos(q), -b + rr + rr*sin(q)]],
                                           [for (i=[0:6]) let(q = 270 + i*15) [a - rr + rr*cos(q), -b + rr + rr*sin(q)]], [[a, 1]])
    : concat([[-a, 1]], [for (i=[0:48]) let(q = 180 + i*3.75) [a*cos(q), b*sin(q)]], [[a, 1]]);
module head_shape() {                              // origin: back face centre at the head's bottom
    if (head_style == "stl") translate(head_offset) rotate(head_rotate) scale(head_scale) import(head_stl);
    else if (head_style == "ball") intersection() { translate([0, -hd/2, hh/2]) scale([hs/2, hd/2, hh/2]) sphere(1, $fn=72); translate([-hs, -hd, 0.15*hh]) cube([2*hs, hd, hh]); }
    else if (head_style == "flower") flower(false);
    else octopus(false);
}
module octopus(eyes) {                             // mantle, then eye whites, then pupils
    ec = [0.2*hs, -0.82*hd, 0.42*hh]; er = 0.15*hs;   // eye centre (on the front), eye radius
    module mantle() intersection() {
        translate([0, -0.5*hd, 0.55*hh]) scale([hs/2, hd/2, 0.55*hh]) sphere(1, $fn=72);
        translate([-hs, -hd, 0.16*hh]) cube([2*hs, hd, hh]);   // flat bottom where the sides reach 45 degrees
    }
    module eye() for (sx=[-1, 1]) translate([sx*ec[0], ec[1], ec[2]]) scale([1, 0.7, 1]) sphere(er, $fn=48);
    module pupil() for (sx=[-1, 1]) translate([sx*ec[0], ec[1] - 0.6*er, ec[2]]) scale([1, 0.5, 1.2]) sphere(0.5*er, $fn=32);
    if (eyes == false) difference() { mantle(); eye(); }
    else if (eyes == "white") difference() { eye(); mantle(); pupil(); }
    else difference() { pupil(); eye_body(); }
    module eye_body() union() { mantle(); scale(1) eye(); }
}
module flower(centre) {                            // petals (head part) + centre disc (second colour)
    t = 0.18*hs;
    if (centre) translate([0, -t - 0.01, hh/2]) rotate([90, 0, 0]) cylinder(r1=0.18*hs, r2=0.14*hs, h=0.08*hs, $fn=48);
    else translate([0, 0, hh/2]) rotate([90, 0, 0]) {
        cylinder(r=0.2*hs, h=t, $fn=48);
        for (i=[0:7]) rotate(i*45 + 22.5) hull() { cylinder(r=0.08*hs, h=t*0.6); translate([0.36*hs, 0]) scale([1, 0.55]) cylinder(r=0.14*hs, h=t*0.6); }
    }
}
module tentacle_shape() {                          // right tentacle; origin = the peg (root centre, back face)
    if (tentacle_style == "stl") rotate(tentacle_rotate) translate([-tentacle_d/2, -tentacle_d/2, 0]) rotate([-90, 0, 0]) translate(tentacle_offset) scale(tentacle_scale) import(tentacle_stl);
    else {
        n = 14; r0 = tentacle_d/2; L = tentacle_len;
        dirs = [for (i=[0:n]) tentacle_curl*pow(i/n, 2.2)];
        pts = [for (i=[0:n]) [sum([for (j=[0:1:i-1]) L/n*cos(dirs[j])]) , sum([for (j=[0:1:i-1]) L/n*sin(dirs[j])])]];
        rad = [for (i=[0:n]) r0*(1 - 0.72*i/n)];
        intersection() {
            for (i=[0:n-1]) hull() for (k=[i, i + 1])
                translate([pts[k][0], pts[k][1], 0.55*rad[k]]) if (tentacle_style == "fin") scale([1, 1, 0.45]) sphere(rad[k], $fn=24); else sphere(rad[k], $fn=24);
            translate([-L, -L, 0]) cube([3*L, 3*L, 2*r0]);
        }
    }
}

// ---------- fitting: what the pot must leave room for (host frame) ----------
// everything fixed or moving in front of the wall, extended back to the wall (the pot is pushed on from the front)
module keepout() {
    for (d=[0, kp_drop]) translate([0, d, 0]) {
        translate([0, 0, -50]) linear_extrude(tb + c + 50) offset(delta=c) rrect(-bx, by0, bx, by1, 6);
        // guides, posts, gears, racks (with their travel)
        translate([0, 0, -50]) linear_extrude(zt + c + 50) {
            for (x=(sw ? [0] : [hook_x, stem_x])) { translate([x - gw - c, ylg0 - stroke]) square([2*(gw + c), ylg1 - ylg0 + stroke]); translate([x - gw - c, yug0]) square([2*(gw + c), y_hd + head_h + c - yug0]); }
            for (x=gear_xs) translate([x, 0]) circle(r=ro + 1);
            translate([hook_x - bw - c, ylg0 - stroke - fork_d]) square([2*(bw + c), yug1 - ylg0 + 2*stroke + fork_d]);
            if (sp) translate([sp_x - sp_r - 1.6 - c, sp_y0 - c]) square([2*(sp_r + 1.6 + c), (spl ? sp_yt + 2.5 : y_hd + head_h) + c - sp_y0]);   // spring (cup or anchor) and arm
            if (!sw) translate([stem_x - bw - c, ylg0]) square([2*(bw + c), yug1 + stroke + 10 - ylg0]);
        }
        translate([0, 0, -50]) linear_extrude(post_top + c + 50) for (x=gear_xs) translate([x, 0]) circle(d=hex/cos(30) + 6);
        if (sw) {
            translate([0, 0, -50]) linear_extrude(z_hb + peg_l + 50) translate([-gw - c, yug0]) square([2*(gw + c), yug1 - yug0]);
            // arms and tentacles: the swept sector of each side, from the rest angle to the raised angle
            mg = atan((tentacle_d/2 + 2)/arm_len);
            rz = tentacle_style == "stl" ? tentacle_rotate[2] : 0;   // a turned tentacle file sweeps that much further
            for (sd=[-1, 1]) translate([sd*gx, 0, zf - c]) linear_extrude(tent_z + tentacle_d + 1 - zf + c)   // (behind the arms the pot keeps its back: room for the pins' strips)
                mirror([sd < 0 ? 1 : 0, 0]) rotate(swing_rest - mg + min(0, rz)) polygon([[0, 0], for (a=[0:5:sw_up - swing_rest + 2*mg + abs(rz)]) polar(arm_len + tentacle_len + tentacle_d + 20, a), polar(arm_len + tentacle_len + tentacle_d + 20, sw_up - swing_rest + 2*mg + abs(rz))]);
        } else {
            translate([0, 0, -50]) linear_extrude(z_hb + 50) translate([-8, ybr0 - 1]) square([16, 12 + stroke]);
        }
        if (use_head) hull() for (d2=[0, sw ? 0 : stroke], z=[0, -60]) translate([0, d2, z]) head_placed(ko_g);   // two copies only: each one renders the whole head
    }
}
module head_placed(g=0) translate([0, y_peg - hp_h, z_hb]) rotate([-90, 0, 0])   // g: grown by about g mm all round (scaled about its centre)
    translate([0, -hd/2, hh/2]) scale([1 + 2*g/hs, 1 + 2*g/hd, 1 + 2*g/hh]) translate([0, hd/2, -hh/2]) head_shape();
// plates in the pot's back that hook onto the keyhole pins
module kp_plates() for (p=kp_xy) translate([p[0], p[1], tb])
    hanger_plate(kp, p[0] > 0 ? -7 : kp_end - pw/2 - p[0], p[0] > 0 ? pw/2 - kp_end - p[0] : 7, c);
kp_end = pot_wall/2 + 0.4;   // strips end inside the side walls (the pot has no back wall); through them they met pattern holes edge on edge
module kp_cuts() for (p=kp_xy) translate([p[0], p[1], tb]) hanger_cut(kp, c, back=tb + 1);
module pot_placed() translate([0, ylg0, 0]) rotate([-90, 0, 0]) pot_shape();
module pot_part() {
    difference() {
        union() {
            pot_placed();
            intersection() { kp_plates(); hull() pot_placed(); }
        }
        keepout();
        kp_cuts();
    }
}
module head_part() {
    difference() {
        union() {
            head_placed();
            if (head_style == "stl") intersection() { translate([-8, y_peg - 8, z_hb]) cube([16, 16, peg_l + 3]); hull() head_placed(); }
        }
        translate([0, y_peg, z_hb]) peg_socket();
    }
}
module tentacle_part() {                           // right tentacle at rest angle 0, root on the arm's peg
    translate([gx + arm_len, 0, tent_z]) difference() {
        union() {
            tentacle_shape();
            if (tentacle_style == "stl") intersection() { translate([-7, -7, 0]) cube([14, 14, peg_l + 3]); hull() tentacle_shape(); }
        }
        peg_socket();
    }
}

// ---------- assembly ----------
attach_note(a_fit[2]);
if (sw_note != "") echo(str("WARNING: ", sw_note));
if (sp_note != "") echo(str("WARNING: ", sp_note));
if (pat_note != "") echo(str("WARNING: ", pat_note));
if (pw_note != "") echo(str("WARNING: ", pw_note));
if (hk_note != "") echo(str("WARNING: ", hk_note));
if (stl_note != "") echo(str("WARNING: ", stl_note));
a_now = swing_rest + pp*turn;                      // arm angle now
module at_arm(sd) translate([sd*gx, 0, 0]) rotate(sd > 0 ? a_now : -a_now) translate([-sd*gx, 0, 0]) if (sd > 0) children(); else mirror([1, 0, 0]) children();

pick("back") back_plate();
pick("slider") translate([0, -s, 0]) slider();
pick("hook") translate([0, -s, 0]) hook_part();
pick("gear1") translate([gear_xs[0], 0, 0]) rotate(gear_rot(gear_xs[0]) + (sw ? -1 : 1)*pp*turn) translate([-gear_xs[0], 0, 0]) gear_part(gear_xs[0]);
if (sw) pick("gear2") translate([gx, 0, 0]) rotate(gear_rot(gx) + pp*turn) translate([-gx, 0, 0]) gear_part(gx);
if (sw) {
    pick("arm1") at_arm(-1) translate([gx, 0, 0]) arm_part();
    pick("arm2") at_arm(1) translate([gx, 0, 0]) arm_part();
    if (use_tent) {
        pick("tentacle1") at_arm(-1) tentacle_part();
        pick("tentacle2") at_arm(1) tentacle_part();
    }
}
if (!sw) pick("stem") translate([0, s, 0]) stem();
if (use_pot) pick("pot") pot_part();
if (use_head) translate([0, sw ? 0 : s, 0]) {
    pick("head") head_part();
    if (head_style == "octopus") {
        pick("eyes") translate([0, y_peg - hp_h, z_hb]) rotate([-90, 0, 0]) octopus("white");
        pick("pupils") translate([0, y_peg - hp_h, z_hb]) rotate([-90, 0, 0]) octopus("pupil");
    }
    if (head_style == "flower") pick("eyes") translate([0, y_peg - hp_h, z_hb]) rotate([-90, 0, 0]) flower(true);
}
attach_all(part, a_type, a_size, a_x, a_y, a_opts, by0, by1, attach_joint);
