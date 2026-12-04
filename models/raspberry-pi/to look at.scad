
/*
========================================================
       ZD RASPBERRY PI 5 ENCLOSURE
       Two-Part Parametric OpenSCAD Design
       Units: Millimetres (mm)
========================================================

BOARD: Raspberry Pi 5 Model B
DESIGN: Bottom case + Removable top lid

FEATURES:
- Rounded enclosure using hull()
- Four Raspberry Pi PCB mounting pillars
- Four M3 lid fastening posts
- M3 lid screw clearance holes
- Removable locating lip
- USB and Ethernet access
- USB-C and dual micro-HDMI access
- GPIO access
- Cooling ventilation slots
- Parametric dimensions
- Separate exportable components

IMPORTANT:
Connector cut-outs are initial design approximations.
Test against the physical board before printing.
========================================================
*/

// ======================================================
// 1. PARAMETERS
// ======================================================

$fn = 48;

// Select: "both", "base", or "lid"
show_part = "both";

// Raspberry Pi 5 PCB dimensions
pcb_length = 85;
pcb_width  = 56;
pcb_thickness = 1.6;

// Mounting holes
pcb_hole_d = 2.7;
pcb_hole_x = 3.5;
pcb_hole_y = 3.5;

// Enclosure dimensions
wall = 3;
floor_t = 3;
case_height = 20;

corner_r = 5;

// Enclosure outer dimensions
case_length = 93;
case_width  = 64;

// Internal dimensions
inner_length = case_length - 2*wall;
inner_width  = case_width - 2*wall;

// PCB positioning
pcb_x = (case_length - pcb_length)/2;
pcb_y = (case_width - pcb_width)/2;

// PCB standoffs
pcb_post_h = 5;
pcb_post_d = 6;
pcb_screw_d = 2.0;

// Lid dimensions
lid_t = 2.5;
lip_h = 3;
lip_wall = 1.5;

// Lid screws
lid_screw_d = 3.2;
lid_post_d = 7;
lid_post_h = 10;

// Ventilation
vent_length = 5;
vent_width = 1.5;
vent_spacing = 4;
vent_count = 11;

// Tolerance
clearance = 0.3;

// ======================================================
// 2. COORDINATES
// ======================================================

// PCB mounting hole coordinates
pcb_holes = [
    [pcb_x + pcb_hole_x, pcb_y + pcb_hole_y],
    [pcb_x + pcb_length - pcb_hole_x,
     pcb_y + pcb_hole_y],
    [pcb_x + pcb_hole_x,
     pcb_y + pcb_width - pcb_hole_y],
    [pcb_x + pcb_length - pcb_hole_x,
     pcb_y + pcb_width - pcb_hole_y]
];

// Four enclosure screw positions
lid_holes = [
    [7, 7],
    [case_length-7, 7],
    [7, case_width-7],
    [case_length-7, case_width-7]
];

// ======================================================
// 3. MODULE: ROUNDED RECTANGLE
// ======================================================

module rounded_box(length, width, height, radius) {

    hull() {
        for (x = [radius, length-radius])
            for (y = [radius, width-radius])
                translate([x,y,0])
                    cylinder(
                        h=height,
                        r=radius
                    );
    }
}

// ======================================================
// 4. MODULE: PCB MOUNTING POSTS
// ======================================================

module pcb_posts() {

    for (p = pcb_holes) {

        difference() {

            translate([p[0],p[1],floor_t])
                cylinder(
                    h=pcb_post_h,
                    d=pcb_post_d
                );

            translate([
                p[0],
                p[1],
                floor_t-0.1
            ])
                cylinder(
                    h=pcb_post_h+0.3,
                    d=pcb_screw_d
                );
        }
    }
}

// ======================================================
// 5. MODULE: LID FASTENING POSTS
// ======================================================

module lid_posts() {

    for (p = lid_holes) {

        difference() {

            translate([
                p[0],
                p[1],
                floor_t
            ])
                cylinder(
                    h=lid_post_h,
                    d=lid_post_d
                );

            translate([
                p[0],
                p[1],
                floor_t-0.1
            ])
                cylinder(
                    h=lid_post_h+0.3,
                    d=2.5
                );
        }
    }
}

// ======================================================
// 6. MODULE: USB AND ETHERNET OPENING
// ======================================================

module usb_ethernet_cutout() {

    // Right-hand connector access
    translate([
        case_length-wall-0.5,
        pcb_y+14,
        floor_t+6
    ])
        cube([
            wall+1,
            31,
            12
        ]);
}

// ======================================================
// 7. MODULE: POWER AND HDMI OPENINGS
// ======================================================

module power_hdmi_cutouts() {

    // USB-C power access
    translate([
        pcb_x+8,
        -0.5,
        floor_t+5
    ])
        cube([
            11,
            wall+1,
            8
        ]);

    // Two micro-HDMI ports
    for (x = [pcb_x+23, pcb_x+38]) {

        translate([
            x,
            -0.5,
            floor_t+5
        ])
            cube([
                10,
                wall+1,
                8
            ]);
    }
}

// ======================================================
// 8. MODULE: GPIO ACCESS
// ======================================================

module gpio_cutout() {

    // Opening along GPIO header edge
    translate([
        pcb_x+25,
        pcb_y+pcb_width-0.5,
        case_height-12
    ])
        cube([
            35,
            wall+1,
            12
        ]);
}

// ======================================================
// 9. MODULE: VENTILATION
// ======================================================

module ventilation_slots() {

    for (i = [0:vent_count-1]) {

        translate([
            24+i*vent_spacing,
            case_width/2-vent_length/2,
            -0.5
        ])
            cube([
                vent_width,
                vent_length,
                lid_t+1
            ]);
    }
}

// ======================================================
// 10. MODULE: BOTTOM ENCLOSURE
// ======================================================

module bottom_case() {

    difference() {

        // Outer rounded enclosure
        rounded_box(
            case_length,
            case_width,
            case_height,
            corner_r
        );

        // Internal cavity
        translate([
            wall,
            wall,
            floor_t
        ])
            rounded_box(
                inner_length,
                inner_width,
                case_height-floor_t+0.5,
                corner_r-wall
            );

        // USB and Ethernet
        usb_ethernet_cutout();

        // USB-C and HDMI
        power_hdmi_cutouts();

        // GPIO opening
        gpio_cutout();
    }

    // PCB mounting pillars
    pcb_posts();

    // Lid screw posts
    lid_posts();
}

// ======================================================
// 11. MODULE: LOCATING LIP
// ======================================================

module locating_lip() {

    difference() {

        translate([
            wall+clearance,
            wall+clearance,
            -lip_h
        ])
            rounded_box(
                inner_length-2*clearance,
                inner_width-2*clearance,
                lip_h,
                corner_r-wall-clearance
            );

        translate([
            wall+lip_wall+clearance,
            wall+lip_wall+clearance,
            -lip_h-0.1
        ])
            rounded_box(
                inner_length-2*(lip_wall+clearance),
                inner_width-2*(lip_wall+clearance),
                lip_h+0.2,
                corner_r-wall-lip_wall-clearance
            );
    }
}

// ======================================================
// 12. MODULE: TOP LID
// ======================================================

module top_lid() {

    difference() {

        union() {

            // Main lid plate
            rounded_box(
                case_length,
                case_width,
                lid_t,
                corner_r
            );

            // Locating lip
            locating_lip();
        }

        // M3 screw holes
        for (p = lid_holes) {

            translate([
                p[0],
                p[1],
                -lip_h-0.5
            ])
                cylinder(
                    h=lip_h+lid_t+1,
                    d=lid_screw_d
                );
        }

        // Cooling slots
        ventilation_slots();

        // GPIO access
        translate([
            pcb_x+25,
            pcb_y+pcb_width-0.5,
            -lip_h-0.1
        ])
            cube([
                35,
                wall+1,
                lip_h+lid_t+0.2
            ]);
    }
}

// ======================================================
// 13. FINAL MODEL DISPLAY
// ======================================================

// Bottom case
if (show_part == "base") {

    color("silver")
        bottom_case();
}

// Top lid
if (show_part == "lid") {

    color("orange")
        top_lid();
}

// Both parts, separated for inspection
if (show_part == "both") {

    color("silver")
        bottom_case();

    translate([
        0,
        0,
        case_height+8
    ])
        color("orange")
            top_lid();
}
