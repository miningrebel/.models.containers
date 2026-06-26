// ============================================================
// Mining Rebel - 40ft HC DIY Mining Container Concept
// OpenSCAD model
// Units: millimeters
// ============================================================

// ---------- Global settings ----------
$fn = 48;

// ---------- Container internal dimensions ----------
container_l = 12032;
container_w = 2352;
container_h = 2698;

wall_t = 60;
floor_t = 80;
roof_t = 60;

// ---------- Zones ----------
electrical_l = 1500;
mining_l = 9500;
exhaust_l = container_l - electrical_l - mining_l;

// ---------- Rack dimensions ----------
rack_l = 8500;
rack_d = 600;
rack_h = 2100;
rack_z = floor_t + 70;

aisle_w = container_w - rack_d - rack_d;

// Left rack
left_rack_x = electrical_l + 200;
left_rack_y = wall_t;

// Right rack
right_rack_x = electrical_l + 200;
right_rack_y = container_w - rack_d - wall_t;

// ---------- Cable tray ----------
tray_l = mining_l;
tray_w = 450;
tray_h = 100;
tray_x = electrical_l;
tray_y = (container_w - tray_w) / 2;
tray_z = 2350;

// ---------- ASIC placeholder ----------
asic_l = 500;
asic_w = 250;
asic_h = 350;

// ---------- Fan dimensions ----------
fan_w = 600;
fan_h = 600;
fan_d = 150;

// ---------- Colors ----------
container_color = [0.75, 0.75, 0.75];
floor_color = [0.45, 0.45, 0.45];
wall_color = [0.82, 0.82, 0.82];
rack_color = [0.10, 0.10, 0.10];
asic_color = [0.05, 0.05, 0.05];
pdu_color = [0.1, 0.25, 0.8];
electrical_color = [0.9, 0.65, 0.15];
network_color = [0.1, 0.6, 0.9];
air_blue = [0.1, 0.55, 1.0];
air_red = [1.0, 0.2, 0.05];

// ============================================================
// Utility modules
// ============================================================

module label(txt, pos, size = 90) {
    translate(pos)
        color("black")
            linear_extrude(height = 2)
                text(txt, size = size, halign = "center", valign = "center");
}

module box(size, pos, col = [1,1,1], alpha = 1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module hollow_container() {
    // Floor
    box(
        [container_l, container_w, floor_t],
        [0, 0, 0],
        floor_color
    );

    // Left wall
    box(
        [container_l, wall_t, container_h],
        [0, 0, 0],
        wall_color,
        0.35
    );

    // Right wall
    box(
        [container_l, wall_t, container_h],
        [0, container_w - wall_t, 0],
        wall_color,
        0.35
    );

    // Front wall
    box(
        [wall_t, container_w, container_h],
        [0, 0, 0],
        wall_color,
        0.35
    );

    // Rear wall
    box(
        [wall_t, container_w, container_h],
        [container_l - wall_t, 0, 0],
        wall_color,
        0.25
    );

    // Roof frame only, transparent
    box(
        [container_l, container_w, roof_t],
        [0, 0, container_h - roof_t],
        wall_color,
        0.15
    );
}

module zone_divider(xpos) {
    box(
        [40, container_w, container_h],
        [xpos, 0, 0],
        [0.2, 0.2, 0.2],
        0.25
    );
}

module electrical_panel(pos, label_text = "PANEL") {
    box([800, 300, 1800], pos, electrical_color);
    label(label_text, [pos[0] + 400, pos[1] + 155, pos[2] + 1850], 100);
}

module network_rack(pos) {
    box([600, 800, 1600], pos, network_color);
    label("NETWORK", [pos[0] + 300, pos[1] + 400, pos[2] + 1680], 90);
}

module pdu(pos) {
    box([250, 120, 1500], pos, pdu_color);
}

module mining_rack(pos) {
    // Main rack frame
    box([rack_l, rack_d, rack_h], pos, rack_color, 0.65);

    // Shelf lines
    for (z = [0:400:rack_h]) {
        box(
            [rack_l, rack_d, 18],
            [pos[0], pos[1], pos[2] + z],
            [0.25, 0.25, 0.25],
            1
        );
    }

    // Vertical frame members
    for (x = [0:1000:rack_l]) {
        box(
            [20, rack_d, rack_h],
            [pos[0] + x, pos[1], pos[2]],
            [0.35, 0.35, 0.35],
            1
        );
    }
}

module asic(pos) {
    box([asic_l, asic_w, asic_h], pos, asic_color);

    // Front fan circles
    translate([pos[0] - 2, pos[1] + asic_w / 2, pos[2] + asic_h / 2])
        rotate([0, 90, 0])
            color([0.25, 0.25, 0.25])
                cylinder(h = 8, r = 75);
}

module asic_row_on_rack(base_x, base_y, base_z, side = "left") {
    // Fewer ASICs shown for clean model, not full capacity
    for (x = [0:750:7500]) {
        for (z = [0:420:1680]) {
            if (side == "left") {
                asic([base_x + x, base_y + 50, base_z + z]);
            } else {
                asic([base_x + x, base_y + 100, base_z + z]);
            }
        }
    }
}

module cable_tray() {
    box(
        [tray_l, tray_w, tray_h],
        [tray_x, tray_y, tray_z],
        [0.65, 0.65, 0.65],
        0.8
    );

    // Ladder rungs
    for (x = [0:400:tray_l]) {
        box(
            [30, tray_w, 20],
            [tray_x + x, tray_y, tray_z + tray_h],
            [0.35, 0.35, 0.35],
            1
        );
    }
}

module exhaust_fan(pos) {
    box([fan_d, fan_w, fan_h], pos, [0.2, 0.2, 0.2]);

    translate([pos[0] - 5, pos[1] + fan_w / 2, pos[2] + fan_h / 2])
        rotate([0, 90, 0])
            color([0.05, 0.05, 0.05])
                cylinder(h = 15, r = 250);

    translate([pos[0] - 10, pos[1] + fan_w / 2, pos[2] + fan_h / 2])
        rotate([0, 90, 0])
            color([0.45, 0.45, 0.45])
                cylinder(h = 20, r = 60);
}

module exhaust_wall() {
    fan_x = container_l - fan_d - wall_t;

    exhaust_fan([fan_x, 250, 500]);
    exhaust_fan([fan_x, 1500, 500]);
    exhaust_fan([fan_x, 250, 1400]);
    exhaust_fan([fan_x, 1500, 1400]);

    label("HOT EXHAUST FAN WALL", [container_l - 700, container_w / 2, 2450], 110);
}

module intake_louver(pos, len = 3500, height = 1900) {
    // Louver frame
    box([len, 80, height], pos, air_blue, 0.35);

    // Slats
    for (z = [0:180:height]) {
        box(
            [len, 40, 30],
            [pos[0], pos[1], pos[2] + z],
            [0.2, 0.45, 0.8],
            1
        );
    }

    label("FILTERED COOL AIR INTAKE", [pos[0] + len / 2, pos[1] + 120, pos[2] + height + 150], 90);
}

module airflow_arrow(pos, col = air_blue, direction = "x") {
    color(col, 0.65)
        translate(pos)
            if (direction == "x") {
                rotate([0, 90, 0])
                    cylinder(h = 600, r = 35);
                translate([600, 0, 0])
                    rotate([0, 90, 0])
                        cylinder(h = 120, r1 = 90, r2 = 0);
            } else if (direction == "y") {
                rotate([90, 0, 0])
                    cylinder(h = 600, r = 35);
                translate([0, -600, 0])
                    rotate([90, 0, 0])
                        cylinder(h = 120, r1 = 90, r2 = 0);
            }
}

module power_arrow(pos) {
    color([1, 0, 0], 0.75)
        translate(pos)
            rotate([0, 90, 0])
                cylinder(h = 800, r = 25);

    color([1, 0, 0], 0.75)
        translate([pos[0] + 800, pos[1], pos[2]])
            rotate([0, 90, 0])
                cylinder(h = 120, r1 = 75, r2 = 0);
}

module transformer_skid() {
    // Outside transformer, not inside container
    box(
        [1200, 1000, 1400],
        [-1800, 650, 100],
        [0.35, 0.35, 0.35],
        1
    );

    label("EXTERNAL\nTRANSFORMER", [-1200, 1150, 1650], 110);

    // HV warning top
    color("yellow")
        translate([-1300, 1050, 1550])
            cylinder(h = 10, r = 180, $fn = 3);
}

module grounding_bar() {
    box(
        [container_l - 500, 40, 40],
        [250, 100, 120],
        [0.0, 0.65, 0.15],
        1
    );

    label("GROUND / EARTHING BAR", [container_l / 2, 180, 250], 80);
}

// ============================================================
// Main assembly
// ============================================================

module mining_container() {
    // Main container body
    hollow_container();

    // Zone dividers
    zone_divider(electrical_l);
    zone_divider(electrical_l + mining_l);

    // External transformer
    transformer_skid();

    // Electrical/control room
    electrical_panel([250, 250, floor_t], "MAIN LV\nSWITCHGEAR");
    electrical_panel([250, 850, floor_t], "ROW\nBREAKERS");
    network_rack([850, 1300, floor_t]);

    box([500, 500, 800], [850, 300, floor_t], [0.15, 0.75, 0.25], 1);
    label("UPS\nCONTROL ONLY", [1100, 550, 980], 80);

    // Mining racks
    mining_rack([left_rack_x, left_rack_y, rack_z]);
    mining_rack([right_rack_x, right_rack_y, rack_z]);

    // ASIC placeholders
    asic_row_on_rack(left_rack_x + 250, left_rack_y + 30, rack_z + 80, "left");
    asic_row_on_rack(right_rack_x + 250, right_rack_y + 30, rack_z + 80, "right");

    // PDUs at row starts
    pdu([left_rack_x - 300, left_rack_y + 220, rack_z]);
    pdu([right_rack_x - 300, right_rack_y + 220, rack_z]);

    label("LEFT ASIC RACK ROW", [left_rack_x + rack_l / 2, left_rack_y + 300, rack_z + rack_h + 150], 90);
    label("RIGHT ASIC RACK ROW", [right_rack_x + rack_l / 2, right_rack_y + 300, rack_z + rack_h + 150], 90);

    // Center aisle label
    label("CENTER SERVICE AISLE", [container_l / 2, container_w / 2, 80], 100);

    // Cable tray / busway
    cable_tray();
    label("OVERHEAD CABLE TRAY / BUSWAY", [tray_x + tray_l / 2, tray_y + tray_w / 2, tray_z + 250], 90);

    // Exhaust fans
    exhaust_wall();

    // Intake louvers on side wall
    intake_louver([2300, 0, 400], 3500, 1900);

    // Grounding bar
    grounding_bar();

    // Power arrows
    power_arrow([-600, container_w / 2, 900]);
    power_arrow([1300, container_w / 2, 2200]);
    power_arrow([3000, container_w / 2, 2250]);
    power_arrow([6000, container_w / 2, 2250]);

    // Airflow arrows
    for (x = [2600:1800:9800]) {
        airflow_arrow([x, 300, 900], air_blue, "y");
    }

    for (x = [3500:1800:10500]) {
        airflow_arrow([x, container_w - 300, 1700], air_red, "x");
    }

    // Main labels
    label("40FT HIGH CUBE MINING CONTAINER", [container_l / 2, container_w / 2, container_h + 250], 160);

    label("ELECTRICAL /\nCONTROL ROOM", [750, container_w / 2, container_h + 100], 100);

    label("MINING HALL", [electrical_l + mining_l / 2, container_w / 2, container_h + 100], 130);

    label("EXHAUST\nZONE", [electrical_l + mining_l + exhaust_l / 2, container_w / 2, container_h + 100], 100);
}

// Render model
mining_container();                                                                                                      