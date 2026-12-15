# Key holder with presence indicator

<table><tr><td align="center"><img src="images/key_holder.png" width="250" alt="Octopus pot, nobody home"><br><sub>nobody home: tentacles out</sub></td><td align="center"><img src="images/pulled.png" width="250" alt="Keys on the hook: tentacles up"><br><sub>keys on the hook: tentacles up</sub></td><td align="center"><img src="images/popup.png" width="250" alt="Pop-up flower"><br><sub>pop-up indicator: the flower rises</sub></td></tr></table>

**[Open the online configurator](https://tamaygz.github.io/tg_3d_modelling/key_holder)** ·
**[studio page](https://tamaygz.github.io/tg_3d_modelling/studio/key_holder.html)** (animation and your own STL files) ·
or open `key_holder_configurator.html` from this folder · [model](key_holder.scad) · [print files](key_holder_print) ·
[design log](key_holder_log.md)

A wall pot with a key hook underneath. Hang your keys on the hook and their weight pulls it down; a rack on the
hook turns gears behind the pot, and the decoration shows that you are home:

- **swing** (default): an octopus looks out of the pot. With no keys its two tentacles stretch out sideways; with
  keys on the hook they curl up beside its head. The arms turn parallel to the wall.
- **popup**: one gear between the hook rack and a lifting stem; the head (or a flower) rises out of the pot.

The idea comes from a cactus key holder whose flower opens when the key is hung; this is a parametric take on it:
the model does the mechanism and the fit, and the visible parts are yours to choose or to bring as STL files.

## Settings

| Group | Settings |
|---|---|
| Mechanism | `indicator` (swing / popup), `pull` (0 = no keys, 1 = keys on; preview only), `stroke` (hook travel, mm), `swing_rest` (arm angle with no keys, 0 = straight out sideways, negative = drooping), `swing_angle` (turn the keys make), `popup_teeth`, `gear_module`, `gear_width`, `arm_len`, `clearance`, `peg_clearance`, `pin_d` |
| Hook | `hook_len` (below the pot), `hook_reach` (out from the wall), `hook_t` |
| Pot | `pot_style` (round, bowl, box, stl, none), `pot_width` / `pot_depth` / `pot_height` (0 = sized to the mechanism), `pot_wall`, `pot_stl`, `pot_scale`, `pot_offset` |
| Head | `head_style` (octopus, ball, flower, stl, none), `head_size`, `head_stl`, `head_scale`, `head_peg_h`, `head_offset` |
| Tentacles | `tentacle_style` (tentacle, fin, stl, none), `tentacle_len`, `tentacle_d`, `tentacle_curl`, `tentacle_stl`, `tentacle_scale`, `tentacle_offset` |
| Mounting | `attach_type` (none, wall, keyhole, skadis, hook, magnet, stand, flat, roof, slide, clamp, pipe), `attach_size`, `attach_count`, `attach_joint` + `attach_angle` / `attach_angle_axis`, `slide_axis`, and the per-type settings every project has |

With the defaults the gears have 19 teeth (module 1.5); 20 mm of hook travel turns the tentacles by 80°, from −10°
(no keys) to 70° (keys on). The report in the configurator's log shows the numbers for your settings.

## In the browser

- **Animation:** the offline / studio page has a slider and a Play button under the view that move the hook,
  gears, arms and head without rendering again. `pull` sets the pose that is rendered and exported.
- **Your own visuals:** the pot, head and tentacle settings each get a file button on the studio page. Pick an STL
  and the page places it for you (see the conventions below); the online page cannot load files, so use the studio
  page or desktop OpenSCAD (put the file next to the model and type its name).
- **Wall view:** the camera looks at the model as it hangs on the wall.

## Bringing your own STL

Model it standing on the print bed, **Z up**, the decorated front towards **−Y**, the wall side towards **+Y**.
The model then does the rest:

| File | Placed by | What the model adds |
|---|---|---|
| `pot_stl` | centre of X, back face (+Y) on the wall, bottom at the pot's bottom | the mechanism's room is cut out of it (gears, arms' sweep, hook slot, head) and the keyhole plates that hold it on the back plate are joined to its back |
| `head_stl` | centre of X, back face on the head peg, bottom on the peg top (`head_peg_h` lifts it) | a square socket for the head peg is cut up into its bottom |
| `tentacle_stl` | the **right** tentacle: root at its left end (min X), back on the arm | a square socket for the arm's peg at the root; the left tentacle is its mirror image |

Use `*_scale` and `*_offset` to adjust. Keep the part solid where the socket goes (about 10 × 10 × 10 mm). The pot
must be at least as large as the mechanism (the report gives the back plate size); a pot that is too small loses
its middle to the cut-outs.

## Parts and assembly

<!-- parts: written by tools/make_configurator.py -->
| Part | id | Material |
|---|---|---|
| Back plate | `back` | PLA / PETG |
| Hook rack | `slider` | PLA / PETG |
| Hook | `hook` | PETG |
| Gear, left | `gear1` | PLA / PETG |
| Gear, right | `gear2` | PLA / PETG |
| Arm, left | `arm1` | PLA |
| Arm, right | `arm2` | PLA |
| Lifting stem | `stem` | PLA / PETG |
| Pot | `pot` | PLA |
| Head | `head` | PLA |
| Eyes | `eyes` | PLA |
| Pupils | `pupils` | PLA |
| Tentacle, left | `tentacle1` | PLA |
| Tentacle, right | `tentacle2` | PLA |
| Attachment plate | `attach` | PLA |
| Slide track / fin | `attach_track` | PLA / PETG |
| Clamp screw | `attach_screw` | PETG |
| Ball plate | `attach_ball` | PETG |
| Ball joint adapter | `attach_joint` | PETG |
| Ball joint lock ring | `attach_ring` | PETG |
| Angle adapter | `attach_angle` | PETG |
<!-- /parts -->

1. Print the back plate flat on its back. Screw or snap it to the wall with the attachment plate.
2. Push the hook rack down into its guide from the top until its head rests on the upper guide; slide the hook's fork
   over the rack's lower end and push a piece of filament (`pin_d`, 1.75 mm) through both.
3. **swing:** lift the hook to its top stop, then put both gears on their posts with the arms on their hubs, both
   arms pointing straight out (`swing_rest`); pin each with filament through the post. Press the tentacles onto
   the arm pegs. **popup:** put the stem into its guide, the gear on its post (pin it) and the head on the stem.
4. Hang the pot: its keyhole plates go over the pins on the back plate, then it drops 6 mm
   (popup: two rows of pins; swing: one row near the bottom, as the arms sweep the space above).
5. Hang a key: the hook should go down by the stroke and come back up when you take it off.

Returning is by gravity: the tentacles (or the head) are heavier than the hook. If the hook does not come back,
make the tentacles larger, lower `swing_rest` / `swing_angle` (above about 85° their weight no longer turns the
gears back: the model warns), or add a few grams of ballast to the tentacles (popup: the head), for example a nut glued into the socket
   end. Weight on the hook works against the return.

## Print notes

- Everything prints without support: the guides are closed tunnels with short bridges, the hook prints on its side,
  gears and arms flat, the pot standing up, the head on its peg socket.
- Fits: 0.25 mm per side for sliding and turning parts (`clearance`), 0.15 mm for push-on pegs, 0.15 mm gear
  backlash. Print the hook and rack in PETG if your keys are heavy.
- Tentacles and arms carry the return force: PLA is fine; keep the tentacles light enough for your keys' weight.

## Tests

`tests.txt` covers both indicators, every pot / head / tentacle style, extreme strokes and angles, a smaller gear
module, uploaded STL files (samples in `test/`), a missing STL, and several mounting types.
