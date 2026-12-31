# Undershelf tool hanger: design log

## v1 (2026-12-06)
- Request: an undershelf hanger like printables.com model 437327 (universal drill holder), sizes configurable,
  shapes for common tools, top-mounted screws instead of the attachment plates (not made for heavy loads), and a
  cord storage idea. Tools to hang (photos): Makita-style 10.8 V drill, Steinel HL 1500 S heat gun, a blue corded
  jigsaw with a closed handle, a dark jigsaw / sander with a loop handle, a red staple gun.
- One profile across X extruded front to back. Shapes: channel (two lips + slot), hook (one wall, one lip
  with a raised tip, for closed handles), pocket (lips meet), rack (comb of front-open slots).
- Screws: ears outside the walls with a 45° gusset, countersunk from below, holes as teardrops pointing to the front
  (horizontal in the print orientation). Hook: the right ear sits past the lip's tip.
- Printed on its back (`print=x-90`): the load bends the lips and walls in the layer plane.
- Cord: integrated hook arm at lip level beside the tool (loose loops, no strain at the tool's cord entry), with
  screwdriver access holes under the ear screws; separate open-ring coil clip. Research sources in the README.
- Not printed yet. Preset sizes are estimates from photos and typical tools (no HL 1500 S drawing found).
- 2026-12-31: `print_settings` for the 3MF export (calculated, not printed): PETG, on its back as before, no supports, 5 walls,
  solid screw ears and rack tooth roots. The boxes change the infill only: sliced with another wall count, they cut the walls at the box.
