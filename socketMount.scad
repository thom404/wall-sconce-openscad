include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>
include <parameters.scad>

// TODO: move to parameters.scad when finalizing design
/* Socket Mount */
socket_mount_width = 40; // Example value, replace with actual desired width
socket_mount_depth = 50; // Example value, replace with actual desired depth
socket_mount_thickness = 10; // Example value, replace with actual desired thickness


module femaleDovetail() {
    dovetail("female", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor = BOT);
}


module socketMount() {
difference() {
    cuboid(
        [socket_mount_width, socket_mount_depth, socket_mount_thickness],
        rounding = corner_radius,
        edges = "Z",
        anchor = BOT
    );

    translate([0, 0, socket_mount_thickness]) {
        femaleDovetail();
    }
}}

color("green")
    socketMount();