// ============================================================
// Mining Rebel - BIG Breaker Components Demo
// Enlarged OpenSCAD view for easier zoom / modeling
// Units are visually scaled up
// ============================================================

$fn = 48;

// Change this if still too small
VIEW_SCALE = 8;

// Real DIN dimensions, then scaled visually
din_module_w = 18 * VIEW_SCALE;
device_h     = 90 * VIEW_SCALE;
device_d     = 68 * VIEW_SCALE;

front_y = -8 * VIEW_SCALE;

// Colors
body_white      = [0.92, 0.92, 0.88];
body_gray       = [0.72, 0.72, 0.70];
body_dark       = [0.08, 0.08, 0.08];

toggle_gray     = [0.18, 0.18, 0.18];
toggle_blue     = [0.05, 0.25, 0.90];
toggle_red      = [0.90, 0.10, 0.05];

terminal_metal  = [0.78, 0.62, 0.35];
din_metal       = [0.55, 0.55, 0.55];
earth_green     = [0.00, 0.65, 0.15];


// ============================================================
// Helpers
// ============================================================

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module front_text(txt, pos, size=6, col="black") {
    translate(pos)
        rotate([90,0,0])
            color(col)
                linear_extrude(height=0.7 * VIEW_SCALE)
                    text(
                        txt,
                        size=size * VIEW_SCALE,
                        halign="center",
                        valign="center"
                    );
}

module tiny_screw(pos, r=2.2) {
    translate(pos)
        rotate([90,0,0])
            color([0.12,0.12,0.12])
                cylinder(h=2.5 * VIEW_SCALE, r=r * VIEW_SCALE);
}

module small_led(pos, col=[0,1,0], r=2.5) {
    translate(pos)
        rotate([90,0,0])
            color(col)
                cylinder(h=2 * VIEW_SCALE, r=r * VIEW_SCALE);
}


// ============================================================
// DIN Rail
// ============================================================

module din_rail(length=500) {
    length = length * VIEW_SCALE;
    rail_h = 35 * VIEW_SCALE;
    rail_d = 7 * VIEW_SCALE;

    box([length, rail_d, rail_h], [0, 0, 0], din_metal);

    box(
        [length, rail_d + 2 * VIEW_SCALE, 10 * VIEW_SCALE],
        [0, -1 * VIEW_SCALE, 12 * VIEW_SCALE],
        [0.68,0.68,0.68]
    );

    for (x=[20 * VIEW_SCALE:50 * VIEW_SCALE:length - 20 * VIEW_SCALE]) {
        box(
            [22 * VIEW_SCALE, 2 * VIEW_SCALE, 7 * VIEW_SCALE],
            [x, -2 * VIEW_SCALE, 14 * VIEW_SCALE],
            [0.15,0.15,0.15]
        );
    }
}


// ============================================================
// Generic DIN Device Body
// ============================================================

module din_device_body(modules=1, body_col=body_white) {
    w = modules * din_module_w;

    box([w, device_d, device_h], [0,0,0], body_col);

    box(
        [w - 2 * VIEW_SCALE, 8 * VIEW_SCALE, device_h - 8 * VIEW_SCALE],
        [1 * VIEW_SCALE, front_y, 4 * VIEW_SCALE],
        [0.96,0.96,0.93]
    );

    box(
        [w - 2 * VIEW_SCALE, 7 * VIEW_SCALE, 14 * VIEW_SCALE],
        [1 * VIEW_SCALE, front_y - 1 * VIEW_SCALE, device_h - 17 * VIEW_SCALE],
        [0.82,0.82,0.80]
    );

    box(
        [w - 2 * VIEW_SCALE, 7 * VIEW_SCALE, 14 * VIEW_SCALE],
        [1 * VIEW_SCALE, front_y - 1 * VIEW_SCALE, 3 * VIEW_SCALE],
        [0.82,0.82,0.80]
    );

    box(
        [w - 4 * VIEW_SCALE, 8 * VIEW_SCALE, 18 * VIEW_SCALE],
        [2 * VIEW_SCALE, device_d - 3 * VIEW_SCALE, 35 * VIEW_SCALE],
        [0.25,0.25,0.25]
    );
}


// ============================================================
// Terminals
// ============================================================

module terminal_top_bottom(modules=1, poles=1) {
    w = modules * din_module_w;

    for (i=[0:poles-1]) {
        x = ((i + 0.5) * w / poles);

        box(
            [w/poles - 5 * VIEW_SCALE, 2 * VIEW_SCALE, 5 * VIEW_SCALE],
            [x - (w/poles - 5 * VIEW_SCALE)/2, front_y - 2 * VIEW_SCALE, device_h - 11 * VIEW_SCALE],
            terminal_metal
        );

        tiny_screw([x, front_y - 4 * VIEW_SCALE, device_h - 23 * VIEW_SCALE]);

        box(
            [w/poles - 5 * VIEW_SCALE, 2 * VIEW_SCALE, 5 * VIEW_SCALE],
            [x - (w/poles - 5 * VIEW_SCALE)/2, front_y - 2 * VIEW_SCALE, 8 * VIEW_SCALE],
            terminal_metal
        );

        tiny_screw([x, front_y - 4 * VIEW_SCALE, 22 * VIEW_SCALE]);
    }
}


// ============================================================
// Toggle
// ============================================================

module breaker_toggle(pos, w=12, h=24, col=toggle_gray, angle=0) {
    translate(pos)
        rotate([angle,0,0])
            box(
                [w * VIEW_SCALE, 10 * VIEW_SCALE, h * VIEW_SCALE],
                [-w * VIEW_SCALE / 2, -5 * VIEW_SCALE, -h * VIEW_SCALE / 2],
                col
            );
}


// ============================================================
// Automaat / MCB
// ============================================================

module automaat(
    poles=1,
    amp="16A",
    curve="C",
    label="MCB",
    toggle_col=toggle_gray
) {
    modules = poles;
    w = modules * din_module_w;

    din_device_body(modules, body_white);
    terminal_top_bottom(modules, poles);

    for (i=[1:poles-1]) {
        box(
            [0.8 * VIEW_SCALE, 2 * VIEW_SCALE, device_h - 8 * VIEW_SCALE],
            [i * din_module_w, front_y - 3 * VIEW_SCALE, 4 * VIEW_SCALE],
            [0.65,0.65,0.65]
        );
    }

    breaker_toggle(
        [w/2, front_y - 5 * VIEW_SCALE, 45 * VIEW_SCALE],
        w = min(12 * poles, 18 * poles - 6),
        h = 22,
        col = toggle_col
    );

    front_text(label, [w/2, front_y - 6 * VIEW_SCALE, 72 * VIEW_SCALE], 5.5);
    front_text(str(curve, " ", amp), [w/2, front_y - 6 * VIEW_SCALE, 62 * VIEW_SCALE], 5.2);

    front_text("I", [w/2 - 5 * VIEW_SCALE, front_y - 6 * VIEW_SCALE, 52 * VIEW_SCALE], 4);
    front_text("O", [w/2 + 7 * VIEW_SCALE, front_y - 6 * VIEW_SCALE, 36 * VIEW_SCALE], 4);

    front_text(str(poles, "P"), [w/2, front_y - 6 * VIEW_SCALE, 14 * VIEW_SCALE], 4.5);
}


// ============================================================
// Differentieel / RCD
// ============================================================

module differentieel(
    poles=4,
    amp="63A",
    sensitivity="300mA",
    type="TYPE A",
    label="DIFF",
    test_button_col=[0.95,0.80,0.05]
) {
    modules = poles;
    w = modules * din_module_w;

    din_device_body(modules, [0.90,0.92,0.88]);
    terminal_top_bottom(modules, poles);

    for (i=[1:poles-1]) {
        box(
            [0.8 * VIEW_SCALE, 2 * VIEW_SCALE, device_h - 8 * VIEW_SCALE],
            [i * din_module_w, front_y - 3 * VIEW_SCALE, 4 * VIEW_SCALE],
            [0.65,0.65,0.65]
        );
    }

    breaker_toggle(
        [w/2 - 7 * VIEW_SCALE, front_y - 5 * VIEW_SCALE, 45 * VIEW_SCALE],
        w = 20,
        h = 26,
        col = toggle_blue
    );

    translate([w/2 + 18 * VIEW_SCALE, front_y - 7 * VIEW_SCALE, 45 * VIEW_SCALE])
        rotate([90,0,0])
            color(test_button_col)
                cylinder(h=7 * VIEW_SCALE, r=6 * VIEW_SCALE);

    front_text("TEST", [w/2 + 18 * VIEW_SCALE, front_y - 8 * VIEW_SCALE, 57 * VIEW_SCALE], 3.8);

    front_text(label, [w/2, front_y - 6 * VIEW_SCALE, 76 * VIEW_SCALE], 5.8);
    front_text(str(amp, " / ", sensitivity), [w/2, front_y - 6 * VIEW_SCALE, 66 * VIEW_SCALE], 4.8);
    front_text(type, [w/2, front_y - 6 * VIEW_SCALE, 18 * VIEW_SCALE], 4.2);

    box(
        [w - 12 * VIEW_SCALE, 1.5 * VIEW_SCALE, 10 * VIEW_SCALE],
        [6 * VIEW_SCALE, front_y - 7 * VIEW_SCALE, 25 * VIEW_SCALE],
        [0.15,0.15,0.15]
    );
}


// ============================================================
// Differentieelautomaat / RCBO
// ============================================================

module differentieel_automaat(
    poles=2,
    amp="16A",
    curve="C",
    sensitivity="30mA",
    type="TYPE A",
    label="RCBO"
) {
    modules = poles;
    w = modules * din_module_w;

    din_device_body(modules, [0.92,0.92,0.88]);
    terminal_top_bottom(modules, poles);

    for (i=[1:poles-1]) {
        box(
            [0.8 * VIEW_SCALE, 2 * VIEW_SCALE, device_h - 8 * VIEW_SCALE],
            [i * din_module_w, front_y - 3 * VIEW_SCALE, 4 * VIEW_SCALE],
            [0.65,0.65,0.65]
        );
    }

    breaker_toggle(
        [w/2 - 5 * VIEW_SCALE, front_y - 5 * VIEW_SCALE, 45 * VIEW_SCALE],
        w = 14,
        h = 24,
        col = toggle_gray
    );

    translate([w/2 + 10 * VIEW_SCALE, front_y - 7 * VIEW_SCALE, 45 * VIEW_SCALE])
        rotate([90,0,0])
            color([0.95,0.80,0.05])
                cylinder(h=7 * VIEW_SCALE, r=5 * VIEW_SCALE);

    front_text("T", [w/2 + 10 * VIEW_SCALE, front_y - 8 * VIEW_SCALE, 55 * VIEW_SCALE], 4);

    front_text(label, [w/2, front_y - 6 * VIEW_SCALE, 76 * VIEW_SCALE], 5.5);
    front_text(str(curve, " ", amp), [w/2, front_y - 6 * VIEW_SCALE, 66 * VIEW_SCALE], 4.5);
    front_text(sensitivity, [w/2, front_y - 6 * VIEW_SCALE, 20 * VIEW_SCALE], 4.2);
    front_text(type, [w/2, front_y - 6 * VIEW_SCALE, 12 * VIEW_SCALE], 3.8);
}


// ============================================================
// Large MCCB
// ============================================================

module mccb_large(
    amp="250A",
    poles=4,
    label="MCCB"
) {
    w = 220 * VIEW_SCALE;
    h = 270 * VIEW_SCALE;
    d = 115 * VIEW_SCALE;

    box([w, d, h], [0,0,0], body_dark);

    box(
        [w - 14 * VIEW_SCALE, 8 * VIEW_SCALE, h - 18 * VIEW_SCALE],
        [7 * VIEW_SCALE, -8 * VIEW_SCALE, 9 * VIEW_SCALE],
        [0.12,0.12,0.12]
    );

    box(
        [90 * VIEW_SCALE, 18 * VIEW_SCALE, 34 * VIEW_SCALE],
        [w/2 - 45 * VIEW_SCALE, -24 * VIEW_SCALE, h/2 - 17 * VIEW_SCALE],
        [0.75,0.75,0.72]
    );

    for (i=[0:poles-1]) {
        x = (i + 0.5) * w / poles;

        box(
            [w/poles - 14 * VIEW_SCALE, 18 * VIEW_SCALE, 25 * VIEW_SCALE],
            [x - (w/poles - 14 * VIEW_SCALE)/2, -12 * VIEW_SCALE, h - 45 * VIEW_SCALE],
            terminal_metal
        );

        box(
            [w/poles - 14 * VIEW_SCALE, 18 * VIEW_SCALE, 25 * VIEW_SCALE],
            [x - (w/poles - 14 * VIEW_SCALE)/2, -12 * VIEW_SCALE, 20 * VIEW_SCALE],
            terminal_metal
        );

        tiny_screw([x, -20 * VIEW_SCALE, h - 70 * VIEW_SCALE], 3);
        tiny_screw([x, -20 * VIEW_SCALE, 55 * VIEW_SCALE], 3);
    }

    front_text(label, [w/2, -30 * VIEW_SCALE, h - 35 * VIEW_SCALE], 12);
    front_text(str(poles, "P  ", amp), [w/2, -30 * VIEW_SCALE, h - 60 * VIEW_SCALE], 9);
}


// ============================================================
// Rotary Isolator
// ============================================================

module rotary_isolator(
    poles=4,
    amp="160A",
    label="MAIN ISOLATOR"
) {
    modules = poles + 1;
    w = modules * din_module_w;

    din_device_body(modules, [0.90,0.88,0.82]);
    terminal_top_bottom(modules, poles);

    translate([w/2, front_y - 10 * VIEW_SCALE, 45 * VIEW_SCALE])
        rotate([90,0,0])
            color([0.95,0.10,0.05])
                cylinder(h=14 * VIEW_SCALE, r=16 * VIEW_SCALE);

    box(
        [34 * VIEW_SCALE, 5 * VIEW_SCALE, 8 * VIEW_SCALE],
        [w/2 - 17 * VIEW_SCALE, front_y - 26 * VIEW_SCALE, 41 * VIEW_SCALE],
        [1.0,0.9,0.0]
    );

    front_text(label, [w/2, front_y - 6 * VIEW_SCALE, 75 * VIEW_SCALE], 4.6);
    front_text(str(poles, "P ", amp), [w/2, front_y - 6 * VIEW_SCALE, 64 * VIEW_SCALE], 4.2);
}


// ============================================================
// Contactor
// ============================================================

module contactor(
    poles=3,
    amp="40A",
    label="CONTACTOR"
) {
    modules = 3;
    w = modules * din_module_w;

    din_device_body(modules, [0.18,0.18,0.18]);
    terminal_top_bottom(modules, poles);

    box(
        [w - 14 * VIEW_SCALE, 8 * VIEW_SCALE, 24 * VIEW_SCALE],
        [7 * VIEW_SCALE, front_y - 8 * VIEW_SCALE, 42 * VIEW_SCALE],
        [0.35,0.35,0.35]
    );

    front_text(label, [w/2, front_y - 6 * VIEW_SCALE, 75 * VIEW_SCALE], 4.8);
    front_text(amp, [w/2, front_y - 6 * VIEW_SCALE, 17 * VIEW_SCALE], 4.2);
}


// ============================================================
// BIG Demo Layout
// ============================================================

module demo_components_big() {
    spacing_y = 0;

    // Top DIN rail
    translate([0, 40 * VIEW_SCALE, 28 * VIEW_SCALE])
        din_rail(760);

    translate([10 * VIEW_SCALE, spacing_y, 0])
        rotary_isolator(poles=4, amp="160A");

    translate([130 * VIEW_SCALE, spacing_y, 0])
        differentieel(
            poles=4,
            amp="63A",
            sensitivity="300mA",
            type="TYPE A",
            label="DIFF MAIN"
        );

    translate([235 * VIEW_SCALE, spacing_y, 0])
        automaat(
            poles=1,
            amp="16A",
            curve="C",
            label="LIGHT"
        );

    translate([275 * VIEW_SCALE, spacing_y, 0])
        automaat(
            poles=1,
            amp="20A",
            curve="C",
            label="SOCKET"
        );

    translate([325 * VIEW_SCALE, spacing_y, 0])
        differentieel_automaat(
            poles=2,
            amp="16A",
            curve="C",
            sensitivity="30mA",
            type="TYPE A",
            label="RCBO UPS"
        );

    translate([410 * VIEW_SCALE, spacing_y, 0])
        automaat(
            poles=4,
            amp="63A",
            curve="C",
            label="PDU A1"
        );

    translate([520 * VIEW_SCALE, spacing_y, 0])
        automaat(
            poles=4,
            amp="63A",
            curve="C",
            label="PDU B1"
        );

    translate([640 * VIEW_SCALE, spacing_y, 0])
        contactor(
            poles=3,
            amp="40A",
            label="FAN K1"
        );

    // Large MCCB below, also huge
    translate([80 * VIEW_SCALE, 0, -360 * VIEW_SCALE])
        mccb_large(
            amp="250A",
            poles=4,
            label="MAIN MCCB"
        );

    translate([380 * VIEW_SCALE, 0, -360 * VIEW_SCALE])
        mccb_large(
            amp="400A",
            poles=4,
            label="MAIN MCCB 2"
        );

    // Title
    front_text(
        "MINING REBEL - BIG BREAKER COMPONENTS",
        [380 * VIEW_SCALE, -80 * VIEW_SCALE, 160 * VIEW_SCALE],
        12
    );
}

// Render
demo_components_big();