$fn=48;
anim_t=0;
part="ship";

// SUBJECT: SpaceX Starship
module subject_model_base(){
  // FEATURE: stainless-steel body
  color([0.78,0.80,0.83]) translate([0,0,4]) cylinder(h=52,r=9);
  for(z=[12,24,36,48]) color([0.62,0.65,0.70])
    translate([0,0,z]) cylinder(h=0.7,r=9.18);
  // FEATURE: pointed nose
  color([0.78,0.80,0.83]) translate([0,0,56]) rotate_extrude()
    polygon([[0,0],[9,0],[8.7,4],[7.6,9],[5.8,14],[3.4,18],
             [1.2,20.5],[0,21.5]]);
  // FEATURE: dark heat-shield side
  color([0.10,0.10,0.12]) intersection(){
    translate([0,0,4]) cylinder(h=58,r=9.32);
    translate([0,-20,0]) cube([20,40,70]); }
  // FEATURE: forward flaps
  for(s=[-1,1]) color([0.55,0.58,0.63]) hull(){
    translate([-2.8,s*8.4,49]) cube([5.6,0.9,10]);
    translate([-1.4,s*15.5,53]) cube([2.8,0.9,5]); }
  // FEATURE: aft flaps
  for(s=[-1,1]) color([0.55,0.58,0.63]) hull(){
    translate([-3.8,s*8.4,2]) cube([7.6,1.0,17]);
    translate([-2.4,s*17.5,5]) cube([4.8,1.0,11]); }
  // FEATURE: Raptor engines
  color([0.35,0.36,0.40]) translate([0,0,0]) cylinder(h=5,r=9.1);
  for(a=[0,120,240]) rotate([0,0,a]) color([0.22,0.22,0.25])
    translate([3.2,0,-3.4]) cylinder(h=3.6,r1=1.9,r2=0.8);
  for(a=[0:36:324]) rotate([0,0,a]) color([0.28,0.28,0.31])
    translate([7,0,-2.6]) cylinder(h=2.8,r1=1.3,r2=0.6);
  color([0.45,0.47,0.52]) translate([-9.35,-1,8]) cube([0.7,2,44]);
  for(y=[-3,0,3]) color([0.08,0.12,0.20])
    translate([-8.2,y,60]) sphere(r=1.05);
}

module subject_model(){
  subject_model_base();

  // FEATURE: chopsticks (catch arms)
  // FEATURE: launch tower
  color([0.30,0.32,0.36]) translate([-30,-4.5,-2])
    cube([7,9,94]);
  for(z=[10:12:86]) color([0.42,0.45,0.50])
    translate([-30.6,-5.1,z]) cube([8.2,10.2,1.5]);
  for(s=[-1,1]) color([0.55,0.58,0.63]) hull(){
    translate([-24,s*7-1.6,66]) cube([4,3.2,4]);
    translate([-2,s*10.5-1.4,62]) cube([6,2.8,3.2]); }
  color([0.35,0.38,0.42]) translate([-24,-1.5,58])
    cube([15,3,3]);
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
