include <parameters.scad>
include <wallplate.scad>
include <socketMount_minimal_bulbHook.scad>
// include <slop-calbration.scad>
// include <internal_thread_calibration.scad>

// color("red")
//     wallplate();

right(50)
up(socket_mount_thickness)
xrot(180)
color("blue")
    socketMount_minimal();

// left(50)
// up(clamping_screw_length + head_h)
// xrot(180)
//     color("green")
//         clamping_screw();