// Server Case
// https://github.com/sct2010/ServerCase
//
// BSD 2-Clause License
// Copyright (c) 2018, Nirav Patel, http://eclecti.cc
// Copyright (c) 2025, Tobias Schmid
//
// PC power supply modules

include <parameters.scad>;
include <fan.scad>;

iec_size = [3, 24, 31];

module iec() {
    // IEC C14 placeholder
    color("DarkSlateGray", 1.0) {
        difference() {
            cube(iec_size);
            translate([-extra/2, 4, 3.5]) cube([2+extra/2, 16, 24]);
        }
    }
}

sfx_size = [100, 125, 63.5];
sfx_hole = 3.5+0.2; // #6-32 screw
sfx_holes = [[6.0, 6.0+113.0], [6.0, 6.0+25.7, 6.0+51.5]];

module sfx() {
    fan_size = 92;
    
    color("Silver", 1.0) {
        difference() {
            $fn = 20;
            
            cube(sfx_size);
            
            // Cut out for the fan
            translate([(sfx_size[0]-fan_size)/2, (sfx_size[1]-fan_size)/2, -extra/2]) cube([fan_size, fan_size, 15]);
            // Cut out the standard mounting holes
            for (y = sfx_holes[0]) {
                for (z = sfx_holes[1]) {
                    translate([-extra, y, z]) {
                        rotate([0, 90, 0]) cylinder(r = sfx_hole/2, h = 30);
                    }
                }
            }
        }
    }
    
    // Add a 92mm fan in the location used by Silverstone
    translate([sfx_size[0]/2, sfx_size[1]/2, 0]) fan(fan_size, 15, 8);
    
    // IEC C14 placeholder
    translate([-iec_size[0], sfx_size[1]-30+iec_size[2]/2, sfx_size[2]/2-iec_size[1]/2]) {
        rotate([90, 0, 0]) iec();
    }
}

module sfx_cutout() {
    $fn = 20;
    
    // Cut out the standard mounting holes
    for (y = sfx_holes[0]) {
        for (z = sfx_holes[1]) {
            translate([-15, y, z]) {
                rotate([0, 90, 0]) cylinder(r = sfx_hole/2, h = 30);
            }
        }
    }
    
    // Exhaust cutout
    translate([-15, sfx_holes[0][0]+case_wall+sfx_hole/2, case_wall]) cube([30, sfx_size[1]-case_wall*2-sfx_hole-sfx_holes[0][0]*2, sfx_size[2]-case_wall*2]);
}

// Build the heatsink from the name of it
module psu_type(type) {
    if (type == "flexatx") {
        flexatx();
    } else if (type == "sfx") {
        sfx();
    } else if (type == "sfx_l") {
        sfx_l();
    } else {
        echo("Unknown psu ", type);
    }
}


//sfx();
//%sfx_cutout();
