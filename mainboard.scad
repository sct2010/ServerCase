// Parametric Mini-ITX Case
// https://github.com/eclecticc/ParametricCase
//
// BSD 2-Clause License
// Copyright (c) 2018, Nirav Patel, http://eclecti.cc
//
// Motherboard modules

include <parameters.scad>;

// Base PCB dimensions
//atx = [170, 170, pcb_thickness]; // mini itx
atx = [9.6*25.4, 9.6*25.4, pcb_thickness]; // m atx

// Motherboard mounting hold diameter and offsets (relative to top rear corner in inch)
atx_hole = 3.96;
atx_hole_b = [0.4*25.4, 8.25*25.4];
atx_hole_c = [0.4*25.4, 6.45*25.4];
atx_hole_f = [1.3*25.4, 0.25*25.4];
atx_hole_h = [6.5*25.4, 6.45*25.4];
atx_hole_j = [6.5*25.4, 0.25*25.4];
atx_hole_l = [9.35*25.4, 6.45*25.4];
atx_hole_m = [9.35*25.4, 0.25*25.4];
atx_hole_r = [6.5*25.4, 9.05*25.4];
atx_hole_s = [6.5*25.4, 8.25*25.4];


// Keepouts on top and bottom of board
atx_bottom_keepout = 0.25 * 25.4;

// AM4 Socket specs
am4_holes = [80, 95, 54, 90]; // Center not measured
am4_socket = [40, 40, 7.35]; // Not measured

// Offset from origin corner of motherboard to the base of the PCI-e card
pci_e_offset = [46.94+10.16, 47.29-45.72+6.35, 114.55-111.15];

module motherboard_atx(show_keepouts, socket_holes, socket) {
    area_a_keepout = [27, 15, 170-27-30, 170-15, 57];
    area_b_keepout = [0, 0, 170, 15, 16];
    area_c_keepout = [170-30, 15, 30, 170-15, 38];
    area_d_keepout = [0, 15, 27, 170-15, 39];
    $fn = 20;
    
    difference() {
        union() {
            // The PCB
            color("Green", 1.0) {
                cube(atx);
            }
            /*translate([socket_holes[0]-socket[0]/2, socket_holes[1]-socket[1]/2, atx[2]]) {
                color("OldLace", 1.0) {
                    cube(socket);
                }
            }*/
        }
        
        // Mounting holes for the motherboard
        translate([0, atx[1], -extra/2]) {
            for (hole = [atx_hole_b, atx_hole_c, atx_hole_f, atx_hole_h, atx_hole_j, atx_hole_l, atx_hole_m, atx_hole_r, atx_hole_s]) {
                translate([hole[0], -hole[1], 0])
                cylinder(r = atx_hole/2, h = atx[2]+extra);
            }
        }
        
        // Mounting holes for the CPU cooler
        /*translate([socket_holes[0], socket_holes[1], -extra/2]) {
            for (i = [-socket_holes[2]/2, socket_holes[2]/2]) {
                for (j = [-socket_holes[3]/2, socket_holes[3]/2]) {
                    translate([i, j, 0]) cylinder(r = atx_hole/2, h = atx[2]+extra);
                }
            }
        }*/
    }
    
    // PCI-e slot
    color("DarkSlateGray", 1.0) {
        translate([pci_e_offset[0]-14.5, pci_e_offset[1]-7.5/2, atx[2]]) cube([89.0, 7.5, 11.25]);
    }
    
    // Keepouts for visualization purposes
    color("GreenYellow", 0.25) {
        if (show_keepouts == true) {
            translate([0, 0, -atx_bottom_keepout]) cube([atx[0], atx[1], atx_bottom_keepout]);
            
            for (keepout = [area_a_keepout, area_b_keepout, area_c_keepout, area_d_keepout]) {
                translate([keepout[0], keepout[1], miniitx[2]]) {
                    cube([keepout[2], keepout[3], keepout[4]]);
                }
            }
        }
    }
}

motherboard_back_edge = atx_hole_c[0]-12.27;
motherboard_back_panel_overhang = 158.75+7.52+6.35-atx[1];
motherboard_back_panel_lip = 2.54;
motherboard_back_panel_size = [158.75, 44.45];

module motherboard_back_panel_cutout() {
    // Cut-out for the back panel i/o
    translate([-extra/2+motherboard_back_edge-case_wall, atx[1]-atx_hole_c[1]+0.296*25.4, -2.24]) {
        cube([extra/2+case_wall+motherboard_back_edge+39, motherboard_back_panel_size[0], motherboard_back_panel_size[1]]);
        // Thin a 2.54mm area around the i/o down to a typical sheet metal thickness
        translate([0, -motherboard_back_panel_lip, -motherboard_back_panel_lip]) cube([extra/2+case_wall-1.2, 158.75+motherboard_back_panel_lip*2, 44.45+motherboard_back_panel_lip*2]);
    }
}

module motherboard_standoff() {
    translate([0, atx[1], -mainboard_standoff]) {
        for (hole = [atx_hole_b, atx_hole_c, atx_hole_f, atx_hole_h, atx_hole_j, atx_hole_l, atx_hole_m, atx_hole_r, atx_hole_s]) {
            translate([hole[0], -hole[1], 0])
                difference() {
                    cylinder(h=mainboard_standoff, r=4, center=false);
                    translate([0,0,1.5])
                    cylinder(h=mainboard_standoff, r=2.4, center=false);
                }
        }
    }
}

//motherboard_atx(false, am4_holes, am4_socket);
//% motherboard_back_panel_cutout();

//motherboard_standoff();