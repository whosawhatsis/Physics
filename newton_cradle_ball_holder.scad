// File newton_cradle_ball_holder.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

spheresize = 25.4;
band = 8;
gap = 6;
hole = 3;
wall = 2.5;
thinwall = 1;
width = 70;
height = 76;// - 24;
flag = 0;//12;

$fa = 2;
$fs = .2;

difference() {
	union() {
		rotate_extrude() intersection() {
			circle(spheresize / 2 + wall);
			translate([0, -band / 2, 0]) square([100, band]);
		}
		linear_extrude(band, center = true, convexity = 5) difference() {
			polygon([[0, 0], [width / 2, height + band / 2], [-width / 2, height + band / 2]]);
			offset(-thinwall) polygon(2 * [[0, 0], [width / 2, height + band / 2], [-width / 2, height + band / 2]]);
		}
		translate([0, height + band / 2, 0]) rotate([0, 90, 0]) linear_extrude(width + 20, center = true, convexity = 5) union() {
			circle(band / 2, $fn = 4);
			translate([0, band / 2, 0]) square(band, center = true);
		}
	}
	linear_extrude(band + 1, center = true) for(i = [0, 1]) mirror([i, 0, 0]) translate([width / 2 + 10, height - band / 2, 0]) rotate(10) square(100);
	sphere(spheresize / 2);
	translate([0, spheresize / 2, 0]) cube([gap, spheresize, band + 2], center = true);
}

if(flag) intersection() {
	translate([0, 0, -band / 2]) linear_extrude((height + spheresize / 2 + flag) * sin(20)) square(height * 2, center = true);
	translate([0, height - band / 2, 0]) rotate([0, 90, 0]) rotate_extrude() translate([-height + band / 2, 0, 0]) {
		translate([-spheresize / 2 - flag, -thinwall / 2, 0]) square([flag, thinwall]);
		intersection() {
			difference() {
				circle(spheresize / 2 + thinwall);
				circle(spheresize / 2);
			}
			translate([-spheresize / 2, 0, 0]) square([spheresize, flag], center = true);
		}
	}
}