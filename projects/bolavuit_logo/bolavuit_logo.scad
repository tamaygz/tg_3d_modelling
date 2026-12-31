// Bola Vuit logo: 8-ball, laurel wreath, ribbon banner and lettering
// exact = the original artwork's elements, 1:1 (lib/emblems/bolavuit.scad);
// rebuilt = the same design from the generic, adjustable generators in lib/emblem.scad.
include <../../lib/core.scad>
use <../../lib/emblem.scad>
use <../../lib/emblems/bolavuit.scad>
use <../../lib/fonts.scad>
// fitted layout data for the rebuilt version
include <../../lib/emblems/bolavuit_rebuilt.scad>
use <../../lib/attach.scad>

part = "all";                    // which part to export ("all" = assembly)

/* [Logo] */
// width of the logo artwork (mm); a plaque adds its margin around it
logo_width = 120; // [30:5:400]
// exact = the original artwork, element by element; rebuilt = adjustable generic elements (settings below)
source = "exact"; // [exact, rebuilt]
// rebuilt only: banner text and ball number. The original text, font and size use the letter-by-letter fitted
// placement; anything else is set on the same curve by the generic text layout and condensed to fit the banner.
banner_text = "BOLA VUIT";
// number on the ball
ball_number = 8;

/* [Elements] */
// show the ball
show_ball = true;
// show the laurel wreath
show_wreath = true;
// show the banner
show_banner = true;
// show the banner text
show_text = true;
// rebuilt only: leaf layout: fitted = the original's 9 leaves per side; generated = repeating leaf groups
leaf_layout = "fitted"; // [fitted, generated]
// generated layout: leaf groups per branch (3 leaves each)
leaf_groups = 3; // [1:1:6]
// generated layout: leaf length (px of the 1809 px original)
leaf_len = 324;
// leaf shape
leaf_style = "almond"; // [almond, pointed, round]
// banner drawn as an outline (like the original) or filled
banner_style = "outline"; // [outline, filled]
// generated layout: bow under the banner
banner_bow = true;
// generated layout: small ears at the band's top corners
banner_ears = true;
// lettering font (the original "BOLA VUIT" uses Source Serif 4 Bold, the closest open match)
font_style = "book serif bold"; // [book serif bold, serif bold, serif, sans bold, sans, round sans bold]
// letter height, 1 = like the original; other values (and other text or fonts) use the generic layout below
text_size = 1; // [0.5:0.05:1.3]
// share of the banner's text space the text may use: longer text is condensed (then shrunk) to fit
text_fill = 1; // [0.4:0.05:1]

/* [Plaque] */
// background: square (like the original), round, silhouette (follows the outline), none (artwork only)
base_shape = "silhouette"; // [square, round, silhouette, none]
// base thickness (mm)
base_t = 2.4;
// artwork: raised above the base, or inlaid flush (2-colour print)
art_style = "raised"; // [raised, inlay]
// artwork height (raised) or inlay depth (mm)
art_h = 0.8;

/* [Attachment] */
// how it mounts: plates snap into sockets in the back of the base, centred on the ball (none = plain back);
// the base is made as thick as the sockets need (5.2 mm)
attach_type = "none"; // [none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe]
// plate size: S 30 x 30, M 45 x 40, L 60 x 50 mm (a smaller one is used if it does not fit)
attach_size = "S"; // [S, M, L]
// number of plates side by side (fewer are used if they do not fit)
attach_count = 1; // [1:1:2]
// ball joint between the host and the plate: turn and tilt it freely, the lock ring clamps it
attach_joint = "none"; // [none, ball, angle]
// angle joint: how far the host is angled (degrees; + = leans back and faces up, or faces left)
attach_angle = 30; // [-75:5:75]
// angle joint: tilt = the host faces up or down, turn = it faces left or right
attach_angle_axis = "tilt"; // [tilt, turn]
// slide: the track runs horizontally (slide the host along it) or vertically (drop the host onto it)
slide_axis = "horizontal"; // [horizontal, vertical]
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
probe = 0;                                    // 1 = export the 2D artwork only (for overlay checks)
PXW = 1809; PXH = 1716;                       // frame of the original artwork (px)
k = logo_width / bv_art_w();                  // px -> mm (artwork width = logo_width)
STROKE = BVR_BANNER[7];
// the original text, font and size use the fitted letter-by-letter placement; anything else the generic layout
FITTED_TEXT = banner_text == "BOLA VUIT" && font_style == "book serif bold" && text_size == 1 && text_fill == 1;                       // banner outline width (px)

// ---------- mounting: sockets in the back of the base, centred on the ball (its solid disc carries them) ----------
want_att = attach_type != "none" && base_shape != "none";
ball_c = BVR_BALL_C*k; ball_room = BVR_BALL[0]*k/sqrt(2);         // square inside the ball disc
a_fit = want_att ? attach_fit(attach_type, attach_size, ball_room, margin=0) : ["none", attach_size, ""];
a_type = a_fit[0]; a_size = a_fit[1];
bt = a_type != "none" ? max(base_t, attach_host_t()) : base_t;     // the sockets need 5.2 mm of base
a_x = attach_xs(attach_count, ball_room, a_type, centre=ball_c[0], size=a_size);
a_y = attach_y(ball_c[1]);
a_opts = attach_opts(screw_d=screw_d, head_d=screw_head_d, magnet=magnet, hook_gap=hook_gap, stand_angle=stand_angle, stand_depth=stand_depth,
                     roof_gap=roof_gap, roof_angle=roof_angle, roof_depth=roof_depth, slide_axis=slide_axis, track_len=track_len,
                     ball_d=ball_d, clamp_gap=clamp_gap, clamp_reach=clamp_reach, clamp_screw=clamp_screw,
                     pipe_d=pipe_d, pipe_axis=pipe_axis, angle=attach_angle, angle_axis=attach_angle_axis);
att_note = attach_type != "none" && base_shape == "none" ? "attachment left out: it needs a base (base_shape)" :
           str(bt > base_t ? str("base made ", bt, " mm thick for the attachment sockets") : "",
               bt > base_t && a_fit[2] != "" ? "; " : "", a_fit[2]);

// raised artwork prints on top of the base (one filament change); a flush inlay prints face down on the plate
face_down = art_style == "inlay" && base_shape != "none";
print_tag = face_down ? "print=x180" : "print=x0";
parts = concat([
  ["base", "Base",    "PETG black", [0,0,-10], COL_BLACK, "plate=logo", print_tag, "mat=PETG black"],
  ["art",  "Artwork", "PETG white", [0,0,10],  COL_WHITE, str("pieces=", source == "exact" ? 29 : 32), "plate=logo", print_tag, "mat=PETG white"]],
  attach_rows(a_type, len(a_x), attach_joint, opts=a_opts));
checks = a_type == "none" ? [] : [["attach", "base", "clear"]];
report = [ ["artwork width", logo_width], ["artboard", PXW*k], ["thinnest line (mm)", STROKE*k], ["base thickness", bt],
           ["attachment plates", a_type == "none" ? 0 : len(a_x)], ["attachment as asked", att_note == "" ? 1 : 0] ];
// how to print it, for the configurators' 3MF export: ["part ids", "key=value", ...]; every key: docs/printing.md
print_settings = [
  ["base", "sparse_infill_density=15%"],                          // decorative: the skins of a 2.4 mm plate do the work
  each attach_socket_print("base", a_type, a_size, a_x, a_y, bt, down=!face_down),   // denser round the sockets, support under their ceilings
  each attach_print(a_type, attach_joint, a_opts, colour=COL_BLACK)      // hidden behind the logo: the base's black, no third filament
];
if (STROKE*k < 0.8) echo(str("WARNING: at ", logo_width, " mm the banner outlines are ", STROKE*k, " mm wide; use at least ", ceil(0.8/STROKE*bv_art_w()), " mm for a 0.4 mm nozzle"));


// ---------- rebuilt artwork (px, y up) ----------
module band_area() { translate([BVR_CENTER_X, 0]) ribbon_banner_inside_2d(BVR_BANNER); }
module ball_px() {
  B = BVR_BALL;
  translate(BVR_BALL_C) pool_ball_2d(B[0], ball_number, ring_w=B[1], disc=B[2], disc_offset=B[3], font=BVR_NUMERAL_FONT,
                                     hl_center=B[4], hl_r=B[5], hl_from=B[6], hl_to=B[7], hl_mid=B[8], hl_w=B[9], numeral_matrix=BVR_NUMERAL);
}
module wreath_px() {
  translate(BVR_WREATH_C)
    if (leaf_layout == "fitted") laurel_wreath_2d(leaves=BVR_LEAVES, style=leaf_style);
    else laurel_wreath_2d(groups=leaf_groups, leaf_len=leaf_len, style=leaf_style);
}
module banner_px() { translate([BVR_CENTER_X, 0]) ribbon_banner_2d(BVR_BANNER, banner_style, banner_bow, banner_ears); }
module text_px() {
  if (FITTED_TEXT)
    for (l=BVR_LETTERS) affine2d(l[1]) text(l[0], size=100, font=BVR_FONT, halign="left", valign="baseline");
  else let(T = BVR_TEXT_ARC, f = font_for(font_style), span = text_len("BOLA VUIT", T[3], font_for("book serif bold"), T[5], T[4]))
    translate([T[0], T[1]]) arc_text_2d(banner_text, r=T[2], size=T[3]*text_size, font=f, at=T[8], tracking=T[5], width=T[4],
                                         fan=0, lean=[T[6], T[7]], max_len=span*text_fill);
}
module rebuilt_px() {
  difference() {
    union() { if (show_ball) ball_px(); if (show_wreath) wreath_px(); }
    if (show_banner) offset(r=STROKE, $fn=24) band_area();      // the banner sits in front
  }
  if (show_banner) banner_px();
  if (show_text) {
    if (show_banner && banner_style == "filled") difference() { band_area(); text_px(); }
    else text_px();
  }
}
module exact_px() {
  if (show_ball) bv_ball();
  if (show_wreath) bv_laurel();
  if (show_banner) bv_banner();
  if (show_text) bv_text();
}
module art_px() { if (source == "exact") exact_px(); else rebuilt_px(); }

// ---------- plaque ----------
module art_2d()  { scale(k) art_px(); }
module base_2d() {
  if (base_shape == "square") square([PXW*k, PXH*k]);
  else if (base_shape == "round") translate([PXW*k/2, PXH*k/2]) circle(d=max(PXW, PXH)*k*1.02, $fn=180);
  else if (base_shape == "silhouette") offset(r=4) offset(delta=-1) offset(r=1) scale(k) union() {
    art_px();
    if (source == "exact") { if (show_ball || show_banner) bv_frame_fill(); }
    else { if (show_banner) offset(r=STROKE) band_area(); if (show_ball) translate(BVR_BALL_C) circle(d=BVR_BALL[0], $fn=144); }
  }
}

if (probe == 1) art_px();
else {
  if (base_shape != "none") pick("base") difference() {
    linear_extrude(bt) base_2d();
    if (art_style == "inlay") translate([0, 0, bt - art_h]) linear_extrude(art_h + 1) art_2d();
    attach_sockets(a_type, a_size, a_x, a_y);                     // from the back (z = 0)
  }
  pick("art") translate([0, 0, art_style == "inlay" || base_shape == "none" ? (base_shape == "none" ? 0 : bt - art_h) : bt])
    linear_extrude(art_h) art_2d();
  attach_note(att_note);
  attach_all(part, a_type, a_size, a_x, a_y, a_opts, 0, PXH*k, attach_joint);    // plates, tracks, joints
}
