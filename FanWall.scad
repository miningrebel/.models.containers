// ============================================================
// Mining Rebel - Exhaust Fan Wall Module
// Large fans, guards, shutters, rain hood, service frame
// OpenSCAD component library
// Units: millimeters
// ============================================================

$fn = 64;

// ============================================================
// GLOBAL VISUAL SCALE
// ============================================================
// Keep 1 for real modeling.
// Use 2, 3, or 5 if you want a bigger preview.

VIEW_SCALE = 1;


// ============================================================
// Main fan wall dimensions
// ============================================================

wall_w = 2352 * VIEW_SCALE;     // container internal width
wall_h = 2400 * VIEW_SCALE;     // usable fan wall height
wall_t = 120  * VIEW_SCALE;     // wall/service frame depth

fan_size = 600 * VIEW_SCALE;    // square fan module
fan_depth = 180 * VIEW_SCALE;

frame_t = 60 * VIEW_SCALE;
guard_depth = 35 * VIEW_SCALE;
shutter_depth = 80 * VIEW_SCALE;

rain_hood_depth = 450 * VIEW_SCALE;
rain_hood_h = 280 * VIEW_SCALE;


// ============================================================
// Colors
// ============================================================

steel_col       = [0.28, 0.28, 0.28];
steel_dark      = [0.12, 0.12, 0.12];
steel_light     = [0.55, 0.55, 0.55];

fan_body_col    = [0.06, 0.06, 0.07];
fan_blade_col   = [0.03, 0.03, 0.035];
fan_hub_col     = [0.35, 0.35, 0.35];

mesh_col        = [0.12, 0.12, 0.12];
shutter_col     = [0.64, 0.64, 0.60];
hood_col        = [0.42, 0.42, 0.40];

hot_air_col     = [1.00, 0.18, 0.00];
bolt_col        = [0.04, 0.04, 0.04];


// ============================================================
// Helpers
// ============================================================

module box(size, pos=[0,0,0], col=[1,1,1], alpha=1) {
    translate(pos)
        color(col, alpha)
            cube(size);
}

module front_text(txt, pos, size=25, col="black") {
    translate(pos)
        rotate([90,0,0])
            color(col)
                linear_extrude(height=2 * VIEW_SCALE)
                    text(
                        txt,
                        size=size * VIEW_SCALE,
                        halign="center",
                        valign="center"
                    );
}

module top_text(txt, pos, size=35, col="black") {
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

module bolt(pos, r=9) {
    translate(pos)
        rotate([90,0,0])
            color(bolt_col)
                cylinder(h=10 * VIEW_SCALE, r=r * VIEW_SCALE);
}

module arrow_y(pos=[0,0,0], len=500, r=22, col=hot_air_col) {
    color(col, 0.65) {
        translate(pos)
            rotate([90,0,0])
                cylinder(h=len * VIEW_SCALE, r=r * VIEW_SCALE);

        translate([pos[0], pos[1] - len * VIEW_SCALE, pos[2]])
            rotate([90,0,0])
                cylinder(
                    h=120 * VIEW_SCALE,
                    r1=r * 3 * VIEW_SCALE,
                    r2=0
                );
    }
}


// ============================================================
// Service frame / fan wall frame
// ============================================================

module service_frame(
    width=wall_w,
    height=wall_h,
    depth=wall_t,
    label="EXHAUST SERVICE FRAME"
) {
    // outer frame
    box([width, frame_t, height], [0,0,0], steel_col);
    box([width, frame_t, frame_t], [0,-depth,0], steel_dark);
    box([width, frame_t, frame_t], [0,-depth,height-frame_t], steel_dark);
    box([frame_t, frame_t, height], [0,-depth,0], steel_dark);
    box([frame_t, frame_t, height], [width-frame_t,-depth,0], steel_dark);

    // vertical center supports
    for (x=[width/2 - frame_t/2]) {
        box([frame_t, frame_t, height], [x,-depth,0], steel_dark);
    }

    // horizontal center support
    box([width, frame_t, frame_t], [0,-depth,height/2-frame_t/2], steel_dark);

    // bolted perimeter
    for (x=[120*VIEW_SCALE:220*VIEW_SCALE:width-120*VIEW_SCALE]) {
        bolt([x, -depth - 8*VIEW_SCALE, 35*VIEW_SCALE], 7);
        bolt([x, -depth - 8*VIEW_SCALE, height-35*VIEW_SCALE], 7);
    }

    for (z=[150*VIEW_SCALE:220*VIEW_SCALE:height-150*VIEW_SCALE]) {
        bolt([35*VIEW_SCALE, -depth - 8*VIEW_SCALE, z], 7);
        bolt([width-35*VIEW_SCALE, -depth - 8*VIEW_SCALE, z], 7);
    }

    top_text(label, [width/2, -depth/2, height + 140*VIEW_SCALE], 38, "black");
}


// ============================================================
// Fan blade
// ============================================================

module fan_blade(radius=230, blade_w=85) {
    // simplified blade
    hull() {
        translate([0,0,0])
            cylinder(h=8 * VIEW_SCALE, r=22 * VIEW_SCALE);

        translate([radius * VIEW_SCALE, 0, 0])
            scale([1.4,0.45,1])
                cylinder(h=8 * VIEW_SCALE, r=blade_w * VIEW_SCALE);
    }
}


// ============================================================
// Circular fan unit inside square housing
// Coordinate: X width, Y depth, Z height
// Front side is negative Y.
// ============================================================

module large_axial_fan(
    size=fan_size,
    depth=fan_depth,
    label="FAN"
) {
    // square fan housing
    box([size, depth, size], [0,0,0], fan_body_col);

    // front circular ring
    translate([size/2, -8*VIEW_SCALE, size/2])
        rotate([90,0,0])
            color(steel_light)
                cylinder(h=18*VIEW_SCALE, r=size*0.44);

    translate([size/2, -20*VIEW_SCALE, size/2])
        rotate([90,0,0])
            color(fan_body_col)
                cylinder(h=22*VIEW_SCALE, r=size*0.37);

    // fan blades, placed on front plane
    translate([size/2, -32*VIEW_SCALE, size/2])
        rotate([90,0,0]) {
            for (a=[0:60:300]) {
                rotate([0,0,a])
                    color(fan_blade_col)
                        fan_blade(radius=size*0.30/VIEW_SCALE, blade_w=38);
            }

            color(fan_hub_col)
                cylinder(h=20*VIEW_SCALE, r=size*0.09);
        }

    // rear motor cylinder
    translate([size/2, depth - 30*VIEW_SCALE, size/2])
        rotate([90,0,0])
            color([0.18,0.18,0.18])
                cylinder(h=130*VIEW_SCALE, r=size*0.13);

    // housing bolts
    bolt([40*VIEW_SCALE, -12*VIEW_SCALE, 40*VIEW_SCALE], 7);
    bolt([size-40*VIEW_SCALE, -12*VIEW_SCALE, 40*VIEW_SCALE], 7);
    bolt([40*VIEW_SCALE, -12*VIEW_SCALE, size-40*VIEW_SCALE], 7);
    bolt([size-40*VIEW_SCALE, -12*VIEW_SCALE, size-40*VIEW_SCALE], 7);

    front_text(label, [size/2, -50*VIEW_SCALE, size + 45*VIEW_SCALE], 22, "black");
}


// ============================================================
// Front mesh guard
// ============================================================

module mesh_guard(
    size=fan_size,
    depth=guard_depth,
    label="GUARD"
) {
    // outer square guard frame
    box([size, depth, size], [0,0,0], mesh_col, 0.25);

    // circular rings
    for (r=[110:70:280]) {
        translate([size/2, -10*VIEW_SCALE, size/2])
            rotate([90,0,0])
                color(mesh_col)
                    difference() {
                        cylinder(h=8*VIEW_SCALE, r=r*VIEW_SCALE);
                        translate([0,0,-1])
                            cylinder(h=10*VIEW_SCALE, r=(r-8)*VIEW_SCALE);
                    }
    }

    // radial spokes
    for (a=[0:30:330]) {
        translate([size/2, -12*VIEW_SCALE, size/2])
            rotate([0,a,0])
                box(
                    [8*VIEW_SCALE, 8*VIEW_SCALE, size*0.82],
                    [-4*VIEW_SCALE, -4*VIEW_SCALE, -size*0.41],
                    mesh_col
                );
    }

    // square perimeter frame
    box([size, 20*VIEW_SCALE, 24*VIEW_SCALE], [0,-20*VIEW_SCALE,0], mesh_col);
    box([size, 20*VIEW_SCALE, 24*VIEW_SCALE], [0,-20*VIEW_SCALE,size-24*VIEW_SCALE], mesh_col);
    box([24*VIEW_SCALE, 20*VIEW_SCALE, size], [0,-20*VIEW_SCALE,0], mesh_col);
    box([24*VIEW_SCALE, 20*VIEW_SCALE, size], [size-24*VIEW_SCALE,-20*VIEW_SCALE,0], mesh_col);

    front_text(label, [size/2, -45*VIEW_SCALE, -35*VIEW_SCALE], 18, "black");
}


// ============================================================
// Gravity shutter / backdraft damper
// Mounted outside/rear side of fan
// ============================================================

module gravity_shutter(
    size=fan_size,
    depth=shutter_depth,
    blades=6,
    open_angle=18,
    label="GRAVITY SHUTTER"
) {
    // frame
    box([size, depth, size], [0,0,0], shutter_col, 0.28);

    box([size, 35*VIEW_SCALE, 35*VIEW_SCALE], [0,0,0], shutter_col);
    box([size, 35*VIEW_SCALE, 35*VIEW_SCALE], [0,0,size-35*VIEW_SCALE], shutter_col);
    box([35*VIEW_SCALE, 35*VIEW_SCALE, size], [0,0,0], shutter_col);
    box([35*VIEW_SCALE, 35*VIEW_SCALE, size], [size-35*VIEW_SCALE,0,0], shutter_col);

    // horizontal shutter blades
    blade_h = (size - 100*VIEW_SCALE) / blades;

    for (i=[0:blades-1]) {
        z = 55*VIEW_SCALE + i * blade_h;

        translate([45*VIEW_SCALE, -20*VIEW_SCALE, z])
            rotate([open_angle,0,0])
                color(shutter_col)
                    cube([
                        size - 90*VIEW_SCALE,
                        22*VIEW_SCALE,
                        blade_h * 0.72
                    ]);
    }

    front_text(label, [size/2, -55*VIEW_SCALE, size + 35*VIEW_SCALE], 18, "black");
}


// ============================================================
// Rain hood
// Goes outside of fan wall to protect shutters/fans
// ============================================================

module rain_hood(
    width=fan_size,
    height=fan_size,
    depth=rain_hood_depth,
    hood_h=rain_hood_h,
    label="RAIN HOOD"
) {
    // top sloped cover approximated with rotated box
    translate([0, -depth*0.55, height + 60*VIEW_SCALE])
        rotate([12,0,0])
            box(
                [width, depth, 35*VIEW_SCALE],
                [0,0,0],
                hood_col
            );

    // side cheeks
    box(
        [35*VIEW_SCALE, depth, hood_h],
        [0, -depth, height - hood_h + 80*VIEW_SCALE],
        hood_col
    );

    box(
        [35*VIEW_SCALE, depth, hood_h],
        [width-35*VIEW_SCALE, -depth, height - hood_h + 80*VIEW_SCALE],
        hood_col
    );

    // front lip/drip edge
    box(
        [width, 45*VIEW_SCALE, 55*VIEW_SCALE],
        [0, -depth, height + 20*VIEW_SCALE],
        hood_col
    );

    // rear mounting flange
    box(
        [width, 35*VIEW_SCALE, height],
        [0, -35*VIEW_SCALE, 0],
        hood_col,
        0.15
    );

    front_text(label, [width/2, -depth - 50*VIEW_SCALE, height + 120*VIEW_SCALE], 18, "black");
}


// ============================================================
// Complete fan module:
// guard -> fan -> shutter -> rain hood
// Negative Y = outside/hot exhaust side
// Positive Y = container inside side
// ============================================================

module exhaust_fan_module(
    size=fan_size,
    label="MR-FAN-600"
) {
    // front guard on inside/service side
    translate([0, -guard_depth - 10*VIEW_SCALE, 0])
        mesh_guard(size=size, label="INSIDE GUARD");

    // fan body
    translate([0, 0, 0])
        large_axial_fan(size=size, label=label);

    // outside shutter
    translate([0, -shutter_depth - 95*VIEW_SCALE, 0])
        gravity_shutter(size=size, label="BACKDRAFT SHUTTER");

    // rain hood outside
    translate([0, -shutter_depth - rain_hood_depth - 170*VIEW_SCALE, 0])
        rain_hood(width=size, height=size, label="RAIN HOOD");

    // hot airflow arrow out
    arrow_y(
        [size/2, -shutter_depth - 250*VIEW_SCALE, size/2],
        len=650,
        r=25,
        col=hot_air_col
    );
}


// ============================================================
// Four-fan wall arrangement for 40ft mining container
// 2 x 2 layout using 600mm fans
// ============================================================

module four_fan_wall_600(
    label="MR-EXHAUST-WALL-4x600"
) {
    service_frame(
        width=wall_w,
        height=wall_h,
        depth=wall_t,
        label=label
    );

    // positions
    gap_x = 220 * VIEW_SCALE;
    gap_z = 250 * VIEW_SCALE;

    x1 = 250 * VIEW_SCALE;
    x2 = wall_w - 250 * VIEW_SCALE - fan_size;

    z1 = 350 * VIEW_SCALE;
    z2 = z1 + fan_size + gap_z;

    translate([x1, -wall_t - 20*VIEW_SCALE, z1])
        exhaust_fan_module(size=fan_size, label="FAN 01");

    translate([x2, -wall_t - 20*VIEW_SCALE, z1])
        exhaust_fan_module(size=fan_size, label="FAN 02");

    translate([x1, -wall_t - 20*VIEW_SCALE, z2])
        exhaust_fan_module(size=fan_size, label="FAN 03");

    translate([x2, -wall_t - 20*VIEW_SCALE, z2])
        exhaust_fan_module(size=fan_size, label="FAN 04");

    // center maintenance walkway/grille visual
    box(
        [wall_w - 200*VIEW_SCALE, 25*VIEW_SCALE, 80*VIEW_SCALE],
        [100*VIEW_SCALE, -wall_t - 40*VIEW_SCALE, 80*VIEW_SCALE],
        steel_light
    );

    front_text(
        "HOT AIR EXHAUST SIDE",
        [wall_w/2, -wall_t - 1200*VIEW_SCALE, wall_h + 80*VIEW_SCALE],
        35,
        "red"
    );
}


// ============================================================
// Six-fan wall arrangement
// 3 x 2 layout, smaller spacing
// Useful when you want more distributed airflow
// ============================================================

module six_fan_wall_600(
    label="MR-EXHAUST-WALL-6x600"
) {
    service_frame(
        width=wall_w,
        height=wall_h + 350*VIEW_SCALE,
        depth=wall_t,
        label=label
    );

    x_gap = 140 * VIEW_SCALE;
    z_gap = 160 * VIEW_SCALE;

    total_fan_w = fan_size*3 + x_gap*2;
    x0 = (wall_w - total_fan_w)/2;

    z1 = 320 * VIEW_SCALE;
    z2 = z1 + fan_size + z_gap;

    for (row=[0:1]) {
        for (col=[0:2]) {
            x = x0 + col * (fan_size + x_gap);
            z = row == 0 ? z1 : z2;

            translate([x, -wall_t - 20*VIEW_SCALE, z])
                exhaust_fan_module(
                    size=fan_size,
                    label=str("FAN ", row*3 + col + 1)
                );
        }
    }

    front_text(
        "HIGH AIRFLOW EXHAUST WALL",
        [wall_w/2, -wall_t - 1200*VIEW_SCALE, wall_h + 360*VIEW_SCALE],
        35,
        "red"
    );
}


// ============================================================
// Single serviceable fan cassette
// Useful for designing replaceable fan modules
// ============================================================

module fan_service_cassette(
    size=fan_size,
    label="SERVICEABLE FAN CASSETTE"
) {
    cassette_t = 80 * VIEW_SCALE;

    // cassette frame
    box([size + 160*VIEW_SCALE, cassette_t, size + 160*VIEW_SCALE], [-80*VIEW_SCALE,0,-80*VIEW_SCALE], steel_dark, 0.25);

    // frame edges
    box([size + 160*VIEW_SCALE, cassette_t, 45*VIEW_SCALE], [-80*VIEW_SCALE,0,-80*VIEW_SCALE], steel_dark);
    box([size + 160*VIEW_SCALE, cassette_t, 45*VIEW_SCALE], [-80*VIEW_SCALE,0,size + 35*VIEW_SCALE], steel_dark);
    box([45*VIEW_SCALE, cassette_t, size + 160*VIEW_SCALE], [-80*VIEW_SCALE,0,-80*VIEW_SCALE], steel_dark);
    box([45*VIEW_SCALE, cassette_t, size + 160*VIEW_SCALE], [size + 35*VIEW_SCALE,0,-80*VIEW_SCALE], steel_dark);

    // pull handles
    box([120*VIEW_SCALE, 28*VIEW_SCALE, 28*VIEW_SCALE], [size/2 - 60*VIEW_SCALE, -55*VIEW_SCALE, size + 80*VIEW_SCALE], steel_light);
    box([120*VIEW_SCALE, 28*VIEW_SCALE, 28*VIEW_SCALE], [size/2 - 60*VIEW_SCALE, -55*VIEW_SCALE, -100*VIEW_SCALE], steel_light);

    translate([0, -fan_depth/2, 0])
        exhaust_fan_module(size=size, label="CASSETTE FAN");

    front_text(label, [size/2, -900*VIEW_SCALE, size + 180*VIEW_SCALE], 22, "black");
}


// ============================================================
// Demo scene
// Comment this out when using as a library
// ============================================================

module demo_exhaust_fan_wall() {
    // Main 4-fan wall
    four_fan_wall_600();

    // Separate service cassette example to the right
    translate([wall_w + 900*VIEW_SCALE, -100*VIEW_SCALE, 600*VIEW_SCALE])
        fan_service_cassette(size=fan_size, label="REPLACEABLE FAN CASSETTE");

    top_text(
        "MINING REBEL - EXHAUST FAN WALL SYSTEM",
        [wall_w/2, -700*VIEW_SCALE, wall_h + 360*VIEW_SCALE],
        42,
        "black"
    );
}


// ============================================================
// Render
// ============================================================

demo_exhaust_fan_wall();