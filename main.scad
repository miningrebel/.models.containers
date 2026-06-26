// ============================================================
// Mining Rebel - Main 40ft Container Assembly
// Clean OpenSCAD top-level scene
// Units: millimeters
// ============================================================

$fn = 48;

// Container dimensions
container_l = 12032;
container_w = 2352;
container_h = 2698;
floor_t = 80;

electrical_l = 1500;
mining_l = 9500;

// Rack dimensions
rack_l = 8500;
rack_d = 600;
rack_h = 2100;
rack_x = electrical_l + 300;
rack_z = floor_t + 90;

left_rack_y = 140;
right_rack_y = container_w - rack_d - 140;

// ASIC dimensions
asic_l = 620;
asic_d = 420;
asic_h = 300;

SHOW_INTAKE_SYSTEM = true;
SHOW_FLOOR_RAILS = true;
SHOW_LIGHTING = true;
SHOW_SAFETY = true;
SHOW_EXTERNAL_POWER = true;

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module label3d(txt, pos, size=80, col="black", rot=[0,0,0]) {
    translate(pos)
        rotate(rot)
            color(col)
                linear_extrude(height=2)
                    text(txt, size=size, halign="center", valign="center");
}

module front_label(txt, pos, size=42, col="white") {
    label3d(txt, pos, size, col, [90,0,0]);
}

// ------------------------------------------------------------
// Container outline
// Near side is completely open for side viewing.
// ------------------------------------------------------------

module container_outline() {
    outline_col = [0.58,0.58,0.56];

    // Floor
    box([container_l, container_w, floor_t], [0,0,0], [0.47,0.47,0.47]);

    // Bottom perimeter
    box([container_l, 35, 35], [0,0,floor_t], outline_col);
    box([container_l, 35, 35], [0,container_w - 35,floor_t], outline_col);
    box([35, container_w, 35], [0,0,floor_t], outline_col);
    box([35, container_w, 35], [container_l - 35,0,floor_t], outline_col);

    // Corner posts
    box([55,55,container_h], [0,0,floor_t], outline_col);
    box([55,55,container_h], [0,container_w - 55,floor_t], outline_col);
    box([55,55,container_h], [container_l - 55,0,floor_t], outline_col);
    box([55,55,container_h], [container_l - 55,container_w - 55,floor_t], outline_col);

    // Far side top/bottom rails only
    box([container_l, 45, 45], [0,container_w - 45,container_h], outline_col);
    box([container_l, 45, 45], [0,0,container_h], outline_col);
    box([45, container_w, 45], [0,0,container_h], outline_col);
    box([45, container_w, 45], [container_l - 45,0,container_h], outline_col);

    // Zone divider outlines
    divider_outline(electrical_l, "ELECTRICAL");
    divider_outline(electrical_l + mining_l, "EXHAUST");

    label3d(
        "MINING REBEL - COMPLETE 40FT CONTAINER ASSEMBLY",
        [container_l / 2, container_w / 2, container_h + 350],
        125
    );
}

module divider_outline(x, name) {
    col = [0.15,0.15,0.15];
    box([35, 45, container_h], [x,0,0], col);
    box([35, 45, container_h], [x,container_w - 45,0], col);
    box([35, container_w, 35], [x,0,floor_t], col);
    box([35, container_w, 35], [x,0,container_h - 35], col);
    label3d(name, [x, container_w / 2, container_h + 120], 75);
}

// ------------------------------------------------------------
// ASIC rack rows
// ------------------------------------------------------------

module rack_frame(pos=[0,0,0], name="ASIC RACK ROW") {
    translate(pos) {
        // Main rack skeleton
       // box([rack_l, rack_d, rack_h], [0,0,0], [0.05,0.05,0.055], 0.28);

        // Bright shelf rails
        for (z=[0:420:rack_h]) {
            box([rack_l, 52, 34], [0,0,z], [0.82,0.70,0.12]);
            box([rack_l, 52, 34], [0,rack_d - 52,z], [0.82,0.70,0.12]);
        }

        // Vertical bay posts
        for (x=[0:850:rack_l]) {
            box([50, 60, rack_h], [x,0,0], [0.70,0.70,0.66]);
            box([50, 60, rack_h], [x,rack_d - 60,0], [0.70,0.70,0.66]);
        }

        // Top rails
        box([rack_l, 70, 70], [0,0,rack_h - 70], [0.82,0.70,0.12]);
        box([rack_l, 70, 70], [0,rack_d - 70,rack_h - 70], [0.82,0.70,0.12]);
    }

    label3d(
        name,
        [pos[0] + rack_l / 2, pos[1] + rack_d / 2, pos[2] + rack_h + 125],
        80
    );
}

module asic_miner(pos=[0,0,0], face="near") {
    translate(pos) {
        box([asic_l, asic_d, asic_h], [0,0,0], [0.018,0.018,0.022]);

        if (face == "near") {
            asic_face([0, 0, 0]);
        } else {
            // Far side: face toward +Y (aisle side)
            translate([0, asic_d, 0])
                mirror([0,1,0])
                    asic_face([0, 0, 0]);
        }
    }
}

module asic_face(pos=[0,0,0]) {
    translate(pos) {
        box([asic_l, 18, asic_h], [0,0,0], [0.04,0.16,0.78]);

        for (z=[55:42:235]) {
            box([asic_l - 90, 22, 14], [45,-6,z], [0.78,0.88,1.0]);
        }

        for (x=[180, 440]) {
            translate([x,-14,95])
                rotate([90,0,0])
                    color([0.0,0.03,0.12])
                        cylinder(h=16, r=58);

            translate([x,-14,205])
                rotate([90,0,0])
                    color([0.0,0.03,0.12])
                        cylinder(h=16, r=58);
        }

        front_label("ASIC", [asic_l / 2, -24, asic_h - 28], 34);
    }
}

module populate_rack(base_x, base_y, base_z, face="near") {
    for (x=[0:850:7600]) {
        for (z=[60:420:1740]) {
            asic_miner([base_x + x + 100, base_y + 90, base_z + z], face);
        }
    }
}

module vertical_pdu(pos=[0,0,0], name="PDU") {
    box([130, 120, 1550], pos, [0.02,0.18,0.95]);
    box([130, 12, 1550], [pos[0], pos[1] - 12, pos[2]], [0.04,0.05,0.12]);

    for (z=[120:150:1350]) {
        box([75, 14, 42], [pos[0] + 28, pos[1] - 24, pos[2] + z], [0,0,0]);
    }

    front_label(name, [pos[0] + 65, pos[1] - 34, pos[2] + 1625], 36);
}

module floor_anchor_rails() {
    rail_col = [0.18,0.18,0.18];
    edge_col = [0.90,0.78,0.08];

    for (y=[left_rack_y + 70, left_rack_y + rack_d - 130, right_rack_y + 70, right_rack_y + rack_d - 130]) {
        box([rack_l, 70, 38], [rack_x, y, floor_t + 5], rail_col);

        for (x=[rack_x + 280:850:rack_x + rack_l - 280]) {
            box([170, 130, 18], [x - 85, y - 30, floor_t + 43], [0.56,0.56,0.52]);
            translate([x - 45, y + 10, floor_t + 62])
                color([0.04,0.04,0.04])
                    cylinder(h=10, r=16);
            translate([x + 45, y + 10, floor_t + 62])
                color([0.04,0.04,0.04])
                    cylinder(h=10, r=16);
        }
    }

    box([rack_l, 42, 34], [rack_x, left_rack_y + rack_d + 28, floor_t + 8], edge_col);
    box([rack_l, 42, 34], [rack_x, right_rack_y - 70, floor_t + 8], edge_col);
    label3d("FLOOR RAILS / RACK ANCHORS", [rack_x + rack_l / 2, container_w / 2, floor_t + 130], 55);
}

module rack_rows() {
    rack_frame([rack_x, left_rack_y, rack_z], "LEFT ASIC RACK ROW");
    rack_frame([rack_x, right_rack_y, rack_z], "RIGHT ASIC RACK ROW");

    populate_rack(rack_x, left_rack_y, rack_z, "near");
    populate_rack(rack_x, right_rack_y, rack_z, "far");

    vertical_pdu([rack_x - 230, left_rack_y + 230, rack_z + 60], "PDU L");
    vertical_pdu([rack_x - 230, right_rack_y + 230, rack_z + 60], "PDU R");

    label3d("CENTER SERVICE AISLE", [container_l / 2, container_w / 2, floor_t + 25], 75);
}

// ------------------------------------------------------------
// Supporting systems
// ------------------------------------------------------------

module intake_filter_system() {
    start_x = electrical_l + 850;
    panel_w = 720;
    panel_gap = 80;
    lower_z = floor_t + 450;
    upper_z = floor_t + 1220;
    outside_y = container_w + 120;

    // Outside service platform on far side, so it does not block the open side view.
    box([panel_w * 4 + panel_gap * 3 + 360, 560, 45], [start_x - 180, outside_y + 170, floor_t - 45], [0.36,0.36,0.34], 0.75);

    for (i=[0:3]) {
        x = start_x + i * (panel_w + panel_gap);

        intake_filter_panel([x, outside_y, lower_z], panel_w, "LOWER FILTER");
        intake_filter_panel([x, outside_y, upper_z], panel_w, "UPPER FILTER");
    }

    label3d(
        "FILTERED COOL AIR INTAKE BANK",
        [start_x + 1.5 * (panel_w + panel_gap), outside_y + 360, container_h + 150],
        70
    );
}

module intake_filter_panel(pos, width=720, name="FILTER") {
    translate(pos) {
        // Frame
        box([width, 90, 680], [0,0,0], [0.16,0.28,0.46]);
        box([width, 20, 42], [0,-20,0], [0.08,0.08,0.09]);
        box([width, 20, 42], [0,-20,638], [0.08,0.08,0.09]);
        box([42, 20, 680], [0,-20,0], [0.08,0.08,0.09]);
        box([42, 20, 680], [width - 42,-20,0], [0.08,0.08,0.09]);

        // Filter media
        box([width - 90, 24, 590], [45,-34,45], [0.80,0.86,0.78]);

        for (x=[80:85:width - 80]) {
            box([18, 30, 560], [x,-46,60], [0.42,0.50,0.42]);
        }

        // Louvers outside
        for (z=[95:85:590]) {
            translate([70,-78,z])
                rotate([-16,0,0])
                    box([width - 140, 34, 28], [0,0,0], [0.12,0.32,0.62]);
        }

        // Small rain hood
        translate([0,-230,680])
            rotate([12,0,0])
                box([width, 260, 35], [0,0,0], [0.42,0.42,0.40]);

        front_label(name, [width / 2, -96, 720], 28, "black");
    }
}

module lighting_system() {
    light_col = [1.0,0.95,0.60];

    for (x=[2300:1600:10300]) {
        box([900, 80, 34], [x, 420, container_h - 120], [0.86,0.86,0.80]);
        box([820, 90, 12], [x + 40, 415, container_h - 132], light_col, 0.65);

        box([900, 80, 34], [x, container_w - 500, container_h - 120], [0.86,0.86,0.80]);
        box([820, 90, 12], [x + 40, container_w - 505, container_h - 132], light_col, 0.65);
    }

    box([360, 60, 160], [180, container_w - 135, 2100], [0.0,0.60,0.25]);
    front_label("EXIT", [360, container_w - 180, 2180], 42);
}

module safety_and_controls() {
    // Fire suppression bottle rack in electrical room.
    for (i=[0:2]) {
        translate([1150 + i * 95, 250, floor_t + 120])
            color([0.85,0.05,0.04])
                cylinder(h=780, r=38);
    }
    label3d("FIRE SUPPRESSION", [1260, 250, floor_t + 980], 45);

    // E-stop stations along service aisle.
    for (x=[1900, 5800, 9800]) {
        box([120, 60, 170], [x, container_w / 2 - 30, floor_t + 950], [0.95,0.80,0.05]);
        translate([x + 60, container_w / 2 - 42, floor_t + 1040])
            rotate([90,0,0])
                color([0.85,0.0,0.0])
                    cylinder(h=22, r=34);
    }

    // Environmental sensors on far wall.
    for (x=[2800, 6500, 9800]) {
        box([130, 32, 110], [x, container_w - 78, 2150], [0.90,0.90,0.84]);
        label3d("TEMP", [x + 65, container_w - 88, 2290], 28, "black", [90,0,0]);
    }
}

module external_power_skid() {
    // Transformer and cable trench outside the electrical end.
    box([1200, 950, 1250], [-1650, 620, floor_t], [0.34,0.34,0.34]);
    box([1350, 1050, 80], [-1725, 570, 0], [0.24,0.24,0.22]);
    box([1650, 220, 120], [-520, container_w / 2 - 110, floor_t + 40], [0.16,0.16,0.16]);

    label3d("EXTERNAL TRANSFORMER", [-1050, 1100, 1450], 70);
}

module overhead_tray() {
    tray_x = electrical_l + 100;
    tray_y = container_w / 2 - 210;
    tray_z = 2320;

    box([9300, 420, 85], [tray_x, tray_y, tray_z], [0.58,0.58,0.56], 0.85);

    for (x=[0:360:9300]) {
        box([24, 420, 22], [tray_x + x, tray_y, tray_z + 85], [0.32,0.32,0.30]);
    }

    // Colored cable runs
    for (i=[0:4]) {
        translate([tray_x, tray_y + 70 + i * 55, tray_z + 120])
            rotate([0,90,0])
                color(
                    i == 0 ? [1,0.05,0.02] :
                    i == 1 ? [0.95,0.55,0.0] :
                    i == 2 ? [0.02,0.02,0.02] :
                    i == 3 ? [0.05,0.25,1.0] :
                             [0.0,0.65,0.15]
                )
                    cylinder(h=9300, r=8);
    }

    label3d("OVERHEAD POWER / DATA TRAY", [tray_x + 4650, container_w / 2, tray_z + 240], 70);
}

module exhaust_fans() {
    fan_x = container_l - 180;

    for (y=[420, 1480]) {
        for (z=[600, 1500]) {
            box([150, 560, 560], [fan_x, y, z], [0.13,0.13,0.14]);

            translate([fan_x - 12, y + 280, z + 280])
                rotate([0,90,0])
                    color([0.02,0.02,0.02])
                        cylinder(h=28, r=230);
        }
    }

    label3d("EXHAUST FAN WALL", [container_l - 450, container_w / 2, container_h + 110], 75);
}

module electrical_room_simple() {
    box([700, 260, 1750], [180, 250, floor_t], [0.95,0.65,0.10]);
    box([700, 260, 1750], [180, 720, floor_t], [0.95,0.65,0.10]);
    box([600, 700, 1500], [850, 1220, floor_t], [0.0,0.45,0.90]);

    label3d("ELECTRICAL / CONTROL ROOM", [750, container_w / 2, container_h + 220], 80);
}

// ------------------------------------------------------------
// Main assembly
// ------------------------------------------------------------

module mining_rebel_full_container_assembly() {
    container_outline();
    if (SHOW_EXTERNAL_POWER) external_power_skid();
    electrical_room_simple();
    if (SHOW_FLOOR_RAILS) floor_anchor_rails();
    rack_rows();
    overhead_tray();
    if (SHOW_INTAKE_SYSTEM) intake_filter_system();
    if (SHOW_LIGHTING) lighting_system();
    if (SHOW_SAFETY) safety_and_controls();
    exhaust_fans();
}

mining_rebel_full_container_assembly();
