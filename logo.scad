// Server Case
// https://github.com/sct2010/ServerCase
//
//
// Copyright (c) 2025, Tobias Schmid
//
// logo

include <parameters.scad>;
include <roundedsquare.scad>;


logo_x = 100;
logo_y = 40;
logo_wall = 8;
logo_r = 1.5;

module logo() {
    $fn = 60;
    color("RoyalBlue", 1.0) {
        difference() {
            rounded_square(logo_x, logo_y, cover_thickness, logo_r);
            translate([logo_wall, logo_wall, -tolerance])
                rounded_square(logo_x-2*logo_wall, logo_y-2*logo_wall, cover_thickness+2*tolerance, logo_r);
        }
    }
}

module logo_cutout() {
    $fn = 60;
    cutout_space = 0.2;
    difference() {
        translate([-cutout_space, -cutout_space, -cutout_space])
            rounded_square(logo_x+2*cutout_space, logo_y+2*cutout_space, cover_thickness+cutout_space, logo_r-1);
        translate([logo_wall+cutout_space, logo_wall+cutout_space, -(cutout_space+tolerance)])
            rounded_square(logo_x-2*logo_wall-2*cutout_space, logo_y-2*logo_wall-2*cutout_space, cover_thickness+cutout_space+2*tolerance, logo_r+1);
    }
}


module print_logo() {
    logo();
}


//logo();
//% logo_cutout();

//print_logo();
