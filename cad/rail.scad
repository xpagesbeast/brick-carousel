// Divider rail — flat plate, radial stem + T-head lip forming the cell slots.
// Prints flat on its side. 12 needed. Renders standalone:
//   openscad -o stl/rail.stl cad/rail.scad
include <params.scad>
include <common.scad>

// Plate stands on z=0 at its bottom edge; bottom rail_key_depth is the
// platform key tab, top cap_key_depth is the cap key tab.
module rail() {
    linear_extrude(height = rail_plate_h)
        rail_profile();
}

rail();
