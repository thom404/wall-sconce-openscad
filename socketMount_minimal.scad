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

    up(socket_mount_thickness - bulb_hook_thickness)
    back(y_offset_hook)
        bulbHook();

    up(dovetail_height)
    back(y_offset_hook + bulb_hook_depth/2 -8 )
        bulbhook_screw();
}
    // uncomment this to see the clamping screw
    // up(dovetail_height - 2)
    //     clamping_screw();
}

module bulbHook() {
    cuboid(
    [bulb_hook_width, bulb_hook_depth, bulb_hook_thickness ],
    rounding = 1,
    edges = "Z",
    anchor = BOT
    );
}


// module screws() {
//     y_offset = socket_mount_depth/3 - 2.5;
//     union() {
//     translate([0,y_position_bulb_hook+y_offset - screwhole_y1,dovetail_height])
//         screw_hole(spec="M4", length=8, head="button", anchor=TOP, counterbore=3, orient=DOWN);

//     translate([0,y_position_bulb_hook+y_offset - screwhole_y2,dovetail_height])
//         screw_hole(spec="M4", length=8, head="button", anchor=TOP, counterbore=3, orient=DOWN);
//     }
// }




// up(dovetail_height + socket_mount_thickness/2)
//     fwd(clamping_thread_y_offset)
//         torx_mask(size=clamping_thread_diameter, l=10, $fa=1, $fs=1);
// socketMount_minimal();