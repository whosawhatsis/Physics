// File microbit_banana_plug_spacer.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

%translate([0, .75, 0]) import("microbit_reference.stl");

hole = 5;
wall = 1.6;

$fs = .2;
$fa = 2;

linear_extrude(5) difference() {
	offset(wall) hull() holes();
	holes();
}
	
module holes() for(i = [-21.5, -11.5, 0, 11.5, 21.5]) translate([i, -14, 0]) circle(hole / 2);
