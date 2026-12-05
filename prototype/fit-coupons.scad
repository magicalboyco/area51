// Original fit coupons for Escape Area 51, in millimeters.
// Export each part separately. Dimensions below are trial values.
part = "tile"; // [tile,pawn,override]
tile_edge = 45;
tile_height = 3;
pawn_base = 18;
pawn_height = 24;
$fn = 72;

assert(tile_edge >= 20 && tile_height >= 2);
assert(pawn_base >= 10 && pawn_base <= tile_edge / 2 && pawn_height >= 12);
assert(part == "tile" || part == "pawn" || part == "override");

module tile_coupon() {
    // The centerline and quarter-point registration marks are measurement
    // aids, not circuit artwork. Full-width edges remain available to gauge fit.
    difference() {
        cube([tile_edge, tile_edge, tile_height], center = false);
        for (fraction = [0.25, 0.75]) {
            offset = tile_edge * fraction;
            translate([offset - 0.5, -0.1, tile_height - 0.45])
                cube([1, tile_edge + 0.2, 0.55]);
            translate([-0.1, offset - 0.5, tile_height - 0.45])
                cube([tile_edge + 0.2, 1, 0.55]);
        }
    }
}

module pawn_coupon() {
    // Broad flat base, tapered transitions and no floating features.
    rotate_extrude()
        polygon([[0,0],[pawn_base/2,0],[pawn_base/2,3],
                 [pawn_base*0.34,5],[pawn_base*0.28,9],
                 [pawn_base*0.40,pawn_height*0.64],
                 [pawn_base*0.40,pawn_height*0.78],
                 [pawn_base*0.26,pawn_height],[0,pawn_height]]);
}

module override_coupon() {
    // Tactile recessed mark distinguishes the module from a pawn or tile.
    difference() {
        cylinder(d = pawn_base + 6, h = 4);
        translate([-(pawn_base + 6) / 4, -1, 3])
            cube([(pawn_base + 6) / 2, 2, 2]);
    }
}

if (part == "tile") tile_coupon();
if (part == "pawn") pawn_coupon();
if (part == "override") override_coupon();
