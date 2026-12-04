difference( ) {
l = 60;
w = 60;
h = 50;
 color("green")
 cube([l, w, h]);
 color("blue")
 translate([10, -1, h-5])
 cube([l+1,65,10]);
 
 color("red")
translate([20, -1, h-10])
 cube([l+1,65,10]);
 
 color("purple")
translate([30, -1, h-15])
 cube([l+1,65,10]);

 color("cyan")
translate([40, -1, h-20])
 cube([l+1,65,10]);
 
  color("yellow")
translate([50, -1, h-25])
 cube([l+1,65,10]);
 
 color("blue")
 translate([5,-5,3])
 cube([50,70,20]);
 
color("yellow")
 translate([5,-5,22])
 cube([40,70,6]);
 
  
color("cyan")
 translate([5,-5,27])
 cube([30,70,6]);
 
  
color("purple")
 translate([5,-5,32])
 cube([20,70,6]);
 
  
color("red")
 translate([5,-5,37])
 cube([10,70,6]);
 
  
color("blue")
 translate([5,-5,42])
 cube([2,70,6]);
} 