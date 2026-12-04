
/*
================================================
       ZD RASPBERRY PI 4 ENCLOSURE
       Complete Custom OpenSCAD Design
================================================

Board: Raspberry Pi 4 Model B
Units: Millimetres

Features:
- Rounded enclosure
- Four PCB mounting pillars
- Four lid fastening posts
- M3 lid screw clearance holes
- Removable locating-lip lid
- USB Type-A access
- Ethernet access
- USB-C power access
- Dual micro-HDMI access
- GPIO access
- Parallel ventilation slots
- Raised ZD branding

NOTE:
Connector positions are preliminary and must
be checked against the actual PCB before printing.
*/

$fn = 64;

// ==============================================
// 1. GENERAL PARAMETERS
// ==============================================

case_length = 93;
case_width  = 64;
case_height = 27;

wall = 3;
floor = 3;

corner_radius = 3;

// ==============================================
// 2. RASPBERRY PI PCB POSITION
// ==============================================

board_length = 85;
board_width  = 56;

board_x = 4;
board_y = 4;
board_z = 9;

// ==============================================
// 3. PCB MOUNTING PARAMETERS
// ==============================================

pcb_hole_d = 2.7;
pcb_post_d = 7;
pcb_post_h = 6;

hole_x = [
    board_x + 3.5,
    board_x + 61.5
];

hole_y = [
    board_y + 3.5,
    board_y + 52.5
];

// ==============================================
// 4. LID FASTENING PARAMETERS
// ==============================================

lid_screw_d = 3.2;
lid_post_d = 7;

lid_post_h = 17;
lid_pilot_d = 2.5;

lid_screw_positions = [
    [6, 6],
    [87, 6],
    [6, 58],
    [87, 58]
];

// ==============================================
// 5. LID PARAMETERS
// ==============================================

lid_thickness = 2.5;

lip_height = 2;
lip_thickness = 1.2;
lid_clearance = 0.5;

// ==============================================
// 6. ROUNDED RECTANGLE MODULE
// ==============================================

module rounded_body(l, w, h, r) {

    hull() {
        for (x = [r, l-r])
            for (y = [r, w-r])
                translate([x, y, 0])
                    cylinder(h=h, r=r);
    }
}

// ==============================================
// 7. PCB MOUNTING PILLARS
// ==============================================

module pcb_posts() {

    for (x = hole_x)
        for (y = hole_y)
            translate([x, y, floor])
                difference() {
                    cylinder(
                        h = pcb_post_h,
                        d = pcb_post_d
                    );

                    translate([0,0,-0.1])
                        cylinder(
                            h = pcb_post_h + 0.2,
                            d = pcb_hole_d
                        );
                }
}

// ==============================================
// 8. LID FASTENING POSTS
// ==============================================

module lid_posts() {

    for (p = lid_screw_positions)
        translate([p[0], p[1], floor])
            difference() {
                cylinder(
                    h = lid_post_h,
                    d = lid_post_d
                );

                translate([0,0,-0.1])
                    cylinder(
                        h = lid_post_h + 0.2,
                        d = lid_pilot_d
                    );
            }
}

// ==============================================
// 9. BOTTOM ENCLOSURE
// ==============================================

module bottom_case() {

    difference() {

        // Outer body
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

        // USB-C POWER OPENING
        translate([10, -1, 10])
            cube([10, wall+2, 6]);

        // DUAL MICRO-HDMI OPENINGS
        for (x = [25, 38])
            translate([x, -1, 10])
                cube([9, wall+2, 5]);

        // FOUR USB TYPE-A OPENINGS
        translate([
            case_length-wall-1,
            8,
            9
        ])
            cube([wall+2, 32, 15]);

        // ETHERNET OPENING
        translate([
            case_length-wall-1,
            43,
            9
        ])
            cube([wall+2, 14, 14]);

        // 3.5 MM AUDIO OPENING
        translate([
            10,
            case_width-wall-1,
            10
        ])
            cube([9, wall+2, 7]);
    }

    // PCB mounting pillars
    pcb_posts();

    // Lid fastening posts
    lid_posts();
}

// ==============================================
// 10. VENTILATION SLOTS
// ==============================================

module ventilation_slots() {

    for (x = [9:4:85]) {

        if (x < 37 || x > 56) {

            // Front slots
            translate([x, 20, -1])
                cube([
                    1.5,
                    9,
                    lid_thickness+2
                ]);

            // Rear slots
            translate([x, 38, -1])
                cube([
                    1.5,
                    9,
                    lid_thickness+2
                ]);
        }
    }
}

// ==============================================
// 11. GPIO ACCESS
// ==============================================

module gpio_opening() {

    translate([
        board_x + 2,
        board_y + 1.5,
        -1
    ])
        cube([
            62,
            10,
            lid_thickness+2
        ]);
}

// ==============================================
// 12. ZD LOGO
// ==============================================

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

// ==============================================
// 13. TOP COVER
// ==============================================

module top_cover() {

    difference() {

        union() {

            // Main lid
            cube([
                case_length,
                case_width,
                lid_thickness
            ]);

            // Locating lip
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

        // GPIO opening
        gpio_opening();

        // Four lid screw holes
        for (p = lid_screw_positions)
            translate([
                p[0],
                p[1],
                -lip_height-1
            ])
                cylinder(
                    h = lid_thickness + lip_height + 2,
                    d = lid_screw_d
                );
    }

    // Raised ZD branding
    zd_logo();
}

// ==============================================
// 14. ASSEMBLY DISPLAY
// ==============================================

// Bottom casing
bottom_case();

// Separate lid displayed above the casing
translate([
    0,
    0,
    case_height + 5
])
    top_cover();

// ==============================================
// END OF DESIGN
// ==============================================
