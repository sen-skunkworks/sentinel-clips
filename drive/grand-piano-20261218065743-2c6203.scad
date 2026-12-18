$fn=48;
anim_t=0;
part="ship";
// FEATURE: Curved grand piano rim/case with flat front keyboard opening
// FEATURE: Three slender tapered legs supporting the piano body at z=0
// FEATURE: Horizontal wooden soundboard inside the open piano case
// FEATURE: Raised open hinged lid supported by a slender prop stick
// FEATURE: Black and white piano keyboard with music rack/stand

module subject_model() {
    $fn = 48;

    // Feature 2: Three tapered legs with brass casters (z=0 to z=28)
    color([0.15, 0.15, 0.15]) {
        // Front-left leg
        translate([-26, -26, 0]) {
            cylinder(d1=4, d2=3, h=3);
            translate([0, 0, 3]) cylinder(d1=5, d2=3, h=25);
        }
        // Front-right leg
        translate([26, -26, 0]) {
            cylinder(d1=4, d2=3, h=3);
            translate([0, 0, 3]) cylinder(d1=5, d2=3, h=25);
        }
        // Rear-tail leg
        translate([-12, 34, 0]) {
            cylinder(d1=4, d2=3, h=3);
            translate([0, 0, 3]) cylinder(d1=5, d2=3, h=25);
        }
    }

    // Feature 1: Piano body / rim (z=28 to z=40)
    color([0.1, 0.1, 0.1]) {
        translate([0, 0, 28]) {
            difference() {
                // Outer curved case
                hull() {
                    translate([-30, -30, 0]) cylinder(r=3, h=12);
                    translate([30, -30, 0]) cylinder(r=3, h=12);
                    translate([30, 0, 0]) cylinder(r=3, h=12);
                    translate([18, 30, 0]) cylinder(r=8, h=12);
                    translate([-15, 42, 0]) cylinder(r=10, h=12);
                    translate([-30, 15, 0]) cylinder(r=3, h=12);
                }
                // Inner hollow area for soundboard
                translate([0, 2, 2]) {
                    hull() {
                        translate([-27, -29, 0]) cylinder(r=2, h=12);
                        translate([27, -29, 0]) cylinder(r=2, h=12);
                        translate([27, 0, 0]) cylinder(r=2, h=12);
                        translate([16, 28, 0]) cylinder(r=6, h=12);
                        translate([-14, 39, 0]) cylinder(r=8, h=12);
                        translate([-27, 15, 0]) cylinder(r=2, h=12);
                    }
                }
                // Keybed cut-out at the lower front
                translate([-27, -35, 3]) cube([54, 15, 10]);
            }
        }
    }

    // Feature 3: Wooden soundboard and cast-iron frame inside the rim
    color([0.82, 0.65, 0.42]) {
        translate([0, 2, 30]) {
            linear_extrude(height=1.5) {
                hull() {
                    translate([-26, -28]) square([1, 1]);
                    translate([26, -28]) square([1, 1]);
                    translate([26, 0]) square([1, 1]);
                    translate([16, 27]) circle(r=5);
                    translate([-14, 38]) circle(r=7);
                    translate([-26, 14]) square([1, 1]);
                }
            }
        }
    }
    // Gilded cast-iron plate struts inside
    color([0.80, 0.65, 0.20]) {
        translate([-15, -15, 31.5]) rotate([0, 0, 35]) cube([3, 45, 1]);
        translate([5, -18, 31.5]) rotate([0, 0, 15]) cube([2.5, 42, 1]);
        translate([15, -20, 31.5]) rotate([0, 0, -10]) cube([2.5, 30, 1]);
    }

    // Feature 5: Keyboard, keys, and music rack
    // White key bed
    color([0.95, 0.95, 0.95]) {
        translate([-26, -34, 31]) cube([52, 10, 2]);
    }
    // Black keys
    color([0.05, 0.05, 0.05]) {
        for (i = [-24 : 2.2 : 23]) {
            translate([i, -32, 33]) cube([1.2, 6, 1]);
        }
    }
    // Music rack / stand
    color([0.15, 0.15, 0.15]) {
        translate([-16, -20, 40]) rotate([-20, 0, 0]) cube([32, 1.5, 8]);
    }

    // Feature 4: Angled raised open lid and prop stick
    // Lid raised up hinged on left side (x=-30)
    translate([-30, 0, 40]) {
        rotate([0, -26, 0]) {
            translate([30, 0, 0]) {
                color([0.12, 0.12, 0.12]) {
                    linear_extrude(height=1.5) {
                        hull() {
                            translate([-30, -30]) circle(r=2);
                            translate([30, -30]) circle(r=2);
                            translate([30, 0]) circle(r=2);
                            translate([18, 30]) circle(r=7);
                            translate([-15, 42]) circle(r=9);
                            translate([-30, 15]) circle(r=2);
                        }
                    }
                }
            }
        }
    }
    // Lid prop stick supporting the raised lid
    color([0.2, 0.2, 0.2]) {
        translate([16, 0, 39]) {
            rotate([0, -22, -10]) {
                cylinder(d=1.5, h=22);
            }
        }
    }

    // Lyre / Pedal assembly underneath
    color([0.15, 0.15, 0.15]) {
        translate([-4, -10, 8]) cube([8, 2, 20]);
    }
    color([0.80, 0.65, 0.20]) {
        translate([-3, -12, 7]) cube([1.5, 5, 1.5]);
        translate([0, -12, 7]) cube([1.5, 5, 1.5]);
        translate([3, -12, 7]) cube([1.5, 5, 1.5]);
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
