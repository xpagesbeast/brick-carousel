// Shared derived geometry for the carousel. Include AFTER params.scad.
// All dimensions derive from params.json (via generated params.scad).

cell_angle       = 360 / columns;                          // 30 deg
core_outer_r     = pitch_radius - cell_depth / 2;          // inner wall outer face
drum_r           = pitch_radius + cell_depth / 2 + rail_head_depth;  // T-head tip
flange_r         = drum_r + rim_flange_width;
rail_h           = levels * head_height + cap_clearance;   // stack height + top clearance
rail_plate_h     = rail_h + rail_key_depth + cap_key_depth;
base_r           = flange_r + base_margin;
bolt_r           = drum_r - rail_head_depth / 2;           // cap screw circle

// Tangential gap between rail stems at radius r (rails diverge radially)
gap_at = function(r) r * 2 * sin(cell_angle / 2) - rail_thickness;

// T-head arm length: adjacent lips from both sides narrow the opening to
// slot_width (< head_diameter), so each rail carries half the closure.
lip_arm = (gap_at(drum_r) - slot_width) / 2;
t_head_w = rail_thickness + 2 * lip_arm;

// Rail cross-section in the XY plane. Origin at stem inner end on centerline;
// x radial-out, y tangential. Chamfered T-head outer corners.
module rail_profile(c = rail_chamfer) {
    polygon([
        [0, -rail_thickness/2],
        [cell_depth, -rail_thickness/2],
        [cell_depth, -t_head_w/2],
        [cell_depth + rail_head_depth - c, -t_head_w/2],
        [cell_depth + rail_head_depth, -t_head_w/2 + c],
        [cell_depth + rail_head_depth, t_head_w/2 - c],
        [cell_depth + rail_head_depth - c, t_head_w/2],
        [cell_depth, t_head_w/2],
        [cell_depth, rail_thickness/2],
        [0, rail_thickness/2]
    ]);
}
