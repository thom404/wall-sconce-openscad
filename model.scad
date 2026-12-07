include <parameters.scad>
include <wallplate.scad>
include <socketMount_minimal.scad>

$fn=360;
$slop = 0.1;

color("red")
    wallplate();

right(50)
up(socket_mount_thickness)
xrot(180)
color("blue")
    socketMount_minimal();

left(50)
up(clamping_screw_length + head_h)
xrot(180)
    color("green")
        clamping_screw();