# Print settings and the 3MF export

Every configurator page (offline and online) has two exports next to the single STL:

- **All STLs (.zip):** every part as its own STL, turned for printing and standing on the bed.
- **Export .3MF:** a Bambu Studio project for a P1S with a 0.4 mm nozzle: parts turned for printing, grouped by
  filament and laid out on plates, with each part's print settings, supports, blockers and reinforced areas.

Both hold the parts of the current settings; with "Show parts" ticks, only the ticked ones. The export knows how to
print a part from two tables in the model: `parts` (orientation, colour) and `print_settings`.

## What the export does by itself

| | |
|---|---|
| Printer, process | Bambu Lab P1S 0.4 nozzle, 0.20mm Standard, Textured PEI Plate (`tools/print_profile.json`) |
| Material | PETG (Generic PETG) unless a part says otherwise |
| Strength | 3 walls, 20% gyroid unless a part says otherwise |
| Orientation | the part's `print=` tag; `print=auto` = least overhang, then lowest |
| Plates | one set of filaments per plate, so a plate only changes filament for parts that are multi-colour themselves; `group=` plates first, then by filament |
| Multi-colour prints | parts with the same `plate=` tag become one object; room for the prime tower is kept free and purge volumes are worked out from the colours |
| Copies | `qty=` tag |
| Large parts | loose pieces of a part that is too large are laid out one by one; long parts may lie at 45 degrees; anything still too large is reported |

Bambu Studio takes everything that is not listed (temperatures, speeds, fan) from its own presets. Pick your real
filament there; the settings per part stay.

## The `print_settings` table

It stands after `report`, is evaluated with the current settings (rows may be conditional), and later rows win:

```openscad
print_settings = [
  ["bracket arm_*", "wall_loops=5", "sparse_infill_density=30%"],            // part ids, * as wildcard; then key=value
  ["bracket", "modify", [-10, -10, 0], [20, 20, 6], "sparse_infill_density=100%"],   // reinforced box: corner, size, settings
  ["bracket", "enforce", [30, -5, 0], [12, 10, 20]],                         // supports only here
  ["tray", "enable_support=1", "support_type=normal(auto)", "support_top_z_distance=0.2"],
  ["tray", "block", [-20, -20, 2], [40, 40, 30]],                            // no supports in this box
  ["gasket", "filament=TPU"],
  ["fit_test", "group=Fit test"],                                            // on its own plate, listed first
  each attach_socket_print("tray", a_type, a_size, a_x, a_y, thickness),     // its mounting sockets (containers: container_mount_print("box", mount))
  each attach_print(a_type, attach_joint, a_opts)                            // the attachment plates' own rows
];
```

- **Keys** are Bambu Studio's own names. `tools/print_profile.json` lists the ones the export passes on:
  `object_keys` (whole object: supports, brim, layer height, seam) and `part_keys` (walls, infill, shells,
  ironing, speeds); `box_keys` is what a `modify` box may change. A wrong part id, key or box stops the configurator build with a message.
- **Export keys:** `filament=PETG|TPU|PLA|ASA`, `color=#rrggbb` (print colour when the preview colour is only there
  to tell parts apart), `group=<plate name>`, `split=1` (lay the loose pieces of one part out one by one),
  `skip=1` (leave the part out of the 3MF, for a part the current settings do not need; the zip still has it).
- **Boxes** are in the model's coordinates (as in the assembly, before the part is turned) and follow the settings:
  write them with the model's own variables, not with numbers. `modify` = forced structure (solid infill; `box_keys`),
  `block` = support blocker, `enforce` = support enforcer. An `enforce` box alone switches on supports in enforced
  places only (`normal(manual)`).

## Choosing the settings

Look at each part in its print orientation and answer, in this order:

1. **Orientation.** Layers are the weak direction: loads should run along them, snap arms and clips bend along them.
   Threads stand upright. The show face goes down (textured) or is a vertical wall, never under a support.
   Change the `print=` tag before you reach for supports.
2. **Supports.** Off by default. PETG prints 45-degree overhangs, and bridges of about 10 to 20 mm, without. Where it needs them:
   `enable_support=1`, `support_type=normal(auto)` (low overhangs; `tree(auto)` for tall ones: its branches lean out and can hit the
   next part on the plate, then the plate does not slice), `support_top_z_distance=0.2` (0 welds PETG to PETG) and
   `support_on_build_plate_only=1` when nothing inside the part needs them. Block them in sockets, screw holes,
   threads, snap grooves and pattern openings, where they cannot be removed or spoil the fit. A few places that need
   support: `enforce` boxes instead.
3. **Strength.** Walls before infill: 4 to 6 walls with 15 to 25% infill for parts that carry a load, more infill only for
   compression. Put `modify` boxes (100% infill) round screw holes, hook roots, pivots and
   latches of large parts instead of making the whole part heavy. A box never changes the walls: Bambu Studio only runs the
   walls through a box with the same wall settings, otherwise it cuts them at the box's edge.
   (100% infill switches from gyroid to straight lines by itself: faster.) Decorative parts: 2 to 3 walls, 10 to 15%.
4. **Bed.** Brim (`brim_type=outer_only`, `brim_width=5`) for tall slim parts, small footprints and long parts with
   sharp corners. Flat, wide parts need none.
5. **Material.** PETG. TPU only for parts that must be soft (gaskets, grips, feet): it gets its own plate and does not go
   through the AMS. Heat, light diffusion or outdoor use: say so in the README's print notes.
6. **Filament changes.** Parts nobody sees (dowels, pegs, plates behind the model) take the `color=` of the main
   part, so they fill its plate instead of needing their own. Multi-colour reliefs keep one `plate=` tag; raised colours
   in whole layers cost one change each, inlays in every layer cost many.
7. **Fit tests and optional pieces** get a `group=`, to be printed first.

Sources: Bambu Lab wiki ([PETG](https://wiki.bambulab.com/en/filament/petg),
[transparent PETG](https://wiki.bambulab.com/en/filament-acc/filament/transparent-petg-printing-guide),
[less waste on filament changes](https://wiki.bambulab.com/en/software/bambu-studio/reduce-wasting-during-filament-change)),
[support settings](https://3dbite.com/bambu-studio-support-settings-explained/),
[infill and strength](https://runtechengineer.com/best-infill-for-strength/),
[walls and infill](https://3dprintbook.com/blog/walls-vs-infill-how-to-boost-3d-print-strength/),
[printed threads](https://all3dp.com/2/3d-printing-threads-and-screws-all-you-need-to-know/).
These are starting values: prints of the models themselves have the last word (note them in the project's log).

## Checking

```bash
python3 tools/check_3mf.py <project>|all [name=value ...] [--slice] [--test]
```

writes the 3MF and the zip a page would export into `build/3mf/`, and prints every part's size, overhang (area steeper than
45 degrees in print orientation; sockets and holes always leave some), settings and the plates. A part with a large
overhang and no support settings needs a look. A loose piece that would hang in the air above the plate is an error;
`--test` looks for those in every variant of `tests.txt` (run it after changing a `print=` tag or the export code). `--slice` slices every plate with Bambu Studio's command line and
prints time, filament, filament changes and warnings (needs Bambu Studio installed: `BAMBU_STUDIO` = the program,
`BAMBU_PROFILES` = its `resources/profiles/BBL` folder, if they are not found).
