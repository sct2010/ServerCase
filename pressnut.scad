// Server Case
// https://github.com/sct2010/ServerCase
//
// 
// Copyright (c) 2025, Tobias Schmid
//
// brass insert

module press_nut(x, y, z, l, rotx, roty) {
	translate([x, y, z])
    rotate([180 + rotx, roty, 0])
    group(){
        cylinder(h=0.5, r=2.3, center=false);
        translate([0, 0, 0.49])
        cylinder(h=l, r=2.1, center=false);
    }   
}
