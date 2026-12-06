// Example model created from the OpenSCAD project template.
//
// The parameters below appear in OpenSCAD's Customizer. Replace them and the
// geometry with your own project, or point MODEL at another .scad file in the
// Makefile.

include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>


include <./wallplate.scad>

/* [Size] */
width = 40;           //
depth = 200;          // 
thickness = 5;       //

/* [Features] */
hole_diameter = 4.5; // [1:0.5:20]
corner_radius = 4.5;   // [0:0.5:15]


/* [Joiners] */
dovetail_width = width/2;
dovetail_height = thickness;
dovetail_slide = depth;

/* [Wirehole] */
wirehole_diameter = dovetail_width + 1; //
wirehole_height = thickness + dovetail_height;

/* [Screw Holes see github.com/BelfrySCAD/BOSL2/wiki/screws.scad for reference] */
// TODO: Implement parameter after inital screw hole placement


translate([0, 0, -thickness]) {
    wallplate();
}




module base() {
    difference() {
        cuboid(
                    [width, depth, thickness*2],
                    rounding = corner_radius,
                    edges = "Z",
                    anchor = BOT
                );
        }

        translate([0, 0, thickness]) {
            femaleDovetail();
        }
    }


*base();