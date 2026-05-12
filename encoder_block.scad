// File encoder_block.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

shaft_d = 5;
shaft_flat = 3.5;
double_flat = true;
bearing = [3.8, 13.2, 4]; // [id, od, width], with fit clearances
encoder_wheel = [25.8, 2.5, 5]; // [od, thickness, number of slots]
spool = [50 / PI, 20]; // [diameter, length]

$fs = .2;
$fa = 2;

rotate(-90) translate([20, 0, shaft_flat / 2 - (double_flat ? 0 : (shaft_d - shaft_flat) / 2)]) 
rotate([90, 0, 0]) {
	%for(i = [0, 1]) mirror([0, 0, i]) translate([0, 0, 7]) linear_extrude(bearing[2]) difference() {
		circle(bearing[1] / 2);
		circle(bearing[0] / 2);
	}

	linear_extrude(14, center = true) shaft();
	translate([0, 0, -encoder_wheel[1] / 2 - .5]) linear_extrude(1, center = true) shaft(shaft_d + 2);
	translate([0, 0, -7 - bearing[2]]) linear_extrude(14 + bearing[2] * 2 + spool[1]) shaft(bearing[0]);
}

if(encoder_wheel[2])
//rotate([90, 0, 0]) translate([0, 0, -encoder_wheel[1] / 2]) 
translate([0, encoder_wheel[0] / 2 + 15, 0]) {
		linear_extrude(encoder_wheel[1]) difference() {
			circle(encoder_wheel[0] / 2);
			for(a = [0:360 / encoder_wheel[2]:359]) rotate(a) intersection() {
				difference() {
					circle(encoder_wheel[0] / 2 - 1);
					circle(encoder_wheel[0] / 2 - 5);
				}
				intersection_for(i = [0, 1]) mirror([0, i, 0]) rotate(-90 / encoder_wheel[2]) square(encoder_wheel[0]);
				//%translate([encoder_wheel[0] / 2 - 3, 0, 0]) square([4, 1.5], center = true);
			}
			offset(.3) shaft();
		}
		linear_extrude(encoder_wheel[1] + 1) difference() {
			offset(1.3) shaft();
			offset(.3) shaft();
		}
	}

//rotate([-90, 0, 0]) translate([0, 0, -7 - bearing[2] - spool[1]])
translate([-12 - spool[0] / 2, 0, 0]) 
{
	linear_extrude(.6) difference() {
		circle(9);
		offset(.3) shaft(bearing[0]);
	}
	linear_extrude(spool[1] - .2) difference() {
		circle(spool[0] / 2);
		offset(.3) shaft(bearing[0]);
	}
	linear_extrude(spool[1]) difference() {
		offset(1.2) shaft(bearing[0]);
		offset(.3) shaft(bearing[0]);
	}
}


translate([0, 0, 10]) difference() {
	translate([7.5, 0, 0]) cube([35, 23, 20], center = true);
	translate([encoder_wheel[0] / 2 + 5, 0, 28]) rotate(90) {
			%rotate([-90, 0, 0]) import("optointerupter_reference.stl");
		translate([0, 1, -32.5]) {
			cube([16, 2, 100], center = true);
			for(x = [-1, 1]) translate([2.54 * 2 * x, 0, 0]) cube([1, 4, 100], center = true);
			translate([-7, 0, 1]) cube([14, 11, 100]);
			translate([-3, 0, -50]) cube([6, 100, 100]);
		}
	}
	rotate([90, 0, 0]) {
		cylinder(r = shaft_d / 2 + 1, h = 100, center = true);
		for(i = [0, 1]) mirror([0, 0, i]) translate([0, 0, 7]) cylinder(r = bearing[1] / 2, h = 100);
	}
}
	

module shaft(d = shaft_d) intersection() {
	circle(d / 2);
	translate([0, double_flat ? 0 : (shaft_d - shaft_flat) / 2, 0]) square([d, shaft_flat], center = true);
}