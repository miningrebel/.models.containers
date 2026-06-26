// ============================================================
// Mining Rebel - Network / Control Room Objects
// OpenSCAD component library
// Units: millimeters
// ============================================================

$fn = 48;

// ============================================================
// GLOBAL VISUAL SCALE
// ============================================================
// Keep 1 for real container modeling.
// Use 2, 3, or 5 if you want larger preview objects.

VIEW_SCALE = 1;


// ============================================================
// Colors
// ============================================================

rack_col        = [0.08, 0.08, 0.09];
rack_frame_col  = [0.18, 0.18, 0.20];
rack_glass_col  = [0.20, 0.40, 0.55];

device_dark     = [0.03, 0.03, 0.04];
device_gray     = [0.25, 0.25, 0.27];
device_blue     = [0.05, 0.25, 0.90];
device_green    = [0.05, 0.70, 0.20];

led_green       = [0.00, 1.00, 0.20];
led_amber       = [1.00, 0.70, 0.00];
led_red         = [1.00, 0.00, 0.00];

screen_col      = [0.02, 0.10, 0.16];
screen_glow     = [0.00, 0.75, 1.00];

metal_col       = [0.55, 0.55, 0.55];
desk_col        = [0.45, 0.32, 0.20];
wood_col        = [0.50, 0.34, 0.18];

cable_blue      = [0.05, 0.25, 1.00];
cable_red       = [1.00, 0.05, 0.03];
cable_black     = [0.00, 0.00, 0.00];
ground_green    = [0.00, 0.65, 0.15];


// ============================================================
// Helpers
// ============================================================

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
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

module top_text(txt, pos, size=20, col="black") {
    translate(pos)
        color(col)
            linear_extrude(height=2 * VIEW_SCALE)
                text(
                    txt,
                    size=size * VIEW_SCALE,
                    halign="center",
                    valign="center"
                );
}

module screw(pos, r=3) {
    translate(pos)
        rotate([90,0,0])
            color([0.08,0.08,0.08])
                cylinder(h=5 * VIEW_SCALE, r=r * VIEW_SCALE);
}

module led(pos, col=led_green, r=3) {
    translate(pos)
        rotate([90,0,0])
            color(col)
                cylinder(h=4 * VIEW_SCALE, r=r * VIEW_SCALE);
}

module cable_x(pos=[0,0,0], len=500, r=5, col=cable_blue) {
    translate(pos)
        rotate([0,90,0])
            color(col)
                cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);
}

module cable_y(pos=[0,0,0], len=500, r=5, col=cable_blue) {
    translate(pos)
        rotate([90,0,0])
            color(col)
                cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);
}

module cable_z(pos=[0,0,0], len=500, r=5, col=cable_blue) {
    translate(pos)
        color(col)
            cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);
}


// ============================================================
// 19-inch rack device helper
// Rack internal width visual: 482 mm
// ============================================================

module rack_device_1u(pos=[0,0,0], label="DEVICE", col=device_dark) {
    w = 482 * VIEW_SCALE;
    d = 360 * VIEW_SCALE;
    h = 44 * VIEW_SCALE;

    translate(pos) {
        box([w, d, h], [0,0,0], col);

        // front face
        box([w, 8 * VIEW_SCALE, h], [0,-8 * VIEW_SCALE,0], [0.10,0.10,0.11]);

        front_text(label, [w/2, -14 * VIEW_SCALE, h/2], 7, "white");

        // rack screws
        screw([20 * VIEW_SCALE, -12 * VIEW_SCALE, h/2], 3);
        screw([w - 20 * VIEW_SCALE, -12 * VIEW_SCALE, h/2], 3);
    }
}

module rack_device_2u(pos=[0,0,0], label="SERVER", col=device_dark) {
    w = 482 * VIEW_SCALE;
    d = 520 * VIEW_SCALE;
    h = 88 * VIEW_SCALE;

    translate(pos) {
        box([w, d, h], [0,0,0], col);
        box([w, 8 * VIEW_SCALE, h], [0,-8 * VIEW_SCALE,0], [0.10,0.10,0.11]);

        // front vents
        for (x=[40 * VIEW_SCALE:35 * VIEW_SCALE:w-40 * VIEW_SCALE]) {
            box(
                [12 * VIEW_SCALE, 3 * VIEW_SCALE, 45 * VIEW_SCALE],
                [x, -12 * VIEW_SCALE, 20 * VIEW_SCALE],
                [0.40,0.40,0.42]
            );
        }

        led([w - 75 * VIEW_SCALE, -15 * VIEW_SCALE, h/2], led_green, 4);
        led([w - 50 * VIEW_SCALE, -15 * VIEW_SCALE, h/2], led_amber, 4);

        front_text(label, [w/2, -16 * VIEW_SCALE, h - 18 * VIEW_SCALE], 7, "white");
    }
}


// ============================================================
// Network rack cabinet
// 600w x 800d x 1600h default
// ============================================================

module network_rack_cabinet(
    width=600,
    depth=800,
    height=1600,
    label="MR-NET-RACK-01"
) {
    w = width * VIEW_SCALE;
    d = depth * VIEW_SCALE;
    h = height * VIEW_SCALE;

    // frame
    box([w, d, h], [0,0,0], rack_col, 0.25);

    // vertical frame posts
    post = 35 * VIEW_SCALE;
    box([post, post, h], [0,0,0], rack_frame_col);
    box([post, post, h], [w-post,0,0], rack_frame_col);
    box([post, post, h], [0,d-post,0], rack_frame_col);
    box([post, post, h], [w-post,d-post,0], rack_frame_col);

    // top and bottom
    box([w,d,post], [0,0,0], rack_frame_col);
    box([w,d,post], [0,0,h-post], rack_frame_col);

    // front glass door
    box(
        [w - 80 * VIEW_SCALE, 12 * VIEW_SCALE, h - 140 * VIEW_SCALE],
        [40 * VIEW_SCALE, -20 * VIEW_SCALE, 70 * VIEW_SCALE],
        rack_glass_col,
        0.25
    );

    // front rails
    rail_x1 = 55 * VIEW_SCALE;
    rail_x2 = w - 75 * VIEW_SCALE;
    box([20 * VIEW_SCALE, 20 * VIEW_SCALE, h - 180 * VIEW_SCALE], [rail_x1, 50 * VIEW_SCALE, 90 * VIEW_SCALE], metal_col);
    box([20 * VIEW_SCALE, 20 * VIEW_SCALE, h - 180 * VIEW_SCALE], [rail_x2, 50 * VIEW_SCALE, 90 * VIEW_SCALE], metal_col);

    // rack mounted devices inside
    translate([(w - 482 * VIEW_SCALE)/2, 70 * VIEW_SCALE, h - 180 * VIEW_SCALE])
        patch_panel_24p();

    translate([(w - 482 * VIEW_SCALE)/2, 70 * VIEW_SCALE, h - 240 * VIEW_SCALE])
        network_switch_24p();

    translate([(w - 482 * VIEW_SCALE)/2, 70 * VIEW_SCALE, h - 310 * VIEW_SCALE])
        firewall_router();

    translate([(w - 482 * VIEW_SCALE)/2, 70 * VIEW_SCALE, h - 430 * VIEW_SCALE])
        rack_device_2u(label="MINI SERVER / NVR");

    translate([(w - 482 * VIEW_SCALE)/2, 70 * VIEW_SCALE, h - 560 * VIEW_SCALE])
        rack_device_2u(label="MONITOR NODE");

    translate([(w - 482 * VIEW_SCALE)/2, 70 * VIEW_SCALE, 120 * VIEW_SCALE])
        rack_ups_2u();

    // vertical cable manager
    box(
        [45 * VIEW_SCALE, 70 * VIEW_SCALE, h - 250 * VIEW_SCALE],
        [w - 105 * VIEW_SCALE, 45 * VIEW_SCALE, 130 * VIEW_SCALE],
        [0.05,0.05,0.05]
    );

    for (z=[180 * VIEW_SCALE:110 * VIEW_SCALE:h-160 * VIEW_SCALE]) {
        box(
            [45 * VIEW_SCALE, 8 * VIEW_SCALE, 30 * VIEW_SCALE],
            [w - 105 * VIEW_SCALE, 35 * VIEW_SCALE, z],
            cable_blue
        );
    }

    top_text(label, [w/2, d/2, h + 80 * VIEW_SCALE], 35, "black");
}


// ============================================================
// Patch panel 24 port
// ============================================================

module patch_panel_24p(pos=[0,0,0], label="24P PATCH") {
    w = 482 * VIEW_SCALE;
    d = 120 * VIEW_SCALE;
    h = 44 * VIEW_SCALE;

    translate(pos) {
        box([w,d,h], [0,0,0], device_dark);
        box([w,8 * VIEW_SCALE,h], [0,-8 * VIEW_SCALE,0], [0.12,0.12,0.13]);

        // ports
        for (i=[0:23]) {
            x = 40 * VIEW_SCALE + i * 16 * VIEW_SCALE;

            box(
                [11 * VIEW_SCALE, 5 * VIEW_SCALE, 9 * VIEW_SCALE],
                [x, -13 * VIEW_SCALE, 18 * VIEW_SCALE],
                [0.0,0.0,0.0]
            );
        }

        front_text(label, [w/2, -17 * VIEW_SCALE, h - 10 * VIEW_SCALE], 6, "white");
    }
}


// ============================================================
// 24-port network switch
// ============================================================

module network_switch_24p(pos=[0,0,0], label="24P SWITCH") {
    w = 482 * VIEW_SCALE;
    d = 260 * VIEW_SCALE;
    h = 44 * VIEW_SCALE;

    translate(pos) {
        box([w,d,h], [0,0,0], [0.02,0.08,0.12]);
        box([w,8 * VIEW_SCALE,h], [0,-8 * VIEW_SCALE,0], [0.04,0.14,0.20]);

        // ethernet ports
        for (i=[0:23]) {
            x = 40 * VIEW_SCALE + i * 16 * VIEW_SCALE;
            box(
                [11 * VIEW_SCALE, 6 * VIEW_SCALE, 10 * VIEW_SCALE],
                [x, -14 * VIEW_SCALE, 16 * VIEW_SCALE],
                [0.0,0.0,0.0]
            );

            if (i % 2 == 0)
                led([x + 5 * VIEW_SCALE, -18 * VIEW_SCALE, 31 * VIEW_SCALE], led_green, 1.8);
            else
                led([x + 5 * VIEW_SCALE, -18 * VIEW_SCALE, 31 * VIEW_SCALE], led_amber, 1.8);
        }

        front_text(label, [w/2, -18 * VIEW_SCALE, h - 9 * VIEW_SCALE], 6, "white");
    }
}


// ============================================================
// Firewall / router
// ============================================================

module firewall_router(pos=[0,0,0], label="FIREWALL / ROUTER") {
    w = 482 * VIEW_SCALE;
    d = 260 * VIEW_SCALE;
    h = 44 * VIEW_SCALE;

    translate(pos) {
        box([w,d,h], [0,0,0], [0.12,0.12,0.14]);
        box([w,8 * VIEW_SCALE,h], [0,-8 * VIEW_SCALE,0], [0.18,0.18,0.20]);

        // WAN/LAN ports
        for (i=[0:7]) {
            x = 60 * VIEW_SCALE + i * 28 * VIEW_SCALE;
            box(
                [20 * VIEW_SCALE, 6 * VIEW_SCALE, 13 * VIEW_SCALE],
                [x, -14 * VIEW_SCALE, 15 * VIEW_SCALE],
                [0.0,0.0,0.0]
            );
        }

        led([w - 90 * VIEW_SCALE, -18 * VIEW_SCALE, 24 * VIEW_SCALE], led_green, 3);
        led([w - 65 * VIEW_SCALE, -18 * VIEW_SCALE, 24 * VIEW_SCALE], led_amber, 3);

        front_text(label, [w/2, -18 * VIEW_SCALE, h - 9 * VIEW_SCALE], 6, "white");
    }
}


// ============================================================
// Rack UPS 2U
// ============================================================

module rack_ups_2u(pos=[0,0,0], label="UPS CONTROL ONLY") {
    w = 482 * VIEW_SCALE;
    d = 520 * VIEW_SCALE;
    h = 88 * VIEW_SCALE;

    translate(pos) {
        box([w,d,h], [0,0,0], [0.05,0.05,0.06]);
        box([w,8 * VIEW_SCALE,h], [0,-8 * VIEW_SCALE,0], [0.10,0.10,0.12]);

        // display
        box(
            [90 * VIEW_SCALE, 4 * VIEW_SCALE, 32 * VIEW_SCALE],
            [35 * VIEW_SCALE, -13 * VIEW_SCALE, 30 * VIEW_SCALE],
            screen_glow
        );

        front_text("UPS", [80 * VIEW_SCALE, -18 * VIEW_SCALE, 47 * VIEW_SCALE], 7, "black");

        // battery vents
        for (x=[170 * VIEW_SCALE:30 * VIEW_SCALE:w-40 * VIEW_SCALE]) {
            box(
                [15 * VIEW_SCALE, 3 * VIEW_SCALE, 45 * VIEW_SCALE],
                [x, -13 * VIEW_SCALE, 20 * VIEW_SCALE],
                [0.35,0.35,0.36]
            );
        }

        front_text(label, [w/2, -18 * VIEW_SCALE, h + 20 * VIEW_SCALE], 7, "white");
    }
}


// ============================================================
// Wall-mounted control cabinet / PLC box
// ============================================================

module plc_control_box(
    width=500,
    height=650,
    depth=180,
    label="PLC CONTROL BOX"
) {
    w = width * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth * VIEW_SCALE;

    box([w,d,h], [0,0,0], [0.70,0.70,0.68]);
    box([w,12 * VIEW_SCALE,h], [0,-12 * VIEW_SCALE,0], [0.62,0.62,0.60]);

    // little screen
    box(
        [180 * VIEW_SCALE, 4 * VIEW_SCALE, 80 * VIEW_SCALE],
        [40 * VIEW_SCALE, -17 * VIEW_SCALE, h - 150 * VIEW_SCALE],
        screen_glow
    );

    front_text("PLC HMI", [130 * VIEW_SCALE, -22 * VIEW_SCALE, h - 110 * VIEW_SCALE], 9, "black");

    // buttons
    button_row_z = h - 250 * VIEW_SCALE;
    for (i=[0:3]) {
        translate([70 * VIEW_SCALE + i * 60 * VIEW_SCALE, -20 * VIEW_SCALE, button_row_z])
            rotate([90,0,0])
                color(
                    i == 0 ? led_green :
                    i == 1 ? led_amber :
                    i == 2 ? led_red :
                             device_blue
                )
                    cylinder(h=10 * VIEW_SCALE, r=16 * VIEW_SCALE);
    }

    // cable glands at bottom
    for (i=[0:5]) {
        translate([70 * VIEW_SCALE + i * 65 * VIEW_SCALE, d, 25 * VIEW_SCALE])
            rotate([90,0,0])
                color(cable_black)
                    cylinder(h=40 * VIEW_SCALE, r=12 * VIEW_SCALE);
    }

    front_text(label, [w/2, -22 * VIEW_SCALE, h + 35 * VIEW_SCALE], 15, "black");
}


// ============================================================
// Wall monitor / dashboard screen
// ============================================================

module wall_dashboard_screen(
    width=700,
    height=420,
    depth=40,
    label="MINING DASHBOARD"
) {
    w = width * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth * VIEW_SCALE;

    box([w,d,h], [0,0,0], [0.02,0.02,0.025]);

    // screen front
    box(
        [w - 40 * VIEW_SCALE, 5 * VIEW_SCALE, h - 40 * VIEW_SCALE],
        [20 * VIEW_SCALE, -5 * VIEW_SCALE, 20 * VIEW_SCALE],
        screen_col
    );

    // dashboard bars
    for (i=[0:4]) {
        box(
            [(120 + i*55) * VIEW_SCALE, 4 * VIEW_SCALE, 18 * VIEW_SCALE],
            [60 * VIEW_SCALE, -10 * VIEW_SCALE, (90 + i*45) * VIEW_SCALE],
            i % 2 == 0 ? screen_glow : led_green
        );
    }

    // status circles
    for (i=[0:3]) {
        translate([(w - 170 * VIEW_SCALE) + i * 35 * VIEW_SCALE, -12 * VIEW_SCALE, h - 75 * VIEW_SCALE])
            rotate([90,0,0])
                color(i < 3 ? led_green : led_red)
                    cylinder(h=5 * VIEW_SCALE, r=10 * VIEW_SCALE);
    }

    front_text(label, [w/2, -15 * VIEW_SCALE, h + 35 * VIEW_SCALE], 14, "black");
}


// ============================================================
// Desk + monitor workstation
// ============================================================

module control_desk(
    width=1000,
    depth=550,
    height=760,
    label="CONTROL DESK"
) {
    w = width * VIEW_SCALE;
    d = depth * VIEW_SCALE;
    h = height * VIEW_SCALE;

    // tabletop
    box([w,d,45 * VIEW_SCALE], [0,0,h], wood_col);

    // legs
    leg = 50 * VIEW_SCALE;
    box([leg,leg,h], [40 * VIEW_SCALE,40 * VIEW_SCALE,0], metal_col);
    box([leg,leg,h], [w-90 * VIEW_SCALE,40 * VIEW_SCALE,0], metal_col);
    box([leg,leg,h], [40 * VIEW_SCALE,d-90 * VIEW_SCALE,0], metal_col);
    box([leg,leg,h], [w-90 * VIEW_SCALE,d-90 * VIEW_SCALE,0], metal_col);

    // monitor stand
    box(
        [70 * VIEW_SCALE, 70 * VIEW_SCALE, 260 * VIEW_SCALE],
        [w/2 - 35 * VIEW_SCALE, d/2 - 35 * VIEW_SCALE, h + 45 * VIEW_SCALE],
        metal_col
    );

    // monitor
    translate([w/2 - 300 * VIEW_SCALE, d/2 - 40 * VIEW_SCALE, h + 280 * VIEW_SCALE])
        wall_dashboard_screen(
            width=600,
            height=330,
            depth=35,
            label="LOCAL HMI"
        );

    // keyboard
    box(
        [420 * VIEW_SCALE, 160 * VIEW_SCALE, 25 * VIEW_SCALE],
        [w/2 - 210 * VIEW_SCALE, 90 * VIEW_SCALE, h + 50 * VIEW_SCALE],
        [0.05,0.05,0.05]
    );

    front_text(label, [w/2, -20 * VIEW_SCALE, h + 30 * VIEW_SCALE], 12, "black");
}


// ============================================================
// Small wall sensors
// ============================================================

module temp_humidity_sensor(label="TEMP/HUM") {
    box(
        [90 * VIEW_SCALE, 22 * VIEW_SCALE, 70 * VIEW_SCALE],
        [0,0,0],
        [0.92,0.92,0.88]
    );

    // grille lines
    for (z=[15 * VIEW_SCALE:10 * VIEW_SCALE:55 * VIEW_SCALE]) {
        box(
            [55 * VIEW_SCALE, 3 * VIEW_SCALE, 3 * VIEW_SCALE],
            [17 * VIEW_SCALE, -4 * VIEW_SCALE, z],
            [0.35,0.35,0.35]
        );
    }

    front_text(label, [45 * VIEW_SCALE, -8 * VIEW_SCALE, 85 * VIEW_SCALE], 6, "black");
}

module smoke_detector(label="SMOKE") {
    translate([0,0,0])
        color([0.95,0.95,0.92])
            cylinder(h=35 * VIEW_SCALE, r=65 * VIEW_SCALE);

    translate([0,0,36 * VIEW_SCALE])
        color([0.82,0.82,0.80])
            cylinder(h=8 * VIEW_SCALE, r=45 * VIEW_SCALE);

    top_text(label, [0, -90 * VIEW_SCALE, 45 * VIEW_SCALE], 8, "black");
}

module door_contact_sensor(label="DOOR") {
    box([80 * VIEW_SCALE, 18 * VIEW_SCALE, 25 * VIEW_SCALE], [0,0,0], [0.90,0.90,0.86]);
    box([35 * VIEW_SCALE, 18 * VIEW_SCALE, 25 * VIEW_SCALE], [95 * VIEW_SCALE,0,0], [0.90,0.90,0.86]);

    front_text(label, [65 * VIEW_SCALE, -8 * VIEW_SCALE, 45 * VIEW_SCALE], 6, "black");
}

module airflow_sensor(label="AIRFLOW") {
    box([110 * VIEW_SCALE, 35 * VIEW_SCALE, 80 * VIEW_SCALE], [0,0,0], [0.88,0.88,0.84]);

    translate([55 * VIEW_SCALE, -6 * VIEW_SCALE, 40 * VIEW_SCALE])
        rotate([90,0,0])
            color([0.1,0.1,0.1])
                cylinder(h=8 * VIEW_SCALE, r=22 * VIEW_SCALE);

    front_text(label, [55 * VIEW_SCALE, -12 * VIEW_SCALE, 105 * VIEW_SCALE], 6, "black");
}


// ============================================================
// Camera / CCTV object
// ============================================================

module cctv_camera(label="CAM") {
    // mount
    box([70 * VIEW_SCALE, 30 * VIEW_SCALE, 70 * VIEW_SCALE], [0,0,0], metal_col);

    // arm
    box([160 * VIEW_SCALE, 25 * VIEW_SCALE, 25 * VIEW_SCALE], [70 * VIEW_SCALE,2 * VIEW_SCALE,25 * VIEW_SCALE], metal_col);

    // camera body
    translate([230 * VIEW_SCALE, 15 * VIEW_SCALE, 37 * VIEW_SCALE])
        rotate([0,90,0])
            color([0.08,0.08,0.08])
                cylinder(h=150 * VIEW_SCALE, r=42 * VIEW_SCALE);

    // lens
    translate([385 * VIEW_SCALE, 15 * VIEW_SCALE, 37 * VIEW_SCALE])
        rotate([0,90,0])
            color([0.00,0.00,0.00])
                cylinder(h=12 * VIEW_SCALE, r=30 * VIEW_SCALE);

    top_text(label, [210 * VIEW_SCALE, -70 * VIEW_SCALE, 90 * VIEW_SCALE], 12, "black");
}


// ============================================================
// 24V PSU DIN module
// ============================================================

module din_24v_psu(label="24V PSU") {
    box([90 * VIEW_SCALE, 80 * VIEW_SCALE, 120 * VIEW_SCALE], [0,0,0], [0.10,0.65,0.25]);
    box([90 * VIEW_SCALE, 8 * VIEW_SCALE, 120 * VIEW_SCALE], [0,-8 * VIEW_SCALE,0], [0.08,0.48,0.18]);

    led([20 * VIEW_SCALE, -12 * VIEW_SCALE, 85 * VIEW_SCALE], led_green, 4);

    front_text(label, [45 * VIEW_SCALE, -14 * VIEW_SCALE, 135 * VIEW_SCALE], 7, "white");
}


// ============================================================
// DIN PLC module
// ============================================================

module din_plc(label="PLC") {
    box([160 * VIEW_SCALE, 90 * VIEW_SCALE, 130 * VIEW_SCALE], [0,0,0], [0.00,0.35,0.70]);
    box([160 * VIEW_SCALE, 8 * VIEW_SCALE, 130 * VIEW_SCALE], [0,-8 * VIEW_SCALE,0], [0.00,0.22,0.48]);

    // terminal rows
    for (i=[0:7]) {
        box(
            [12 * VIEW_SCALE, 5 * VIEW_SCALE, 8 * VIEW_SCALE],
            [18 * VIEW_SCALE + i * 16 * VIEW_SCALE, -12 * VIEW_SCALE, 105 * VIEW_SCALE],
            [0.05,0.05,0.05]
        );

        box(
            [12 * VIEW_SCALE, 5 * VIEW_SCALE, 8 * VIEW_SCALE],
            [18 * VIEW_SCALE + i * 16 * VIEW_SCALE, -12 * VIEW_SCALE, 18 * VIEW_SCALE],
            [0.05,0.05,0.05]
        );
    }

    led([25 * VIEW_SCALE, -14 * VIEW_SCALE, 65 * VIEW_SCALE], led_green, 3);
    led([45 * VIEW_SCALE, -14 * VIEW_SCALE, 65 * VIEW_SCALE], led_amber, 3);

    front_text(label, [80 * VIEW_SCALE, -15 * VIEW_SCALE, 145 * VIEW_SCALE], 8, "white");
}


// ============================================================
// DIN safety relay
// ============================================================

module din_safety_relay(label="SAFETY RELAY") {
    box([110 * VIEW_SCALE, 85 * VIEW_SCALE, 120 * VIEW_SCALE], [0,0,0], [0.95,0.78,0.05]);
    box([110 * VIEW_SCALE, 8 * VIEW_SCALE, 120 * VIEW_SCALE], [0,-8 * VIEW_SCALE,0], [0.85,0.65,0.0]);

    led([30 * VIEW_SCALE, -12 * VIEW_SCALE, 78 * VIEW_SCALE], led_green, 4);
    led([55 * VIEW_SCALE, -12 * VIEW_SCALE, 78 * VIEW_SCALE], led_red, 4);

    front_text(label, [55 * VIEW_SCALE, -14 * VIEW_SCALE, 135 * VIEW_SCALE], 6, "black");
}


// ============================================================
// Control DIN rail demo board
// ============================================================

module din_control_rail(label="CONTROL DIN RAIL") {
    // rail
    box([520 * VIEW_SCALE, 10 * VIEW_SCALE, 35 * VIEW_SCALE], [0,30 * VIEW_SCALE,40 * VIEW_SCALE], metal_col);

    translate([20 * VIEW_SCALE, 0, 0])
        din_24v_psu();

    translate([140 * VIEW_SCALE, 0, 0])
        din_plc();

    translate([330 * VIEW_SCALE, 0, 0])
        din_safety_relay();

    top_text(label, [260 * VIEW_SCALE, 60 * VIEW_SCALE, 190 * VIEW_SCALE], 20, "black");
}


// ============================================================
// Network cable tray / overhead cable manager
// ============================================================

module network_cable_tray(
    length=1600,
    width=180,
    height=80,
    label="NETWORK CABLE TRAY"
) {
    l = length * VIEW_SCALE;
    w = width * VIEW_SCALE;
    h = height * VIEW_SCALE;

    // tray rails
    box([l, 20 * VIEW_SCALE, h], [0,0,0], metal_col);
    box([l, 20 * VIEW_SCALE, h], [0,w-20 * VIEW_SCALE,0], metal_col);

    // rungs
    for (x=[0:180 * VIEW_SCALE:l]) {
        box(
            [18 * VIEW_SCALE, w, 18 * VIEW_SCALE],
            [x,0,h/2],
            [0.35,0.35,0.35]
        );
    }

    // blue cables
    for (i=[0:5]) {
        translate([0, 35 * VIEW_SCALE + i * 22 * VIEW_SCALE, h/2 + 20 * VIEW_SCALE])
            rotate([0,90,0])
                color(cable_blue)
                    cylinder(h=l, r=5 * VIEW_SCALE);
    }

    top_text(label, [l/2, w/2, h + 70 * VIEW_SCALE], 22, "black");
}


// ============================================================
// Complete network/control room scene
// ============================================================

module network_control_room_demo() {
    // Floor slab
    box([3000 * VIEW_SCALE, 2200 * VIEW_SCALE, 60 * VIEW_SCALE], [0,0,-60 * VIEW_SCALE], [0.45,0.45,0.45]);

    // Back wall
    box([3000 * VIEW_SCALE, 40 * VIEW_SCALE, 2200 * VIEW_SCALE], [0,1800 * VIEW_SCALE,0], [0.78,0.78,0.76], 0.45);

    // Network rack
    translate([150 * VIEW_SCALE, 250 * VIEW_SCALE, 0])
        network_rack_cabinet(
            width=600,
            depth=800,
            height=1600,
            label="NETWORK RACK"
        );

    // PLC/control wall box
    translate([950 * VIEW_SCALE, 1750 * VIEW_SCALE, 700 * VIEW_SCALE])
        rotate([0,0,0])
            plc_control_box(
                width=500,
                height=650,
                depth=180,
                label="PLC CONTROL BOX"
            );

    // Wall dashboard
    translate([1650 * VIEW_SCALE, 1755 * VIEW_SCALE, 1100 * VIEW_SCALE])
        wall_dashboard_screen(
            width=800,
            height=450,
            depth=45,
            label="CONTAINER DASHBOARD"
        );

    // Desk
    translate([1350 * VIEW_SCALE, 300 * VIEW_SCALE, 0])
        control_desk(
            width=1000,
            depth=550,
            height=760,
            label="OPERATOR DESK"
        );

    // DIN rail control module board
    translate([980 * VIEW_SCALE, 1200 * VIEW_SCALE, 300 * VIEW_SCALE])
        din_control_rail();

    // Sensors on wall
    translate([2500 * VIEW_SCALE, 1760 * VIEW_SCALE, 1500 * VIEW_SCALE])
        temp_humidity_sensor("INTAKE TEMP");

    translate([2700 * VIEW_SCALE, 1760 * VIEW_SCALE, 1500 * VIEW_SCALE])
        airflow_sensor("AIRFLOW");

    translate([2600 * VIEW_SCALE, 1800 * VIEW_SCALE, 2050 * VIEW_SCALE])
        rotate([90,0,0])
            smoke_detector("SMOKE");

    translate([2500 * VIEW_SCALE, 1760 * VIEW_SCALE, 1000 * VIEW_SCALE])
        door_contact_sensor("DOOR");

    // CCTV camera
    translate([300 * VIEW_SCALE, 1760 * VIEW_SCALE, 1850 * VIEW_SCALE])
        cctv_camera("CAM 01");

    // Overhead network cable tray
    translate([400 * VIEW_SCALE, 1200 * VIEW_SCALE, 1900 * VIEW_SCALE])
        network_cable_tray(
            length=2100,
            width=180,
            height=80,
            label="NETWORK / SENSOR CABLE TRAY"
        );

    // Cable paths
    cable_x([700 * VIEW_SCALE, 1200 * VIEW_SCALE, 1650 * VIEW_SCALE], 1300, 6, cable_blue);
    cable_z([700 * VIEW_SCALE, 1200 * VIEW_SCALE, 1200 * VIEW_SCALE], 450, 6, cable_blue);

    cable_x([1000 * VIEW_SCALE, 1750 * VIEW_SCALE, 900 * VIEW_SCALE], 700, 5, cable_red);
    cable_x([1000 * VIEW_SCALE, 1720 * VIEW_SCALE, 860 * VIEW_SCALE], 700, 5, cable_blue);

    // Main room label
    top_text(
        "MINING REBEL - NETWORK / CONTROL ROOM OBJECTS",
        [1500 * VIEW_SCALE, 900 * VIEW_SCALE, 2300 * VIEW_SCALE],
        38,
        "black"
    );
}


// ============================================================
// Render demo
// Comment this out when using as a library
// ============================================================

network_control_room_demo();