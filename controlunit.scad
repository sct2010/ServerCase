// Server Case
// https://github.com/sct2010/ServerCase
//
//
// Copyright (c) 2025, Tobias Schmid
//
// control unit

include <parameters.scad>;
include <roundedsquare.scad>;


control_unit_length = 110;
control_unit_width = 30;
control_unit_hole_l = 60;
control_unit_hole_w = 20;
control_unit_r = 1.5;

module blind_control_unit() {
    $fn = 60;
    color("RoyalBlue", 1.0) {
        translate([-control_unit_width/2, -control_unit_length/2, 0])
            rounded_square(control_unit_width, control_unit_length, cover_thickness, control_unit_r);
    }
}

module control_unit() {
    $fn = 60;
    color("RoyalBlue", 1.0) {
        translate([-control_unit_width/2, -control_unit_length/2, 0]) {
            difference() {
                rounded_square(control_unit_width, control_unit_length, cover_thickness, control_unit_r);
                group() {
                    translate([control_unit_width/2, control_unit_length/2, -tolerance])
                        cylinder(cover_thickness+2*tolerance, d=4);
                    translate([control_unit_width/2, control_unit_length/2+10, -tolerance])
                        cylinder(cover_thickness+2*tolerance, d=4);
                }
            }
        }
    }
}

module control_unit_cutout() {
    $fn = 60;
    cutout_space = 0.2;
    cutout_depth = 50;
    translate([-control_unit_width/2-cutout_space, -control_unit_length/2-cutout_space, -cutout_space])
        rounded_square(control_unit_width+2*cutout_space, control_unit_length+2*cutout_space, cover_thickness, control_unit_r-1);
    translate([-control_unit_hole_w/2-cutout_space, -control_unit_hole_l/2-cutout_space, -cutout_depth])
        rounded_square(control_unit_hole_w+2*cutout_space, control_unit_hole_l+2*cutout_space, cutout_depth, control_unit_r);
}


module print_control_unit() {
    control_unit();
}

//blind_control_unit();
//control_unit();
//% control_unit_cutout();

//print_control_unit();
