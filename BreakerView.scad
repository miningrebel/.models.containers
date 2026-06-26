// ============================================================
// Mining Rebel - Breaker Panel / Elektrische Kast 3D Model
// OpenSCAD concept model
// Units: millimeters
// ============================================================

$fn = 48;

// ============================================================
// Cabinet dimensions
// ============================================================

cab_w = 1200;
cab_h = 2000;
cab_d = 500;

wall_t = 25;
backplate_t = 20;

door_gap = 35;

// ============================================================
// Colors
// ============================================================

cabinet_color = [0.72, 0.72, 0.72];
backplate_color = [0.88, 0.88, 0.82];
door_color = [0.62, 0.62, 0.62];
breaker_color = [0.12, 0.12, 0.12];
mccb_color = [0.05, 0.05, 0.05];
isolator_color = [0.9, 0.15, 0.05];
meter_color = [0.05, 0.2, 0.55];
spd_color = [0.1, 0.65, 0.25];
busbar_l1 = [0.8, 0.1, 0.1];
busbar_l2 = [0.95, 0.55, 0.05];
busbar_l3 = [0.15, 0.15, 0.15];
neutral_color = [0.1, 0.35, 0.95];
earth_color = [0.0, 0.65, 0.15];
terminal_color = [0.9, 0.72, 0.35];
din_color = [0.55, 0.55, 0.55];

// ============================================================
// Helper modules
// ============================================================

module box(size, pos, col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module label(txt, pos, size=35, rot=[90,0,0]) {
    translate(pos)
        rotate(rot)
            color("black")
                linear_extrude(height=1.5)
                    text(
                        txt,
                        size=size,
                        halign="center",
                        valign="center"
                    );
}

module front_label(txt, pos, size=35) {
    label(txt, pos, size, [90,0,0]);
}

module small_led(pos, col=[0,1,0]) {
    translate(pos)
        rotate([90,0,0])
            color(col)
                cylinder(h=8, r=12);
}

module screw(pos) {
    translate(pos)
        rotate([90,0,0])
            color([0.1,0.1,0.1])
                cylinder(h=8, r=10);
}

// ============================================================
// Cabinet shell
// ============================================================

module cabinet_shell() {
    // Back plate
    box(
        [cab_w, backplate_t, cab_h],
        [0, cab_d - backplate_t, 0],
        backplate_color
    );

    // Left side
    box(
        [wall_t, cab_d, cab_h],
        [0, 0, 0],
        cabinet_color,
        0.55
    );

    // Right side
    box(
        [wall_t, cab_d, cab_h],
        [cab_w - wall_t, 0, 0],
        cabinet_color,
        0.55
    );

    // Bottom
    box(
        [cab_w, cab_d, wall_t],
        [0, 0, 0],
        cabinet_color,
        0.7
    );

    // Top
    box(
        [cab_w, cab_d, wall_t],
        [0, 0, cab_h - wall_t],
        cabinet_color,
        0.7
    );

    // Transparent door
    box(
        [cab_w, 18, cab_h],
        [0, -door_gap, 0],
        door_color,
        0.18
    );

    // Door frame edges
    box([cab_w, 30, 35], [0, -door_gap - 10, 0], door_color);
    box([cab_w, 30, 35], [0, -door_gap - 10, cab_h - 35], door_color);
    box([35, 30, cab_h], [0, -door_gap - 10, 0], door_color);
    box([35, 30, cab_h], [cab_w - 35, -door_gap - 10, 0], door_color);

    // Door handle
    box(
        [35, 30, 180],
        [cab_w - 90, -door_gap - 45, cab_h / 2 - 90],
        [0.1,0.1,0.1]
    );

    // Cabinet title
    front_label(
        "MINING REBEL MDB-01",
        [cab_w / 2, -70, cab_h - 95],
        55
    );

    front_label(
        "400V 3P+N+PE   IEC 61439 CONCEPT",
        [cab_w / 2, -70, cab_h - 155],
        32
    );
}

// ============================================================
// DIN rail
// ============================================================

module din_rail(x, z, len=1000) {
    box(
        [len, 18, 35],
        [x, cab_d - backplate_t - 35, z],
        din_color
    );

    // slotted rail holes
    for (i=[0:80:len-40]) {
        box(
            [35, 4, 10],
            [x + i + 15, cab_d - backplate_t - 39, z + 12],
            [0.15,0.15,0.15]
        );
    }
}

// ============================================================
// Main devices
// ============================================================

module main_isolator(pos) {
    box([180, 90, 220], pos, isolator_color);

    // rotary handle
    translate([pos[0] + 90, pos[1] - 8, pos[2] + 115])
        rotate([90,0,0])
            color([0.1,0.1,0.1])
                cylinder(h=25, r=55);

    box(
        [90, 18, 25],
        [pos[0] + 45, pos[1] - 35, pos[2] + 105],
        [1,0.9,0.0]
    );

    front_label(
        "MAIN\nISOLATOR",
        [pos[0] + 90, pos[1] - 42, pos[2] + 235],
        28
    );
}

module mccb(pos, name="MCCB") {
    box([220, 110, 260], pos, mccb_color);

    // front toggle
    box(
        [120, 25, 35],
        [pos[0] + 50, pos[1] - 22, pos[2] + 125],
        [0.75,0.75,0.75]
    );

    // terminals
    for (x=[35,85,135,185]) {
        box(
            [25, 20, 20],
            [pos[0] + x, pos[1] - 12, pos[2] + 220],
            [0.75,0.55,0.25]
        );
        box(
            [25, 20, 20],
            [pos[0] + x, pos[1] - 12, pos[2] + 20],
            [0.75,0.55,0.25]
        );
    }

    front_label(
        name,
        [pos[0] + 110, pos[1] - 42, pos[2] + 285],
        28
    );
}

module power_meter(pos) {
    box([170, 70, 140], pos, meter_color);

    // screen
    box(
        [120, 8, 55],
        [pos[0] + 25, pos[1] - 8, pos[2] + 60],
        [0.1,0.8,0.95]
    );

    front_label(
        "kW/kWh\nMETER",
        [pos[0] + 85, pos[1] - 32, pos[2] + 165],
        25
    );
}

module spd(pos) {
    box([160, 70, 140], pos, spd_color);

    for (x=[20:38:130]) {
        small_led(
            [pos[0] + x, pos[1] - 10, pos[2] + 90],
            [0,1,0]
        );
    }

    front_label(
        "TYPE 1+2\nSPD",
        [pos[0] + 80, pos[1] - 32, pos[2] + 165],
        25
    );
}

module phase_monitor(pos) {
    box([150, 70, 120], pos, [0.25,0.25,0.25]);

    small_led([pos[0] + 40, pos[1] - 10, pos[2] + 75], [0,1,0]);
    small_led([pos[0] + 75, pos[1] - 10, pos[2] + 75], [1,0.8,0]);
    small_led([pos[0] + 110, pos[1] - 10, pos[2] + 75], [1,0,0]);

    front_label(
        "PHASE\nMONITOR",
        [pos[0] + 75, pos[1] - 32, pos[2] + 145],
        23
    );
}

// ============================================================
// Busbar section
// ============================================================

module busbars() {
    x0 = 170;
    z0 = 1230;
    y = cab_d - backplate_t - 55;

    box([860, 28, 24], [x0, y, z0 + 160], busbar_l1);
    box([860, 28, 24], [x0, y, z0 + 115], busbar_l2);
    box([860, 28, 24], [x0, y, z0 + 70], busbar_l3);
    box([860, 28, 24], [x0, y, z0 + 25], neutral_color);

    front_label("L1", [x0 - 45, y - 25, z0 + 172], 25);
    front_label("L2", [x0 - 45, y - 25, z0 + 127], 25);
    front_label("L3", [x0 - 45, y - 25, z0 + 82], 25);
    front_label("N",  [x0 - 45, y - 25, z0 + 37], 25);

    front_label(
        "MAIN BUSBAR SECTION",
        [cab_w / 2, y - 30, z0 + 225],
        32
    );
}

// ============================================================
// Breakers
// ============================================================

module breaker_4p(pos, name="QF") {
    box([120, 75, 160], pos, breaker_color);

    // four pole markings
    for (x=[18:25:95]) {
        box(
            [12, 6, 115],
            [pos[0] + x, pos[1] - 6, pos[2] + 25],
            [0.8,0.8,0.8]
        );
    }

    // toggle
    box(
        [70, 15, 25],
        [pos[0] + 25, pos[1] - 20, pos[2] + 75],
        [0.85,0.85,0.85]
    );

    front_label(
        name,
        [pos[0] + 60, pos[1] - 35, pos[2] + 185],
        22
    );
}

module breaker_1p(pos, name="MCB") {
    box([55, 65, 130], pos, breaker_color);

    box(
        [32, 12, 22],
        [pos[0] + 12, pos[1] - 18, pos[2] + 65],
        [0.85,0.85,0.85]
    );

    front_label(
        name,
        [pos[0] + 27, pos[1] - 32, pos[2] + 150],
        18
    );
}

module row_breaker_line() {
    z = 980;
    y = cab_d - backplate_t - 100;

    din_rail(100, z - 35, 1000);

    breaker_4p([120, y, z], "PDU A1");
    breaker_4p([270, y, z], "PDU A2");
    breaker_4p([420, y, z], "PDU B1");
    breaker_4p([570, y, z], "PDU B2");
    breaker_4p([720, y, z], "SPARE");
    breaker_4p([870, y, z], "SPARE");

    front_label(
        "ASIC ROW / PDU BREAKERS",
        [cab_w / 2, y - 35, z + 230],
        32
    );
}

module fan_breaker_line() {
    z = 720;
    y = cab_d - backplate_t - 100;

    din_rail(100, z - 35, 1000);

    breaker_4p([120, y, z], "FAN G1");
    breaker_4p([270, y, z], "FAN G2");
    breaker_4p([420, y, z], "INTAKE");
    breaker_4p([570, y, z], "FIRE");
    breaker_4p([720, y, z], "SPARE");

    front_label(
        "COOLING / SAFETY BREAKERS",
        [cab_w / 2, y - 35, z + 220],
        32
    );
}

module control_breaker_line() {
    z = 490;
    y = cab_d - backplate_t - 95;

    din_rail(100, z - 25, 1000);

    breaker_1p([120, y, z], "LIGHT");
    breaker_1p([195, y, z], "SOCKET");
    breaker_1p([270, y, z], "UPS IN");
    breaker_1p([345, y, z], "24V PSU");
    breaker_1p([420, y, z], "PLC");
    breaker_1p([495, y, z], "CAM");
    breaker_1p([570, y, z], "SENSOR");
    breaker_1p([645, y, z], "ROUTER");
    breaker_1p([720, y, z], "SPARE");
    breaker_1p([795, y, z], "SPARE");

    front_label(
        "AUXILIARY / CONTROL CIRCUITS",
        [cab_w / 2, y - 35, z + 185],
        30
    );
}

// ============================================================
// Terminal blocks and earth bar
// ============================================================

module terminal_block(pos, count=16, name="X") {
    for (i=[0:count-1]) {
        box(
            [35, 65, 45],
            [pos[0] + i * 38, pos[1], pos[2]],
            terminal_color
        );

        screw(
            [pos[0] + i * 38 + 17, pos[1] - 6, pos[2] + 24]
        );
    }

    front_label(
        name,
        [pos[0] + count * 19, pos[1] - 32, pos[2] + 85],
        25
    );
}

module terminal_section() {
    y = cab_d - backplate_t - 90;

    terminal_block([100, y, 260], 20, "X1 INCOMING / PDU OUT");
    terminal_block([100, y, 150], 16, "X2 FAN / CONTROL");
    terminal_block([100, y, 60], 14, "X3 SENSORS / E-STOP");

    // Earth / PE bar
    box(
        [900, 45, 35],
        [160, y + 15, 20],
        earth_color
    );

    for (i=[0:16]) {
        screw([190 + i * 50, y + 5, 38]);
    }

    front_label(
        "PE / EARTH BAR",
        [cab_w / 2, y - 35, 25],
        30
    );
}

// ============================================================
// Control devices
// ============================================================

module control_devices() {
    y = cab_d - backplate_t - 95;

    // 24V PSU
    box([180, 90, 130], [820, y, 470], [0.1,0.7,0.25]);
    front_label("24V DC\nPSU", [910, y - 35, 625], 24);

    // PLC / Controller
    box([260, 90, 160], [790, y, 650], [0.0,0.45,0.8]);
    front_label("PLC / FAN\nCONTROLLER", [920, y - 35, 835], 24);

    // Safety relay
    box([180, 90, 130], [1010, y, 470], [0.9,0.75,0.05]);
    front_label("SAFETY\nRELAY", [1100, y - 35, 625], 24);

    // E-stop indicator
    translate([1080, y - 15, 805])
        rotate([90,0,0])
            color([1,0,0])
                cylinder(h=35, r=40);

    front_label("E-STOP\nTRIP", [1080, y - 60, 890], 22);
}

// ============================================================
// Cable gland plate
// ============================================================

module cable_gland_plate() {
    // bottom cable gland area
    box(
        [900, 80, 18],
        [150, 210, 0],
        [0.25,0.25,0.25]
    );

    for (x=[220:90:980]) {
        translate([x, 250, 22])
            color([0.05,0.05,0.05])
                cylinder(h=20, r=28);
    }

    front_label(
        "BOTTOM CABLE GLAND PLATE",
        [cab_w / 2, 120, 80],
        25
    );
}

// ============================================================
// Simple internal wiring visual
// ============================================================

module wire_vertical(x, z1, z2, col=[1,0,0]) {
    color(col, 0.75)
        translate([x, cab_d - 75, z1])
            cylinder(h=z2-z1, r=6);
}

module wiring_visuals() {
    // from main MCCB to busbars
    wire_vertical(470, 1450, 1650, busbar_l1);
    wire_vertical(505, 1450, 1610, busbar_l2);
    wire_vertical(540, 1450, 1570, busbar_l3);
    wire_vertical(575, 1450, 1530, neutral_color);

    // from busbars to outgoing rows
    for (x=[180,330,480,630,780,930]) {
        wire_vertical(x, 1140, 1380, [1,0.05,0.05]);
    }

    // control wiring
    for (x=[150:90:800]) {
        wire_vertical(x, 380, 480, [0.1,0.35,1]);
    }
}

// ============================================================
// Main assembly
// ============================================================

module breaker_kast() {
    cabinet_shell();

    // Main incoming / top devices
    main_isolator([110, cab_d - 130, 1580]);
    mccb([370, cab_d - 145, 1530], "MAIN\nMCCB");
    power_meter([680, cab_d - 105, 1630]);
    spd([880, cab_d - 105, 1630]);
    phase_monitor([1020, cab_d - 105, 1630]);

    front_label(
        "A. INCOMING / SAFETY SECTION",
        [cab_w / 2, cab_d - 175, 1870],
        32
    );

    busbars();

    row_breaker_line();
    fan_breaker_line();
    control_breaker_line();

    control_devices();
    terminal_section();
    cable_gland_plate();
    wiring_visuals();

    // side warning label
    front_label(
        "WARNING: HIGH CURRENT EQUIPMENT",
        [cab_w / 2, -72, 120],
        30
    );
}

// Render
breaker_kast();