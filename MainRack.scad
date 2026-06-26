// ============================================================
// Mining Rebel - Full ASIC Mining Rack Design
// OpenSCAD model
// Units: millimeters
// ============================================================

$fn = 48;

// ============================================================
// GLOBAL SCALE
// ============================================================
// Keep 1 for real-size modeling.
// Use 2, 3, or 5 if you want it easier to see in OpenSCAD.

VIEW_SCALE = 1;


// ============================================================
// Rack dimensions
// ============================================================

rack_l = 8500 * VIEW_SCALE;
rack_d = 600  * VIEW_SCALE;
rack_h = 2100 * VIEW_SCALE;

rack_post = 50 * VIEW_SCALE;
rack_beam = 45 * VIEW_SCALE;

shelf_count = 5;
shelf_t = 35 * VIEW_SCALE;
shelf_gap = rack_h / shelf_count;

// ASIC placeholder dimensions
asic_l = 500 * VIEW_SCALE;  // depth / airflow direction
asic_w = 250 * VIEW_SCALE;  // width along rack row
asic_h = 330 * VIEW_SCALE;

// Spacing
asic_gap_x = 70 * VIEW_SCALE;
asic_gap_z = 50 * VIEW_SCALE;
asic_start_x = 250 * VIEW_SCALE;
asic_start_y = 75 * VIEW_SCALE;

// How many ASICs to visually place per shelf
// 10–18 is good for performance.
// Full theoretical rack could be higher.
asic_per_shelf = 12;

// PDU dimensions
pdu_w = 120 * VIEW_SCALE;
pdu_d = 120 * VIEW_SCALE;
pdu_h = 1650 * VIEW_SCALE;

// Cable tray above rack
tray_w = 220 * VIEW_SCALE;
tray_h = 90 * VIEW_SCALE;
tray_l = rack_l;
tray_z = rack_h + 250 * VIEW_SCALE;

// ============================================================
// Colors
// ============================================================

steel_col       = [0.22, 0.22, 0.22];
steel_light     = [0.45, 0.45, 0.45];
shelf_col       = [0.30, 0.30, 0.30];
asic_col        = [0.04, 0.04, 0.04];
asic_face_col   = [0.16, 0.16, 0.16];
fan_col         = [0.02, 0.02, 0.02];
pdu_col         = [0.05, 0.16, 0.75];
pdu_face_col    = [0.08, 0.10, 0.18];
socket_col      = [0.01, 0.01, 0.01];
cable_power_col = [1.00, 0.05, 0.03];
cable_net_col   = [0.05, 0.25, 1.00];
ground_col      = [0.00, 0.65, 0.15];
cool_air_col    = [0.00, 0.45, 1.00];
hot_air_col     = [1.00, 0.18, 0.00];


// ============================================================
// Helpers
// ============================================================

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module label3d(txt, pos, size=55, col="black", rot=[0,0,0]) {
    translate(pos)
        rotate(rot)
            color(col)
                linear_extrude(height=2 * VIEW_SCALE)
                    text(
                        txt,
                        size=size * VIEW_SCALE,
                        halign="center",
                        valign="center"
                    );
}

module front_text(txt, pos, size=8, col="white") {
    translate(pos)
        rotate([90,0,0])
            color(col)
                linear_extrude(height=1 * VIEW_SCALE)
                    text(
                        txt,
                        size=size * VIEW_SCALE,
                        halign="center",
                        valign="center"
                    );
}

module screw(pos, r=4) {
    translate(pos)
        rotate([90,0,0])
            color([0.1,0.1,0.1])
                cylinder(h=5 * VIEW_SCALE, r=r * VIEW_SCALE);
}


// ============================================================
// Airflow arrow
// ============================================================

module arrow_x(pos, len=500, col=[0,0,1], r=18) {
    color(col, 0.65) {
        translate(pos)
            rotate([0,90,0])
                cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);

        translate([pos[0] + len * VIEW_SCALE, pos[1], pos[2]])
            rotate([0,90,0])
                cylinder(
                    h=100 * VIEW_SCALE,
                    r1=r * 3 * VIEW_SCALE,
                    r2=0
                );
    }
}


// ============================================================
// Rack frame
// ============================================================

module rack_frame() {
    // Four main vertical corner posts
    box([rack_post, rack_post, rack_h], [0, 0, 0], steel_col);
    box([rack_post, rack_post, rack_h], [rack_l-rack_post, 0, 0], steel_col);
    box([rack_post, rack_post, rack_h], [0, rack_d-rack_post, 0], steel_col);
    box([rack_post, rack_post, rack_h], [rack_l-rack_post, rack_d-rack_post, 0], steel_col);

    // Intermediate vertical posts every 1m
    for (x=[1000 * VIEW_SCALE : 1000 * VIEW_SCALE : rack_l - 1000 * VIEW_SCALE]) {
        box([rack_post, rack_post, rack_h], [x, 0, 0], steel_col);
        box([rack_post, rack_post, rack_h], [x, rack_d-rack_post, 0], steel_col);
    }

    // Top and bottom long beams
    box([rack_l, rack_beam, rack_beam], [0, 0, 0], steel_light);
    box([rack_l, rack_beam, rack_beam], [0, rack_d-rack_beam, 0], steel_light);
    box([rack_l, rack_beam, rack_beam], [0, 0, rack_h-rack_beam], steel_light);
    box([rack_l, rack_beam, rack_beam], [0, rack_d-rack_beam, rack_h-rack_beam], steel_light);

    // Front/back top cross beams
    box([rack_beam, rack_d, rack_beam], [0, 0, rack_h-rack_beam], steel_light);
    box([rack_beam, rack_d, rack_beam], [rack_l-rack_beam, 0, rack_h-rack_beam], steel_light);

    // Base cross beams
    box([rack_beam, rack_d, rack_beam], [0, 0, 0], steel_light);
    box([rack_beam, rack_d, rack_beam], [rack_l-rack_beam, 0, 0], steel_light);

    // Diagonal braces on back side
    for (x=[0:2000 * VIEW_SCALE:rack_l-2000 * VIEW_SCALE]) {
        diagonal_brace([x, rack_d-rack_post, 200 * VIEW_SCALE], 1900 * VIEW_SCALE);
    }
}


// ============================================================
// Diagonal brace as rotated cylinder
// ============================================================

module diagonal_brace(pos=[0,0,0], len=1800) {
    translate(pos)
        rotate([0,35,0])
            color(steel_light)
                cylinder(h=len, r=14 * VIEW_SCALE);
}


// ============================================================
// Shelves
// ============================================================

module shelf_level(z, idx=1) {
    // shelf panel
    box(
        [rack_l, rack_d, shelf_t],
        [0, 0, z],
        shelf_col,
        0.85
    );

    // perforation holes visual
    for (x=[200 * VIEW_SCALE:300 * VIEW_SCALE:rack_l-200 * VIEW_SCALE]) {
        for (y=[120 * VIEW_SCALE:160 * VIEW_SCALE:rack_d-120 * VIEW_SCALE]) {
            translate([x, y, z + shelf_t + 2 * VIEW_SCALE])
                color([0.08,0.08,0.08])
                    cylinder(h=4 * VIEW_SCALE, r=18 * VIEW_SCALE);
        }
    }

    label3d(
        str("SHELF ", idx),
        [rack_l + 160 * VIEW_SCALE, rack_d/2, z + 25 * VIEW_SCALE],
        35,
        "black",
        [0,0,90]
    );
}

module all_shelves() {
    for (i=[0:shelf_count-1]) {
        shelf_level(i * shelf_gap, i+1);
    }
}


// ============================================================
// ASIC miner block
// Airflow assumed from FRONT/INTAKE side to REAR/HOT side
// X = rack row direction
// Y = rack depth / airflow
// Z = height
// ============================================================

module asic_miner(pos=[0,0,0], name="ASIC") {
    translate(pos) {
        // main body
        box([asic_w, asic_l, asic_h], [0,0,0], asic_col);

        // front face
        box([asic_w, 8 * VIEW_SCALE, asic_h], [0,-8 * VIEW_SCALE,0], asic_face_col);

        // rear face
        box([asic_w, 8 * VIEW_SCALE, asic_h], [0,asic_l,0], asic_face_col);

        // front fans
        translate([asic_w/2, -12 * VIEW_SCALE, asic_h * 0.35])
            rotate([90,0,0])
                color(fan_col)
                    cylinder(h=12 * VIEW_SCALE, r=55 * VIEW_SCALE);

        translate([asic_w/2, -12 * VIEW_SCALE, asic_h * 0.68])
            rotate([90,0,0])
                color(fan_col)
                    cylinder(h=12 * VIEW_SCALE, r=55 * VIEW_SCALE);

        // fan hubs
        translate([asic_w/2, -20 * VIEW_SCALE, asic_h * 0.35])
            rotate([90,0,0])
                color([0.35,0.35,0.35])
                    cylinder(h=15 * VIEW_SCALE, r=18 * VIEW_SCALE);

        translate([asic_w/2, -20 * VIEW_SCALE, asic_h * 0.68])
            rotate([90,0,0])
                color([0.35,0.35,0.35])
                    cylinder(h=15 * VIEW_SCALE, r=18 * VIEW_SCALE);

        // rear exhaust grid
        for (x=[30 * VIEW_SCALE:45 * VIEW_SCALE:asic_w-30 * VIEW_SCALE]) {
            box(
                [8 * VIEW_SCALE, 5 * VIEW_SCALE, asic_h - 60 * VIEW_SCALE],
                [x, asic_l + 5 * VIEW_SCALE, 30 * VIEW_SCALE],
                [0.30,0.30,0.30]
            );
        }

        // small top label
        box(
            [asic_w - 30 * VIEW_SCALE, 4 * VIEW_SCALE, 35 * VIEW_SCALE],
            [15 * VIEW_SCALE, -12 * VIEW_SCALE, asic_h - 45 * VIEW_SCALE],
            [0.9,0.9,0.85]
        );

        front_text(
            name,
            [asic_w/2, -17 * VIEW_SCALE, asic_h - 27 * VIEW_SCALE],
            6,
            "black"
        );
    }
}


// ============================================================
// ASIC population
// ============================================================

module populate_asics() {
    x_pitch = asic_w + asic_gap_x;

    for (level=[0:shelf_count-1]) {
        z = level * shelf_gap + shelf_t + asic_gap_z;

        for (i=[0:asic_per_shelf-1]) {
            x = asic_start_x + i * x_pitch;

            if (x + asic_w < rack_l - 200 * VIEW_SCALE) {
                asic_miner(
                    [x, asic_start_y, z],
                    str("M", level+1, "-", i+1)
                );
            }
        }
    }
}


// ============================================================
// Vertical PDU mounted at start of rack
// ============================================================

module c19_socket(pos=[0,0,0]) {
    translate(pos) {
        box([46 * VIEW_SCALE, 8 * VIEW_SCALE, 38 * VIEW_SCALE], [0,0,0], socket_col);
        box([34 * VIEW_SCALE, 3 * VIEW_SCALE, 26 * VIEW_SCALE], [6 * VIEW_SCALE,-3 * VIEW_SCALE,6 * VIEW_SCALE], [0.82,0.82,0.75]);

        box([5 * VIEW_SCALE, 2 * VIEW_SCALE, 14 * VIEW_SCALE], [14 * VIEW_SCALE,-5 * VIEW_SCALE,12 * VIEW_SCALE], socket_col);
        box([5 * VIEW_SCALE, 2 * VIEW_SCALE, 14 * VIEW_SCALE], [23 * VIEW_SCALE,-5 * VIEW_SCALE,12 * VIEW_SCALE], socket_col);
        box([5 * VIEW_SCALE, 2 * VIEW_SCALE, 14 * VIEW_SCALE], [32 * VIEW_SCALE,-5 * VIEW_SCALE,12 * VIEW_SCALE], socket_col);
    }
}

module vertical_pdu_rack(pos=[0,0,0], outlets=12, name="PDU A1") {
    translate(pos) {
        box([pdu_w, pdu_d, pdu_h], [0,0,0], pdu_col);
        box([pdu_w, 8 * VIEW_SCALE, pdu_h], [0,-8 * VIEW_SCALE,0], pdu_face_col);

        // top display
        box(
            [pdu_w - 30 * VIEW_SCALE, 8 * VIEW_SCALE, 90 * VIEW_SCALE],
            [15 * VIEW_SCALE, -16 * VIEW_SCALE, pdu_h - 120 * VIEW_SCALE],
            [0.02,0.02,0.02]
        );

        translate([35 * VIEW_SCALE, -20 * VIEW_SCALE, pdu_h - 70 * VIEW_SCALE])
            rotate([90,0,0])
                color([0,1,0])
                    cylinder(h=6 * VIEW_SCALE, r=8 * VIEW_SCALE);

        front_text(
            "kW",
            [pdu_w/2, -23 * VIEW_SCALE, pdu_h - 95 * VIEW_SCALE],
            7,
            "white"
        );

        // outlets
        spacing = (pdu_h - 260 * VIEW_SCALE) / outlets;

        for (i=[0:outlets-1]) {
            z = 90 * VIEW_SCALE + i * spacing;
            c19_socket([pdu_w/2 - 23 * VIEW_SCALE, -16 * VIEW_SCALE, z]);
        }

        // label
        front_text(
            name,
            [pdu_w/2, -23 * VIEW_SCALE, pdu_h + 55 * VIEW_SCALE],
            12,
            "white"
        );
    }
}


// ============================================================
// Cable management
// ============================================================

module cable_tray_above_rack() {
    // tray side rails
    box([tray_l, 25 * VIEW_SCALE, tray_h], [0, rack_d + 130 * VIEW_SCALE, tray_z], steel_light);
    box([tray_l, 25 * VIEW_SCALE, tray_h], [0, rack_d + 130 * VIEW_SCALE + tray_w, tray_z], steel_light);

    // rungs
    for (x=[0:350 * VIEW_SCALE:tray_l]) {
        box(
            [25 * VIEW_SCALE, tray_w, 25 * VIEW_SCALE],
            [x, rack_d + 130 * VIEW_SCALE, tray_z + tray_h/2],
            shelf_col
        );
    }

    // power cable bundle
    for (i=[0:4]) {
        translate([
            0,
            rack_d + 170 * VIEW_SCALE + i * 35 * VIEW_SCALE,
            tray_z + tray_h/2 + 25 * VIEW_SCALE
        ])
            rotate([0,90,0])
                color(
                    i == 0 ? cable_power_col :
                    i == 1 ? [0.9,0.55,0.0] :
                    i == 2 ? [0.05,0.05,0.05] :
                    i == 3 ? cable_net_col :
                             ground_col
                )
                    cylinder(h=tray_l, r=8 * VIEW_SCALE);
    }

    label3d(
        "OVERHEAD RACK CABLE TRAY",
        [rack_l/2, rack_d + 240 * VIEW_SCALE, tray_z + 170 * VIEW_SCALE],
        45,
        "black"
    );
}

module power_drop_to_pdu() {
    // power cable drop from tray to PDU
    x = 120 * VIEW_SCALE;
    y = rack_d + 240 * VIEW_SCALE;

    for (i=[0:3]) {
        translate([
            x + i * 24 * VIEW_SCALE,
            y,
            pdu_h + 50 * VIEW_SCALE
        ])
            color(cable_power_col)
                cylinder(
                    h=tray_z - pdu_h,
                    r=7 * VIEW_SCALE
                );
    }

    label3d(
        "POWER DROP",
        [x + 80 * VIEW_SCALE, y + 70 * VIEW_SCALE, pdu_h + 380 * VIEW_SCALE],
        32,
        "black",
        [0,0,90]
    );
}

module miner_power_cables() {
    // simple short red cables from PDU side toward shelves
    for (level=[0:shelf_count-1]) {
        z = level * shelf_gap + 180 * VIEW_SCALE;

        translate([pdu_w, rack_d + 5 * VIEW_SCALE, z])
            rotate([0,90,0])
                color(cable_power_col)
                    cylinder(h=420 * VIEW_SCALE, r=5 * VIEW_SCALE);
    }
}

module network_cable_line() {
    // blue network line along front lower rack
    translate([0, -45 * VIEW_SCALE, 160 * VIEW_SCALE])
        rotate([0,90,0])
            color(cable_net_col)
                cylinder(h=rack_l, r=6 * VIEW_SCALE);

    label3d(
        "NETWORK CABLE LINE",
        [rack_l/2, -90 * VIEW_SCALE, 220 * VIEW_SCALE],
        32,
        "black"
    );
}

module earth_bonding_line() {
    translate([0, rack_d + 60 * VIEW_SCALE, 90 * VIEW_SCALE])
        rotate([0,90,0])
            color(ground_col)
                cylinder(h=rack_l, r=7 * VIEW_SCALE);

    label3d(
        "RACK EARTH BONDING",
        [rack_l/2, rack_d + 90 * VIEW_SCALE, 145 * VIEW_SCALE],
        32,
        "black"
    );
}


// ============================================================
// Airflow visualization
// ============================================================

module rack_airflow() {
    // Cool intake side arrows
    for (i=[0:5]) {
        x = 800 * VIEW_SCALE + i * 1300 * VIEW_SCALE;

        arrow_x(
            [x, -450 * VIEW_SCALE, 650 * VIEW_SCALE],
            350,
            cool_air_col,
            16
        );

        arrow_x(
            [x, -450 * VIEW_SCALE, 1450 * VIEW_SCALE],
            350,
            cool_air_col,
            16
        );
    }

    // Hot exhaust side arrows
    for (i=[0:5]) {
        x = 900 * VIEW_SCALE + i * 1300 * VIEW_SCALE;

        arrow_x(
            [x, rack_d + 120 * VIEW_SCALE, 650 * VIEW_SCALE],
            450,
            hot_air_col,
            16
        );

        arrow_x(
            [x, rack_d + 120 * VIEW_SCALE, 1450 * VIEW_SCALE],
            450,
            hot_air_col,
            16
        );
    }

    label3d(
        "COOL AIR IN",
        [rack_l/2, -520 * VIEW_SCALE, 1900 * VIEW_SCALE],
        50,
        "blue"
    );

    label3d(
        "HOT AIR OUT",
        [rack_l/2, rack_d + 650 * VIEW_SCALE, 1900 * VIEW_SCALE],
        50,
        "red"
    );
}


// ============================================================
// Optional rack base feet
// ============================================================

module rack_feet() {
    for (x=[0, rack_l - 120 * VIEW_SCALE]) {
        for (y=[0, rack_d - 120 * VIEW_SCALE]) {
            box(
                [120 * VIEW_SCALE, 120 * VIEW_SCALE, 35 * VIEW_SCALE],
                [x, y, -35 * VIEW_SCALE],
                steel_light
            );

            translate([x + 60 * VIEW_SCALE, y + 60 * VIEW_SCALE, -40 * VIEW_SCALE])
                color([0.05,0.05,0.05])
                    cylinder(h=20 * VIEW_SCALE, r=22 * VIEW_SCALE);
        }
    }

    // extra middle feet
    for (x=[2000 * VIEW_SCALE:2000 * VIEW_SCALE:rack_l-1000 * VIEW_SCALE]) {
        box(
            [120 * VIEW_SCALE, 120 * VIEW_SCALE, 35 * VIEW_SCALE],
            [x, rack_d/2 - 60 * VIEW_SCALE, -35 * VIEW_SCALE],
            steel_light
        );
    }
}


// ============================================================
// Full mining rack assembly
// ============================================================

module full_mining_rack(
    name="MR-RACK-A1"
) {
    rack_feet();
    rack_frame();
    all_shelves();
    populate_asics();

    // Vertical PDU on hot/back side at left end
    vertical_pdu_rack(
        [40 * VIEW_SCALE, rack_d + 80 * VIEW_SCALE, 150 * VIEW_SCALE],
        outlets=12,
        name="PDU A1"
    );

    cable_tray_above_rack();
    power_drop_to_pdu();
    miner_power_cables();
    network_cable_line();
    earth_bonding_line();
    rack_airflow();

    label3d(
        name,
        [rack_l/2, rack_d/2, rack_h + 520 * VIEW_SCALE],
        80,
        "black"
    );

    label3d(
        str("ASIC VISUAL COUNT: ", shelf_count * asic_per_shelf),
        [rack_l/2, rack_d/2, rack_h + 420 * VIEW_SCALE],
        45,
        "black"
    );
}


// ============================================================
// Demo scene
// ============================================================

full_mining_rack("MINING REBEL FULL ASIC RACK");