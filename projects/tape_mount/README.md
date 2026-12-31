# Tape mount

<table><tr><td align="center"><img src="images/tape_mount.png" width="250" alt="duct tape roll on the wall plate"><br><sub>duct tape on the wall plate</sub></td><td align="center"><img src="images/tape_mount_hook.png" width="250" alt="the half-moon hook with its lip"><br><sub>the half-moon hook, lip at the front</sub></td></tr><tr><td align="center"><img src="images/tape_mount_shelf.png" width="250" alt="painter's tape hung under a shelf (top flange)"><br><sub>under a shelf (top flange)</sub></td><td align="center"><img src="images/tape_mount_washi.png" width="250" alt="washi tape standing on a desk (bottom flange)"><br><sub>washi tape on a desk (bottom flange)</sub></td></tr><tr><td align="center"><img src="images/tape_mount_inner.png" width="250" alt="washi tape inside a duct tape roll"><br><sub>inner roll: washi tape inside the duct tape, flush at the front</sub></td><td align="center"><img src="images/tape_mount_inner_hooks.png" width="250" alt="the two hooks"><br><sub>main hook and the inner hook below it (stop rib on its top)</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/tape_mount)** · or open `tape_mount_configurator.html` from this folder · [model](tape_mount.scad) · [print files](tape_mount_print) · [design log](tape_mount_log.md)

A half-moon hook that a roll of tape hangs on by its core. The roll turns on the hook as you pull tape off, and a
low lip at the front keeps it from walking off; lift the roll a little to take it off. The hook stands on a round
plate that hides behind the roll and snaps onto the [attachment plates](../../lib/README.md#attachment-plates)
(magnet, wall screws, keyhole, Skådis, slide track, clamp, pipe claw …). Or move the sockets to a flange over the
roll (`mount_face = top`, under a shelf or cabinet) or under it (`bottom`, standing on a desk or shelf).
A second, small roll can hang inside the big one: `inner_preset` adds its own hook below the main hook.

| Group | Settings |
|---|---|
| Tape roll | `preset` (below) or `custom` with `custom_width`, `custom_core_d`, `custom_outer_d`; `hook_clearance` (radial play, default 1.5 mm), `width_clearance` |
| Inner roll | `inner_preset` (none, electrical tape 15 mm x 10 m, office tape 19 / 15 mm, washi tape 15 mm, custom) with `inner_custom_width`, `inner_custom_core_d`, `inner_custom_outer_d`; `inner_align` (front, offset, wall) + `inner_offset`, `inner_stop_h` |
| Hook | `hook_depth` (0 = automatic), `lip_h` (lowered with a WARNING if the roll could not be lifted over it), `lip_len`, `root_flare` |
| Plate | `mount_face` (back, top, bottom), `plate_d` (0 = automatic), `plate_t`, `roll_gap` (over the roll at least the lip height + 1 mm, so the roll can be lifted off), `flange_t` |
| Mounting | `attach_type` (none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe), `attach_size`, `attach_count`, `attach_joint` (none, ball, angle) + `attach_angle` / `attach_angle_axis`, and per type: `screw_d`, `screw_head_d`, `magnet`, `hook_gap`, `stand_angle`, `stand_depth`, `roof_gap`, `roof_angle`, `roof_depth`, `slide_axis`, `track_len`, `ball_d`, `clamp_gap` / `clamp_reach` / `clamp_screw`, `pipe_d` / `pipe_axis` |

## Presets (EU rolls)

The core sizes are the common European ones: 76 mm (3") for duct, masking / painter's, packing and double-sided
tape, 38 mm for PVC electrical tape, 25 mm (1") for office tape and washi tape. The roll diameters are estimates
from length × tape thickness (a full roll; it only matters for the top / bottom flange and the reference roll):
measure yours, and use `custom` if your core is different.

| Preset | Width | Core | Roll Ø | Typical product |
|---|---|---|---|---|
| duct tape 50 mm x 50 m | 50 | 76 | 160 | tesa 4651 / 4662, gaffer tape |
| duct tape 50 mm x 25 m | 50 | 76 | 120 | DIY-store duct tape |
| painter's tape 50 / 38 / 30 / 25 / 19 mm x 50 m | – | 76 | 119 | tesa 4323 / 4334, Scotch 2090, any crepe masking tape |
| FrogTape 36 mm x 41 m | 36 | 76 | 114 | the roll in the reference photo |
| packing tape 48 mm x 66 m | 48 | 76 | 100 | tesa 4089 / 4263, Scotch 311 |
| double-sided tape 50 mm x 25 m | 50 | 76 | 135 | carpet tape |
| electrical tape 19 mm x 20 m | 19 | 38 | 73 | tesa 53988, IEC 60454-3-1 PVC tape |
| electrical tape 15 mm x 10 m | 15 | 38 | 58 | small PVC tape |
| office tape 19 mm x 33 m | 19 | 25 | 52 | tesafilm, Scotch Magic |
| office tape 15 mm x 10 m | 15 | 25 | 36 | small tesafilm |
| washi tape 15 mm x 10 m | 15 | 25 | 41 | mt / Scotch Expressions washi |

Notes
- The hook is the top of a circle `hook_clearance` smaller than the core, cut by a larger circle below (the half
  moon). The core rests on its top, so it turns freely.
- The lip is the half moon grown by `lip_h`, but only inside the hook circle lifted by `lip_h`: lift the roll by
  that much and it slides over the lip. The roll can be lifted until its core hits the half moon's horns (about
  18 mm on a 76 mm core, 12 mm on 38 mm, 8 mm on 25 mm); a higher `lip_h` is lowered with a WARNING. A check in
  `tests.txt` proves it: the core lifted by the lip height (part `hw_lift`, check only) must not touch the hook.
- Inner roll: its own half moon from the plate, below the main hook, with the same play and lip rules. The roll
  hangs with its top 2 mm + its lip height under the main hook's belly and must stay 2 mm inside the main core even
  when the main roll is lifted over its lip, so the main roll slides on and off over it. The largest inner roll is
  in the report ("largest inner roll": about 52 mm in a 76 mm core with the default lip, so office and washi tape fit;
  a full 15 mm x 10 m electrical tape roll (58 mm) does not, a half-used one does). A roll that does not fit is left
  out with a WARNING. A thin stop rib on the inner hook (1.2 mm wall,
  `inner_stop_h` past the core, lowered so it stays 1 mm inside the inner roll, 45° back; where the slope has no room it stands on the plate) holds the inner roll away from the wall so it is
  easy to grab: `front` (default) makes its front flush with the main roll's, `offset` holds it `inner_offset` mm in front of the main roll's back face (plate + root flare)
  (at most the main roll's width), `wall` leaves the rib out. Checks `hw_lift` / `hw_lift2`: each roll lifted by its lip height and pushed off along the
  hooks clears the mount and the other roll.
- The plate grows to hold the sockets: an S socket needs about 52 mm, so on small rolls (office, washi tape) the
  plate shows around the roll (report line "plate hidden behind the roll"). A flange or `attach_type = flat`
  (glue or tape) keeps it small.
- Printing (calculated starting values, set by themselves in the configurator's 3MF export): PETG for all parts, the
  mount on its back (plate on the bed), the hook grows straight up. The 45° flare, lip and stop rib need no supports;
  only the sockets' ceilings (and some attachment types, such as the clamp) get
  some, which pull out of the open side. 6 walls, because the hooks and the flange
  bend across their layers (small hooks and the flange become nearly solid). Mount and attachment plates share one filament and one print plate.
- Strength: a full 50 m duct tape roll weighs under 1 kg, far below the layer strength of its hook. A hook for a 25 mm
  core is only 5 mm deep: for an inner roll held at the front, pull the tape gently or raise `hook_depth`.

## Parts

Every part the configurators offer (`part` dropdown, **Show parts** checkboxes); build.py keeps this table up to date.

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Tape mount | `mount` | PETG or PLA, printed on its back (plate on the bed) |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

Files: `tape_mount.scad` (model), `tape_mount_print/` (print files), `tape_mount_configurator.html`, `tests.txt` (checked
variants), `shots.txt` + `images/` (README pictures: `python3 tools/make_screenshots.py tape_mount`), `tape_mount_log.md`.

Sources for the sizes: [Kite Packaging: 48 mm tapes on 76 mm cores](https://kitepackaging.co.uk/scp/tapes/48mm-packaging-tape),
[RS: tesa 53988 PVC tape 19 mm x 20 m, 150 µm](https://uk.rs-online.com/web/p/electrical-tapes/2498592),
[RS: tesa 4651 duct tape 50 m, 0.31 mm](https://uk.rs-online.com/web/p/duct-tapes/7638952),
[RS: tesa 4323 masking tape 50 m, 125 µm](https://uk.rs-online.com/web/p/masking-tapes/2498489),
[3M Scotch Expressions washi 15 mm x 10 m, 1" core](https://3mcanada.ca/3M/en_CA/p/d/v000192527).
