
$fn = 100;

// 1. ENGRAVED TEXT ON RECTANGULAR PLATE
difference() {
    cube([80, 40, 5]);

    translate([10, 12, 4])
        linear_extrude(height=2)
            text("ZACC", size=12);
}
// 2. ENGRAVED CIRCLE ON SQUARE PLATE
difference() {
    translate([90, 0, 0])
        cube([60, 60, 5]);

    translate([120, 30, 4])
        linear_extrude(height=2)
            circle(r=10);
}
// 3. RAISED TEXT ON RECTANGULAR PLATE

union() {
    translate([160, 0, 0])
        cube([80, 40, 5]);

    translate([170, 13, 5])
        linear_extrude(height=1)
            text("ZACC", size=12);
}
