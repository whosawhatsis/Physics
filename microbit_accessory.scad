// File microbit_accessory.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

loadcell = true;
flipped = false;
//for PCB accessory or battery pack
width = 20; // [20:ultrasonic, 20:loadcell, 25:battery]
//for ultrasonic sensor alignment
lip = 0;
//count, diameter (mm)
weights = [0, 33]; 

/* [Leave these alone] */
//increase to grip microbit more tightly
slot_tension = .2;
//banana plug hole diameter (mm)
hole = 5;
//to reduce stress concentration on layer boundary
fillet_radius = 2;
//use the slower minkowski function for a smoother fillet when rendering
smooth_fillet = false;

$fs = .2;
$fa = 2;

holes = [-21.5, -11.5, 0, 11.5, 21.5];
labels = ["0", "1", "2", "3v", "gnd"];

difference() {
	translate([0, 0, 0]) union() {
		linear_extrude(25, convexity = 5) offset(3) offset(-2) square([55, width + 2], center = true);
		translate([0, -lip / 2, 0]) linear_extrude(3, convexity = 5) offset(3) offset(-2) square([55, width + 2 + lip], center = true);
		if(weights[0]) linear_extrude(10, convexity = 5) offset(-5) offset(5) {
			offset(3) offset(-2) square([55, width + 2], center = true);
			translate([0, -weights[1] / 4, 0]) offset(1) square([min(55, weights[0] * weights[1]), width + 6 + weights[1] / 2], center = true);
			translate([0, -(weights[1] + width) / 2 - 3, 0]) {
				square([1, weights[1]], center = true);
				offset(1) hull() for(x = [0:weights[0] - 1]) translate([(x - (weights[0] - 1) / 2) * (weights[1] + 1), 0, 0]) circle(weights[1] / 2);
			}
		}
		if(!flipped) translate([0, 10, 0]) linear_extrude(13, convexity = 5) offset(3) offset(-2) square([55, width + 2], center = true);
		
		if(loadcell) {
			linear_extrude(12.7 + 5 , convexity = 5) offset(-5) offset(7) offset(-2) {
				translate([22, -width / 2 - 30, 0]) {
					square([10, 25]);
					square([6.5, 40]);
				}
				offset(3) offset(-2) square([55, width + 2], center = true);
			}
			linear_extrude(5, convexity = 5) offset(-5) offset(8) offset(-2) {
				square([55, width + 2], center = true);
				translate([-35, -width / 2 + 10, 0]) difference() {
					circle(15);
					circle(10);
				}
			}
		}
	}
	
	if(weights[0]) translate([0, -(weights[1] + width) / 2 - 3, 1]) linear_extrude(10, convexity = 5) for(x = [0:weights[0] - 1]) translate([(x - (weights[0] - 1) / 2) * (weights[1] + 1), 0, 0]) circle(weights[1] / 2);
	
	difference() {
		if(fillet_radius && smooth_fillet && !$preview) minkowski(convexity = 5) {
			translate([0, 0, fillet_radius]) sphere(fillet_radius);
			translate([0, 0, 13]) linear_extrude(25, convexity = 5) offset(-fillet_radius) inset();
		}
		else union() for(i = [0:.1:fillet_radius]) translate([0, 0, 13 + fillet_radius - i]) linear_extrude(25, convexity = 5) offset(-fillet_radius * (1 - sqrt(1 - (i / fillet_radius)^2))) inset();
		linear_extrude(18, convexity = 5) difference() {
			offset(3) offset(-2) square([15, width - 10], center = true);
			offset(2) offset(-2) square([15, width - 10], center = true);
		}
	}
	
	if(loadcell) translate([22, 0, 12.7 / 2 + 5]) rotate([90, 0, -90]) for(i = [0, 1]) translate([width / 2 + 10 + i * 15, 0, 0]) {
		linear_extrude(100, center = true) circle(5.3/2);
		linear_extrude(100) circle(5);
	}

	if(!flipped) translate([0, width / 2 + 6, 13]) rotate([0, 180, 0]) microbit_slot();
	else translate([0, width / 2 - 4, 0]) microbit_slot();
}

if(loadcell) translate([45, 0, 6]) rotate(-90) difference() {
	linear_extrude(12, center = true, convexity = 5) offset(2) offset(-3) offset(1) difference() {
		translate([-40, 0, 0]) square([65, 25]);
		translate([0, 0, 0]) square([40, 2.5]);
		translate([0, 0, 0]) square([32 + 2, 10], center = true);
		circle(6, $fn = 4);
	}
	translate([0, 25, 0]) rotate([0, 90, 0]) linear_extrude(33, center = true) offset(-2) offset(2) difference() {
		square([20, 50], center = true);
		square([12, 40], center = true);
	}
	rotate([-90, 0, 0]) for(i = [-20, -35]) translate([i, 0, 15]) {
		cylinder(r = 4.2/2, h = 100, center = true);
		cylinder(r = 8.2/2, h = 100);
	}
	rotate([-90, 0, 0]) for(i = [0, -20, -35]) translate([0, 0, 15]) cylinder(r = 4.2/2, h = 100, center = true);
	translate([-40, 6.5, 0]) rotate([90, 0, 90]) linear_extrude(.5, center = true) union() {
		difference() {
			translate([2, 0, 0]) circle(3, $fn = 4);
			square(6, center = true);
		}
		square([6, 1], center = true);
	}
}

%render() if(loadcell) translate([38.35, -width / 2 + 10, 12.7 / 2 + 5]) rotate([90, 0, -90]) loadcell();

module inset() offset(2) offset(-2) difference() {
	union() {
		offset(2) offset(-2) square([55, width + 2], center = true);
		square([13, width + 10], center = true);
		for(y = [-1, 1]) translate([0, y * (width / 2 + 12), 0]) square(20, center = true);
	}
	for(x = [-1, 1], y = [1, -1]) translate([x * 6.5, y * (width / 2 + 1), 0]) circle();
}

module microbit_slot() {
	%translate([0, -6, -11]) rotate([-90, 0, 0]) import("microbit_reference.stl");
	difference() {
		linear_extrude(11.2) square([53, 2.2], center = true);
		for(x = [-1, 1]) translate([x * 16.5, 0, 12]) cube([1, 10, 2.5], center = true);
		for(x = [-1, 1],y = [0, 1]) hull() for(z = [0, 1]) translate([x * (y ? 24.5 : 4), (y ? -1 : 1) * (3 + 1.5 / 2 - slot_tension / 2), 4 + z * 10]) sphere(3);
	}
	hull() {
		linear_extrude(4, center = true) square([53, 2.2], center = true);
		linear_extrude(.1, center = true) offset(1) square([53, 2.2], center = true);
	}
	rotate([-90, 0, 0]) translate([0, -6, 5.75]) linear_extrude(100, convexity = 10) for(i = [0:4]) translate([holes[i], -3.8, 0]) text(labels[i], size = 3.5, halign = "center", valign = "center");
	rotate([-90, 0, 0]) translate([0, 0, -15]) linear_extrude(100, convexity = 10) for(x = holes) translate([x, -3.8, 0]) circle(hole / 2);
}

module loadcell() difference() {
	linear_extrude(12.7, center = true, convexity = 5) difference() {
		square([80, 12.7], center = true);
		for(i = [0, 1]) translate([20 + i * 15, 0, 0]) circle(5/2);
		for(i = [0, 1]) translate([-20 + i * -15, 0, 0]) circle(4/2);
	}
	rotate([90, 0, 0]) for(i = [-1, 1]) translate([i * 4, 0, 0]) cylinder(r = 5.5, h = 13, center = true);
}