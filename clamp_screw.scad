include <BOSL2/std.scad>
include <BOSL2/joiners.scad>
include <BOSL2/screws.scad>
include <BOSL2/threading.scad>
include <BOSL2/screw_drive.scad>
include <BOSL2/transforms.scad>
include <parameters.scad>


    // translate([0, -clamping_thread_y_offset, clamping_thread_length/2 + dovetail_height ])

module clamping_threaded_rod_internal() {
    up(clamping_thread_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_thread_length, pitch=2, internal=true);
}

    // translate([0, -10, dovetail_height + socket_mount_thickness/2 ])
module clamping_threaded_rod_external() {
    up(clamping_screw_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_screw_length, pitch=2, internal=false);
}




module head(head_d=head_d, head_h=head_h, n_ridges=n_ridges, ridge_w=ridge_w, ridge_d=ridge_d) {
    up(head_h/2)
        diff()
            cyl(d=head_d, h=head_h, chamfer=.5, anchor=BOTTOM)
                tag("remove")
                zrot_copies(n=n_ridges)
                    right(head_d/2)
                    cuboid([ridge_d*2, ridge_w, head_h + 1], anchor=CENTER);
}



module clamping_screw() {
    clamping_threaded_rod_external();
    up(clamping_screw_length-head_h/2)
        head();
}



module bulbhook_screw() {
screw_hole(spec="M4", length=8, head="button", anchor=TOP, counterbore=3, orient=DOWN);
}