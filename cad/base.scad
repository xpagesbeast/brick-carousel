// Stationary base — dodecagon foot plate with spindle socket boss,
// NEMA 17 motor ear (pad + riser + 4-hole pattern), homing-sensor post.
// Prints flat, plate side down. Renders standalone:
//   openscad -o stl/base.stl cad/base.scad
include <params.scad>
include <common.scad>

eps = 0.01;
ear_x = flange_r + 2;                    // motor ear inner edge, +X side
ear_riser_h = belt_groove_width;         // raises pad roughly to belt line
sensor_x = -(flange_r + sensor_post_w);  // sensor post outer edge, -X side

module base() {
    difference() {
        union() {
            cylinder(r = base_r, h = base_thickness, $fn = columns);
            // spindle boss
            translate([0, 0, base_thickness])
                cylinder(r = base_boss_diameter / 2, h = base_boss_height,
                         $fn = fn);
            // motor ear plate + riser pad
            translate([ear_x, -motor_pad_size / 2, 0])
                cube([motor_pad_size, motor_pad_size, base_thickness]);
            translate([ear_x, -motor_pad_size / 2, base_thickness])
                cube([motor_pad_size, motor_pad_size,
                      ear_riser_h + motor_pad_height]);
            // homing-sensor post at rim on -X
            translate([sensor_x, -sensor_post_w / 2, base_thickness])
                cube([sensor_post_w, sensor_post_w, sensor_post_h]);
        }

        // spindle socket (blind, into boss)
        translate([0, 0, base_thickness + base_boss_height
                   - spindle_socket_depth])
            cylinder(r = spindle_diameter / 2 + spindle_clearance,
                     h = spindle_socket_depth + eps, $fn = fn);

        // NEMA 17 pattern: 4x holes at 31mm grid + center clearance
        pad_cx = ear_x + motor_pad_size / 2;
        for (dx = [-1, 1], dy = [-1, 1])
            translate([pad_cx + dx * motor_hole_spacing / 2,
                       dy * motor_hole_spacing / 2, -eps])
                cylinder(r = screw_hole_d / 2,
                         h = base_thickness + ear_riser_h
                             + motor_pad_height + 2 * eps, $fn = fn);
        translate([pad_cx, 0, -eps])
            cylinder(r = motor_center_d / 2,
                     h = base_thickness + ear_riser_h + motor_pad_height
                         + 2 * eps, $fn = fn);

        // sensor cross-hole through the post (for opto/hall mount)
        translate([sensor_x - eps, 0,
                   base_thickness + sensor_post_h / 2])
            rotate([0, 90, 0])
                cylinder(r = sensor_hole_d / 2,
                         h = sensor_post_w + 2 * eps, $fn = fn);
    }
}

base();
