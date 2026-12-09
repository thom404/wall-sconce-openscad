left(40)
diff() {
    cuboid([20, 20, 5], anchor=BOT);
    tag("remove") 
      up(clamping_thread_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_thread_length, pitch=2, internal=true, $slop=0.05);
}

left(20)
diff() {
    cuboid([20, 20, 5], anchor=BOT);
    tag("remove") 
      up(clamping_thread_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_thread_length, pitch=2, internal=true, $slop=0.1);
}

diff() {
    cuboid([20, 20, 5], anchor=BOT);
    tag("remove") 
      up(clamping_thread_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_thread_length, pitch=2, internal=true, $slop=0.15);
}

right(20)
diff() {
    cuboid([20, 20, 5], anchor=BOT);
    tag("remove") 
      up(clamping_thread_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_thread_length, pitch=2, internal=true, $slop=0.2);
}
right(40)
diff() {
    cuboid([20, 20, 5], anchor=BOT);
    tag("remove") 
      up(clamping_thread_length/2)
        trapezoidal_threaded_rod(d=clamping_thread_diameter, l=clamping_thread_length, pitch=2, internal=true, $slop=0.25);
}