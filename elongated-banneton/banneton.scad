// Parametric 2-Piece Elongated Banneton + Domed Fridge Lid (100% Support-Free)
// Sized for ~1.45 kg dough (750 g flour, 540 g water, 150 g starter) -> ~3.55 L
// Designed for a 31 x 24 cm cloche, one-handed flip, easy cleaning, and Bambu Lab X1C

/* [Main Dimensions (mm)] */
inner_length = 280;      // Top inner length (fits 310 mm cloche with 15 mm/end clearance)
inner_width  = 170;      // Top inner width (fits 240 mm cloche with 35 mm/side clearance)
inner_depth  = 100;      // Inner depth (~3.55 L volume with rounded bottom)
taper_xy     = 18;       // Generous inward taper per side for effortless dough release
bottom_fillet= 16;       // Rounded interior bottom corner for easy release & cleaning
outer_fillet = 8;        // Rounded exterior bottom edge
wall_thick   = 5.0;      // Solid wall thickness (no holes, easy wipe-down)
floor_thick  = 6.0;      // Bottom thickness

/* [One-Handed Balanced Side-Grip Flanges (45-deg Support-Free)] */
grip_length  = 120;      // Length of side grip centered on center-of-mass (X=0)
grip_ext     = 22;       // Outward overhang for comfortable 4-finger grip
grip_thick   = 8.0;      // Top thickness of grip flange
grip_lip     = 6.0;      // Gentle raised thumb-stop lip

/* [2-Piece Domed Fridge Lid (Prints Upside-Down, 100% Support-Free)] */
lid_height   = 34;       // Dome headspace above rim (room for dough rise in fridge)
lid_wall     = 3.5;      // Lid shell thickness
lid_lip_h    = 6.0;      // Inner alignment lip depth (drops inside rim, clears side grips)
lid_clear    = 0.5;      // Radial clearance inside rim

/* [2-Piece Split & Dovetail Joint] */
part_mode    = "assembly"; // ["assembly", "assembly_closed", "half_a", "half_b", "assembly_with_lid", "lid_half_a", "lid_half_b"]
joint_clear  = 0.25;     // Printing clearance for dovetail fit (0.20-0.30 mm for X1C PLA)
dovetail_w   = 18;       // Base width of floor dovetail tenon
dovetail_d   = 8;        // Depth of dovetail protrusion

$fn = 48;

// --- Helper Geometry ---

module stadium_2d(len, wid) {
    r = wid / 2;
    dx = max(0.01, (len - wid) / 2);
    hull() {
        translate([-dx, 0]) circle(r = r);
        translate([ dx, 0]) circle(r = r);
    }
}

module rounded_bottom_stadium(len_bot, wid_bot, len_top, wid_top, h, r_fillet) {
    steps = 8;
    hull() {
        for (i = [0 : steps]) {
            ang = 90 * (i / steps);
            z_off = r_fillet * (1 - cos(ang));
            shrink = r_fillet * (1 - sin(ang));
            translate([0, 0, z_off])
                linear_extrude(0.01)
                    stadium_2d(len_bot - 2 * shrink, wid_bot - 2 * shrink);
        }
        translate([0, 0, h])
            linear_extrude(0.01) stadium_2d(len_top, wid_top);
    }
}

module rounded_bar_x(len, d) {
    dx = max(0.01, len / 2 - d / 2);
    hull() {
        translate([-dx, 0, 0]) sphere(d = d);
        translate([ dx, 0, 0]) sphere(d = d);
    }
}

// 100% support-free 45-degree sloped side-grip flange (anchored deep inside wall, zero cantilevers)
module side_grips() {
    top_z = floor_thick + inner_depth;
    for (sy = [-1, 1]) {
        y_wall = sy * (inner_width / 2 + wall_thick - 2);
        y_anchor = sy * (inner_width / 2 - 2); // Deep inside tapered wall at z=72
        // 45-deg sloped underside from inside wall up to outer grip tip
        hull() {
            translate([0, y_anchor, top_z - grip_ext - 12])
                rotate([0, 90, 0]) cylinder(d = 6, h = grip_length - 12, center = true);
            translate([0, y_wall, top_z - grip_thick / 2 - 1])
                rounded_bar_x(grip_length, grip_thick);
            translate([0, y_wall + sy * grip_ext, top_z - grip_thick / 2 - 1])
                rounded_bar_x(grip_length - 16, grip_thick);
        }
        // Rounded thumb-stop lip on top outer edge (embedded 2 mm into grip flange)
        hull() {
            translate([0, y_wall + sy * (grip_ext - 1.5), top_z - grip_thick / 2 - 1])
                rounded_bar_x(grip_length - 20, 5.5);
            translate([0, y_wall + sy * (grip_ext - 1.5), top_z - 2.5 + grip_lip / 2])
                rounded_bar_x(grip_length - 20, 5.5);
        }
    }
}

module banneton_full() {
    bot_len = inner_length - 2 * taper_xy;
    bot_wid = inner_width  - 2 * taper_xy;
    total_h = floor_thick + inner_depth;

    difference() {
        union() {
            // Smooth solid outer shell with rounded bottom edge
            rounded_bottom_stadium(
                bot_len + 2 * wall_thick, bot_wid + 2 * wall_thick,
                inner_length + 2 * wall_thick, inner_width + 2 * wall_thick,
                total_h - 3, outer_fillet
            );
            // Smooth 45-deg flared top rim collar (support-free)
            hull() {
                translate([0, 0, total_h - 7])
                    linear_extrude(0.1)
                        stadium_2d(inner_length + 2 * wall_thick, inner_width + 2 * wall_thick);
                translate([0, 0, total_h - 2.5])
                    linear_extrude(1.0)
                        stadium_2d(inner_length + 2 * wall_thick + 3, inner_width + 2 * wall_thick + 3);
                translate([0, 0, total_h - 0.5])
                    linear_extrude(0.5)
                        stadium_2d(inner_length + 2 * wall_thick + 1, inner_width + 2 * wall_thick + 1);
            }
            // One-handed balanced side grips (45-deg support-free)
            side_grips();
        }

        // Smooth, fillet-bottomed inner cavity (no ribs, no holes)
        translate([0, 0, floor_thick])
            rounded_bottom_stadium(bot_len, bot_wid, inner_length, inner_width, inner_depth + 3, bottom_fillet);
    }
}

module dovetail_2d(w, d, clear = 0) {
    flare = 3.5;
    polygon([
        [-0.2, -(w/2 + clear)],
        [d + clear, -(w/2 + flare + clear)],
        [d + clear,  (w/2 + flare + clear)],
        [-0.2,  (w/2 + clear)]
    ]);
}

module split_dovetails(clear = 0) {
    bot_wid = inner_width - 2 * taper_xy;
    total_h = floor_thick + inner_depth;

    // Bottom center dovetail (mechanical lock at the floor)
    translate([0, 0, -0.5])
        linear_extrude(floor_thick + 0.5)
            dovetail_2d(dovetail_w, dovetail_d, clear);

    // Simple 6 mm stepped lap overlap on both side walls (zero see-through, flush outer wall)
    lap_x = 6.0 + clear;
    for (sy = [-1, 1]) {
        y_bot = sy * (bot_wid / 2 + wall_thick * 0.5 + wall_thick * 0.5);
        y_top = sy * (inner_width / 2 + wall_thick * 0.5 + wall_thick * 0.5);
        hull() {
            translate([lap_x / 2 - 0.1, y_bot, floor_thick])
                cube([lap_x + 0.2, wall_thick * 1.1, 1], center = true);
            translate([lap_x / 2 - 0.1, y_top, total_h])
                cube([lap_x + 0.2, wall_thick * 1.1, 1], center = true);
        }
    }
}

module half_a() {
    union() {
        intersection() {
            banneton_full();
            translate([-500, -250, -10]) cube([500, 500, 200]);
        }
        intersection() {
            banneton_full();
            split_dovetails(clear = 0);
        }
    }
}

module half_b() {
    difference() {
        intersection() {
            banneton_full();
            translate([0, -250, -10]) cube([500, 500, 200]);
        }
        split_dovetails(clear = joint_clear);
    }
}

// --- 2-Piece Domed Fridge Lid (100% Support-Free, Prints Upside-Down) ---

module lid_dome_shape(len_base, wid_base, h) {
    // 45-deg chamfered/curved dome rising from rim (z=0) to flat top (z=h)
    hull() {
        linear_extrude(0.01) stadium_2d(len_base, wid_base);
        translate([0, 0, h * 0.55])
            linear_extrude(0.01) stadium_2d(len_base - 2 * (h * 0.45), wid_base - 2 * (h * 0.45));
        translate([0, 0, h])
            linear_extrude(0.01) stadium_2d(len_base - 2 * (h * 0.95), wid_base - 2 * (h * 0.95));
    }
}

module lid_full() {
    outer_l = inner_length + 2 * wall_thick + 2;
    outer_w = inner_width  + 2 * wall_thick + 2;
    lip_l   = inner_length - 2 * lid_clear;
    lip_w   = inner_width  - 2 * lid_clear;
    cav_l   = lip_l - 2 * lid_wall;
    cav_w   = lip_w - 2 * lid_wall;

    difference() {
        union() {
            // Domed cover sitting flush on top of the basket rim
            lid_dome_shape(outer_l, outer_w, lid_height);
            // Inner alignment lip dropping 6 mm inside the rim
            translate([0, 0, -lid_lip_h])
                linear_extrude(lid_lip_h + 1.0)
                    stadium_2d(lip_l, lip_w);
        }
        // Hollow underside: continuous profile from bottom of lip up into dome
        translate([0, 0, -lid_lip_h - 1])
            linear_extrude(lid_lip_h + 1.5)
                stadium_2d(cav_l, cav_w);
        translate([0, 0, 0])
            lid_dome_shape(cav_l, cav_w, lid_height - lid_wall);
    }
}

module lid_v_tongue(clear = 0) {
    // 45-deg V-tongue along the X=0 seam (prints <=45 deg, zero stringing, pushes straight together along X)
    // Protrudes +3.0 mm in +X centered on the shell mid-line
    outer_l = inner_length + 2 * wall_thick + 2;
    outer_w = inner_width  + 2 * wall_thick + 2;
    v_depth = 3.0 + clear;
    v_half_h = 2.0 + clear;
    intersection() {
        lid_full();
        // Horizontal 45-deg wedge along Y at mid-wall of the rim & dome
        union() {
            // Wedge along the flat top of the dome
            translate([0, 0, lid_height - lid_wall / 2])
                rotate([90, 0, 0])
                    linear_extrude(outer_w + 4, center = true)
                        polygon([[-0.2, -v_half_h], [v_depth, 0], [-0.2, v_half_h]]);
            // Wedges along the front & back vertical alignment lip
            for (sy = [-1, 1]) {
                translate([0, sy * (inner_width / 2 - lid_clear - lid_wall / 2), -lid_lip_h / 2])
                    linear_extrude(lid_lip_h + 4, center = true)
                        polygon([[-0.2, -v_half_h], [v_depth, 0], [-0.2, v_half_h]]);
            }
        }
    }
}

module lid_half_a() {
    union() {
        intersection() {
            lid_full();
            translate([-500, -250, -30]) cube([500, 500, 200]);
        }
        lid_v_tongue(clear = 0);
    }
}

module lid_half_b() {
    difference() {
        intersection() {
            lid_full();
            translate([0, -250, -30]) cube([500, 500, 200]);
        }
        // 0.40 mm clearance V-groove (zero force, leaves room for glue)
        translate([-0.1, 0, 0])
            scale([1, 1, 1])
                union() {
                    translate([0, 0, lid_height - lid_wall / 2])
                        rotate([90, 0, 0])
                            linear_extrude(inner_width + 20, center = true)
                                polygon([[-0.2, -2.4], [3.4, 0], [-0.2, 2.4]]);
                    for (sy = [-1, 1]) {
                        translate([0, sy * (inner_width / 2 - lid_clear - lid_wall / 2), -lid_lip_h / 2])
                            linear_extrude(lid_lip_h + 4, center = true)
                                polygon([[-0.2, -2.4], [3.4, 0], [-0.2, 2.4]]);
                    }
                }
    }
}

// --- Render Selection ---
if (part_mode == "assembly") {
    color("#E6D5B8") half_a();
    color("#D4BE98") translate([6, 0, 0]) half_b();
} else if (part_mode == "assembly_closed") {
    color("#E6D5B8") half_a();
    color("#D4BE98") half_b();
} else if (part_mode == "assembly_with_lid") {
    color("#E6D5B8") half_a();
    color("#D4BE98") half_b();
    translate([0, 0, floor_thick + inner_depth + 28]) {
        color("#C8D4E0") lid_half_a();
        color("#B0C0D0") translate([6, 0, 0]) lid_half_b();
    }
} else if (part_mode == "half_a") {
    translate([75, 0, 0]) half_a();
} else if (part_mode == "half_b") {
    translate([-75, 0, 0]) half_b();
} else if (part_mode == "lid_half_a") {
    // Flip upside-down so flat dome top sits on build plate (100% support-free!)
    translate([75, 0, lid_height]) rotate([180, 0, 0]) lid_half_a();
} else if (part_mode == "lid_half_b") {
    translate([-75, 0, lid_height]) rotate([180, 0, 0]) lid_half_b();
}
