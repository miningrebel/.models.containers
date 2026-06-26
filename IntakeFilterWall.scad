// ============================================================
// Mining Rebel - Intake Filter Wall / Cool Air Plenum
// OpenSCAD component library
// Units: millimeters
// ============================================================

$fn = 48;

frame_col       = [0.30, 0.30, 0.30];
dark_frame_col  = [0.12, 0.12, 0.12];
filter_col      = [0.82, 0.86, 0.78];
filter_mesh_col = [0.36, 0.42, 0.36];
louver_col      = [0.18, 0.36, 0.62];
hood_col        = [0.42, 0.42, 0.39];
damper_col      = [0.56, 0.60, 0.58];
gasket_col      = [0.02, 0.02, 0.02];
bolt_col        = [0.04, 0.04, 0.04];
sensor_col      = [0.92, 0.92, 0.86];
cool_air_col    = [0.00, 0.45, 1.00];
warning_col     = [1.00, 0.82, 0.05];

module ifw_box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module ifw_label(txt, pos, size=40, col="black", rot=[0,0,0]) {
    translate(pos)
        rotate(rot)
            color(col)
                linear_extrude(height=2)
                    text(txt, size=size, halign="center", valign="center");
}

module ifw_front_label(txt, pos, size=28, col="black") {
    ifw_label(txt, pos, size, col, [90,0,0]);
}

module ifw_bolt(pos=[0,0,0], r=8, h=8) {
    translate(pos)
        rotate([90,0,0])
            color(bolt_col)
                cylinder(h=h, r=r);
}

module intake_air_arrow(pos=[0,0,0], len=700, r=24) {
    color(cool_air_col, 0.58) {
        translate(pos)
            rotate([-90,0,0])
                cylinder(h=len, r=r);

        translate([pos[0], pos[1] + len, pos[2]])
            rotate([-90,0,0])
                cylinder(h=130, r1=r * 3, r2=0);
    }
}

module filter_cassette(width=760, height=760, depth=90, label="MERV FILTER") {
    ifw_box([width, depth, height], [0,0,0], filter_col);

    // Rubber gasket and service frame.
    ifw_box([width, 12, 34], [0,-12,0], gasket_col);
    ifw_box([width, 12, 34], [0,-12,height - 34], gasket_col);
    ifw_box([34, 12, height], [0,-12,0], gasket_col);
    ifw_box([34, 12, height], [width - 34,-12,0], gasket_col);

    // Pleated filter media visual.
    for (x=[70:90:width - 90]) {
        translate([x, -18, height / 2])
            rotate([0,0,12])
                ifw_box([18, 14, height - 110], [-9,0,-(height - 110) / 2], filter_mesh_col);
    }

    // Pull handles.
    ifw_box([130, 24, 28], [width / 2 - 65, -42, height - 120], dark_frame_col);
    ifw_box([130, 24, 28], [width / 2 - 65, -42, 92], dark_frame_col);

    ifw_front_label(label, [width / 2, -54, height + 42], 24);
}

module exterior_louver_bank(width=760, height=760, depth=80, blade_count=8) {
    ifw_box([width, depth, height], [0,0,0], louver_col, 0.28);

    ifw_box([width, 24, 34], [0,-24,0], dark_frame_col);
    ifw_box([width, 24, 34], [0,-24,height - 34], dark_frame_col);
    ifw_box([34, 24, height], [0,-24,0], dark_frame_col);
    ifw_box([34, 24, height], [width - 34,-24,0], dark_frame_col);

    blade_gap = (height - 130) / blade_count;

    for (i=[0:blade_count - 1]) {
        z = 75 + i * blade_gap;

        translate([55, -62, z])
            rotate([-18,0,0])
                ifw_box([width - 110, 34, 44], [0,0,0], louver_col);
    }
}

module motorized_damper(width=760, height=760, depth=85, blades=7) {
    ifw_box([width, depth, height], [0,0,0], damper_col, 0.22);

    ifw_box([width, 28, 32], [0,0,0], dark_frame_col);
    ifw_box([width, 28, 32], [0,0,height - 32], dark_frame_col);
    ifw_box([32, 28, height], [0,0,0], dark_frame_col);
    ifw_box([32, 28, height], [width - 32,0,0], dark_frame_col);

    blade_gap = (height - 120) / blades;

    for (i=[0:blades - 1]) {
        z = 62 + i * blade_gap;

        translate([45, 22, z])
            rotate([14,0,0])
                ifw_box([width - 90, 24, 42], [0,0,0], damper_col);
    }

    // Actuator box and linkage.
    ifw_box([150, 110, 180], [width + 24, -8, height / 2 - 90], dark_frame_col);
    ifw_box([30, 28, height - 180], [width - 18, -18, 90], bolt_col);
    ifw_front_label("DAMPER\nACTUATOR", [width + 100, -126, height / 2], 20);
}

module rain_hood(width=760, height=760, depth=520) {
    // Top sloped hood.
    translate([0, -depth, height + 72])
        rotate([12,0,0])
            ifw_box([width, depth, 38], [0,0,0], hood_col);

    // Side cheeks and drip edge.
    ifw_box([38, depth, 300], [0, -depth, height - 230], hood_col);
    ifw_box([38, depth, 300], [width - 38, -depth, height - 230], hood_col);
    ifw_box([width, 48, 72], [0, -depth, height + 12], hood_col);

    ifw_front_label("RAIN HOOD", [width / 2, -depth - 58, height + 116], 24);
}

module pressure_sensor_pair(width=760, height=760) {
    ifw_box([120, 60, 150], [width - 155, -125, height - 190], sensor_col);
    ifw_box([80, 8, 54], [width - 135, -135, height - 145], [0.02,0.10,0.16]);

    translate([width - 115, -148, height - 105])
        rotate([90,0,0])
            color([0,1,0])
                cylinder(h=8, r=8);

    ifw_front_label("DP\nSENSOR", [width - 94, -152, height - 235], 18);
}

module filter_module(width=760, height=760, label="FILTER CASSETTE") {
    exterior_louver_bank(width=width, height=height);

    translate([0, 110, 0])
        filter_cassette(width=width, height=height, label=label);

    translate([0, 245, 0])
        motorized_damper(width=width, height=height);

    rain_hood(width=width, height=height);
    pressure_sensor_pair(width=width, height=height);

    // Bolt perimeter.
    for (x=[70:155:width - 70]) {
        ifw_bolt([x, -34, 30], 7, 9);
        ifw_bolt([x, -34, height - 30], 7, 9);
    }

    for (z=[100:155:height - 100]) {
        ifw_bolt([30, -34, z], 7, 9);
        ifw_bolt([width - 30, -34, z], 7, 9);
    }
}

module intake_service_platform(width=3600, depth=650) {
    ifw_box([width, depth, 45], [0,-depth - 85,-45], [0.36,0.36,0.34], 0.70);

    for (x=[0:450:width]) {
        ifw_box([34, depth, 32], [x,-depth - 85,0], dark_frame_col);
    }

    ifw_box([width, 55, 1100], [0,-depth - 140,0], dark_frame_col, 0.20);
    ifw_box([width, 45, 45], [0,-depth - 152,1050], warning_col);

    ifw_front_label(
        "FILTER SERVICE PLATFORM",
        [width / 2, -depth - 190, 1180],
        32
    );
}

module intake_filter_wall(
    modules=4,
    module_w=760,
    module_h=760,
    gap=90,
    label="FILTERED COOL AIR INTAKE WALL"
) {
    total_w = modules * module_w + (modules - 1) * gap;
    wall_h = module_h * 2 + gap + 260;

    // Main welded frame.
    ifw_box([total_w + 220, 120, wall_h], [-110,0,-120], frame_col, 0.32);

    ifw_box([total_w + 220, 72, 70], [-110,-72,-120], dark_frame_col);
    ifw_box([total_w + 220, 72, 70], [-110,-72,wall_h - 190], dark_frame_col);
    ifw_box([70, 72, wall_h], [-110,-72,-120], dark_frame_col);
    ifw_box([70, 72, wall_h], [total_w + 40,-72,-120], dark_frame_col);

    for (col=[0:modules - 1]) {
        x = col * (module_w + gap);

        translate([x, -120, 0])
            filter_module(
                width=module_w,
                height=module_h,
                label=str("FILTER ", col + 1, " LOWER")
            );

        translate([x, -120, module_h + gap])
            filter_module(
                width=module_w,
                height=module_h,
                label=str("FILTER ", col + 1, " UPPER")
            );
    }

    intake_service_platform(width=total_w);

    // Cool air entering the container.
    for (col=[0:modules - 1]) {
        x = col * (module_w + gap) + module_w / 2;

        intake_air_arrow([x, 530, 360], 800, 24);
        intake_air_arrow([x, 530, module_h + gap + 360], 800, 24);
    }

    ifw_label(
        label,
        [total_w / 2, -360, wall_h + 70],
        52
    );
}

// Demo:
// intake_filter_wall();
