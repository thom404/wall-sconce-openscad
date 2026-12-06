
include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>
include <parameters.scad>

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


module maleDovetail() {
    dovetail("male", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor = BOT);
}


module wallplate() {
    difference() {
        addCableChannel();
        screws();
    }
}