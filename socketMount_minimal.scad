include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/transforms.scad>
include <parameters.scad>
include <clamp_screw.scad>




module femaleDovetail() {
        dovetail("female", width=dovetail_width, height=dovetail_height, slide=dovetail_slide, anchor=BOT, orient=UP);
}


module socketMount_minimal() {
difference() {
    cuboid(
        [socket_mount_width, socket_mount_depth, socket_mount_thickness],
        rounding = corner_radius,
        edges = "Z",
        anchor = BOT
    );

    
    femaleDovetail();

    fwd(clamping_thread_y_offset) up(dovetail_height)
        clamping_threaded_rod_internal();
    
    y_offset_hook = socket_mount_depth/2 + bulb_hook_depth/2 - bulb_hook_depth -1;
}

    back(socket_mount_depth/2-2.5)
    up(socket_mount_thickness)
    e27Mnt();
}


module e27Mnt() {
    difference() {
        cuboid([socket_mount_width,5,30],  edges=[BACK+RIGHT,BACK+LEFT], anchor = BOT, rounding = corner_radius);
    threadDiameter = 18;
    up(30/2 - threadDiameter/2)
    /* Placeholder - measure socket thread and add it here*/
    trapezoidal_threaded_rod(d=threadDiameter, l=5, pitch=2, internal=true, anchor=FRONT, orient=FRONT);

    }
}

socketMount_minimal();