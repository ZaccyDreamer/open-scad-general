difference()  {
cube ([100, 1, 100]);
$fn=0;
color("blue")
translate([50, 2, 90])
rotate([90, 90, 0])
cylinder(h=5, d=8);
 
//color("red")
//translate([50,2, 80])
//rotate([90, 90, 0])
//(h=10, d=6); 

//translate([50,2, 80])
//rotate([90, 90, 0])
//cylinder(h=5, d=6);
 
 
translate([55,2, 40])
rotate([90, 90, 0])
cylinder(h=5, d=70);
 
 
}; 
translate([35, 0, 40])
cube ([4, 1,20 ]);
translate([68, 0, 40])
cube ([4, 1,20 ]);


difference() {
translate([52, 0, 27])
rotate([90, 0, 0])
circle(d=35);

color("blue")
translate([34, -1, 25])
cube ([40,4, 20]);
 
 translate([52, 0, 23])
rotate([90, 0, 0])
circle(d=22);

}

