// ============================================================
// Mining Rebel - 40ft HC Mining Container INSIDE VIEW
// OpenSCAD cutaway model
// Units: millimeters
// ============================================================

$fn = 48;

// ============================================================
// Container internal dimensions
// ============================================================

container_l = 12032;
container_w = 2352;
container_h = 2698;

wall_t = 50;
floor_t = 80;

// Zones
electrical_l = 1500;
mining_l = 9500;
exhaust_l = container_l - electrical_l - mining_l;

// Rack dimensions
rack_l = 8500;
rack_d = 600;
rack_h = 2100;
rack_z = floor_t + 80;

left_rack_x = electrical_l + 300;
left_rack_y = 100;

right_rack_x = electrical_l + 300;
right_rack_y = container_w - rack_d - 100;

// ASIC placeholder size
asic_l = 480;
asic_w = 240;
asic_h = 330;

// Cable tray
tray_l = 9300;
tray_w = 420;
tray_h = 100;
tray_x = electrical_l + 100;
tray_y = (container_w - tray_w) / 2;
tray_z = 2320;

// Fan size
fan_d = 150;
fan_w = 560;
fan_h = 560;

// ============================================================
// Colors
// ============================================================

floor_color = [0.45, 0.45, 0.45];
wall_color = [0.75, 0.75, 0.75];
rack_color = [0.08, 0.08, 0.08];
asic_color = [0.02, 0.02, 0.02];
shelf_color = [0.35, 0.35, 0.35];
pdu_color = [0.05, 0.2, 0.9];
panel_color = [0.95, 0.65, 0.1];
network_color = [0.0, 0.55, 0.9];
ups_color = [0.1, 0.7, 0.25];
cool_air = [0.0, 0.45, 1.0];
hot_air = [1.0, 0.15, 0.0];
ground_color = [0.0, 0.65, 0.15];

// ============================================================
// Helper modules
// ============================================================

module box(size, pos, col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module label(txt, pos, size=80) {
    translate(pos)
        color("black")
            linear_extrude(height=3)
                text(
                    txt,
                    size=size,
                    halign="center",
                    valign="center"
                );
}

module arrow_x(pos, len=700, col=[1,0,0], r=25) {
    color(col, 0.7) {
        translate(pos)
            rotate([0,90,0])
                cylinder(h=len, r=r);

        translate([pos[0] + len, pos[1], pos[2]])
            rotate([0,90,0])
                cylinder(h=140, r1=r*3, r2=0);
    }
}

module arrow_y(pos, len=700, col=[0,0,1], r=25) {
    color(col, 0.7) {
        translate(pos)
            rotate([90,0,0])
                cylinder(h=len, r=r);

        translate([pos[0], pos[1] - len, pos[2]])
            rotate([90,0,0])
                cylinder(h=140, r1=r*3, r2=0);
    }
}

module arrow_z(pos, len=400, col=[0,0,1], r=20) {
    color(col, 0.65) {
        translate(pos)
            cylinder(h=len, r=r);

        translate([pos[0], pos[1], pos[2] + len])
            cylinder(h=120, r1=r*3, r2=0);
    }
}

// ============================================================
// Container cutaway shell
// ============================================================

module inside_container_shell() {
    // Floor
    box(
        [container_l, container_w, floor_t],
        [0, 0, 0],
        floor_color
    );

    // Left side wall - transparent lower wall
    box(
        [container_l, wall_t, container_h],
        [0, 0, 0],
        wall_color,
        0.22
    );

    // Right side wall - mostly removed / transparent
    box(
        [container_l, wall_t, container_h],
        [0, container_w - wall_t, 0],
        wall_color,
        0.12
    );

    // Front wall
    box(
        [wall_t, container_w, container_h],
        [0, 0, 0],
        wall_color,
        0.18
    );

    // Rear fan wall frame
    box(
        [wall_t, container_w, container_h],
        [container_l - wall_t, 0, 0],
        wall_color,
        0.18
    );

    // Low transparent roof outline only
    box(
        [container_l, 40, 40],
        [0, 0, container_h],
        wall_color,
        0.35
    );

    box(
        [container_l, 40, 40],
        [0, container_w - 40, container_h],
        wall_color,
        0.35
    );

    box(
        [40, container_w, 40],
        [0, 0, container_h],
        wall_color,
        0.35
    );

    box(
        [40, container_w, 40],
        [container_l - 40, 0, container_h],
        wall_color,
        0.35
    );
}

// ============================================================
// Room dividers
// ============================================================

module zone_divider(xpos, name) {
    box(
        [35, container_w, container_h],
        [xpos, 0, 0],
        [0.2, 0.2, 0.2],
        0.18
    );

    label(name, [xpos, container_w / 2, container_h + 100], 80);
}

// ============================================================
// Electrical room
// ============================================================

module electrical_panel(pos, name) {
    box([700, 260, 1750], pos, panel_color);

    // front details
    box(
        [660, 10, 300],
        [pos[0] + 20, pos[1] - 5, pos[2] + 1300],
        [0.15,0.15,0.15],
        1
    );

    box(
        [120, 12, 80],
        [pos[0] + 280, pos[1] - 8, pos[2] + 1450],
        [0,0,0],
        1
    );

    label(name, [pos[0] + 350, pos[1] + 140, pos[2] + 1850], 70);
}

module network_rack(pos) {
    box([550, 700, 1500], pos, network_color);

    for (z=[100:180:1300]) {
        box(
            [500, 20, 35],
            [pos[0] + 25, pos[1] - 5, pos[2] + z],
            [0,0,0],
            1
        );
    }

    label("NETWORK\nRACK", [pos[0] + 275, pos[1] + 360, pos[2] + 1620], 70);
}

module ups_unit(pos) {
    box([500, 450, 700], pos, ups_color);
    label("UPS\nCONTROL ONLY", [pos[0] + 250, pos[1] + 230, pos[2] + 820], 60);
}

module electrical_room() {
    electrical_panel([180, 170, floor_t], "MAIN LV\nSWITCHGEAR");
    electrical_panel([180, 620, floor_t], "ROW\nBREAKERS");

    network_rack([850, 1200, floor_t]);
    ups_unit([850, 260, floor_t]);

    // Ground bar
    box(
        [1200, 40, 40],
        [150, 80, 230],
        ground_color,
        1
    );

    label(
        "ELECTRICAL / CONTROL ROOM",
        [750, container_w / 2, container_h + 250],
        90
    );
}

// ============================================================
// Mining rack modules
// ============================================================

module rack_frame(pos, name) {
    // transparent rack body
    box([rack_l, rack_d, rack_h], pos, rack_color, 0.35);

    // shelf levels
    for (z=[0:400:rack_h]) {
        box(
            [rack_l, rack_d, 20],
            [pos[0], pos[1], pos[2] + z],
            shelf_color,
            1
        );
    }

    // vertical posts
    for (x=[0:1000:rack_l]) {
        box(
            [25, 40, rack_h],
            [pos[0] + x, pos[1], pos[2]],
            shelf_color,
            1
        );

        box(
            [25, 40, rack_h],
            [pos[0] + x, pos[1] + rack_d - 40, pos[2]],
            shelf_color,
            1
        );
    }

    label(name, [pos[0] + rack_l / 2, pos[1] + rack_d / 2, pos[2] + rack_h + 140], 80);
}

module asic(pos, face_dir="front") {
    box([asic_l, asic_w, asic_h], pos, asic_color, 1);

    // fan circles on front face
    if (face_dir == "left") {
        translate([pos[0] - 5, pos[1] + asic_w / 2, pos[2] + asic_h / 2])
            rotate([0,90,0])
                color([0.25,0.25,0.25])
                    cylinder(h=12, r=70);

        translate([pos[0] - 8, pos[1] + asic_w / 2, pos[2] + asic_h / 2])
            rotate([0,90,0])
                color([0.02,0.02,0.02])
                    cylinder(h=14, r=35);
    } else {
        translate([pos[0] + asic_l - 5, pos[1] + asic_w / 2, pos[2] + asic_h / 2])
            rotate([0,90,0])
                color([0.25,0.25,0.25])
                    cylinder(h=12, r=70);

        translate([pos[0] + asic_l - 8, pos[1] + asic_w / 2, pos[2] + asic_h / 2])
            rotate([0,90,0])
                color([0.02,0.02,0.02])
                    cylinder(h=14, r=35);
    }
}

module populate_rack(base_x, base_y, base_z, side="left") {
    // Shows fewer ASICs for performance/readability
    for (x=[0:900:7200]) {
        for (z=[0:420:1680]) {
            asic(
                [base_x + x + 80, base_y + 90, base_z + z + 60],
                side
            );
        }
    }
}

module pdu(pos, name) {
    box([260, 140, 1500], pos, pdu_color, 1);

    for (z=[100:180:1350]) {
        box(
            [200, 8, 45],
            [pos[0] + 30, pos[1] - 4, pos[2] + z],
            [0,0,0],
            1
        );
    }

    label(name, [pos[0] + 130, pos[1] + 80, pos[2] + 1600], 60);
}

module mining_hall() {
    rack_frame(
        [left_rack_x, left_rack_y, rack_z],
        "LEFT ASIC RACK ROW"
    );

    rack_frame(
        [right_rack_x, right_rack_y, rack_z],
        "RIGHT ASIC RACK ROW"
    );

    populate_rack(left_rack_x, left_rack_y, rack_z, "left");
    populate_rack(right_rack_x, right_rack_y, rack_z, "right");

    pdu([left_rack_x - 330, left_rack_y + 220, rack_z], "PDU L");
    pdu([right_rack_x - 330, right_rack_y + 220, rack_z], "PDU R");

    label(
        "CENTER SERVICE AISLE",
        [container_l / 2, container_w / 2, floor_t + 20],
        75
    );
}

// ============================================================
// Cable tray / busway
// ============================================================

module cable_tray() {
    box(
        [tray_l, tray_w, tray_h],
        [tray_x, tray_y, tray_z],
        [0.6,0.6,0.6],
        0.85
    );

    // ladder rungs
    for (x=[0:350:tray_l]) {
        box(
            [25, tray_w, 25],
            [tray_x + x, tray_y, tray_z + tray_h],
            [0.3,0.3,0.3],
            1
        );
    }

    // red busbar / power path on tray
    box(
        [tray_l, 40, 30],
        [tray_x, tray_y + tray_w / 2 - 20, tray_z + tray_h + 30],
        [1,0,0],
        1
    );

    label(
        "OVERHEAD CABLE TRAY / BUSWAY",
        [tray_x + tray_l / 2, tray_y + tray_w / 2, tray_z + 260],
        75
    );
}

// ============================================================
// Exhaust fans
// ============================================================

module fan(pos) {
    box([fan_d, fan_w, fan_h], pos, [0.18,0.18,0.18], 1);

    translate([pos[0] - 8, pos[1] + fan_w / 2, pos[2] + fan_h / 2])
        rotate([0,90,0])
            color([0.02,0.02,0.02])
                cylinder(h=18, r=230);

    translate([pos[0] - 15, pos[1] + fan_w / 2, pos[2] + fan_h / 2])
        rotate([0,90,0])
            color([0.5,0.5,0.5])
                cylinder(h=22, r=55);
}

module exhaust_fan_wall() {
    fan_x = container_l - fan_d - wall_t;

    fan([fan_x, 250, 450]);
    fan([fan_x, 1520, 450]);
    fan([fan_x, 250, 1380]);
    fan([fan_x, 1520, 1380]);

    label(
        "HOT EXHAUST FAN WALL",
        [container_l - 650, container_w / 2, container_h + 130],
        80
    );
}

// ============================================================
// Intake louvers
// ============================================================

module intake_louver() {
    louver_x = 2300;
    louver_l = 3600;
    louver_h = 1850;

    box(
        [louver_l, 60, louver_h],
        [louver_x, 0, 430],
        cool_air,
        0.30
    );

    for (z=[450:180:2200]) {
        box(
            [louver_l, 45, 35],
            [louver_x, -10, z],
            [0.15,0.35,0.75],
            1
        );
    }

    label(
        "FILTERED COOL AIR INTAKE",
        [louver_x + louver_l / 2, 160, 2380],
        70
    );
}

// ============================================================
// Airflow visualization
// ============================================================

module airflow() {
    // Cool air entering from side intake toward aisle
    for (x=[2700:1200:8000]) {
        arrow_y(
            [x, 650, 850],
            500,
            cool_air,
            24
        );
    }

    // Cool air lower level
    for (x=[2700:1500:9000]) {
        arrow_y(
            [x, 650, 1450],
            500,
            cool_air,
            20
        );
    }

    // Hot air traveling toward rear fans
    for (x=[4200:1500:10300]) {
        arrow_x(
            [x, container_w - 420, 1750],
            650,
            hot_air,
            24
        );
    }

    for (x=[4200:1500:10300]) {
        arrow_x(
            [x, container_w - 420, 950],
            650,
            hot_air,
            20
        );
    }

    // Hot exhaust leaving fans
    arrow_x([container_l - 500, 520, 750], 850, hot_air, 25);
    arrow_x([container_l - 500, 1780, 750], 850, hot_air, 25);
    arrow_x([container_l - 500, 520, 1660], 850, hot_air, 25);
    arrow_x([container_l - 500, 1780, 1660], 850, hot_air, 25);
}

// ============================================================
// Power drops from cable tray to PDUs/racks
// ============================================================

module power_drops() {
    // Main power route from electrical room to tray
    arrow_x(
        [1000, container_w / 2, 2240],
        1000,
        [1,0,0],
        20
    );

    // Drops to left rack
    for (x=[2400:1600:9500]) {
        color([1,0,0], 0.75)
            translate([x, tray_y + 80, 1500])
                cylinder(h=tray_z - 1500, r=14);
    }

    // Drops to right rack
    for (x=[2400:1600:9500]) {
        color([1,0,0], 0.75)
            translate([x, tray_y + tray_w - 80, 1500])
                cylinder(h=tray_z - 1500, r=14);
    }

    label(
        "RED = ELECTRICAL POWER DROPS",
        [6500, container_w / 2, 2150],
        65
    );
}

// ============================================================
// Main assembly
// ============================================================

module mining_container_inside_view() {
    inside_container_shell();

    zone_divider(electrical_l, "DIVIDER");
    zone_divider(electrical_l + mining_l, "FAN ZONE");

    electrical_room();
    mining_hall();
    cable_tray();
    exhaust_fan_wall();
    intake_louver();
    airflow();
    power_drops();

    label(
        "MINING REBEL - 40FT HC CONTAINER INSIDE VIEW",
        [container_l / 2, container_w / 2, container_h + 480],
        130
    );

    label(
        "BLUE = COOL AIR",
        [3100, 330, 300],
        65
    );

    label(
        "RED/ORANGE = HOT AIR / POWER",
        [8200, container_w - 330, 300],
        65
    );
}

// Render
mining_container_inside_view();