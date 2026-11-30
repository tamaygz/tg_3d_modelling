// Slide-in label plates: a holder (two side rails with lips + a bottom stop) built onto a host wall, and a flat
// plate with raised text and an optional icon that slides into it from the top.
// Use:  use <../../lib/label.scad>   (text through fonts.scad, icons through icons.scad)
//
// Frame: the host wall's outer face is the XY plane at z = 0, outside is +Z, x runs along the wall (left to right as
// seen from outside), y is up. The plate's lower edge rests at y = 0 and it is centred on x = 0; the holder reaches
// label_holder_below() under that (stop + its 45 degree underside, so it prints upright on a wall without support).
// Plate sizes come from the text size in points: label_h(pt) is the plate height for one line, label_auto_w() the
// width that holds the text (and icon). label_fit_pt() gives the largest size that fits a given width / height.
//
//   label_holder(w, h)                     the holder for a w x h plate (add it to the host; give the host a solid
//                                          area of label_holder_size() behind it, e.g. a container plain zone)
//   label_plate(w, h)                      the plate alone
//   label_text(txt, w, h, pt, font, icon_side)   raised text on the plate (its own part for a 2nd colour, or union it)
//   label_icon(name, w, h, pt, icon_side)        raised icon (a separate part, e.g. for a second colour)
// font = a font string (font_for("sans bold") from fonts.scad). icon_side: "none", "left" or "right"; the icon is as tall as one line of text and reserves its square at that end.
use <fonts.scad>
use <icons.scad>

LABEL_ICON_SIDES = ["none", "left", "right"];

LABEL_T = 1.6;          // plate thickness
LABEL_CLEAR = 0.3;      // play per side in the holder
LABEL_LIP = 1.5;        // how far the lips reach over the plate's edges
LABEL_LIP_T = 1.2;      // lip thickness
LABEL_RAIL = 2.4;       // rail width beside the plate
LABEL_STOP = 2;         // height of the bottom stop
LABEL_PAD = 1.2;        // plain margin round the text, inside the lips
LABEL_RELIEF = 0.6;     // raised text / icon height
LABEL_CORNER = 12;      // the bottom stop is two corner pieces, each at most this long under the plate; the gap
                        // between them saves material and lets you push the plate up and out

function label_em(pt) = pt*25.4/72;                                     // 1 pt = 1/72 inch: the em in mm
function label_h(pt) = LABEL_LIP + 2*LABEL_PAD + label_em(pt);          // plate height for one line of text
function label_pt_for_h(h) = max(0, (h - LABEL_LIP - 2*LABEL_PAD))*72/25.4;
function label_size(pt, font) = label_em(pt)/font_em(font);             // OpenSCAD text size
function label_text_w(txt, pt, font) = len(txt) == 0 ? 0 : text_len(txt, label_size(pt, font), font);
// separate solids of the raised text (for a parts table's pieces=): one per glyph, two for i j ! ? : = ", three for %
function label_text_pieces(txt) = len([for (c=txt) if (c != " ") c]) + len([for (c=txt) if (len(search(c, "ij!?:=\"")) > 0) c])
                                  + 2*len([for (c=txt) if (c == "%") c]);
function label_icon_w(pt, icon_side, txt="x") = icon_side == "none" ? 0 : label_em(pt) + (len(txt) > 0 ? LABEL_PAD : 0);
// width of a plate that just holds the text (and the icon)
function label_auto_w(txt, pt, font, icon_side="none") =
    label_text_w(txt, pt, font) + label_icon_w(pt, icon_side, txt) + 2*(LABEL_LIP + LABEL_PAD) + (len(txt) > 0 ? 1 : 0);
// largest text size <= pt whose plate fits into width w (0 = no limit) and height h (0 = no limit)
function label_fit_pt(txt, pt, font, icon_side, w=0, h=0) = let(
    aw = label_auto_w(txt, pt, font, icon_side),
    fixed = aw - label_text_w(txt, pt, font) - (icon_side == "none" ? 0 : label_em(pt)),       // the part that does not scale with pt
    kw = w <= 0 || aw <= w + 0.01 ? 1 : max(0, w - fixed)/max(0.01, aw - fixed),
    ph = h <= 0 ? pt : label_pt_for_h(h))
    min(pt*kw, ph);
// the holder round a w x h plate: [width, height below the plate's lower edge, height above it], thickness
function label_slot_t(t=LABEL_T, clear=LABEL_CLEAR) = t + clear;
function label_holder_depth(t=LABEL_T, clear=LABEL_CLEAR) = label_slot_t(t, clear) + LABEL_LIP_T;
function label_holder_below(t=LABEL_T, clear=LABEL_CLEAR) = LABEL_STOP + label_holder_depth(t, clear);
function label_holder_size(w, h, t=LABEL_T, clear=LABEL_CLEAR) = [w + 2*clear + 2*LABEL_RAIL, label_holder_below(t, clear), h];

module label_holder(w, h, t=LABEL_T, clear=LABEL_CLEAR, sink=0.2) {
    sw = w + 2*clear; st = label_slot_t(t, clear); d = st + LABEL_LIP_T; c = min(0.8, LABEL_RAIL/2);
    // side rails (profile in x-z, extruded along y): spacer beside the plate + lip over its edge, outer edge chamfered
    prof = [[sw/2 - LABEL_LIP, st], [sw/2 - LABEL_LIP, d], [sw/2 + LABEL_RAIL - c, d],          // [x, depth]
            [sw/2 + LABEL_RAIL, d - c], [sw/2 + LABEL_RAIL, -sink], [sw/2, -sink], [sw/2, st]];
    for (s=[-1, 1]) translate([0, -LABEL_STOP, 0]) rotate([-90, 0, 0]) linear_extrude(h + LABEL_STOP)
        polygon([for (p=prof) [s*p[0], -p[1]]]);
    // bottom stop with a 45 degree underside and a lip over the plate's lower edge, only at the two corners
    cl = min(LABEL_CORNER, max(LABEL_LIP + 2, sw/4));             // stop length under the plate at each corner
    pw = sw - 2*cl;
    difference() {
        rotate([90, 0, 90]) translate([0, 0, -(sw/2 + LABEL_RAIL)]) linear_extrude(sw + 2*LABEL_RAIL)
            polygon([[-LABEL_STOP - d, -sink], [-LABEL_STOP, d], [LABEL_LIP, d], [LABEL_LIP, st], [0, st], [0, -sink]]);
        if (pw > 2) translate([-pw/2, -LABEL_STOP - d - 1, st - 0.01]) cube([pw, LABEL_STOP + d + LABEL_LIP + 2, d]);
        if (pw > 2) translate([-pw/2, -LABEL_STOP - d - 1, -sink - 1]) cube([pw, LABEL_STOP + d + 1, d + sink + 2]);
    }
}

module label_plate_2d(w, h) { translate([-w/2, 0]) offset(r=1, $fn=24) offset(delta=-1) square([w, h]); }
module label_plate(w, h, t=LABEL_T) { linear_extrude(t) label_plate_2d(w, h); }

// the window inside the lips: [x0, x1], [y0, y1]
function _label_win(w, h) = [[-w/2 + LABEL_LIP + LABEL_PAD, w/2 - LABEL_LIP - LABEL_PAD], [LABEL_LIP + LABEL_PAD, h - LABEL_PAD]];
module label_text_2d(txt, w, h, pt, font, icon_side="none") {
    win = _label_win(w, h); iw = label_icon_w(pt, icon_side);
    x0 = win[0][0] + (icon_side == "left" ? iw : 0); x1 = win[0][1] - (icon_side == "right" ? iw : 0);
    sz = label_size(pt, font); cap = sz*font_cap(font);
    if (len(txt) > 0) translate([(x0 + x1)/2, (win[1][0] + win[1][1])/2 - cap/2])
        text(txt, size=sz, font=font, halign="center", valign="baseline", $fn=24);
}
// txt = the plate's text: without text the icon sits in the middle of the plate
module label_icon_2d(name, w, h, pt, icon_side="left", txt="x") {
    win = _label_win(w, h); s = label_em(pt);
    if (icon_side != "none" && name != "none")
        translate([len(txt) == 0 ? 0 : icon_side == "left" ? win[0][0] + s/2 : win[0][1] - s/2, (win[1][0] + win[1][1])/2]) icon_2d(name, s);
}
module label_text(txt, w, h, pt, font, icon_side="none", t=LABEL_T, relief=LABEL_RELIEF) {
    translate([0, 0, t - 0.01]) linear_extrude(relief + 0.01) label_text_2d(txt, w, h, pt, font, icon_side);
}
module label_icon(name, w, h, pt, icon_side="left", t=LABEL_T, relief=LABEL_RELIEF, txt="x") {
    translate([0, 0, t]) linear_extrude(relief) label_icon_2d(name, w, h, pt, icon_side, txt);
}
