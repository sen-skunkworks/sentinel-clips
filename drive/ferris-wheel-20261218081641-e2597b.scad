$fn=48;
anim_t=0;
part="ship";
// FEATURE: Large rotating vertical wheel structure with outer rim and inner hub
// FEATURE: Radial spokes connecting the center hub to the outer rim
// FEATURE: Passenger gondolas or cabins suspended along the rim
// FEATURE: Sturdy A-frame support structure at the base

module subject_model() {
    $fn = 48;
    
    // Dimensions
    wheel_radius = 28;
    wheel_center_z = 32;
    wheel_width = 10;
    
    // A-frame Base Support
    color("DimGray") {
        // Left support leg
        translate([-15, 0, 0])
            rotate([0, -22, 0])
                cylinder(r1=3, r2=2, h=35);
        // Right support leg
        translate([15, 0, 0])
            rotate([0, 22, 0])
                cylinder(r1=3, r2=2, h=35);
        // Back left support leg
        translate([-12, 12, 0])
            rotate([-15, -15, 0])
                cylinder(r1=3, r2=2, h=35);
        // Back right support leg
        translate([12, 12, 0])
            rotate([-15, 15, 0])
                cylinder(r1=3, r2=2, h=35);
        
        // Base crossbar
        translate([-18, 0, 2])
            cube([36, 2, 2]);
            
        // Central axle / pivot
        translate([0, -wheel_width/2 - 2, wheel_center_z])
            rotate([90, 0, 0])
                cylinder(r=4, h=wheel_width + 4);
    }
    
    // Ferris Wheel Assembly (Hub, Rim, Spokes, Cabins)
    translate([0, 0, wheel_center_z]) {
        
        // Outer Rim
        color("Crimson") {
            // Front rim
            translate([0, -wheel_width/2, 0])
                rotate([90, 0, 0])
                    difference() {
                        cylinder(r=wheel_radius, h=2);
                        cylinder(r=wheel_radius - 3, h=2);
                    }
            // Back rim
            translate([0, wheel_width/2 - 2, 0])
                rotate([90, 0, 0])
                    difference() {
                        cylinder(r=wheel_radius, h=2);
                        cylinder(r=wheel_radius - 3, h=2);
                    }
            
            // Rim connecting segments (outer track)
            for (i = [0 : 30 : 335]) {
                rotate([0, 0, i])
                    translate([0, wheel_radius - 1.5, -wheel_width/2])
                        cube([2, 3, wheel_width]);
            }
        }
        
        // Central Hub
        color("Gold") {
            rotate([90, 0, 0])
                cylinder(r=5, h=wheel_width, center=true);
        }
        
        // Radial Spokes
        color("White") {
            for (i = [0 : 30 : 330]) {
                rotate([0, 0, i])
                    translate([-1, 0, -wheel_width/2])
                        cube([2, wheel_radius, 2]);
            }
        }
        
        // Passenger Gondolas / Cabins
        for (i = [0 : 30 : 330]) {
            rotate([0, 0, i])
                translate([0, wheel_radius, 0])
                    rotate([0, 0, -i]) // keep cabins upright
                    translate([-3, -3, -7]) {
                        // Cabin structure
                        color("DodgerBlue") {
                            cube([6, 6, 10]);
                        }
                        // Cabin roof
                        color("Orange") {
                            translate([-1, -1, 10])
                                cube([8, 8, 2]);
                        }
                        // Attachment arm to rim
                        color("Silver") {
                            translate([3, 3, 10])
                                cylinder(r=1, h=4);
                        }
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
