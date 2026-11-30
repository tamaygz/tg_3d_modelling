# Icons

`icons_data.scad` holds 114 icons from **Pictogrammers Material Design Icons** (`@mdi/svg` 7.4.47,
https://pictogrammers.com), licensed under the **Apache License 2.0** (https://www.apache.org/licenses/LICENSE-2.0),
which allows redistribution and modification. The icons were converted from their SVG paths to polygons by
`tools/make_icons.py` (curves flattened to 0.02 of the 24 unit frame); nothing else was changed. No brand logos are
included. `screws/washer` is drawn in `../icons.scad`.

Use them through `lib/icons.scad` (`icon_2d(name, size)`); names are `category/icon`. Categories: tools, diy,
electronics, arduino (boards and their ports, no logo), 3dprint, screws, general, household. Add an icon: put its MDI
name (https://pictogrammers.com/library/mdi/) under a category in `tools/make_icons.py`, re-run it, and copy the
option list it prints into `ICON_CHOICES` comments of the projects that offer icons.
