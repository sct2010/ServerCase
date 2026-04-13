// Server Case
// https://github.com/sct2010/ServerCase
//
//
// Copyright (c) 2025, Tobias Schmid
//
// rounded_square


module rounded_square(x, y, z, r ) {
    hull() {
        translate( [r, r, 0] ) cylinder(h=z, r=r, center=false);
        translate( [r, y - r, 0 ] ) cylinder(h=z, r=r, center=false);
        translate( [x - r, r, 0] ) cylinder(h=z, r=r, center=false);
        translate( [x - r, y - r, 0] ) cylinder(h=z, r=r, center=false);
    }
}
