$fn=48;
anim_t=0;
part="ship";
// FEATURE: Central X-frame chassis with rounded core body
// FEATURE: Four cylindrical motor nacelles at the frame extremities
// FEATURE: Four multi-blade propellers mounted above each motor
// FEATURE: Forward-facing dual camera gimbal sensor pod

module subject_model() {
    $fn = 48;

    // Central core body and X-frame arms
    color("DimGray") {
        // Main central avionics housing
        translate([0, 0, 15])
        cylinder(r=18, h=20, center=true);

        // Top dome
        translate([0, 0, 25])
        sphere(r=16);

        // X-frame arms spanning diagonally (width > 40 units, total span ~70 units)
        rotate([0, 0, 45]) {
            translate([0, 0, 10])
            cube([70, 10, 8], center=true);
        }
        rotate([0, 0, -45]) {
            translate([0, 0, 10])
            cube([70, 10, 8], center=true);
        }
    }

    // Motor nacelles at the four extremities of the X-frame (approx sqrt(2)*(35) = 49 units from center, width ~98)
    arm_dist = 35;
    for (dx = [-arm_dist, arm_dist]) {
        for (dy = [-arm_dist, arm_dist]) {
            // Motor housing
            color("Black")
            translate([dx, dy, 12])
            cylinder(r=8, h=16);

            // Propeller assembly
            color("Silver")
            translate([dx, dy, 22]) {
                // Central spinner
                cylinder(r=4, h=4);
                // Rotor blades
                rotate([0, 0, 45])
                cube([44, 4, 1.5], center=true);
                rotate([0, 0, -45])
                cube([44, 4, 1.5], center=true);
            }
        }
    }

    // Landing gear struts underneath
    color("DarkSlateGray") {
        for (dx = [-25, 25]) {
            translate([dx, 0, 5])
            rotate([0, 15, 0])
            cylinder(r=3, h=15);
        }
    }

    // Forward-facing dual camera gimbal sensor pod
    color("Gainsboro") {
        translate([0, 22, 10])
        sphere(r=10);
    }
    color("Black") {
        translate([0, 28, 10])
        rotate([90, 0, 0])
        cylinder(r=6, h=5);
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
