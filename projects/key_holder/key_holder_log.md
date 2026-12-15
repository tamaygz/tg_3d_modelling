# Key holder – design log

## v1 (2026-12-15)
- Request: a parametric evolution of a cactus key holder (a rack on the hook turns a gear, the flower opens), with
  a wall pot and an octopus whose two tentacles rise when keys hang and stretch out sideways when the hook is up;
  pop-up or sideways indicator; custom visuals as uploaded STL files; animation in the browser.
- Mechanism: the hook hangs from a rack bar that slides in two closed tunnels on the back plate (bridged, no
  support). swing = a double-sided rack between two gears turning opposite ways; arms keyed on the gears' hex hubs,
  tentacles on square pegs at the arm tips; the arms turn parallel to the wall. popup = one gear between the hook
  rack and a lifting stem (rack phase shifted by half a pitch for odd tooth counts); the head sits on the stem.
  Stops: the rack's top head on the upper guide (down), the hook's fork under the lower guide (up).
- Return by gravity (tentacles / head heavier than the hook): no spring to wear or print. The model warns when the
  arms rise past 85°, where their weight no longer turns the gears back.
- New library file `lib/gear.scad` (involute gear + rack in 2D, backlash and centre clearance built in; probe:
  no contact over a full turn, contact at 0.2 mm offset). Tooth count chosen from stroke and swing angle
  (`gear_teeth_for`), at least 12 teeth.
- Pot held by keyhole pins on the back plate (popup two rows; swing one row near the bottom, the space above
  is the arms' sweep) (push on, drop 6 mm), so the pot can be any shape, including an
  uploaded STL: the model subtracts a keep-out volume (every mechanism part, its travel and the arms' swept
  sectors, extruded to the wall) and joins keyhole plates (clipped to the pot's hull) to its back.
- STL convention: print frame, Z up, front −Y; anchors per file so that a pot, head or tentacle lands where the
  default would. The head and tentacles get a socket for their peg cut into them.
- Configurator: the single-file page learned motion tags (`move=`, `turn=`) and a `configurator` table (animate,
  wall view, uploads); the online generator supports neither, so the workflow publishes the single-file page as
  `studio/<name>.html` and the online page links to it.
- Not printed yet: check the gear mesh, the return under real key weights and the pot drop on the keyhole pins.
