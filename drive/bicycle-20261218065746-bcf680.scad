$fn=48;
anim_t=0;
part="ship";
// FEATURE: Diamond frame with top tube, down tube, seat tube, and chainstays
// FEATURE: Large front and rear spoked wheels with tires
// FEATURE: Handlebars with grips and a front fork connecting to the front wheel
// FEATURE: Saddle seat and seat post mounted at the rear of the frame

module subject_model() {
    $fn = 48;

    // Wheel dimensions
    wheel_radius = 28;
    wheel_width = 4;
    axle_spacing = 80;

    // Frame nodes (x, y, z)
    // Rear axle at [0, 0, 28]
    // Bottom bracket at [35, 0, 28]
    // Rear dropout / hub
    rx = 0; rz = wheel_radius;
    // Bottom bracket
    bx = 38; bz = 28;
    // Seat cluster
    sx = 30; sz = 62;
    // Head tube top
    htx = 75; htz = 65;
    // Head tube bottom
    hbx = 72; hbz = 32;
    // Front axle
    fx = 85; fz = wheel_radius;

    // Colors
    frame_color = [0.85, 0.15, 0.15]; // Red
    metal_color = [0.75, 0.75, 0.75]; // Silver
    tire_color  = [0.15, 0.15, 0.15]; // Dark grey
    seat_color  = [0.1, 0.1, 0.1];     // Black

    // Helper module for cylinders as tubes/rods between two points
    module rod(p1, p2, r) {
        hull() {
            translate(p1) sphere(r);
            translate(p2) sphere(r);
        }
    }

    // 1. WHEELS & TIRES
    color(tire_color) {
        // Rear wheel
        translate([rx, 0, rz])
        rotate([0, 90, 0])
        cylinder(r=wheel_radius, h=wheel_width, center=true);

        // Front wheel
        translate([fx, 0, fz])
        rotate([0, 90, 0])
        cylinder(r=wheel_radius, h=wheel_width, center=true);
    }

    // Rims and Hubs (Metal)
    color(metal_color) {
        // Rear rim
        translate([rx, 0, rz])
        rotate([0, 90, 0])
        cylinder(r=wheel_radius-3, h=wheel_width+0.5, center=true);

        // Front rim
        translate([fx, 0, fz])
        rotate([0, 90, 0])
        cylinder(r=wheel_radius-3, h=wheel_width+0.5, center=true);

        // Rear hub & axle
        translate([rx, -wheel_width-2, rz])
        rotate([0, 90, 0])
        cylinder(r=3, h=(wheel_width+2)*2, center=true);

        // Front hub & axle
        translate([fx, -wheel_width-2, fz])
        rotate([0, 90, 0])
        cylinder(r=3, h=(wheel_width+2)*2, center=true);
    }

    // 2. DIAMOND FRAME
    color(frame_color) {
        // Down tube (Bottom Bracket to Head Tube Bottom)
        rod([bx, 0, bz], [hbx, 0, hbz], 2.5);

        // Top tube (Seat Cluster to Head Tube Top)
        rod([sx, 0, sz], [htx, 0, htz], 2.2);

        // Seat tube (Bottom Bracket to Seat Cluster & beyond for post)
        rod([bx, 0, bz], [sx, 0, sz+8], 2.5);

        // Chain stays (Bottom Bracket to Rear Axle)
        rod([bx, 0, bz], [rx-2, 10, rz], 2.0);
        rod([bx, 0, bz], [rx-2, -10, rz], 2.0);

        // Seat stays (Seat Cluster to Rear Axle)
        rod([sx, 0, sz], [rx-2, 8, rz], 1.8);
        rod([sx, 0, sz], [rx-2, -8, rz], 1.8);
    }

    // 3. FRONT FORK & HANDLEBARS
    color(metal_color) {
        // Front fork (Head tube bottom to Front Axle)
        rod([hbx, 0, hbz], [fx, 0, fz], 2.2);
        rod([hbx, 0, hbz], [fx, 6, fz], 1.8);
        rod([hbx, 0, hbz], [fx, -6, fz], 1.8);

        // Head tube
        rod([hbx, 0, hbz-2], [htx, 0, htz+2], 3.0);

        // Stem
        rod([htx, 0, htz], [htx-8, 0, htz+8], 2.2);

        // Handlebars
        translate([htx-8, 0, htz+8])
        rotate([0, 0, 0])
        translate([0, -22, 0])
        rotate([90, 0, 0])
        cylinder(r=2.0, h=44, center=true);
    }

    // Handlebar grips
    color(seat_color) {
        translate([htx-8, 22, htz+8])
        rotate([0, 90, 0])
        cylinder(r=2.3, h=12, center=true);

        translate([htx-8, -22, htz+8])
        rotate([0, 90, 0])
        cylinder(r=2.3, h=12, center=true);
    }

    // 4. SADDLE SEAT
    color(seat_color) {
        translate([sx-5, 0, sz+12])
        rotate([0, 10, 0])
        scale([1.5, 0.9, 0.4])
        sphere(r=10);
    }

    // Crankset / Pedals
    color(metal_color) {
        // Crank arm & center gear
        translate([bx, 0, bz]) {
            rotate([0, 90, 0])
            cylinder(r=8, h=2, center=true);

            // Right pedal arm
            translate([0, 6, 0])
            rotate([0, 0, 25])
            cube([2, 2, 18], center=true);

            // Left pedal arm
            translate([0, -6, 0])
            rotate([0, 0, -155])
            cube([2, 2, 18], center=true);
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
