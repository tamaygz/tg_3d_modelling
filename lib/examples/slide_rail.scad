// slide_rail() details for the READMEs: python3 tools/make_screenshots.py attachment_slide_rail
include <../core.scad>
use <../attach.scad>
view = "clip";   // clip | stopper | ends
if (view == "clip") {        // a stopper clipped into its groove, seen from the wall side
    color(COL_BRASS) slide_rail(50, stops=[15, 25, 35]);
    color(COL_SILVER) translate([25, 0, 0]) slide_stopper(14);
}
if (view == "stopper") color(COL_SILVER) slide_stopper(14);   // the stopper: low jaw + split snap plug
if (view == "ends") {        // two rails: tab end -> socket end, and socket end <- tab start
    color(COL_BRASS) slide_rail(50, [25], joints=["none", "tab"]);
    color(COL_BRASS) translate([62, 0, 0]) slide_rail(50, [25], joints=["socket", "socket"]);
    color(COL_BRASS) translate([124, 0, 0]) slide_rail(50, [25], joints=["tab", "none"], ends=[false, true]);
}
