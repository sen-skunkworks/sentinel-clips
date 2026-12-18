$fn=48;
anim_t=0;
part="ship";
// FEATURE: Tapered cylindrical stone tower base spanning from ground level up to the roof
// FEATURE: Rotating cross-shaped wooden blades mounted on a central front hub
// FEATURE: Angled conical cap roof perched atop the tower structure
$fn=48;

module subject_model() {
    color("DimGray")
    translate([0, 0, 0])
    cylinder(h=45, r1=25, r2=18);

    color("SaddleBrown")
    translate([0, 0, 45])
    cylinder(h=15, r1=18, r2=2);

    color("BurlyWood")
    translate([-3, -25, 30])
    rotate([0, 90, 0]) {
        cylinder(h=6, r=3);
        translate([0, 0, 3])
        cylinder(h=2, r=12);
    }

    color("Tan")
    translate([0, -28, 30])
    rotate([90, 0, 0]) {
        rotate([0, 0, 0])
        translate([-4, -22, 0])
        cube([8, 44, 2]);

        rotate([0, 0, 90])
        translate([-4, -22, 0])
        cube([8, 44, 2]);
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
