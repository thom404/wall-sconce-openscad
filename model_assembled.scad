include <parameters.scad>
include <wallplate.scad>
include <socketMount_minimal.scad>

$fn=360;
$slop = 0.1;

color("red")
    wallplate();

up(thickness)
fwd(40)
union() {
    color("blue")
        socketMount_minimal();
    up(dovetail_height)
    fwd(clamping_thread_y_offset)
        color("green")
            clamping_screw();
}