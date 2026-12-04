
/*
========================================================
       ZD RASPBERRY PI 5 ENCLOSURE
       ZACCY DREAMER EDITION
       Two-Part Parametric OpenSCAD Design
       Units: Millimetres (mm)
========================================================

BOARD: Raspberry Pi 5 Model B

FEATURES:
- Rounded enclosure using hull()
- Four PCB mounting pillars
- Four M3 lid fastening posts
- Removable locating lip
- USB and Ethernet access
- USB-C and dual micro-HDMI access
- GPIO access
- 48 cooling ventilation slots
- Raised ZD logo
- Raised ZACCY DREAMER branding
- Separate bottom and top components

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
pcb_width = 56;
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

// Outer dimensions
case_length = 93;
case_width = 64;

// Internal dimensions
inner_length = case_length - 2*wall;
inner_width = case_width - 2*wall;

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

// Ventilation dimensions
vent_width = 1.5;
vent_length = 5;
vent_spacing = 5.5;
vent_count = 12;

// Logo dimensions
logo_height = 0.8;
logo_size = 15;
brand_size = 3.4;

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

// Lid fastening positions
lid_holes = [
    [7, 7],
    [case_length-7, 7],
    [7, case_width-7],
    [case_length-7, case_width-7]
];

// Four rows of ventilation slots
vent_rows = [8, 17, 46, 53];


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

    // USB-C power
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

    // Dual micro-HDMI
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
// 9. MODULE: EXPANDED VENTILATION
// ======================================================

// 12 slots in each of 4 rows = 48 slots

module ventilation_slots() {

    for (y = vent_rows) {

        for (i = [0:vent_count-1]) {

            translate([
                13+i*vent_spacing,
                y,
                -0.5
            ])
                cube([
                    vent_width,
                    vent_length,
                    lid_t+1
                ]);
        }
    }
}


// ======================================================
// 10. MODULE: ZD BRANDING
// ======================================================

// Raised ZD lettering and maker identity

module zd_logo() {

    // Main ZD logo
    translate([
        case_length/2,
        35,
        lid_t
    ])
        linear_extrude(height=logo_height)
            text(
                "ZD",
                size=logo_size,
                font="Liberation Sans:style=Bold",
                halign="center",
                valign="center"
            );

    // Maker name
    translate([
        case_length/2,
        23.5,
        lid_t
    ])
        linear_extrude(height=logo_height)
            text(
                "ZACCY DREAMER",
                size=brand_size,
                font="Liberation Sans:style=Bold",
                halign="center",
                valign="center",
                spacing=1
            );
}


// ======================================================
// 11. MODULE: BOTTOM ENCLOSURE
// ======================================================

module bottom_case() {

    difference() {

        // Outer enclosure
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

        // Connector openings
        usb_ethernet_cutout();

        power_hdmi_cutouts();

        gpio_cutout();
    }

    // PCB mounting pillars
    pcb_posts();

    // Lid screw posts
    lid_posts();
}


// ======================================================
// 12. MODULE: LOCATING LIP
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
// 13. MODULE: TOP LID
// ======================================================

module top_lid() {

    difference() {

        union() {

            // Main lid
            rounded_box(
                case_length,
                case_width,
                lid_t,
                corner_r
            );

            // Locating lip
            locating_lip();

            // Raised ZD branding
            zd_logo();
        }

        // M3 screw clearance holes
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

        // Expanded cooling ventilation
        ventilation_slots();

        // GPIO opening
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
// 14. FINAL MODEL DISPLAY
// ======================================================

// Bottom enclosure
if (show_part == "base") {

    color("silver")
        bottom_case();
}

// Top lid
if (show_part == "lid") {

    color("orange")
        top_lid();
}

// Complete separated assembly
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

// ======================================================
// END OF ZD RASPBERRY PI 5 DESIGN
// ZACCY DREAMER
// ======================================================
