
$fn=64;
color([0.85,0.15,0.15]) translate([0,0,30]) cylinder(h=18,r1=10,r2=0.5);
color([0.95,0.95,0.95]) translate([0,0,0]) cylinder(h=30,r=10);
color([0.2,0.5,0.9]) translate([0,-9.2,20]) sphere(r=3.4);
for(a=[0,120,240]) rotate([0,0,a]) color([0.85,0.15,0.15])
  translate([9,0,-2]) cube([7,1.6,14],center=true);
color([0.3,0.3,0.3]) translate([0,0,-6]) cylinder(h=6,r1=6,r2=3.5);
color([1,0.6,0.1]) translate([0,0,-16]) cylinder(h=10,r1=0.5,r2=4);
