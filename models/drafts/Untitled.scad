difference () {
 size =30;
 color ("blue")
//rotate([0, 90, 0])
//translate([40, 0, 20])
cube ([size, size, size]);
 
 $fn =100;
 color("red")
 translate([20, 20, -5c])
 cylinder (h=40, r=5);
 translate([20, 15, 30])
 sphere(r=10);
}