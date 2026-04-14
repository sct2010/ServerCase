// Server Case
// https://github.com/sct2010/ServerCase
//
//
// Copyright (c) 2025, Tobias Schmid
//
// front cover

include <parameters.scad>;
include <controlunit.scad>;
include <honeycomb.scad>;
include <logo.scad>;
include <pressnut.scad>;
include <roundedsquare.scad>;


module right_triangle(w, h, d) {
    linear_extrude(height=d)
    polygon(points=[[0,0],[w,0],[0,h]]);
}

front_alignment_height = 6;
front_alignment_length = case_height-2*case_wall;
front_alignment_width = 40;

front_magnet_diameter = 3.2;
front_magnet_pin = 0.7;
front_magnet_thickness = 2.8;
front_alignment_spacing = 100;
front_alignment_tolerance = 0.3;

front_panel_center_height = 6;
front_panel_center_length = 80;
front_panel_center_width = 30;
front_panel_center_wall = 5;

module front_mount() {
    $fn = 60;
    difference() {
        group() {
            translate([-front_alignment_width/2, -front_alignment_length/2, 0])
                cube([front_alignment_width, front_alignment_length, front_alignment_height]);

            translate([-front_panel_center_width/2, -front_panel_center_length/2, front_alignment_height])
                rounded_square(front_panel_center_width, front_panel_center_length, front_panel_center_height, 3);

        }
        group() {
            $fn = 60;
            translate([0, -front_alignment_spacing/2, front_alignment_height-front_magnet_thickness+tolerance])
                cylinder(front_magnet_thickness, d=front_magnet_diameter);
            translate([0, front_alignment_spacing/2, front_alignment_height-front_magnet_thickness+tolerance])
                cylinder(front_magnet_thickness, d=front_magnet_diameter);
        }
    }
}

module front_mount_cutout() {
    $fn = 60;
    translate([-front_panel_center_width/2-tolerance, -front_panel_center_length/2-tolerance, 0])
        rounded_square(front_panel_center_width+2*tolerance, front_panel_center_length+2*tolerance, front_panel_center_height+2*tolerance,2);
    translate([0, -front_alignment_spacing/2, -tolerance])
        cylinder(front_magnet_thickness, d=front_magnet_diameter);
    translate([0, front_alignment_spacing/2, -tolerance])
        cylinder(front_magnet_thickness, d=front_magnet_diameter);
}

module front_panel_half() {
    $fn = 20;

    hole_count_x = 11;
    hole_count_y = 5;
    hole_diameter = 8;
    hole_wall = 3;
    honeycomb_x = hole_count_x*(hole_diameter*3/2+hole_wall*cos(30)*2);
    honeycomb_y = hole_count_y*(hole_diameter*cos(30)+hole_wall);

    triangle_y = honeycomb_y*1.2;
    triangle_x = triangle_y*tan(30);

    color("DimGray", 1.0) {
        difference() {
            group() {
                translate([0, 0, -cover_thickness]){
                    // Frame
                    difference() {
                        cube([case_width/2, case_height, cover_thickness]);
                        difference() {
                            translate([case_width/2-honeycomb_x, case_height/2-honeycomb_y, -tolerance])
                                cube([honeycomb_x*2, honeycomb_y*2, cover_thickness+2*tolerance]);
                            group() {
                                translate([case_width/2-honeycomb_x, case_height/2-honeycomb_y, -tolerance])
                                    right_triangle(triangle_x, triangle_y, cover_thickness+2*tolerance);

                                translate([case_width/2-honeycomb_x, case_height/2+honeycomb_y, -tolerance])
                                    right_triangle(triangle_x, -triangle_y, cover_thickness+2*tolerance);
                            }
                        }
                    }
                    // Honeycomb pattern
                    difference() {
                        translate([case_width/2, case_height/2, 0]){
                            linear_extrude(cover_thickness){
                                //mirror([0,0,0]) honeycomb(honeycomb_x, honeycomb_y, hole_diameter, hole_wall, false);
                                mirror([-1,0,0]) honeycomb(honeycomb_x, honeycomb_y, hole_diameter, hole_wall, false);
                                //mirror([0,-1,0]) honeycomb(honeycomb_x, honeycomb_y, hole_diameter, hole_wall, false);
                                mirror([-1,0,0]) mirror([0,-1,0]) honeycomb(honeycomb_x, honeycomb_y, hole_diameter, hole_wall, false);
                            };
                        };
                        translate([case_width/2-logo_x/2, case_height/2-logo_y/2, -cover_thickness/2]) {
                            logo_cutout();
                        }
                    }
                }
                // mounts
                translate([case_wall+front_alignment_width/2, case_wall+front_alignment_length/2, 0]) front_mount();
            }
            group() {
                // pin hole
                translate([case_wall+front_alignment_width/2, case_wall+front_alignment_length/2, 0]) {
                    translate([0, front_alignment_spacing/2, -cover_thickness-tolerance])
                        cylinder(cover_thickness+front_panel_center_height, d=front_magnet_pin);
                    translate([0, -front_alignment_spacing/2, -cover_thickness-tolerance])
                        cylinder(cover_thickness+front_panel_center_height, d=front_magnet_pin);
                }
                // button cutout
                translate([case_wall+front_alignment_width/2, case_wall+front_alignment_length/2, -cover_thickness/2])
                    rotate([-180, 0, 0]) control_unit_cutout();
                //
                /*translate([case_wall+front_alignment_width/2, case_wall+front_alignment_length/2, 0]) {
                    translate([-front_panel_center_width/2+front_panel_center_wall, -front_panel_center_length/2+front_panel_center_wall, -cover_thickness-tolerance])
                        rounded_square(front_panel_center_width-2*front_panel_center_wall, front_panel_center_length-2*front_panel_center_wall, front_panel_center_height+front_alignment_height+cover_thickness+4*tolerance, 3);
                }*/
            }
        }
        // Fan
        translate([case_width/2, case_height/2, -cover_thickness])
        group(){
            translate([-fan_spacing/2, fan_spacing/2, 0])
            translate([-8, -8, 0])
            difference() {
                rounded_square(16, 16, 10, 6);
                translate([8, 8, 10+0.001]) press_nut(0, 0, 0, 10, 0, 0);
            }
            translate([-fan_spacing/2, -fan_spacing/2, 0])
            translate([-8, -8, 0])
            difference() {
                rounded_square(16, 16, 10, 6);
                translate([8, 8, 10+0.001]) press_nut(0, 0, 0, 10, 0, 0);
            }

        }
        translate([case_width/2-fan_size, case_height/2, -cover_thickness])
        group(){
            translate([-fan_spacing/2, fan_spacing/2, 0])
            translate([-8, -8, 0])
            difference() {
                rounded_square(16, 16, 10, 6);
                translate([8, 8, 10+0.001]) press_nut(0, 0, 0, 10, 0, 0);
            }
            translate([-fan_spacing/2, -fan_spacing/2, 0])
            translate([-8, -8, 0])
            difference() {
                rounded_square(16, 16, 10, 6);
                translate([8, 8, 10+0.001]) press_nut(0, 0, 0, 10, 0, 0);
            }
            translate([fan_spacing/2, fan_spacing/2, 0])
            translate([-8, -8, 0])
            difference() {
                rounded_square(16, 16, 10, 6);
                translate([8, 8, 10+0.001]) press_nut(0, 0, 0, 10, 0, 0);
            }
            translate([fan_spacing/2, -fan_spacing/2, 0])
            translate([-8, -8, 0])
            difference() {
                rounded_square(16, 16, 10, 6);
                translate([8, 8, 10+0.001]) press_nut(0, 0, 0, 10, 0, 0);
            }

        }
    }
}

module front_panel() {
    front_panel_half();
    translate([case_width, case_height, 0]) rotate([0, 0, 180]) front_panel_half();
    translate([case_width/2-logo_x/2, case_height/2-logo_y/2, -cover_thickness*3/2])
        logo();
    translate([case_wall+front_alignment_width/2, case_wall+front_alignment_length/2, -3*cover_thickness/2])
        blind_control_unit();
    translate([case_width-case_wall-front_alignment_width/2, case_wall+front_alignment_length/2, -3*cover_thickness/2])
        control_unit();
}

module front_panel_cutout() {
    $fn = 60;
    translate([case_wall+front_alignment_width/2, case_wall+front_alignment_length/2, front_alignment_height]) front_mount_cutout();
    translate([case_width-case_wall-front_alignment_width/2, case_wall+front_alignment_length/2, front_alignment_height]) front_mount_cutout();
}

module print_front() {
    translate([0, 0, cover_thickness]) front_panel_half();
}


//front_panel();
//% front_panel_cutout();

//print_front();
