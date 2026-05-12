// File t_pendulum.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

spheresize = 25.4;
band = 8;
gap = 6;
hole = 5;
wall = 2.5;
thinwall = 1;
width = 70;
height = 140;
thickwall = 10;

$fa = 2;
$fs = .2;

difference() {
	union() {
		for(i = [1, -1]) translate([i * width / 2, 0, 0]) rotate_extrude() intersection() {
			circle(spheresize / 2 + wall);
			translate([0, -band / 2, 0]) square([100, band]);
		}
		linear_extrude(band, center = true, convexity = 5) {
			square([width, thickwall], center = true);
			hull() for(i = [0, 1]) translate([0, i * height, 0]) circle(thickwall / 2);
			translate([0, height, 0]) circle(hole / 2 + wall);
		}
	}
	translate([0, height, 0]) cylinder(r = hole / 2, h = band +1, center = true);
	for(i = [1, -1]) translate([i * width / 2, 0, 0]) {
		sphere(spheresize / 2);
		rotate(i * 45) translate([0, spheresize / 2, 0]) cube([gap, spheresize, band + 2], center = true);
	}
}