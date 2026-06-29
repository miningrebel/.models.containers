// ============================================================
// Mining Rebel - PDU Box Model
// Rack-mounted / Wall-mounted PDU with C19/C20 outlets
// Units: millimeters
// ============================================================

$fn = 48;

// ---------- Global visual scale ----------
VIEW_SCALE = 5;

// ---------- Colors ----------
pdu_body_col     = [0.08, 0.09, 0.10];
pdu_face_col     = [0.16, 0.17, 0.18];
socket_col       = [0.02, 0.02, 0.02];
socket_inner_col = [0.82, 0.82, 0.75];
metal_col        = [0.55, 0.55, 0.55];
label_col        = [1.0, 1.0, 1.0];
led_green        = [0.0, 1.0, 0.2];
led_red          = [1.0, 0.0, 0.0];
cable_col        = [0.0, 0.0, 0.0];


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
                linear_extrude(height=1)
                    text(
                        txt,
                        size=size,
                        halign="center",
                        valign="center"
                    );
}

module screw(pos, r=3) {
    translate(pos)
        rotate([90,0,0])
            color([0.12,0.12,0.12])
                cylinder(h=5, r=r);
}

module led(pos, col=led_green, r=4) {
    translate(pos)
        rotate([90,0,0])
            color(col)
                cylinder(h=5, r=r);
}


// ============================================================
// IEC C19 Outlet
// simplified front shape
// ============================================================

module c19_outlet(pos=[0,0,0], label="C19") {
    translate(pos) {
        // outer socket plate
        box([46, 8, 38], [0,0,0], socket_col);

        // inner opening
        box([34, 3, 26], [6,-3,6], socket_inner_col);

        // three slot marks
        box([5, 2, 14], [14,-5,12], socket_col);
        box([5, 2, 14], [23,-5,12], socket_col);
        box([5, 2, 14], [32,-5,12], socket_col);

        front_text(label, [23, -8, -8], 5, "white");
    }
}


// ============================================================
// IEC C20 Inlet
// simplified inlet connector
// Reference: https://benl.rs-online.com/web/p/iec-connectors/1739826?cm_mmc=BE-PLA-DS3A-_-google-_-CSS_BENL_NL_Pmax_0526-_--_-1739826&matchtype=&&gclsrc=aw.ds&gad_source=1&gad_campaignid=23879095608&gbraid=0AAAAADkeWNMZPGZ4PwFGtQNJRfW9qI2ZM
// ============================================================

module c20_inlet(pos=[0,0,0], label="C20 IN") {
    translate(pos) {
        box([56, 12, 44], [0,0,0], [0.01,0.01,0.01]);

        box([42, 4, 30], [7,-4,7], [0.75,0.75,0.68]);

        // pins
        box([4, 4, 15], [17,-8,14], metal_col);
        box([4, 4, 15], [27,-8,14], metal_col);
        box([4, 4, 15], [37,-8,14], metal_col);

        front_text(label, [28, -12, -10], 5, "white");
    }
}


// ============================================================
// Rack ears
// ============================================================

module rack_ear_left(pos=[0,0,0], h=482) {
    translate(pos) {
        box([35, 8, h], [0,0,0], metal_col);

        screw([17,-5,40], 4);
        screw([17,-5,h-40], 4);
    }
}

module rack_ear_right(pos=[0,0,0], h=482) {
    translate(pos) {
        box([35, 8, h], [0,0,0], metal_col);

        screw([17,-5,40], 4);
        screw([17,-5,h-40], 4);
    }
}


// ============================================================
// Horizontal rack PDU
// 19-inch 1U style
// Approx: 482.6 mm wide, 44 mm high, 90 mm deep
// ============================================================

module rack_pdu_1u(
    outlets=8,
    label="MR-PDU-RACK-01",
    width=482,
    height=44,
    depth=90
) {
    // body
    box([width, depth, height], [0,0,0], pdu_body_col);

    // front face
    box([width, 8, height], [0,-8,0], pdu_face_col);

    // rack ears
    rack_ear_left([-35,-8,-5], h=height+10);        // Hang ear left
    rack_ear_right([width,-8,-5], h=height+10);     // Hang ear right

    // breaker / status area
    box([55, 8, 28], [18,-16,8], [0.03,0.03,0.03]); // Box
    led([35,-20,29], led_green, 3);                 // The LED Display
    front_text("ON", [52,-20,29], 5, "white");      // On text in white

    // outlets across front
    usable_w = width - 120;       // Usable width
    spacing = usable_w / outlets; // Spacing = useable width / outlets

    for (i=[0:outlets-1]) {
        x = 90 + i * spacing + spacing/2 - 23;
        c19_outlet([x, -17, 3], "C19");
    }

    // input cable gland at right side/back
    translate([width - 45, depth, height/2])
        rotate([90,0,0])
            color(cable_col)
                cylinder(h=70, r=13);

    // cable
    translate([width - 45, depth + 50, height/2])
        rotate([90,0,0])
            color(cable_col)
                cylinder(h=200, r=8);

    front_text(label, [width/2, -18, height + 13], 8, "white");
}


// ============================================================
// Vertical wall/rack PDU
// Good for side of rack or wall-mounted container layout
// ============================================================

module vertical_pdu(
    outlets=12,
    label="MR-PDU-VERT-01",
    width=90,
    height=1500,
    depth=120
) {
    // body
    box([width, depth, height], [0,0,0], pdu_body_col);

    // front face
    box([width, 8, height], [0,-8,0], pdu_face_col);

    // top/bottom mounting brackets
    box([width+40, 8, 40], [-20,-12,height-40], metal_col);
    box([width+40, 8, 40], [-20,-12,0], metal_col);

    screw([width/2, -18, height-20], 5);
    screw([width/2, -18, 20], 5);

    // display / breaker area
    box([60, 8, 85], [15,-16,height-130], [0.03,0.03,0.03]);
    led([30,-20,height-80], led_green, 4);
    led([52,-20,height-80], led_red, 4);
    front_text("METER", [45,-20,height-110], 5, "white");

    // outlets vertically
    usable_h = height - 260;
    spacing = usable_h / outlets;

    for (i=[0:outlets-1]) {
        z = 100 + i * spacing;
        c19_outlet([22,-17,z], "C19");
    }

    // bottom input cable
    translate([width/2, depth, 50])
        rotate([90,0,0])
            color(cable_col)
                cylinder(h=80, r=15);

    translate([width/2, depth + 70, 50])
        rotate([90,0,0])
            color(cable_col)
                cylinder(h=220, r=9);

    front_text(label, [width/2, -20, height + 60], 12, "white");
}


// ============================================================
// Wall-mounted industrial PDU box
// Larger box with multiple C19 outlets and C20/CEE input area
// ============================================================

module wall_pdu_box(
    rows=2,
    cols=4,
    label="MR-WALL-PDU-01",
    width=420,
    height=320,
    depth=160
) {
    // body
    box([width, depth, height], [0,0,0], pdu_body_col);

    // front face
    box([width, 10, height], [0,-10,0], pdu_face_col);

    // mounting tabs
    box([50, 8, 70], [-50,-6,height-90], metal_col);
    box([50, 8, 70], [width,-6,height-90], metal_col);
    box([50, 8, 70], [-50,-6,20], metal_col);
    box([50, 8, 70], [width,-6,20], metal_col);

    screw([-25,-12,height-55], 5);
    screw([width+25,-12,height-55], 5);
    screw([-25,-12,55], 5);
    screw([width+25,-12,55], 5);

    // meter area
    box([90, 8, 70], [20,-20,height-100], [0.02,0.02,0.02]);
    box([65, 3, 25], [32,-23,height-72], [0.0,0.75,1.0]);
    front_text("kW", [65,-26,height-84], 5, "black");

    // outlets grid
    start_x = 130;
    start_z = 70;
    gap_x = 70;
    gap_z = 90;

    for (r=[0:rows-1]) {
        for (c=[0:cols-1]) {
            c19_outlet(
                [start_x + c*gap_x, -20, start_z + r*gap_z],
                "C19"
            );
        }
    }

    // C20 inlet on right side
    c20_inlet([width-80, -22, height-85], "C20 IN");

    // bottom gland
    translate([width/2, depth, 35])
        rotate([90,0,0])
            color(cable_col)
                cylinder(h=90, r=18);

    front_text(label, [width/2, -26, height + 35], 12, "white");
}


// ============================================================
// Demo scene
// Comment this out when using as a library
// ============================================================

module demo_pdu_models() {
    rack_pdu_1u(outlets=8, label="RACK PDU - 8x C19");

    translate([0, 260, 0])
        wall_pdu_box(rows=2, cols=4, label="WALL PDU - 8x C19 + C20");

    translate([600, 0, 0])
        vertical_pdu(outlets=12, label="VERTICAL PDU - 12x C19");
}

demo_pdu_models();