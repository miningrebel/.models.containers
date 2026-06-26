// ============================================================
// Mining Rebel - Lighting System
// LED strips, emergency lighting, exit signs, service switch
// OpenSCAD component library
// Units: millimeters
// ============================================================

$fn = 48;

// ============================================================
// GLOBAL VISUAL SCALE
// ============================================================
// Keep 1 for real-size modeling.
// Use 2, 3, or 5 for larger previews.

VIEW_SCALE = 1;


// ============================================================
// Container reference dimensions
// ============================================================

container_l = 12032 * VIEW_SCALE;
container_w = 2352  * VIEW_SCALE;
container_h = 2698  * VIEW_SCALE;


// ============================================================
// Colors
// ============================================================

metal_col       = [0.55, 0.55, 0.55];
dark_metal      = [0.12, 0.12, 0.12];
plastic_white   = [0.92, 0.92, 0.88];
plastic_gray    = [0.72, 0.72, 0.70];

led_body_col    = [0.85, 0.85, 0.80];
led_glow_col    = [1.00, 0.95, 0.65];

emergency_col   = [0.95, 0.95, 0.90];
exit_green      = [0.00, 0.65, 0.25];
exit_text_col   = [1.00, 1.00, 1.00];

switch_col      = [0.86, 0.86, 0.82];
switch_plate    = [0.95, 0.95, 0.90];

conduit_col     = [0.35, 0.35, 0.35];
cable_col       = [0.02, 0.02, 0.02];
warning_yellow  = [1.00, 0.85, 0.05];


// ============================================================
// Helpers
// ============================================================

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module front_text(txt, pos, size=20, col="black") {
    translate(pos)
        rotate([90,0,0])
            color(col)
                linear_extrude(height=1.5 * VIEW_SCALE)
                    text(
                        txt,
                        size=size * VIEW_SCALE,
                        halign="center",
                        valign="center"
                    );
}

module top_text(txt, pos, size=30, col="black") {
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

module cable_x(pos=[0,0,0], len=500, r=5, col=cable_col) {
    translate(pos)
        rotate([0,90,0])
            color(col)
                cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);
}

module cable_y(pos=[0,0,0], len=500, r=5, col=cable_col) {
    translate(pos)
        rotate([90,0,0])
            color(col)
                cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);
}

module cable_z(pos=[0,0,0], len=500, r=5, col=cable_col) {
    translate(pos)
        color(col)
            cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);
}


// ============================================================
// LED strip light
// Long ceiling strip / batten fixture
// ============================================================

module led_strip_light(
    length=1200,
    width=55,
    height=35,
    label="LED STRIP"
) {
    l = length * VIEW_SCALE;
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;

    // metal backing
    box([l, w, h], [0,0,0], led_body_col);

    // glowing diffuser
    box(
        [l - 60*VIEW_SCALE, w + 4*VIEW_SCALE, h * 0.55],
        [30*VIEW_SCALE, -2*VIEW_SCALE, -h*0.55],
        led_glow_col,
        0.55
    );

    // end caps
    box([25*VIEW_SCALE, w, h], [0,0,0], plastic_gray);
    box([25*VIEW_SCALE, w, h], [l-25*VIEW_SCALE,0,0], plastic_gray);

    // mounting screws
    screw([80*VIEW_SCALE, -5*VIEW_SCALE, h/2], 3);
    screw([l-80*VIEW_SCALE, -5*VIEW_SCALE, h/2], 3);

    front_text(label, [l/2, -20*VIEW_SCALE, h + 30*VIEW_SCALE], 16, "black");
}


// ============================================================
// Industrial LED batten fixture
// Larger waterproof style light
// ============================================================

module ip65_led_batten(
    length=1500,
    width=95,
    height=65,
    label="IP65 LED BATTEN"
) {
    l = length * VIEW_SCALE;
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;

    // body
    box([l,w,h], [0,0,0], plastic_white);

    // diffuser lens
    box(
        [l - 80*VIEW_SCALE, w + 8*VIEW_SCALE, h * 0.55],
        [40*VIEW_SCALE, -4*VIEW_SCALE, -h*0.45],
        led_glow_col,
        0.45
    );

    // side clips
    for (x=[200*VIEW_SCALE:300*VIEW_SCALE:l-200*VIEW_SCALE]) {
        box(
            [35*VIEW_SCALE, 12*VIEW_SCALE, 20*VIEW_SCALE],
            [x, -12*VIEW_SCALE, h*0.25],
            metal_col
        );
    }

    front_text(label, [l/2, -26*VIEW_SCALE, h + 35*VIEW_SCALE], 16, "black");
}


// ============================================================
// Emergency light unit
// Wall or ceiling-mounted emergency lamp
// ============================================================

module emergency_light(
    width=320,
    height=140,
    depth=55,
    label="EMERGENCY LIGHT"
) {
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth  * VIEW_SCALE;

    // housing
    box([w,d,h], [0,0,0], emergency_col);

    // front diffuser
    box(
        [w - 40*VIEW_SCALE, 6*VIEW_SCALE, h - 40*VIEW_SCALE],
        [20*VIEW_SCALE, -6*VIEW_SCALE, 20*VIEW_SCALE],
        led_glow_col,
        0.55
    );

    // battery/status LED
    translate([w - 45*VIEW_SCALE, -10*VIEW_SCALE, h - 30*VIEW_SCALE])
        rotate([90,0,0])
            color([0.0,1.0,0.15])
                cylinder(h=5*VIEW_SCALE, r=5*VIEW_SCALE);

    // test button
    translate([w - 70*VIEW_SCALE, -10*VIEW_SCALE, h - 30*VIEW_SCALE])
        rotate([90,0,0])
            color([0.1,0.1,0.1])
                cylinder(h=5*VIEW_SCALE, r=6*VIEW_SCALE);

    front_text(label, [w/2, -18*VIEW_SCALE, h + 32*VIEW_SCALE], 14, "black");
}


// ============================================================
// Exit sign
// Green wall/ceiling sign
// ============================================================

module exit_sign(
    width=420,
    height=180,
    depth=45,
    text_label="EXIT"
) {
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth  * VIEW_SCALE;

    // housing
    box([w,d,h], [0,0,0], [0.05,0.05,0.05]);

    // green face
    box(
        [w - 20*VIEW_SCALE, 6*VIEW_SCALE, h - 20*VIEW_SCALE],
        [10*VIEW_SCALE, -6*VIEW_SCALE, 10*VIEW_SCALE],
        exit_green,
        0.90
    );

    front_text(
        text_label,
        [w/2, -12*VIEW_SCALE, h/2 + 20*VIEW_SCALE],
        42,
        "white"
    );

    // direction arrow
    front_text(
        "→",
        [w/2, -12*VIEW_SCALE, h/2 - 45*VIEW_SCALE],
        42,
        "white"
    );

    // little lamp glow strip
    box(
        [w - 60*VIEW_SCALE, 4*VIEW_SCALE, 16*VIEW_SCALE],
        [30*VIEW_SCALE, -10*VIEW_SCALE, h - 30*VIEW_SCALE],
        led_glow_col,
        0.55
    );
}


// ============================================================
// Service light switch
// Wall switch with label
// ============================================================

module service_light_switch(
    width=95,
    height=140,
    depth=45,
    label="LIGHTS"
) {
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth  * VIEW_SCALE;

    // back box
    box([w,d,h], [0,0,0], switch_col);

    // faceplate
    box(
        [w + 12*VIEW_SCALE, 8*VIEW_SCALE, h + 12*VIEW_SCALE],
        [-6*VIEW_SCALE, -8*VIEW_SCALE, -6*VIEW_SCALE],
        switch_plate
    );

    // rocker switch
    box(
        [45*VIEW_SCALE, 10*VIEW_SCALE, 65*VIEW_SCALE],
        [w/2 - 22.5*VIEW_SCALE, -18*VIEW_SCALE, h/2 - 32.5*VIEW_SCALE],
        [0.78,0.78,0.74]
    );

    // rocker center line
    box(
        [45*VIEW_SCALE, 2*VIEW_SCALE, 4*VIEW_SCALE],
        [w/2 - 22.5*VIEW_SCALE, -22*VIEW_SCALE, h/2],
        [0.3,0.3,0.3]
    );

    // screws
    screw([w/2, -16*VIEW_SCALE, h - 18*VIEW_SCALE], 2.5);
    screw([w/2, -16*VIEW_SCALE, 18*VIEW_SCALE], 2.5);

    front_text(label, [w/2, -22*VIEW_SCALE, h + 38*VIEW_SCALE], 10, "black");
}


// ============================================================
// Emergency stop/light switch station
// Combo wall station with light switch + emergency light test
// ============================================================

module lighting_control_station(
    width=260,
    height=360,
    depth=85,
    label="LIGHTING CONTROL"
) {
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth  * VIEW_SCALE;

    box([w,d,h], [0,0,0], [0.78,0.78,0.74]);
    box([w,10*VIEW_SCALE,h], [0,-10*VIEW_SCALE,0], [0.88,0.88,0.84]);

    // main light switch
    translate([35*VIEW_SCALE, -15*VIEW_SCALE, 190*VIEW_SCALE])
        service_light_switch(width=80, height=120, depth=35, label="MAIN");

    // service/maintenance switch
    translate([145*VIEW_SCALE, -15*VIEW_SCALE, 190*VIEW_SCALE])
        service_light_switch(width=80, height=120, depth=35, label="SERVICE");

    // emergency light test button
    translate([70*VIEW_SCALE, -18*VIEW_SCALE, 95*VIEW_SCALE])
        rotate([90,0,0])
            color([1.0,0.8,0.0])
                cylinder(h=12*VIEW_SCALE, r=22*VIEW_SCALE);

    front_text("TEST", [70*VIEW_SCALE, -34*VIEW_SCALE, 55*VIEW_SCALE], 10, "black");

    // indicator
    translate([180*VIEW_SCALE, -18*VIEW_SCALE, 95*VIEW_SCALE])
        rotate([90,0,0])
            color([0.0,1.0,0.2])
                cylinder(h=12*VIEW_SCALE, r=18*VIEW_SCALE);

    front_text("OK", [180*VIEW_SCALE, -34*VIEW_SCALE, 55*VIEW_SCALE], 10, "black");

    front_text(label, [w/2, -25*VIEW_SCALE, h + 35*VIEW_SCALE], 13, "black");
}


// ============================================================
// Ceiling conduit / cable run
// ============================================================

module lighting_conduit_x(
    length=2000,
    radius=16,
    label="LIGHTING CONDUIT"
) {
    l = length * VIEW_SCALE;
    r = radius * VIEW_SCALE;

    translate([0,0,0])
        rotate([0,90,0])
            color(conduit_col)
                cylinder(h=l, r=r);

    // mounting clips
    for (x=[150*VIEW_SCALE:500*VIEW_SCALE:l-150*VIEW_SCALE]) {
        box(
            [35*VIEW_SCALE, 18*VIEW_SCALE, 55*VIEW_SCALE],
            [x, -9*VIEW_SCALE, -27*VIEW_SCALE],
            metal_col
        );
    }

    top_text(label, [l/2, 60*VIEW_SCALE, 50*VIEW_SCALE], 18, "black");
}

module lighting_conduit_y(
    length=1000,
    radius=16,
    label="CONDUIT DROP"
) {
    l = length * VIEW_SCALE;
    r = radius * VIEW_SCALE;

    translate([0,0,0])
        rotate([90,0,0])
            color(conduit_col)
                cylinder(h=l, r=r);

    top_text(label, [0, -l/2, 60*VIEW_SCALE], 18, "black");
}

module lighting_conduit_z(
    length=1000,
    radius=16,
    label="VERTICAL CONDUIT"
) {
    l = length * VIEW_SCALE;
    r = radius * VIEW_SCALE;

    color(conduit_col)
        cylinder(h=l, r=r);

    top_text(label, [70*VIEW_SCALE, 0, l/2], 18, "black");
}


// ============================================================
// Junction box
// ============================================================

module lighting_junction_box(
    width=160,
    height=120,
    depth=65,
    label="JB-LIGHT"
) {
    w = width  * VIEW_SCALE;
    h = height * VIEW_SCALE;
    d = depth  * VIEW_SCALE;

    box([w,d,h], [0,0,0], plastic_gray);
    box([w,8*VIEW_SCALE,h], [0,-8*VIEW_SCALE,0], plastic_white);

    screw([25*VIEW_SCALE, -14*VIEW_SCALE, 25*VIEW_SCALE], 3);
    screw([w-25*VIEW_SCALE, -14*VIEW_SCALE, 25*VIEW_SCALE], 3);
    screw([25*VIEW_SCALE, -14*VIEW_SCALE, h-25*VIEW_SCALE], 3);
    screw([w-25*VIEW_SCALE, -14*VIEW_SCALE, h-25*VIEW_SCALE], 3);

    front_text(label, [w/2, -18*VIEW_SCALE, h + 30*VIEW_SCALE], 10, "black");
}


// ============================================================
// Emergency beacon / tower light
// Useful near exit or control room
// ============================================================

module emergency_beacon(
    label="ALARM BEACON"
) {
    // base
    color(dark_metal)
        cylinder(h=35*VIEW_SCALE, r=55*VIEW_SCALE);

    // red beacon dome
    translate([0,0,35*VIEW_SCALE])
        color([1.0,0.0,0.0], 0.65)
            cylinder(h=95*VIEW_SCALE, r=45*VIEW_SCALE);

    // top cap
    translate([0,0,130*VIEW_SCALE])
        color([0.15,0.15,0.15])
            cylinder(h=15*VIEW_SCALE, r=42*VIEW_SCALE);

    top_text(label, [0, -120*VIEW_SCALE, 160*VIEW_SCALE], 14, "black");
}


// ============================================================
// Full container lighting layout
// Shows ceiling strips, emergency lights, signs, switches
// ============================================================

module container_lighting_layout_demo() {
    // floor / ceiling reference
    box([container_l, container_w, 60*VIEW_SCALE], [0,0,0], [0.45,0.45,0.45], 0.35);

    // transparent side walls
    box([container_l, 35*VIEW_SCALE, container_h], [0,0,0], [0.75,0.75,0.75], 0.16);
    box([container_l, 35*VIEW_SCALE, container_h], [0,container_w-35*VIEW_SCALE,0], [0.75,0.75,0.75], 0.16);

    // ceiling conduit main run
    translate([500*VIEW_SCALE, container_w/2, container_h - 160*VIEW_SCALE])
        lighting_conduit_x(
            length=11000,
            radius=14,
            label="MAIN LIGHTING CONDUIT"
        );

    // LED battens down center aisle
    for (x=[1200*VIEW_SCALE:1700*VIEW_SCALE:10500*VIEW_SCALE]) {
        translate([x, container_w/2 - 750*VIEW_SCALE, container_h - 90*VIEW_SCALE])
            ip65_led_batten(
                length=1200,
                width=85,
                height=55,
                label="LED BATTEN"
            );

        translate([x, container_w/2 + 350*VIEW_SCALE, container_h - 90*VIEW_SCALE])
            ip65_led_batten(
                length=1200,
                width=85,
                height=55,
                label="LED BATTEN"
            );
    }

    // Electrical/control room extra light
    translate([650*VIEW_SCALE, container_w/2 - 450*VIEW_SCALE, container_h - 90*VIEW_SCALE])
        led_strip_light(
            length=900,
            width=55,
            height=35,
            label="CONTROL ROOM LIGHT"
        );

    // Junction boxes
    translate([1500*VIEW_SCALE, container_w/2 - 80*VIEW_SCALE, container_h - 260*VIEW_SCALE])
        lighting_junction_box(label="JB-L1");

    translate([6500*VIEW_SCALE, container_w/2 - 80*VIEW_SCALE, container_h - 260*VIEW_SCALE])
        lighting_junction_box(label="JB-L2");

    translate([10800*VIEW_SCALE, container_w/2 - 80*VIEW_SCALE, container_h - 260*VIEW_SCALE])
        lighting_junction_box(label="JB-L3");

    // Emergency lights on walls
    translate([250*VIEW_SCALE, 45*VIEW_SCALE, 2000*VIEW_SCALE])
        emergency_light(label="EMERGENCY LIGHT FRONT");

    translate([container_l - 600*VIEW_SCALE, 45*VIEW_SCALE, 2000*VIEW_SCALE])
        emergency_light(label="EMERGENCY LIGHT REAR");

    // Exit signs near doors
    translate([120*VIEW_SCALE, container_w - 60*VIEW_SCALE, 2100*VIEW_SCALE])
        exit_sign(text_label="EXIT");

    translate([container_l - 550*VIEW_SCALE, container_w - 60*VIEW_SCALE, 2100*VIEW_SCALE])
        exit_sign(text_label="EXIT");

    // Lighting control station near electrical room door
    translate([250*VIEW_SCALE, container_w - 70*VIEW_SCALE, 1000*VIEW_SCALE])
        lighting_control_station(label="LIGHTING CONTROL");

    // Simple service switch near rear
    translate([container_l - 400*VIEW_SCALE, container_w - 70*VIEW_SCALE, 1050*VIEW_SCALE])
        service_light_switch(label="SERVICE LIGHT");

    // Alarm beacon
    translate([800*VIEW_SCALE, 180*VIEW_SCALE, 2200*VIEW_SCALE])
        emergency_beacon(label="ALARM BEACON");

    // Wall conduit drops
    translate([300*VIEW_SCALE, container_w - 90*VIEW_SCALE, 1350*VIEW_SCALE])
        lighting_conduit_z(
            length=900,
            radius=12,
            label="SWITCH DROP"
        );

    translate([container_l - 450*VIEW_SCALE, container_w - 90*VIEW_SCALE, 1350*VIEW_SCALE])
        lighting_conduit_z(
            length=850,
            radius=12,
            label="SERVICE DROP"
        );

    top_text(
        "MINING REBEL - CONTAINER LIGHTING SYSTEM",
        [container_l/2, container_w/2, container_h + 220*VIEW_SCALE],
        42,
        "black"
    );
}


// ============================================================
// Smaller component demo
// ============================================================

module lighting_components_demo() {
    led_strip_light(length=1200, label="LED STRIP");

    translate([0,300*VIEW_SCALE,0])
        ip65_led_batten(length=1500, label="IP65 LED BATTEN");

    translate([0,650*VIEW_SCALE,0])
        emergency_light(label="EMERGENCY LIGHT");

    translate([450*VIEW_SCALE,650*VIEW_SCALE,0])
        exit_sign(text_label="EXIT");

    translate([950*VIEW_SCALE,650*VIEW_SCALE,0])
        service_light_switch(label="SERVICE SWITCH");

    translate([1150*VIEW_SCALE,650*VIEW_SCALE,0])
        lighting_control_station(label="LIGHTING CONTROL");

    translate([0,1050*VIEW_SCALE,0])
        lighting_junction_box(label="JB-LIGHT");

    translate([300*VIEW_SCALE,1050*VIEW_SCALE,0])
        emergency_beacon(label="BEACON");

    translate([550*VIEW_SCALE,1050*VIEW_SCALE,0])
        lighting_conduit_x(length=1200, label="CONDUIT");
}


// ============================================================
// Render
// Choose one demo by commenting/uncommenting
// ============================================================

container_lighting_layout_demo();

// lighting_components_demo();