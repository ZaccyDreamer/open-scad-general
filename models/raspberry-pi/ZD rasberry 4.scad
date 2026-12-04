
/*
  ==========================================
       ZD RASPBERRY PI 4 ENCLOSURE
       Custom 3D Printed Design
  ==========================================

  Board: Raspberry Pi 4 Model B
  Units: Millimetres

  Includes:
  - Rounded enclosure
  - Four PCB mounting pillars
  - USB and Ethernet access
  - USB-C and dual micro-HDMI access
  - GPIO access
  - Dense ventilation slots
  - Raised ZD logo
  - Removable lid
*/

$fn = 60;

// ==========================================
// 1. MAIN PARAMETERS
// ==========================================

case_length = 93;
case_width  = 64;
case_height = 27;

wall = 3;
floor = 3;

corner_radius = 3;

board_length = 85;
board_width = 56;

board_x = 4;
board_y = 4;
board_z = 9;

// ==========================================
// 2. MOUNTING HOLES
// ==========================================

hole_diameter = 2.7;
post_diameter = 7;
post_height = 6;

// Official PCB hole coordinates
hole_x = [board_x + 3.5, board_x + 61.5];
hole_y = [board_y + 3.5, board_y + 52.5];

// ==========================================
// 3. ROUNDED RECTANGLE
// ==========================================

module rounded_body(l, w, h, r) {

    hull() {
        for (x = [r, l-r])
            for (y = [r, w-r])
                translate([x, y, 0])
                    cylinder(h=h, r=r);
    }
}

// ==========================================
// 4. BOTTOM ENCLOSURE
// ==========================================

module bottom_case() {

    difference() {
        // Outer enclosure
        rounded_body(
            case_length,
            case_width,
            case_height,
            corner_radius
        );

        // Hollow interior
        translate([wall, wall, floor])
            cube([
                case_length - 2*wall,
                case_width - 2*wall,
                case_height
            ]);

        // ----------------------------------
        // LONG EDGE: USB-C POWER
        // ----------------------------------

        translate([board_x + 11.2 - 5, -1, 10])
            cube([10, wall+2, 6]);

        // ----------------------------------
        // LONG EDGE: TWO MICRO-HDMI
        // ----------------------------------

        for (x = [26, 39.5])
            translate([
                board_x + x - 4.5,
                -1,
                10
            ])
                cube([9, wall+2, 5]);

        // ----------------------------------
        // SHORT EDGE: FOUR USB TYPE-A
        // Combined access opening
        // ----------------------------------

        translate([
            case_length-wall-1,
            8,
            9
        ])
            cube([wall+2, 32, 15]);

        // ----------------------------------
        // SHORT EDGE: ETHERNET
        // ----------------------------------

        translate([
            case_length-wall-1,
            43,
            9
        ])
            cube([wall+2, 14, 14]);

    }

    // --------------------------------------
    // FOUR MOUNTING PILLARS
    // --------------------------------------

    for (x = hole_x)
        for (y = hole_y)
            translate([x, y, floor])
                difference() {

                    cylinder(
                        h=post_height,
                        d=post_diameter
                    );

                    translate([0,0,-0.1])
                        cylinder(
                            h=post_height+0.2,
                            d=hole_diameter
                        );
                }
}

// ==========================================
// 5. TOP COVER PARAMETERS
// ==========================================

lid_thickness = 2.5;

lip_height = 2;
lip_thickness = 1.2;
lid_clearance = 0.5;

// ==========================================
// 6. VENTILATION SLOTS
// ==========================================

module ventilation_slots() {

    // Left and right groups of parallel slots

    for (x = [9:4:85]) {

        if (x < 37 || x > 56) {

            // Front ventilation group
            translate([x, 20, -1])
                cube([1.5, 9, lid_thickness+2]);

            // Rear ventilation group
            translate([x, 38, -1])
                cube([1.5, 9, lid_thickness+2]);
        }
    }
}

// ==========================================
// 7. GPIO ACCESS
// ==========================================

module gpio_opening() {

    translate([
        board_x + 2,
        board_y + 1.5,
        -1
    ])
        cube([62, 10, lid_thickness+2]);
}

// ==========================================
// 8. ZD BRANDING
// ==========================================

module zd_logo() {

    translate([
        case_length/2,
        case_width/2,
        lid_thickness
    ])
        linear_extrude(height=0.8)
            text(
                "ZD",
                size=15,
                font="Liberation Sans:style=Bold",
                halign="center",
                valign="center"
            );
}

// ==========================================
// 9. REMOVABLE TOP COVER
// ==========================================

module top_cover() {

    union() {

        difference() {

            union() {

                // Main lid
                cube([
                    case_length,
                    case_width,
                    lid_thickness
                ]);

                // Inner locating lip
                translate([
                    wall + lid_clearance,
                    wall + lid_clearance,
                    -lip_height
                ])
                    difference() {

                        cube([
                            case_length - 2*(wall+lid_clearance),
                            case_width - 2*(wall+lid_clearance),
                            lip_height
                        ]);

                        translate([
                            lip_thickness,
                            lip_thickness,
                            -0.1
                        ])
                            cube([
                                case_length - 2*(wall+lid_clearance+lip_thickness),
                                case_width - 2*(wall+lid_clearance+lip_thickness),
                                lip_height+0.2
                            ]);
                    }
            }

            // Ventilation openings
            ventilation_slots();

            // GPIO access
            gpio_opening();
        }

        // Raised ZD logo
        zd_logo();
    }
}

// ==========================================
// 10. DISPLAY BOTH PARTS
// ==========================================

// Bottom enclosure
bottom_case();

// Top cover displayed separately
translate([0, 0, case_height + 5])
    top_cover();
