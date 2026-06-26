// ============================================================
// Mining Rebel - Cable Tray / Ladder Tray Library
// Straight tray, 90° bend, T-junction, vertical drop
// Units: millimeters
// ============================================================

$fn = 32;

// ---------- Colors ----------
tray_col      = [0.60, 0.60, 0.58];
rung_col      = [0.38, 0.38, 0.36];
support_col   = [0.25, 0.25, 0.25];
cable_red     = [1.00, 0.05, 0.02];
cable_blue    = [0.05, 0.25, 1.00];
cable_black   = [0.02, 0.02, 0.02];
cable_green   = [0.0, 0.65, 0.15];


// ============================================================
// Helpers
// ============================================================

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module label3d(txt, pos, size=30, col="black") {
    translate(pos)
        color(col)
            linear_extrude(height=2)
                text(
                    txt,
                    size=size,
                    halign="center",
                    valign="center"
                );
}


// ============================================================
// Straight ladder cable tray
// X direction
// length x width x height
// ============================================================

module cable_tray_straight(
    length=2000,
    width=450,
    height=100,
    side_t=25,
    rung_t=22,
    rung_spacing=250,
    label="STRAIGHT TRAY"
) {
    // side rails
    box([length, side_t, height], [0,0,0], tray_col);
    box([length, side_t, height], [0,width-side_t,0], tray_col);

    // bottom side lips
    box([length, width, 12], [0,0,0], tray_col, 0.35);

    // rungs
    for (x=[0:rung_spacing:length]) {
        box(
            [rung_t, width, rung_t],
            [x,0,height/2-rung_t/2],
            rung_col
        );
    }

    // cables inside tray
    cable_bundle_x(length, width, height);

    label3d(label, [length/2, width/2, height+70], 45);
}


// ============================================================
// Cable bundle along X direction
// ============================================================

module cable_bundle_x(length=2000, width=450, height=100) {
    y0 = width/2 - 80;
    z0 = height/2 + 10;

    for (i=[0:4]) {
        translate([0, y0 + i*40, z0])
            rotate([0,90,0])
                color(
                    i == 0 ? cable_red :
                    i == 1 ? cable_blue :
                    i == 2 ? cable_black :
                    i == 3 ? cable_green :
                             [0.9,0.55,0.05]
                )
                    cylinder(h=length, r=9);
    }
}


// ============================================================
// Cable bundle along Y direction
// ============================================================

module cable_bundle_y(length=2000, width=450, height=100) {
    x0 = width/2 - 80;
    z0 = height/2 + 10;

    for (i=[0:4]) {
        translate([x0 + i*40, 0, z0])
            rotate([90,0,0])
                color(
                    i == 0 ? cable_red :
                    i == 1 ? cable_blue :
                    i == 2 ? cable_black :
                    i == 3 ? cable_green :
                             [0.9,0.55,0.05]
                )
                    cylinder(h=length, r=9);
    }
}


// ============================================================
// Straight ladder tray in Y direction
// ============================================================

module cable_tray_straight_y(
    length=2000,
    width=450,
    height=100,
    side_t=25,
    rung_t=22,
    rung_spacing=250,
    label="STRAIGHT TRAY Y"
) {
    rotate([0,0,90])
        cable_tray_straight(
            length=length,
            width=width,
            height=height,
            side_t=side_t,
            rung_t=rung_t,
            rung_spacing=rung_spacing,
            label=label
        );
}


// ============================================================
// 90 degree bend tray
// Simplified L-shape made from two straight trays
// ============================================================

module cable_tray_90_bend(
    leg_a=1200,
    leg_b=1200,
    width=450,
    height=100,
    label="90 DEGREE BEND"
) {
    // X leg
    cable_tray_straight(
        length=leg_a,
        width=width,
        height=height,
        label=""
    );

    // Y leg
    translate([leg_a, width, 0])
        rotate([0,0,90])
            cable_tray_straight(
                length=leg_b,
                width=width,
                height=height,
                label=""
            );

    // corner fill plate
    box(
        [width, width, 12],
        [leg_a - width/2, width/2, 0],
        tray_col,
        0.45
    );

    // corner guard rails
    box(
        [width, 25, height],
        [leg_a - width/2, width/2, 0],
        tray_col
    );

    box(
        [25, width, height],
        [leg_a - width/2, width/2, 0],
        tray_col
    );

    label3d(label, [leg_a, width, height+100], 45);
}


// ============================================================
// T-junction tray
// Main tray along X, branch along Y
// ============================================================

module cable_tray_t_junction(
    main_length=2600,
    branch_length=1200,
    width=450,
    height=100,
    branch_x=1100,
    label="T-JUNCTION"
) {
    // main tray
    cable_tray_straight(
        length=main_length,
        width=width,
        height=height,
        label=""
    );

    // branch tray forward Y direction
    translate([branch_x + width/2, width, 0])
        rotate([0,0,90])
            cable_tray_straight(
                length=branch_length,
                width=width,
                height=height,
                label=""
            );

    // junction plate
    box(
        [width, width, 12],
        [branch_x, 0, 0],
        tray_col,
        0.5
    );

    // extra cross braces
    box(
        [width, 25, height],
        [branch_x, width/2-12, 0],
        rung_col
    );

    box(
        [25, width, height],
        [branch_x + width/2-12, 0, 0],
        rung_col
    );

    label3d(label, [main_length/2, width/2, height+120], 45);
}


// ============================================================
// Vertical drop tray
// Horizontal tray with drop ladder going downward
// Useful for power drops from overhead tray to PDU/rack
// ============================================================

module cable_tray_vertical_drop(
    horizontal_length=1600,
    width=350,
    height=90,
    drop_height=1200,
    drop_x=800,
    label="VERTICAL DROP"
) {
    // horizontal tray
    cable_tray_straight(
        length=horizontal_length,
        width=width,
        height=height,
        label=""
    );

    // vertical ladder sides
    box(
        [25, 25, drop_height],
        [drop_x, 40, -drop_height],
        tray_col
    );

    box(
        [25, 25, drop_height],
        [drop_x, width-65, -drop_height],
        tray_col
    );

    // vertical rungs
    for (z=[-drop_height:180:-80]) {
        box(
            [25, width-80, 22],
            [drop_x, 40, z],
            rung_col
        );
    }

    // cable drops
    for (i=[0:4]) {
        translate([drop_x + 15, 90 + i*40, -drop_height])
            color(
                i == 0 ? cable_red :
                i == 1 ? cable_blue :
                i == 2 ? cable_black :
                i == 3 ? cable_green :
                         [0.9,0.55,0.05]
            )
                cylinder(h=drop_height + height, r=7);
    }

    label3d(label, [horizontal_length/2, width/2, height+100], 45);
}


// ============================================================
// Wall / ceiling support bracket
// ============================================================

module tray_support_bracket(
    width=450,
    height=300,
    beam_w=40,
    label=false
) {
    // vertical rods
    box([beam_w, beam_w, height], [0,0,0], support_col);
    box([beam_w, beam_w, height], [width-beam_w,0,0], support_col);

    // crossbar
    box([width, beam_w, beam_w], [0,0,0], support_col);

    if (label)
        label3d("SUPPORT BRACKET", [width/2, 0, height+50], 30);
}


// ============================================================
// Demo scene
// Comment this out when using as a library
// ============================================================

module demo_cable_tray_models() {
    // Straight tray
    translate([0,0,0])
        cable_tray_straight(
            length=2200,
            width=450,
            height=100,
            label="STRAIGHT LADDER TRAY"
        );

    // 90 bend
    translate([0,900,0])
        cable_tray_90_bend(
            leg_a=1200,
            leg_b=1200,
            width=450,
            height=100,
            label="90° BEND"
        );

    // T-junction
    translate([2600,0,0])
        cable_tray_t_junction(
            main_length=2600,
            branch_length=1200,
            width=450,
            height=100,
            branch_x=1000,
            label="T-JUNCTION"
        );

    // Vertical drop
    translate([2600,1600,1200])
        cable_tray_vertical_drop(
            horizontal_length=1800,
            width=350,
            height=90,
            drop_height=1200,
            drop_x=900,
            label="VERTICAL DROP TO PDU"
        );

    // Support brackets under straight tray
    translate([400,0,-300])
        tray_support_bracket(width=450, height=300);

    translate([1400,0,-300])
        tray_support_bracket(width=450, height=300);
}

demo_cable_tray_models();