$fn=48;
anim_t=0;
part="ship";
// FEATURE: Tapered octagonal tower base
// FEATURE: Rotating four-blade rotor hub
// FEATURE: Traditional lattice windmill sails
// FEATURE: Domed cap roof with rear tail vane

module subject_model() {
    $fn = 48;

    // Tapered octagonal tower base
    color("saddlebrown")
    translate([0, 0, 0])
    cylinder(h=45, r1=25, r2=15, $fn=8);

    // Domed cap roof
    color("darkslategray")
    translate([0, 0, 45])
    intersection() {
        cylinder(h=15, r1=15, r2=2, $fn=32);
        translate([0, 0, 0])
        cylinder(h=15, r=15);
    }

    // Rear tail vane for orientation
    color("burlywood")
    translate([-25, -3, 40])
    cube([30, 6, 8]);

    // Rotating four-blade rotor hub (positioned on front facade)
    color("ivory")
    translate([0, -16, 38])
    rotate([90, 0, 0])
    cylinder(h=6, r=5);

    // Traditional lattice windmill sails (4 blades)
    for (a = [0, 90, 180, 270]) {
        rotate([0, 0, a])
        translate([0, -18, 38])
        rotate([90, 0, 0])
        color("bisque") {
            // Main spar
            translate([0, 0, 0])
            cylinder(h=42, r=1.5);
            
            // Lattice frame and fabric representation
            translate([-6, 2, 4])
            cube([12, 1, 36]);
            
            // Cross-beams on sails
            for (i = [8, 16, 24, 32]) {
                translate([-6, 2, i])
                cube([12, 1.5, 1.5]);
            }
        }
    }
}
module flame_plume(len){
  color([1,0.45,0.08,0.88]) translate([0,0,-3-len])
    cylinder(h=len,r1=0.6,r2=5.2);
  color([1,0.82,0.25,0.95]) translate([0,0,-3-len*0.62])
    cylinder(h=len*0.62,r1=0.4,r2=3.0);
}
module smoke_cloud(t){
  spread=9+40*t; puff=3.2+6.5*t;
  for(i=[0:21]) rotate([0,0,i*16.4])
    color([0.82,0.83,0.86,0.55])
      translate([spread*(0.6+0.4*sin(i*67)),0,1.8+1.6*sin(i*41)])
        scale([1.4,1,0.3]) sphere(r=puff*(0.7+0.3*cos(i*53)));
  for(i=[0:11]) rotate([0,0,i*30+9])
    color([0.85,0.86,0.88,0.6])
      translate([spread*0.42,0,3.4+2.4*t])
        scale([1.3,1,0.42]) sphere(r=puff*0.72);
}
module launch_site(){
  color([0.16,0.17,0.19]) translate([0,0,-2]) cylinder(h=2,r=64);
  color([0.30,0.31,0.34]) translate([0,0,0]) cylinder(h=7,r1=15,r2=12);
  color([0.22,0.23,0.26]) translate([-30,-4,0]) cube([7,8,84]);
  for(z=[8:12:76]) color([0.38,0.40,0.44])
    translate([-30.6,-4.6,z]) cube([8.2,9.2,1.4]);
  color([0.30,0.31,0.34]) translate([-26,-1.5,62]) cube([17,3,3]);
}
module render_part(){
  if(part=="scene"){
    // ACTION: takeoff
    lift=46*pow(anim_t,1.55);
    flame_len=5+21*min(1,anim_t*4);
    launch_site();
    if(anim_t>0.03) smoke_cloud(anim_t);
    translate([0,0,8+lift]){ subject_model();
      if(anim_t>0.02) flame_plume(flame_len); }
  } else subject_model();
}
render_part();
