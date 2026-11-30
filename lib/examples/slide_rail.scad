// slide_rail() details for the READMEs: python3 tools/make_screenshots.py attachment_slide_rail
include <../core.scad>
use <../attach.scad>
view = "clip";   // clip | stopper | ends | latch | runner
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
if (view == "latch") {       // the runner's end stop: tooth on a spring tongue in the rail, in the groove of the runner (see-through)
    color(COL_BRASS) slide_rail(70, ends=[true, false], latch=[45, 1]);
    color("#c98a2e", 0.35) translate([45 - slide_latch_offset(), 0, 0]) slide_runner(60, clicks=false);
}
if (view == "runner") {      // a runner on a short rail, end on: channel over the rail, its own rail below the next plate
    color(COL_BRASS) slide_rail(60);
    color("#c98a2e") translate([18, 0, 0]) slide_runner(40, clicks=false);
}
