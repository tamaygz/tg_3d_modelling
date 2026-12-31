# tg_3d_modelling

Parametric 3D models (OpenSCAD) for 3D printing, built from one shared library of reusable parts. Every model has
all its settings at the top and comes with a configurator that runs in the browser: change the settings, look at
the result in 3D, download one STL, all of them as a zip, or a Bambu Studio 3MF with the parts arranged on plates.
Nothing to install.

**Online configurators: [tamaygz.github.io/tg_3d_modelling](https://tamaygz.github.io/tg_3d_modelling/)** 

**New here? [Quickstart](docs/quickstart.md)**: print a model without installing anything, or change one.
All documentation: [docs/](docs/README.md).

## What it can do

<img src="marketing/images/01_cover.png" width="100%" alt="The Box Generator: one model for every container">

| | |
|---|---|
| <img src="marketing/images/02_evolution.png" alt="From plain box to organizer"> | <img src="marketing/images/03_compartments.png" alt="Compartments"> |
| <img src="marketing/images/04_patterns.png" alt="16 patterns"> | <img src="marketing/images/05_attachments.png" alt="One socket, twelve mounts, ball and angle joints"> |
| <img src="marketing/images/06_configurator.png" alt="Customize in the browser"> | <img src="marketing/images/07_family.png" alt="More projects on the same library"> |
| <img src="marketing/images/09_planter.png" alt="Self-watering planter in six looks"> | <img src="marketing/images/10_slide_rail.png" alt="Box, planter, ashtray and scoreboard on three joined slide rails"> |
| <img src="marketing/images/11_bins.png" alt="Open bins and slide-in labels with icons"> | |

Pictures and the MakerWorld listing plan: [`marketing/`](marketing) (rebuilt from the models with
`python3 tools/make_marketing.py`).

## Projects

| | |
|---|---|
| [<img src="projects/pattern_gallery/images/gallery.png" width="220" alt="Pattern gallery">](projects/pattern_gallery) | **[Pattern gallery](projects/pattern_gallery)**<br>Catalogue and test bench of the 15 library patterns in every application mode<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/pattern_gallery) · [source](projects/pattern_gallery/pattern_gallery.scad) · [print files](projects/pattern_gallery/pattern_gallery_print) |
| [<img src="projects/attachments/images/attachments_ball.png" width="220" alt="Attachments">](projects/attachments) | **[Attachments](projects/attachments)**<br>Every snap-in mounting plate (wall, keyhole, Skådis, hook, magnet, stand, roof …), the slide track, the fin, the clamp, the pipe claw, the ball and angle joints, with a test coupon: print this first<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/attachments) · [source](projects/attachments/attachments.scad) · [print files](projects/attachments/attachments_print) |
| [<img src="projects/attachment_slide_rail/images/attachment_slide_rail.png" width="220" alt="Slide rail">](projects/attachment_slide_rail) | **[Slide rail](projects/attachment_slide_rail)**<br>The rail for the slide plate, your way: length (split into joined pieces for your bed), screw holes for wood screws or M3 / M4, closed ends, soft snap points, low clip-on stoppers hidden under the host (no drilling, no tools), wall spacers for cables behind<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/attachment_slide_rail) · [source](projects/attachment_slide_rail/attachment_slide_rail.scad) · [print files](projects/attachment_slide_rail/attachment_slide_rail_print) |
| [<img src="projects/custombox/images/custombox.png" width="220" alt="Custom box">](projects/custombox) | **[Custom box](projects/custombox)**<br>Any container from square and modern to round and flowing: outline, corners, sloped, wavy and notched rim, compartments (a grid or your own % layout), patterned walls, floor and lid, inset lid, open walls for scoop bins and drawers (rim sloping to the open side), slide-in label plates with 115 icons, stacking (stepped foot, rim collar or pegs), mounting in the back wall or a fin underneath<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/custombox) · [source](projects/custombox/custombox.scad) · [print files](projects/custombox/custombox_print) |
| [<img src="projects/earbuds/images/earbuds.png" width="220" alt="Earbuds holder">](projects/earbuds) | **[Earbuds holder](projects/earbuds)**<br>Dock for an earbuds charging case: presets (Soundcore P31i, AirPods, Galaxy Buds, Sony, Bose, Pixel, Nothing), cable opening or plug dock, grip cut-out<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/earbuds) · [source](projects/earbuds/earbuds.scad) · [print files](projects/earbuds/earbuds_print) |
| [<img src="projects/sunglasses/images/sunglasses.png" width="220" alt="Sunglasses holder">](projects/sunglasses) | **[Sunglasses holder](projects/sunglasses)**<br>Tray for folded glasses with a nose support, grip cut-out and patterned walls<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/sunglasses) · [source](projects/sunglasses/sunglasses.scad) · [print files](projects/sunglasses/sunglasses_print) |
| [<img src="projects/planter/images/planter.png" width="220" alt="Self-watering planter">](projects/planter) | **[Self-watering planter with a tank below or on the side](projects/planter)**<br>Tapered pot (round, polygon, square, squircle, urn) with a water reservoir below or a tank on the side, soil insert with wick basket, air gap and overflow, a float with a cute topper that shows the water level, a decorated band with styled line and rim, sensor holder, drip clip, hanging lugs, saucer<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/planter) · [source](projects/planter/planter.scad) · [print files](projects/planter/planter_print) |
| [<img src="projects/ashtray/images/ashtray.png" width="220" alt="Table ashtray on a jar">](projects/ashtray) | **[Table ashtray on a jar](projects/ashtray)**<br>Hangs in a hole in the tabletop: tray with cigarette rests on a mounting lip, a threaded connector below that screws onto a glass jar (Mason presets or any thread) or a printed screw container with rails for a cut-can liner, fixed or removable funnel, snuffer, lid<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/ashtray) · [source](projects/ashtray/ashtray.scad) · [print files](projects/ashtray/ashtray_print) |
| [<img src="projects/tool_hanger/images/tool_hanger.png" width="220" alt="Undershelf tool hanger">](projects/tool_hanger) | **[Undershelf tool hanger](projects/tool_hanger)**<br>Bracket screwed under a shelf that a tool slides into from the front: presets for drills, heat gun, jigsaws, sander, staple gun, stapler and a screwdriver rack, every size adjustable, raised lip and click-in ridge, four or more countersunk wood screws for heavy tools, cord hook beside the tool and a coil clip<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/tool_hanger) · [source](projects/tool_hanger/tool_hanger.scad) · [print files](projects/tool_hanger/tool_hanger_print) |
| [<img src="projects/tape_mount/images/tape_mount.png" width="220" alt="Tape mount">](projects/tape_mount) | **[Tape mount](projects/tape_mount)**<br>Half-moon hook that a roll of tape hangs on by its core, with a lip so it does not walk off: presets for EU duct, painter's, packing, double-sided, electrical, office and washi tape (76 / 38 / 25 mm cores) or your own sizes; a second hook for a small roll inside the big one; attachment plates in the back, or a flange under a shelf or on a desk<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/tape_mount) · [source](projects/tape_mount/tape_mount.scad) · [print files](projects/tape_mount/tape_mount_print) |
| [<img src="projects/dispenser_lock/images/dispenser_lock.png" width="220" alt="Dispenser paddle lock">](projects/dispenser_lock) | **[Dispenser paddle lock](projects/dispenser_lock)**<br>Snap-on clip for a fridge's round water dispenser that holds the push paddle pressed: push the handle up and left into a notch and a wedge drives a pusher onto the paddle (or, optionally, a turning cam); paddle position and travel adjustable<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_lock) · [source](projects/dispenser_lock/dispenser_lock.scad) · [print files](projects/dispenser_lock/dispenser_lock_print) |
| [<img src="projects/dispenser_bottle_tray/images/dispenser_bottle_tray.png" width="220" alt="Folding bottle tray">](projects/dispenser_bottle_tray) | **[Folding bottle tray](projects/dispenser_bottle_tray)**<br>Clips onto a fridge water dispenser's drip tray and lip; a level cradle swings down below the lip so a bottle leans in under the spout, and folds into a pocket in the base, flush, when not needed. Every fridge and bottle size is a setting<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_bottle_tray) · [source](projects/dispenser_bottle_tray/dispenser_bottle_tray.scad) · [print files](projects/dispenser_bottle_tray/dispenser_bottle_tray_print) |
| [<img src="projects/dispenser_gauge/images/dispenser_gauge.png" width="220" alt="Measuring kit for the dispenser projects">](projects/dispenser_gauge) | **[Measuring kit for the dispenser projects](projects/dispenser_gauge)**<br>Print it first: a depth staircase for the paddle's stand-out and travel, test clips at several clearances for the band (with the grip bead), and a tapered gauge for the beam behind the dispenser<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/dispenser_gauge) · [source](projects/dispenser_gauge/dispenser_gauge.scad) · [print files](projects/dispenser_gauge/dispenser_gauge_print) |
| [<img src="projects/scoreboard/images/scoreboard.png" width="220" alt="Scoreboard">](projects/scoreboard) | **[Scoreboard](projects/scoreboard)**<br>Wall scoreboard with sliding marker pins: players, score range, steps, five style presets<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/scoreboard) · [source](projects/scoreboard/scoreboard.scad) · [print files](projects/scoreboard/scoreboard_print) |
| [<img src="projects/firework_burst_lamp/images/firework_burst_lamp.png" width="220" alt="Firework burst lamp">](projects/firework_burst_lamp) | **[Firework burst lamp](projects/firework_burst_lamp)**<br>Generator for LED lamps that look like an exploding firework, from rectangular cable tubes, screwed to a wall or free-standing: radial joint for any arm count, angles and lengths, cable routing, a floor box for the WLED controller, and clip-on clear sparkles that spread the light<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/firework_burst_lamp) · [source](projects/firework_burst_lamp/firework_burst_lamp.scad) · [print files](projects/firework_burst_lamp/firework_burst_lamp_print) |
| [<img src="projects/led_kit/images/led_kit.png" width="220" alt="LED kit">](projects/led_kit) | **[LED kit](projects/led_kit)**<br>LED strip tracks, diffusers, corners, joiners, end caps and cable parts<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/led_kit) · [source](projects/led_kit/led_kit.scad) · [print files](projects/led_kit/led_kit_print) |
| [<img src="projects/snooker_guide/images/snooker_guide.png" width="220" alt="Snooker setup guide">](projects/snooker_guide) | **[Snooker setup guide](projects/snooker_guide)**<br>Multi-colour relief plaque of the snooker table, ball positions and points<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/snooker_guide) · [source](projects/snooker_guide/snooker_guide.scad) · [print files](projects/snooker_guide/snooker_guide_print) |
| [<img src="projects/bolavuit_logo/images/bolavuit_logo.png" width="220" alt="Bola Vuit logo">](projects/bolavuit_logo) | **[Bola Vuit logo](projects/bolavuit_logo)**<br>Two-colour logo plaque: exact from the SVG, or rebuilt from adjustable elements with your own text<br>[open the configurator](https://tamaygz.github.io/tg_3d_modelling/bolavuit_logo) · [source](projects/bolavuit_logo/bolavuit_logo.scad) · [print files](projects/bolavuit_logo/bolavuit_logo_print) |

Every project folder has the same layout: [docs/projects.md](docs/projects.md).

## Library

[`lib/`](lib/README.md) holds everything the projects share. Projects only lay library parts out; anything
reusable is written there once.

| | |
|---|---|
| <img src="lib/examples/images/patterns.png" width="330" alt="The 16 patterns"> | **[Patterns](lib/README.md#patterns)**: 16 patterns (lattices, cube rosettes, real weaves, Voronoi, sandy stone, scales, Truchet, Girih, asanoha, waves, ripples, fluted ribs) that can be cut through, raised, engraved, used as an open lattice or as a lining on any flat surface |
| <img src="lib/examples/images/shell_wrap.png" width="330" alt="A wall bent round an outline"> | **[Shells](lib/README.md#shells) and [containers](lib/README.md#containers)**: walls that follow any outline, upright or tapered (pots, vases), with a sloped or wavy rim, floors, lids, openings, grip cut-outs, mounting zones |
| <img src="lib/examples/images/attach_types.png" width="330" alt="Attachment plates"> | **[Attachments](lib/README.md#attachment-plates)**: one socket, many snap-in plates (wall, keyhole, Skådis, hook, magnet, stand, glue, ceiling, slide track, fin, clamp, pipe claw) with an optional ball or angle joint |

Also: plaque shapes and routed edges, rails and sliders, number scales, LED strip tracks, cable parts, logo
elements, fits and bundled fonts. See [`lib/README.md`](lib/README.md).

## Documentation

| | |
|---|---|
| [Quickstart](docs/quickstart.md) | print, customise or change a model |
| [Building and tools](docs/building.md) | setup, `tools/build.py` and the other tools |
| [Configurators and releases](docs/configurators.md) | the browser configurators and how the site is published |
| [Projects](docs/projects.md) | project layout, adding a project |
| [Conventions](docs/conventions.md) | the design rules every model follows |
| [Library reference](lib/README.md) | every library file and how to use it |

Index of everything: [docs/README.md](docs/README.md).

## Licence

[CC BY-NC-SA 4.0](LICENSE) © tamaygz: print, share and remix freely with credit; no commercial use (no selling files
or prints) without written permission; remixes under the same licence. Fonts in `lib/fonts/` keep their own
licence (SIL OFL 1.1); the Bola Vuit logo belongs to its owner and is not covered. Details in [`LICENSE`](LICENSE).
