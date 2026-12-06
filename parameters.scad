/* [Size] */
width = 40;           //
depth = 200;          // 
thickness = 5;       //

/* [Features] */
hole_diameter = 4.5; // [1:0.5:20]
corner_radius = 4.5;   // [0:0.5:15]


/* [Joiners] */
dovetail_width = width/2;
dovetail_height = thickness;
dovetail_slide = depth;

/* [Wirehole] */
wirehole_diameter = dovetail_width + 1; //
wirehole_height = thickness + dovetail_height;

/* [Screw Holes see github.com/BelfrySCAD/BOSL2/wiki/screws.scad for reference] */
screw_spec = "M5";
screw_length = thickness*2;
screw_counterbore_depth = thickness;
screw_head = "flat";
screw_space_to_edge = 6;