// Example model created from the OpenSCAD project template.
//
// The parameters below appear in OpenSCAD's Customizer. Replace them and the
// geometry with your own project, or point MODEL at another .scad file in the
// Makefile.

include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>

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
screw_spec = "M5";
screw_length = thickness*2;
screw_counterbore_depth = thickness;
screw_head = "flat";
screw_space_to_edge = 6;



module  joinWallplateAndDovetail() {
        union() {
            translate([0, 0, thickness])
                maleDovetail();

            cuboid(
                [width, depth, thickness],
                rounding = corner_radius,
                edges = "Z",
                anchor = BOT
            );
        }
}

module addCableChannel() {
        difference() {
            joinWallplateAndDovetail();

            cuboid(
                    [wirehole_diameter, wirehole_diameter, wirehole_height],
                    rounding = 0,
                    edges = "Z",
                    anchor = BOT
                );
    }
}

module screws() {
    union() {
    translate([width/2 - screw_space_to_edge, depth/2 - screw_space_to_edge, thickness*2])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);

    translate([-width/2 + screw_space_to_edge, depth/2 - screw_space_to_edge, thickness*2])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);

    translate([-width/2 + screw_space_to_edge, -depth/2 + screw_space_to_edge, thickness*2 ])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);

    translate([width/2 - screw_space_to_edge, -depth/2 + screw_space_to_edge, thickness*2])
        screw_hole(spec=screw_spec, length=screw_length,head=screw_head, anchor=TOP, counterbore=screw_counterbore_depth);
    }
}




module femaleDovetail() {
    dovetail("female", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor = BOT);
}


module maleDovetail() {
    dovetail("male", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor = BOT);
}


module wallplate() {
    difference() {
        addCableChannel();
        screws();
    }
}

wallplate();