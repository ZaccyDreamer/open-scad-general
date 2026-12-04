size=5;
//color("red")cube([size, size, size]);
translate([8, 0, 20])
color("green")cube([size, size, size]);
translate([11,0, 15])
color("purple")cube([size, size, size]);
translate([14, 0, 10])
color("red")cube([size, size, size]);
translate([17, 0, 5])
color("violet")cube([size, size, size]);
translate([20, 0, 0])
color("black")cube([size, size, size]);
difference(){
    color("yellow")
translate([8, 0, 0])
cube ([14, 5, 20]);
 
//material to remove
    translate ([19, 0, 10])
color("blue")cube([size, size, size]);
translate([16, 0, 15])
color("blue")cube([6, size, size]);
    
    $fn=200;
   color("blue")
 //rotate([90, 0, 0])
 translate([9.5, 1.5, 1.5])
    rotate([90, 0, 0])
 cylinder(h=8, r=1, centre=true);
}