// File pencil_annulus_top.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

pencil = 7.2;
volume = 50000;
height = 0;
id = 80;
od = 100;
calc_volume = height * (od^2 - id^2) / 4;
calc_height = volume / PI / (od^2 - id^2) * 4;
calc_id = 2 * sqrt(-volume / height / PI + od^2 / 4);
calc_od = 2 * sqrt(volume / height / PI + id^2 / 4);
wall = 1;

echo(str("volume: ", volume ? volume : calc_volume));
echo(str("height: ", height ? height : calc_height));
echo(str("id: ", id ? id : calc_id));
echo(str("od: ", od ? od : calc_od));

$fs = .2;
$fa = 2;

linear_extrude(height ? height : calc_height) {
	difference() {
		circle((od ? od : calc_od) / 2);
		circle((id ? id : calc_id) / 2);
	}

	difference() {
		union() {
			offset(wall) pencil();
			for(a = [0:120:359]) rotate(a) translate([(id ? id : calc_id) / 4, 0, 0]) square([(id ? id : calc_id) / 2, 1], center = true);
		}
		pencil();
	}
}

module pencil() difference() {
	circle(r = pencil / 2 / cos(180 / 6), $fn = 6);
	for(a = [0:60:359]) rotate(a) translate([0, pencil / 2, 0]) circle(.25, $fn = 4);
}