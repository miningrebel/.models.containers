// ============================================================
// Mining Rebel - Floor Rail / Rack Anchoring System
// OpenSCAD component library
// Units: millimeters
// ============================================================

$fn = 48;

rail_col        = [0.18, 0.18, 0.18];
rail_top_col    = [0.38, 0.38, 0.36];
anchor_col      = [0.58, 0.58, 0.54];
bolt_col        = [0.04, 0.04, 0.04];
warning_yellow  = [1.00, 0.82, 0.05];
paint_blue      = [0.05, 0.24, 0.85];

module fr_box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module fr_label(txt, pos, size=45, col="black") {
    translate(pos)
        color(col)
            linear_extrude(height=2)
                text(txt, size=size, halign="center", valign="center");
}

module fr_bolt(pos=[0,0,0], r=16, h=12) {
    translate(pos)
        color(bolt_col)
            cylinder(h=h, r=r);
}

module floor_anchor_plate(width=220, depth=170, thickness=16) {
    fr_box(
        [width, depth, thickness],
        [-width / 2, -depth / 2, 0],
        anchor_col
    );

    for (x=[-width / 2 + 42, width / 2 - 42]) {
        for (y=[-depth / 2 + 34, depth / 2 - 34]) {
            fr_bolt([x, y, thickness], 11, 8);
        }
    }
}

module rack_floor_rail(length=8500, rail_w=90, rail_h=55, anchor_spacing=1000) {
    // Long base channel.
    fr_box([length, rail_w, rail_h], [0,0,0], rail_col);
    fr_box([length, rail_w - 24, 10], [0,12,rail_h], rail_top_col);

    // Raised side lips.
    fr_box([length, 16, rail_h + 22], [0,0,0], rail_top_col);
    fr_box([length, 16, rail_h + 22], [0,rail_w - 16,0], rail_top_col);

    // Slotted top holes / tie-down points.
    for (x=[250:500:length - 250]) {
        fr_box([95, rail_w - 36, 4], [x - 47.5, 18, rail_h + 10], bolt_col);
    }

    // Anchor plates along the floor.
    for (x=[0:anchor_spacing:length]) {
        translate([x, rail_w / 2, -16])
            floor_anchor_plate();
    }
}

module rack_hold_down_bracket(label="RACK HOLD DOWN") {
    fr_box([180, 35, 160], [-90,0,0], anchor_col);
    fr_box([220, 140, 18], [-110,-52,-18], anchor_col);

    fr_bolt([-65,-15,142], 10, 10);
    fr_bolt([65,-15,142], 10, 10);

    fr_label(label, [0, -95, 190], 28);
}

module aisle_edge_guard(length=8500, height=38, width=40) {
    fr_box([length, width, height], [0,0,0], warning_yellow);

    for (x=[0:450:length - 140]) {
        fr_box([90, width + 2, height + 2], [x, -1, -1], rail_col);
    }
}

module transverse_floor_tie(width=1450, tie_w=75, tie_h=32) {
    fr_box([tie_w, width, tie_h], [-tie_w / 2, 0, 0], rail_top_col);

    for (y=[110, width - 110]) {
        translate([0, y, tie_h])
            floor_anchor_plate(width=170, depth=140, thickness=12);
    }
}

module floor_rail_system(
    start_x=1800,
    length=8500,
    left_y=100,
    right_y=1652,
    rack_depth=600,
    floor_z=82
) {
    translate([start_x, left_y + 70, floor_z])
        rack_floor_rail(length=length);

    translate([start_x, left_y + rack_depth - 160, floor_z])
        rack_floor_rail(length=length);

    translate([start_x, right_y + 70, floor_z])
        rack_floor_rail(length=length);

    translate([start_x, right_y + rack_depth - 160, floor_z])
        rack_floor_rail(length=length);

    // Aisle-visible kick guards.
    translate([start_x, left_y + rack_depth + 12, floor_z + 5])
        aisle_edge_guard(length=length);

    translate([start_x, right_y - 52, floor_z + 5])
        aisle_edge_guard(length=length);

    // Cross ties keep rail gauge fixed between rack rows.
    for (x=[start_x + 600:1600:start_x + length - 600]) {
        translate([x, left_y + rack_depth - 70, floor_z + 4])
            transverse_floor_tie(width=right_y - left_y - rack_depth + 140);
    }

    // Hold-down brackets near the row ends.
    for (x=[start_x + 450, start_x + length - 450]) {
        translate([x, left_y + rack_depth - 110, floor_z + 70])
            rack_hold_down_bracket("LEFT RACK HOLD DOWN");

        translate([x, right_y + 110, floor_z + 70])
            rotate([0,0,180])
                rack_hold_down_bracket("RIGHT RACK HOLD DOWN");
    }

    fr_label(
        "FLOOR RAILS / RACK ANCHORING SYSTEM",
        [start_x + length / 2, 1180, floor_z + 120],
        58
    );
}

// Demo:
// floor_rail_system();
