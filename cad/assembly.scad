// Full carousel assembly preview + part dispatcher.
//   openscad cad/assembly.scad                      assembled view
//   openscad -D explode=40 cad/assembly.scad        exploded preview
//   openscad -D part="platform" cad/assembly.scad   single part (for export)
include <params.scad>
include <common.scad>
use <base.scad>
use <platform.scad>
use <rail.scad>
use <top_cap.scad>

part = "assembly";   // override: -D part="base|platform|rail|top_cap"
explode = 0;         // override: -D explode=40

z_platform = base_thickness;
z_rail     = z_platform + platform_thickness - rail_key_depth;
z_cap      = z_platform + platform_thickness + rail_h;
total_h    = z_cap + cap_thickness;

module carousel_assembly(expl = 0) {
    color("darkgray") base();
    translate([0, 0, z_platform + expl]) color("silver") platform();
    for (i = [0 : columns - 1])
        rotate([0, 0, i * cell_angle])
            translate([core_outer_r, 0, z_rail + expl * 1.6])
                color("black") rail();
    translate([0, 0, z_cap + expl * 2.2]) color("dimgray") top_cap();
    // ghost: 8mm steel spindle (hardware, not printed)
    %translate([0, 0, -5])
        cylinder(r = spindle_diameter / 2, h = total_h + 15, $fn = fn);
}

if (part == "base") base();
else if (part == "platform") platform();
else if (part == "rail") rail();
else if (part == "top_cap") top_cap();
else carousel_assembly(explode);
