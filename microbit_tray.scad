// File microbit_tray.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

clearance = .25;

%translate([0, .75, 1]) import("microbit_reference.stl");

$fs = .2;
$fa = 2;

difference() {
	linear_extrude(8) difference() {
		offset(3 + clearance + 1) offset(-3) square([52, 42], center = true);
		for(i = [-21.5, -11.5, 0, 11.5, 21.5]) translate([i, -14, 0]) circle(2.5);
	}
	translate([0, 0, 11.1333]) rotate([0, 180, 0]) {
		linear_extrude(5) offset(3 + clearance) offset(-3) square([52, 42], center = true);
		linear_extrude(8.5) intersection() {
			offset(3) offset(-3) translate([0, 9, 0]) square([52 - 4, 42], center = true);
			square([52, 42], center = true);
		}
		linear_extrude(20.5) translate([19.6, 17, 0]) hull() {
			offset(2) offset(-2) square([9, 13], center = true);
			offset(2) offset(-2) translate([0, 4, 0]) square([6, 8], center = true);
			*translate([0, 0, 0]) square([8, 8], center = true);
		}
		translate([10, 18, 0]) {
			linear_extrude(11) offset(.5) square(6, center = true);
			linear_extrude(30) circle(2);
		}
		translate([0, 16, 3.2]) rotate([-90, 0, 0]) linear_extrude(100) offset(2) offset(-2) square([12, 11], center = true);
	}
}
