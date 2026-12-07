include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>
include <parameters.scad>

// TODO: move to parameters.scad when finalizing design


/* Socket Mount */
bulb_hook_width = 8.5;
bulb_hook_depth = 26;
bulb_hook_thickness = 1.5;

socket_mount_width = 50;
socket_mount_depth = bulb_hook_depth*2+wirehole_diameter+5;
socket_mount_thickness = 10; // Example value, replace with actual desired thickness

screwhole_y1 = 5;
screwhole_y2 = 17;


y_position_bulb_hook = 10;




module femaleDovetail() {
        dovetail("female", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor=BOT, orient=UP);
}


module socketMount() {
difference() {
    cuboid(
        [socket_mount_width, socket_mount_depth, socket_mount_thickness],
        rounding = corner_radius,
        edges = "Z",
        anchor = BOT
    );

    
    femaleDovetail();

    cuboid(
    [wirehole_diameter, wirehole_diameter, socket_mount_thickness ],
    rounding = corner_radius,
    edges = "Z",
    anchor = BOT
    );

    translate([0, socket_mount_depth/3 - 2.5, socket_mount_thickness - bulb_hook_thickness])
    bulbHook();

    screws();

    mirror([0,1,0])
        translate([0, socket_mount_depth/3 - 2.5, socket_mount_thickness - bulb_hook_thickness])
            bulbHook();

    mirror([0,1,0])
        screws();
}}

module bulbHook() {
    cuboid(
    [bulb_hook_width, bulb_hook_depth, bulb_hook_thickness ],
    rounding = 1,
    edges = "Z",
    anchor = BOT
    );
}


module screws() {
    y_offset = socket_mount_depth/3 - 2.5;
    union() {
    translate([0,y_position_bulb_hook+y_offset - screwhole_y1,dovetail_height])
        screw_hole(spec="M4", length=8, head="button", anchor=TOP, counterbore=3, orient=DOWN);

    translate([0,y_position_bulb_hook+y_offset - screwhole_y2,dovetail_height])
        screw_hole(spec="M4", length=8, head="button", anchor=TOP, counterbore=3, orient=DOWN);
    }
}


// socketMount();