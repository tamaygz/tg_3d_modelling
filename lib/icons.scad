// Icons for labels and plaques: 115 filled pictograms in 8 categories (tools, diy, electronics, arduino, 3dprint,
// screws, general, household), drawn as exact polygons (no SVG import, so the browser engine draws them the same).
// Use:  use <../../lib/icons.scad>
// Frame: XY plane, the icon centred on the origin and fitted into a size x size square, y up.
// Data: icons/icons_data.scad (Pictogrammers Material Design Icons, Apache 2.0, see icons/README.md).
use <icons/icons_data.scad>

// all icon names ("category/icon"); copy into a Customizer option list with "none" in front
function icon_names() = concat([for (r=icons_table()) r[0]], ["screws/washer"]);
function _icon_row(name) = let(t = icons_table(), i = search([name], t, 1, 0)[0]) is_num(i) ? t[i] : undef;
function icon_exists(name) = name == "screws/washer" || !is_undef(_icon_row(name));
// separate solids of an icon (for a parts table's pieces=)
function icon_pieces(name) = name == "screws/washer" ? 1 : let(r = _icon_row(name)) is_undef(r) ? 0 : r[1];

// the icon, size mm square, centred
module icon_2d(name, size=10) {
    if (name == "screws/washer") difference() { circle(d=size*0.92, $fn=64); circle(d=size*0.4, $fn=40); }
    else {
        r = _icon_row(name);
        if (!is_undef(r)) scale(size/24) translate([-12, -12]) for (g=r[2]) polygon(g[0], g[1]);
    }
}
