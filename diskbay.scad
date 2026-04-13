// Server Case
// https://github.com/sct2010/ServerCase
//
// 
// Copyright (c) 2025, Tobias Schmid
//
// HDD and rails

include <parameters.scad>;
include <diskcaddy.scad>;


hdd_spacing = 2;
bay_wall_side = 3;
bay_wall_top = 3;
bays = 3;
bay_size = [hdd_size[0] + 2*rail_size[0] + 2*bay_wall_side, hdd_size[1]+bay_wall_side, bays*(hdd_size[2] + hdd_spacing) + 2*bay_wall_top];



module mounting_hole() {
    for (k = [0 : 2]) {
        for (i = [0 : bays-1]) {
            translate([-tolerance,bay_size[1]/4+bay_size[1]/4*k*2,bay_wall_top+rail_size[2]+(hdd_size[2]-rail_size[2])/2+hdd_spacing+i*(hdd_spacing+hdd_size[2])])
            rotate([0,90,0]) cylinder(2*tolerance+bay_size[0],d=3.2,center=false,$fn=21);
        }
    }
    for (k = [0 : 2]) {
        for (i = [0 : bays-1]) {
            translate([rail_size[0]+bay_wall_side-3,bay_size[1]/4+bay_size[1]/4*k*2,bay_wall_top+rail_size[2]+(hdd_size[2]-rail_size[2])/2+hdd_spacing+i*(hdd_spacing+hdd_size[2])])
            rotate([0,90,0]) cylinder(3,d=6.7,center=false,$fn=21);
        }
    }
    for (k = [0 : 2]) {
        for (i = [0 : bays-1]) {
            translate([bay_size[0]-rail_size[0]-bay_wall_side,bay_size[1]/4+bay_size[1]/4*k*2,bay_wall_top+rail_size[2]+(hdd_size[2]-rail_size[2])/2+hdd_spacing+i*(hdd_spacing+hdd_size[2])])
            rotate([0,90,0]) cylinder(3,d=6.7,center=false,$fn=6);
        }
    }
}


module disks_cutout() {
    for (i = [0 : bays-1]) {
        translate([bay_wall_side+hdd_size[0]/2+rail_size[0], 3, bay_wall_top+hdd_spacing*0.5+i*(hdd_size[2]+hdd_spacing)]) caddy_cutout();
    }
    translate([bay_wall_side+rail_size[0]-sliding_space, -1, bay_wall_top]) cube([hdd_size[0]+2*sliding_space, bay_size[1]+2, bay_size[2]-2*bay_wall_top]);
}

module disks() {
    for (i = [0 : bays-1]) {
        translate([bay_wall_side+hdd_size[0]/2+rail_size[0], 3, bay_wall_top+hdd_spacing*0.5+i*(hdd_size[2]+hdd_spacing)]) caddy();
    }
}

module bay() {
    $fn = 20;
    color("DarkSlateGray", 1.0) {
        difference() {
            cube(bay_size);
            group() {
                disks_cutout();
                mounting_hole();
            }
        }
    }
}

module print_bay(){
     translate([0, 0, hdd_size[1]]) rotate([-90, 0, 0]) bay();
}

//bay();
//disks();

//print_bay();