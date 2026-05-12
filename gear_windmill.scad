// File gear_windmill.scad 
// (c) 2026 Rich Cameron, for the book Make: Physics
// Licensed under a Creative Commons, Attribution,
// CC-BY 4.0 international license, per
// https://creativecommons.org/licenses/by/4.0/
// Attribute to Rich Cameron, at
// repository github.com/whosawhatsis/Physics

assembly_preview = true;

generate_base = true;
generate_block = true;
generate_gears = true;

/* [Skewers] */
// adjust for skewer fit
leg_d = 3.4;
// skewer length
leg_l = 240;
// skewer angle
leg_angle = 15;

/* [gears] */
//Number of teeth for the smaller and larger gears
teeth = [10, 50];
//Gear module
mod = 1.5;
//Angle used for generating the shape of the gear teeth
pressure_angle = 14.5;
//Height of each gear (axial dimension)
height = mod * 5;
plate_offset = 10;

/* [tolerance and fit] */
//shaft diameter
shaft = 8;
shaft_groove = 20 / PI;
//clearance between gears
clearance = .2;
//bearing od (or shaft diameter + a loose tolerance if not using bearings)
bearing = shaft + .6;

/* [body] */
//Base thickness
base = 3;
//block length
block = 35;

$fs = .2;
$fa = 2;

if(assembly_preview && $preview) {
	base();
	translate([0, block / 2, shaft]) rotate([90, 180, 0]) translate([0, -(leg_l * cos(leg_angle) + (leg_d / 2 + 2.5) * sin(leg_angle)), -height / 2 - 1.01]) {
		translate([0, 0, height / 2 + 1.01]) block();
		fan_gear();
		driven_gear();
	}
} else {
	if(generate_base) translate([leg_l * sin(leg_angle) + 10, 0, 0]) base();
	if(generate_block) translate([-10, -10, 0]) rotate(180) block();
	if(generate_gears) {
		translate([-50, -25, height / 2 + plate_offset + 2]) fan_gear();
		translate([-mod * teeth[1] / 2 - 5, 0, height / 2]) driven_gear();
	}
}


module fan_gear() for(i = [0]) translate([0, gear_offset(i), 0]) difference() {
	union() {
		intersection() {
			rotate((sum(teeth, i) + .5) * 180 / teeth[i]) herringbone(thick = height * 2, angle = 2 * 360 / teeth[i] * ((i % 2) ? 1 : -1)) gear(teeth[i]);
			translate([-1000, -1000, -height / 2 - plate_offset - 2]) cube([2000, 2000, 2 + plate_offset + height]);
			rotate_extrude() hull() {
				translate([0, -height / 2, 0]) square([1, height]);
				translate([0, -mod * teeth[i]  /2, 0]) square(1);
				translate([mod * teeth[i] / 2 - height / 4 + mod * 1, 0, 0]) scale([.5, 1, 1]) circle(height / 2);
			}
		}
		translate([0, 0, 0]) cylinder(r = shaft / 2, height + block + 20);
		translate([0, 0, height / 2]) cylinder(r = shaft / 2 + 2, 1);
		translate([0, 0, -height / 2 - plate_offset - 2]) cylinder(r = mod * teeth[i] / 2 - mod * 1.3, h = 2 + plate_offset + height);
		translate([0, 0, -height / 2 - plate_offset - 2]) cylinder(r = 25, h = 2);
	}
	#linear_extrude((height + block + 50) * 2, center = true) difference() {
		circle(leg_d /2 + .2);
		for(a = [0:120:359]) rotate(a) translate([0, leg_d / 2 + 1, 0]) circle(1);
	}
	rotate_extrude() hull() for(i = [0, 1]) translate([shaft_groove / 2, height + block + 3 + i * 10, 0]) rotate(-45) square(3);
	*difference() {
		linear_extrude(100, twist = 100 * 180 / shaft) for(a = [0, 90]) rotate(a) square([shaft - 4, .2], center = true);
		translate([0, 0, height + block + 1]) rotate([0, 90, 0]) cylinder(r = 1.5, h = shaft + 1, center = true);
	}
	translate([0, 0, height + block]) rotate([0, 90, 0]) cylinder(r = 1.5, h = shaft + 1, center = true);
}

module driven_gear() for(i = [1:len(teeth) - 1]) translate([0, gear_offset(i), 0]) difference() {
	union() {
		intersection() {
			rotate((sum(teeth, i) + .5) * 180 / teeth[i]) herringbone(thick = height, angle = 360 / teeth[i] * ((i % 2) ? 1 : -1)) gear(teeth[i]);
			rotate_extrude() hull() {
				translate([0, -height, 0]) square([1, height * 2]);
				translate([mod * teeth[i] / 2 - height / 4 + mod * 1, 0, 0]) scale([.5, 1, 1]) circle(height / 2);
			}
		}
		translate([0, 0, 0]) cylinder(r = shaft / 2, height + block + 20);
	}
	#linear_extrude(height + block + 50) difference() {
		circle(leg_d /2 + .2);
		for(a = [0:120:359]) rotate(a) translate([0, leg_d / 2 + 1, 0]) circle(1);
	}
	rotate_extrude() hull() for(i = [0, 1]) translate([shaft_groove / 2, height + block + 3 + i * 10, 0]) rotate(-45) square(3);
	*difference() {
		linear_extrude(100, twist = 100 * 180 / shaft) for(a = [0, 90]) rotate(a) square([shaft - 3, .2], center = true);
		translate([0, 0, height + block + 1]) rotate([0, 90, 0]) cylinder(r = 1.5, h = shaft + 1, center = true);
	}
	translate([0, 0, height + block]) rotate([0, 90, 0]) cylinder(r = 1.5, h = shaft + 1, center = true);
	linear_extrude(height + 1, center = true, convexity = 5) offset(2) offset(-2) difference() {
		circle(mod * teeth[i] / 2 - mod * 1.25 - 3);
		circle(shaft / 2 + 1);
		for(a = [0:120:359]) rotate(a) translate([-.5, 0, 0]) square([1, mod * teeth[i]]);
	}
}


module block() difference() {
	linear_extrude(block, convexity = 5) difference() {
		offset(3) offset(-3) hull() for(i = [0:len(teeth) - 1]) translate([0, gear_offset(i), 0]) square(bearing + 10, center = true);
		for(i = [0:len(teeth) - 1]) translate([0, gear_offset(i), 0]) circle(bearing / 2);
	}
	#rotate([90, 180, 0]) {
		for(a = [45:90:359]) translate([0, -block / 2, -shaft]) rotate(a) translate([shaft / 2, 0, 0]) rotate([0, 180 - leg_angle, 0]) cylinder(r = leg_d / 2, h = leg_l);
	}
}

module base() {
	translate([0, 0, (leg_d / 2 + 2.5) * sin(leg_angle)]) for(a = [45:90:359]) rotate(a) translate([shaft / 2 + leg_l * sin(leg_angle), 0, 0]) rotate([0, 180 - leg_angle, 0]) mirror([0, 0, 1]) difference() {
		hull() {
			cylinder(r = leg_d / 2 + 2.5, h = 25);
			rotate([0, -leg_angle, 0]) translate([10, 0, 0]) cylinder(r = .5, h = 1);
		}
		linear_extrude(100) difference() {
			circle(leg_d / 2 + 1);
			difference() {
				union() for(a = [0:120:359]) rotate(a) translate([leg_d / 2, 0, 0]) square([leg_d, 1.2], center = true);
				#union() for(a = [0:120:359]) rotate(a) translate([-leg_d / 2, 0, 0]) square([leg_d, leg_d * sin(45)], center = true);
			}
		}
		#%cylinder(r = leg_d / 2, h = leg_l);
	}
	
	linear_extrude(max(3, 2 * (leg_d / 2 + 2.5) * sin(leg_angle))) hull() for(a = [45:90:359]) rotate(a) translate([shaft / 2 + leg_l * sin(leg_angle), 0, 0]) rotate([0, 180 - leg_angle, 0]) circle(leg_d / 2 + 2.5);
}

function gear_offset(n) = (n > 0) ? mod * (teeth[n] + teeth[n - 1]) / 2 + clearance + gear_offset(n - 1) : 0;
function sum(v, n) = (n < 0) ? 0 : v[n] + sum(v, n - 1);

module herringbone(thick = 12, angle = 0)
  for(m = [0, 1]) mirror([0, 0, m])
    linear_extrude(thick / 2, twist = angle, convexity = 5)
      children();

module gear(teeth, mod = mod, bore = 0) {
  baser = teeth * cos(pressure_angle);
  difference() {
    scale(mod / 2) offset(-1.2) offset(1.2) union() {
      circle(teeth - 2.5);
      for(tooth = [0:teeth]) rotate(tooth * 360 / teeth)
        intersection() {
          circle(teeth + 2);
          intersection_for(i = [0, 1]) mirror([i, 0, 0])
            rotate(-360 / teeth / 4)
              polygon([
                for(i = [-teeth / 10:.1:teeth / 2])
                  sqrt(sign(i) * (2 * PI * i)^2 + baser^2) * [
                    -sign(i) * 
                    sin(
                      i * 360 / baser -
                      atan2(2 * PI * i, baser)
                    ),
                    cos(
                      i * 360 / baser -
                      atan2(2 * PI * abs(i), baser)
                    )
                  ]
              ]);
        }
    }
    circle(bore);
  }
}