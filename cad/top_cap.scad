// Top cap — dodecagon plate: rail T-grooves + 608 bearing pocket on underside,
// spindle bore, center nut recess on top, M3 perimeter holes.
// Prints flat, pocket side down. Openscad:
//   openscad -o stl/top_cap.stl cad/top_cap.scad
include <params.scad>
include <common.scad>

eps = 0.01;

module top_cap() {
    difference() {
        cylinder(r = drum_r, h = cap_thickness, $fn = columns);

        // rail T-grooves on underside (rail top key inserts here)
        for (i = [0 : columns - 1])
            rotate([0, 0, i * cell_angle])
                translate([core_outer_r, 0, -eps])
                    linear_extrude(height = cap_key_depth + eps)
                        offset(delta = tolerance) rail_profile(0);

        // 608 bearing pocket, underside
        translate([0, 0, -eps])
            cylinder(r = bearing_od / 2,
                     h = bearing_height + tolerance + eps, $fn = fn);

        // spindle clearance bore
        translate([0, 0, -eps])
            cylinder(r = spindle_diameter / 2 + spindle_clearance,
                     h = cap_thickness + 2 * eps, $fn = fn);

        // center recess for spindle nut / cap access, top face
        translate([0, 0, cap_thickness - cap_nut_recess_depth])
            cylinder(r = cap_nut_recess_d / 2,
                     h = cap_nut_recess_depth + eps, $fn = fn);

        // M3 perimeter clearance holes, every other rail position
        for (i = [0 : 2 : columns - 1])
            rotate([0, 0, i * cell_angle])
                translate([bolt_r, 0, -eps])
                    cylinder(r = screw_hole_d / 2,
                             h = cap_thickness + 2 * eps, $fn = fn);
    }
}

top_cap();
