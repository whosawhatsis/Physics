spheresize = 25.4;
// File newton_cradle_frame.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

balls = 5;
width = 70;
thick = 11;

$fs = .2;
$fa = 2;

difference() {
	linear_extrude(10) difference() {
		offset(thick * 2) offset(-thick * 1) square([width, spheresize * balls + thick], center = true);
		offset(thick * 1) offset(-thick * 1) square([width, spheresize * balls + thick], center = true);
	}
	for(x = [-1, 1], y = [.5:balls]) translate([x * width / 2, (y - balls / 2) * spheresize * .99, 5]) rotate([0, -90, 0]) linear_extrude(20, center = true) {
			hull() for(i = [0, 1]) translate([i * 10, 0, 0]) scale([2, 10, 1]) circle($fn = 4);
			scale([3, .5, 1]) circle($fn = 4);
		}
	circle(1, $fn = 4);
	for(x = [0, 1], y = [0, 1]) mirror([x, 0, 0]) mirror([0, y, 0]) translate([width / 2, (spheresize * balls + thick) / 2, 5.5]) rotate([0, 90, 45]) difference() {
		linear_extrude(2.5, center = true) hull() for(i = [0, 1]) translate([i * 104, 0, 0]) circle(5);
		rotate([0, 90, 0]) linear_extrude(500, center = true) for(i = [-1:1]) translate([(i ? -1 : 1) * 1.25, i * 3, 0]) circle(.5);
	}
}