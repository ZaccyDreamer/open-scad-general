
$fn = 60;

// RASPBERRY PI 4 ENCLOSURE
case_length = 93;
case_width  = 64;
case_height = 20;

wall = 3;
floor = 3;

// PORT DIMENSIONS (initial design estimates)
usb_width = 14;
usb_height = 8;

ethernet_width = 17;
ethernet_height = 14;

// MAIN BOTTOM CASING
difference() {

    // Outer body
    cube([case_length, case_width, case_height]);

    // Hollow interior
    translate([wall, wall, floor])
        cube([
            case_length - 2*wall,
            case_width - 2*wall,
            case_height
        ]);

    // LONG SIDE: ETHERNET OPENING
    // Side y = 0
    translate([35, -1, 5])
        cube([ethernet_width, wall+2, ethernet_height]);

    // SHORT SIDE: TWO USB-A OPENINGS
    // Side x = case_length
    for (y = [12, 34])
        translate([case_length-wall-1, y, 7])
            cube([wall+2, usb_width, usb_height]);

    // OPPOSITE SHORT SIDE: USB-C POWER
    // Side x = 0
    translate([-1, 27, 7])
        cube([wall+2, 10, 5]);
}

// FOUR MOUNTING POSTS
for (x = [6.5, 64.5])
    for (y = [6.5, 55.5])
        translate([x, y, floor])
            difference() {
                cylinder(h=8, d=6);

                translate([0,0,-1])
                    cylinder(h=10, d=2.7);
            }

// TOP COVER
lid_thickness = 3;

module top_cover() {

    difference() {

        cube([
            case_length,
            case_width,
            lid_thickness
        ]);

        // Ventilation slots
        for (x = [15:8:55])
            translate([x, 20, -1])
                cube([3, 25, lid_thickness+2]);

        // Cooling fan opening
        //translate([75, 45, -1])
        //    cylinder(h=lid_thickness+2, d=30);

        // GPIO access
        translate([15, 3, -1])
            cube([52, 10, lid_thickness+2]);
    }
}

// DISPLAY TOP COVER ABOVE CASING
translate([0, 0, case_height])
    top_cover();
