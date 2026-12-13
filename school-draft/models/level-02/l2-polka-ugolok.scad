// Level 2 teaching model for QIDI Q2 school (non-commercial).
// License: CC0 1.0 Universal — no conditions.
//
// Geometry after model consilium (verdict B):
// - overhang 6 mm (was 12): print 1 without supports more likely whole
// - foot 22 x 14: brim print 3 has a chance to look useful; width 22 kept for print 2 on X
// - post 4 x 24: stiffer anchor, shorter support column under shelf
// - print 2: scale Size X 22 -> 30 mm (not Y: that grows overhang)
// Lay on Face: foot bottom. Auto Orient: if overhang disappears, return Lay on Face.

foot_x = 22;       // width (print 2 axis)
foot_y = 14;       // depth (smaller contact for brim sense)
foot_z = 3;
post_w = 22;
post_t = 4;
post_h = 24;
shelf_overhang = 6; // beyond front face of post
shelf_z = 3;

shelf_y = post_t + shelf_overhang; // 10

union() {
  // Foot — Lay on Face on this bottom
  cube([foot_x, foot_y, foot_z]);
  // Post on rear edge of foot
  translate([0, foot_y - post_t, foot_z])
    cube([post_w, post_t, post_h]);
  // Shelf on top of post, overhangs forward
  translate([0, foot_y - post_t - shelf_overhang, foot_z + post_h])
    cube([post_w, shelf_y, shelf_z]);
}
