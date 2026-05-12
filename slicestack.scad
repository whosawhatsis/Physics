// File slicestack.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

slice = 2;
xmin = 0; // Minimum value of x, mm
xmax = 100; // Maximum value of x, mm
ymin = 0; // Minimum value of y, mm
ymax = 40; // Maximum value of y, mm
v = 30; // Velocity, m/s

function f(x, y) = 3 + max(
	-9.8 * x^2 / (2 * v^2 * cos(y)^2) + x * tan(y),
	0
);

for(y = [ymin:slice:ymax])
	translate([0, y, 0]) rotate([90, 0, 0]) linear_extrude(slice)
	polygon(concat([
		[100, 3],
		[100, 0],
		[0, 0]],
		[for(x = [xmin:0.5:xmax]) [x, f(x, y)]
	]));