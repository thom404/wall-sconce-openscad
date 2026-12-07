include <wallplate.scad>
include <socketMount.scad>

$fn=360;

color("red")
    translate([0, 0, -thickness])
        wallplate();

color("blue")
    socketMount();