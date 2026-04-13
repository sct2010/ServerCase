// Server Case
// https://github.com/sct2010/ServerCase
//
// 
// Copyright (c) 2025, Tobias Schmid
//
// HDD and rails

include <parameters.scad>;

hdd_size = [101.6, 147, 26.1];
hole = 3.5+0.2; // #6-32 screw
head = 8;
holes = [[6.35], [hdd_size[1]-28.5, hdd_size[1]-28.5-101.6]];

module hdd() {
    $fn = 20;
    color("Silver", 1.0) {
        difference() {
            cube(hdd_size);
            // Cut out the standard mounting holes
            for (y = holes[1]) {
                for (z = holes[0]) {
                    translate([-extra, y, z]) {
                        rotate([0, 90, 0]) cylinder(r = hole/2, h = 10);
                    }
                    translate([hdd_size[0]+extra, y, z]) {
                        rotate([0, -90, 0]) cylinder(r = hole/2, h = 10);
                    }
                }
            }
        }
    }
}

rail_size = [6, 147, 15];

handle_length = 10;
handle_start = 12;
handle_thick = 1.5;
handle_offset = 5;
handle_red = handle_offset/2-(handle_thick/2*(2/sqrt(2)-1));
handle_overhang = 3;

module rail(){
    $fn = 50;
    

    color("Blue", 1.0) {
        difference() {
            group () {
                // main rail
                translate([0, handle_start, 0]) {
                    cube([rail_size[0], rail_size[1]-handle_start-15, rail_size[2]]);
                }
                // handle
                translate([0, -handle_overhang, 0]) {
                    translate([0, handle_red, 0]) {
                        cube([handle_thick, handle_start-handle_red+handle_overhang, rail_size[2]]);
                    }
                
                    translate([(handle_offset+handle_thick)/2, 0, rail_size[2]/2]) {
                        rotate([0, 0, 45])
                        cube([handle_thick, handle_offset*sqrt(2)+handle_thick*(sqrt(2)-1), rail_size[2]],true);
                    }
                    
                    translate([handle_offset, -handle_length, 0]) {
                        cube([handle_thick, handle_length-handle_red, rail_size[2]]);
                    }
                    translate([handle_offset-handle_thick, -handle_length, 0]) {
                        cube([handle_thick, handle_thick, rail_size[2]]);
                    }
                    // nose
                    nose_height = 8;
                    nose_angle = 15;
                    difference() {
                        translate([-handle_thick, handle_red, (rail_size[2]-nose_height)/2]) {
                            rotate([0, 0, -nose_angle])
                            cube([handle_thick, handle_thick/sin(nose_angle), nose_height]);
                        }
                        translate([-handle_thick, handle_red-handle_thick, (rail_size[2]-nose_height)/2-extra]) {
                            cube([handle_thick+extra, handle_thick, nose_height+2*extra]);
                        }
                    }
                }
            }
            // Cut out the standard mounting holes
            for (y = holes[1]) {
                for (z = holes[0]) {
                    translate([-extra, y, z]) {
                        rotate([0, 90, 0]) cylinder(r = hole/2, h = 10);
                        rotate([0, 90, 0]) cylinder(r = head/2, h = 4);
                    }
                }
            }
        }
    }
}

module caddy(){
    translate([-(hdd_size[0]/2 + rail_size[0]), 0, 0]) {
        rail();
    }
    translate([-hdd_size[0]/2, 0, 0]) {
        hdd();
    }
    translate([rail_size[0]+hdd_size[0]/2, 0, 0]) {
        mirror([-1,0,0]) rail();
    }
}

sliding_space = 0.2;
disk_space_bottom = 0;
disk_space_top = 0;

module rail_cutout(){
    translate([-sliding_space, -handle_start+sliding_space, -sliding_space]) {
        cube([rail_size[0] + sliding_space , rail_size[1]+handle_start-15 + sliding_space, rail_size[2] + 2*sliding_space]);
    }
    translate([-handle_thick, -handle_overhang+handle_red-sliding_space, -sliding_space]) {
        cube([handle_thick, 10*handle_thick, rail_size[2]+2*sliding_space]);
    }
    
}

module hdd_cutout(){
    translate([-sliding_space, -0.2*hdd_size[1], -disk_space_bottom]) {
        cube([hdd_size[0]+2*sliding_space, 1.4*hdd_size[1], hdd_size[2]+disk_space_bottom+disk_space_top]);
    }
}

module caddy_cutout(){
    translate([-(hdd_size[0]/2 + rail_size[0]), 0, 0]) {
        rail_cutout();
    }
    translate([-hdd_size[0]/2, 0, 0]) {
        hdd_cutout();
    }
    translate([rail_size[0]+hdd_size[0]/2, 0, 0]) {
        mirror([-1,0,0]) rail_cutout();
    }
}

module print_rails(){
    rail();
    translate([rail_size[0]*3, 0, 0]) {
        mirror([-1,0,0]) rail();
    }
}


//caddy();
//%caddy_cutout();
//print_rails();
