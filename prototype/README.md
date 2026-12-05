# Escape Area 51 class fit coupons

Use this original three-piece sample to check the printer before committing to a full run. It uses no downloaded models. The trial tile edge is 45 mm, the pawn is 18 × 24 mm (diameter × height), and the Priority Override Module is 24 × 4 mm. These are provisional trial dimensions, not measurements of the source assets. The tile marks are gauges, not playable routes.

**Download and import directly:** [tile STL](stl/tile.stl), [pawn STL](stl/pawn.stl), [override STL](stl/override.stl). Import as millimeters at 100% scale. Print two copies of the pawn if testing clearance between neighboring pawns.

Print the [US Letter component labels and fit-test record](component-labels.svg) at actual size (100%). Check the 50 mm scale line before cutting the labels.

Open `fit-coupons.scad` in OpenSCAD. Choose `tile`, `pawn`, or `override` in the Customizer, render with F6, and export STL. Alternatively use:

```sh
openscad -o tile.stl -D 'part="tile"' fit-coupons.scad
openscad -o pawn.stl -D 'part="pawn"' fit-coupons.scad
openscad -o override.stl -D 'part="override"' fit-coupons.scad
```

1. Confirm the class printer, available material, and class rules with the instructor. Preview one of each at 100% scale, flat face down. Confirm the slicer reports millimeters and shows continuous layers.
2. Print one pawn and one tile first. Measure tile X/Y, pawn base diameter, and the board recess if available. Record actual printer, material, profile, print time, and dimensions. Try the tile in the recess and record whether it binds or rocks. Move the pawn between adjoining quarter marks, then stand two pawns on adjacent marks and check collision and stability.
3. If the pawn binds or falls easily, adjust dimensions using observed measurements and print another sample. Record the usable tile dimensions and maximum pawn base before ordering eight colors or building the full grid.

Physical-game scope remains a 6×6 Milky Way Navigation Grid, 35 Navigation Circuit Cards, eight Alien Escapee Tokens, and one Priority Override Module. The console alpha's circuit routes are provisional. This sample does not establish route accuracy, source-model reuse rights, or assembled prototype approval.
