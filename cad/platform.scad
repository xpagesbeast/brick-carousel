// Rotating platform — disc + core wall + rail T-grooves + 608 bearing pocket
// + GT2 belt groove in rim + homing-flag slot. Prints flat, disc down.
//   openscad -o stl/platform.stl cad/platform.scad
include <params.scad>
include <common.scad>

eps = 0.01;

module platform() {
    difference() {
        union() {
            // main disc + rim flange band (belt track)
            cylinder(r = drum_r, h = platform_thickness, $fn = fn);
            cylinder(r = flange_r, h = belt_groove_width + 2, $fn = fn);
            // core wall: heads back against it, rises to cap
            translate([0, 0, platform_thickness])
                difference() {
                    cylinder(r = core_outer_r, h = rail_h, $fn = fn);
                    translate([0, 0, -eps])
                        cylinder(r = core_outer_r - core_wall,
                                 h = rail_h + 2 * eps, $fn = fn);
                }
        }

        // rail T-grooves cut into disc top (rail bottom key inserts here)
        for (i = [0 : columns - 1])
            rotate([0, 0, i * cell_angle])
                translate([core_outer_r, 0,
                           platform_thickness - rail_key_depth])
                    linear_extrude(height = rail_key_depth + eps)
                        offset(delta = tolerance) rail_profile(0);

        // 608 bearing pocket, underside
        translate([0, 0, -eps])
            cylinder(r = bearing_od / 2,
                     h = bearing_height + tolerance + eps, $fn = fn);

        // spindle clearance bore
        translate([0, 0, -eps])
            cylinder(r = spindle_diameter / 2 + spindle_clearance,
                     h = platform_thickness + rail_h + 2 * eps, $fn = fn);

        // GT2 belt groove channel around the rim band
        translate([0, 0, 1])
            difference() {
                cylinder(r = flange_r + eps, h = belt_groove_width, $fn = fn);
                cylinder(r = flange_r - belt_groove_depth,
                         h = belt_groove_width, $fn = fn);
            }

        // homing-flag slot in the rim at -X (sensor post side on the base)
        translate([flange_r - flag_slot_depth, -flag_slot_width / 2, 0])
            cube([flag_slot_depth + eps, flag_slot_width,
                  belt_groove_width + 2]);
    }
}

platform();
