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

## v1.1 (2026-12-15) – return spring
- Review of the return forces (volumes of the print files, PLA at about 60 % fill): in swing the raised tentacles push
  the rack up with about 8 g, the hook and rack weigh about 12 g, so gravity alone does not bring the hook back.
  Popup is fine (head about 25 g).
- Tamay chose a compression spring in a cup (options were an extension spring above the rack, a torsion spring on a
  gear post, nut ballast). New `lib/spring.scad`: closed cup on the plate with a 45° roof, guide pin size, rate.
- The cup stands beside the rack above the upper guide (swing: above the arms' reach, popup: above the pot's rim);
  an arm on the rack's head carries a pin into the spring and lands on the cup at full stroke (down stop). The
  mechanism stands off the plate so the rack's plane meets the spring's axis and (swing) the tentacles clear the cup.
- The spring has to be very soft (about 0.01 N/mm for 20 mm travel), or light keys no longer pull the hook down.

## v1.2 (2026-12-15) – patterned pot walls
- Tamay: wall patterns for the built-in pots like custombox, default solid. The round and box pots get their walls
  from `container_wall()` over the pot outline without its back edge (open against the back plate), above the
  chamfered foot; same pattern settings and per-pattern options as custombox. The bowl stays plain (warning).

## v1.3 (2026-12-15) – pot pins in every variant, patterned bowl, sandy
- Tamay: some pots had no keyhole slots at the top, and the bowl showed no pattern. Root causes: in swing mode the
  pins sat in one row only, because the arms' swept space was cut from the pot right back to the wall (taking the
  back strips with it); the bowl is not a prism, so `container_wall()` could not pattern it.
- The keyhole hanger is now `lib/hanger.scad` (pin, strip, slot). Pin rows follow the pot height in both modes; a pin
  next to a gear moves out until its head clears the gear (the default swing pot grows from 95 to 115 mm wide). The
  arms' cut starts in front of the strips, which run into the side walls (the pot has no back wall), and the wall
  ends stay solid as deep as the strips reach.
- The bowl's pattern comes from `container_wall_cutter()` (lib/container.scad): the pattern on the unrolled outline,
  wrapped round as a radial cutter; through_cut, recessed or raised.
- The patterned walls start only above the foot: below it their faces lay on the foot's and left seams.
- `sandy` (from the pattern library) added to the pot patterns with its settings.
- Review follow-ups: a hand-set `pot_width` too narrow for the pins is widened to fit (WARNING + report); a report
  line shows the end band when the pins raise it; a raised relief no longer leaves specks at the head's cut-out (the cut
  there is relief + 0.5 mm wider); `lib/examples/hanger.scad` picture. Clash checked for swing, popup and a 60 mm pot.

## v1.4 (2026-12-16) – looser guides, pull spring, keyholes the right way up, glued hook
- Tamay: the rack stuck in its guide tunnels (width and height) with 0.25 mm. New `guide_clearance` (0.45 per side)
  for the tunnels, plus 0.2 mm under the bridged roof for its sag.
- The keyholes were upside down (wide hole above the pin: the pot had to be lifted onto the pins, so its weight pushed
  it back off). `lib/hanger.scad` now puts the wide hole below the slot: put the pot on higher, it drops into place.
- `spring_type = pull`: an extension spring from a groove on the rack's arm up to a filament pin between two blocks
  (`spring_hook_anchor()` in lib/spring.scad); a stop block under the arm's end; the plate grows by the spring.
- Hook connector after Tamay's reference (cactikeys parts): no fork and pin. The rack ends in a round tube (also the
  up stop) with a round hole (5.3 mm, teardrop top so it prints flat); the hook is a round rod (flat print sides)
  whose round 5 mm shaft is glued in. The hole takes 5 × 2 mm disc magnets too (`hook_magnets` above the shaft).
