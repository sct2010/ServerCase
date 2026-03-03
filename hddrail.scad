// Server Case
// https://github.com/sct2010/ServerCase
//
// 
// Copyright (c) 2025, Tobias Schmid
//
// HDD and rails

include <parameters.scad>;
mm_per_inch = 25.4;

hdd_size = [101.6, 147, 26.1];
hole = 3.5+0.2; // #6-32 screw
head = 8;
holes = [[6.35], [28.5, 28.5+101.6]];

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

rail_size = [8, 147, 15];

module rail(){
    $fn = 50;
    handle_length = 10;
    handle_start = 15;
    handle_thick = 1.5;
    handle_offset = 5;
    color("Blue", 1.0) {
        difference() {
            group () {
                // main rail
                translate([0, handle_start, 0]) {
                    cube([rail_size[0], rail_size[1]-handle_start, rail_size[2]]);
                }
                // handle
                handle_red = handle_offset/2-(handle_thick/2*(2/sqrt(2)-1));
                translate([0, handle_red, 0]) {
                    cube([handle_thick, handle_start-handle_red, rail_size[2]]);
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

module disk(){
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

module print_rails(){
    rail();
    translate([rail_size[0]*3, 0, 0]) {
        mirror([-1,0,0]) rail();
    }
}

//disk();
print_rails();