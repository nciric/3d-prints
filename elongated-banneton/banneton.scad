// Parametric 2-Piece Elongated Banneton (Proofing Basket)
// Sized for ~1.45 kg dough (750 g flour, 540 g water, 150 g starter) -> ~3.55 L
// Designed for a 31 x 24 cm cloche, one-handed flip, easy cleaning, rounded edges, and Bambu Lab X1C

/* [Main Dimensions (mm)] */
inner_length = 280;      // Top inner length (fits 310 mm cloche with 15 mm/end clearance)
inner_width  = 170;      // Top inner width (fits 240 mm cloche with 35 mm/side clearance)
inner_depth  = 100;      // Inner depth (~3.55 L volume with rounded bottom)
taper_xy     = 18;       // Generous inward taper per side for effortless dough release
bottom_fillet= 16;       // Rounded interior bottom corner for easy release & cleaning
outer_fillet = 8;        // Rounded exterior bottom edge
wall_thick   = 5.0;      // Solid wall thickness (no holes, easy wipe-down)
floor_thick  = 6.0;      // Bottom thickness

/* [One-Handed Balanced Side-Grip Flanges] */
grip_length  = 120;      // Length of side grip centered on center-of-mass (X=0)
grip_ext     = 22;       // Outward overhang for comfortable 4-finger grip
grip_thick   = 9.0;      // Thickness of grip flange (rounded profile)
grip_lip     = 6.0;      // Rounded raised thumb-stop lip

/* [2-Piece Domed Fridge Lid] */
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

// Smooth cavity / outer body with rounded bottom transition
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

// Smooth rounded capsule-bar along X
module rounded_bar_x(len, d) {
    dx = max(0.01, len / 2 - d / 2);
    hull() {
        translate([-dx, 0, 0]) sphere(d = d);
        translate([ dx, 0, 0]) sphere(d = d);
    }
}

// Ergonomic rounded side-grip flange centered at X=0 on +Y and -Y sides
module side_grips() {
    top_z = floor_thick + inner_depth;
    for (sy = [-1, 1]) {
        y_wall = sy * (inner_width / 2 + wall_thick - 2);
        translate([0, y_wall, top_z - grip_thick / 2 - 1]) {
            // Smoothly rounded grip plate
            hull() {
                rounded_bar_x(grip_length, grip_thick);
                translate([0, sy * grip_ext, 0])
                    rounded_bar_x(grip_length - 16, grip_thick);
            }
            // Rounded thumb-stop lip on outer edge
            translate([0, sy * (grip_ext - 1.5), grip_thick / 2 + grip_lip / 2 - 2])
                rounded_bar_x(grip_length - 20, 5.5);
            // Smooth rounded underside gussets
            for (gx = [-grip_length/3, grip_length/3]) {
                hull() {
                    translate([gx, 0, -10]) sphere(d = 5);
                    translate([gx, sy * (grip_ext * 0.65), -1]) sphere(d = 5);
                    translate([gx, 0, 0]) sphere(d = 5);
                }
            }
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
            // Smoothly rounded top rim collar (4-step rounded lip ending flush at total_h)
            for (i = [0 : 4]) {
                ang = 180 * (i / 4);
                ext = 3.0 * sin(ang);
                translate([0, 0, total_h - 6 + 1.2 * i])
                    linear_extrude(1.2)
                        stadium_2d(inner_length + 2 * wall_thick + ext, inner_width + 2 * wall_thick + ext);
            }
            // Rounded center seam reinforcement bosses
            for (sy = [-1, 1]) {
                y_bot = sy * (bot_wid / 2 + wall_thick - 1.5);
                y_top = sy * (inner_width / 2 + wall_thick - 1.5);
                hull() {
                    translate([0, y_bot, outer_fillet])
                        cylinder(d = 10, h = 1);
                    translate([0, y_top, total_h - 4])
                        cylinder(d = 12, h = 1);
                }
            }
            // One-handed balanced side grips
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

    // Bottom center dovetail
    translate([0, 0, -0.5])
        linear_extrude(floor_thick + 1.5)
            dovetail_2d(dovetail_w, dovetail_d, clear);

    // Front & back wall dovetails following the wall taper
    for (sy = [-1, 1]) {
        y_bot = sy * (bot_wid / 2 + wall_thick - 1.5);
        y_top = sy * (inner_width / 2 + wall_thick - 1.5);
        hull() {
            translate([0, y_bot, outer_fillet])
                linear_extrude(0.1) dovetail_2d(7, dovetail_d, clear);
            translate([0, y_top, total_h - 4])
                linear_extrude(0.1) dovetail_2d(7, dovetail_d, clear);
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

// --- 2-Piece Domed Fridge Lid ---

module lid_dome_shape(len_base, wid_base, h) {
    // Smooth 45-deg-friendly rounded dome (prints support-free rim-down on X1C)
    steps = 6;
    hull() {
        for (i = [0 : steps]) {
            t = i / steps;
            // Ease-out curve: steep enough (>=45 deg) near top to bridge cleanly
            z_off = h * sin(t * 90);
            shrink = 36 * (1 - cos(t * 90));
            translate([0, 0, z_off])
                linear_extrude(0.01)
                    stadium_2d(max(20, len_base - 2 * shrink), max(20, wid_base - 2 * shrink));
        }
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
            // Inner alignment lip dropping 6 mm inside the rim (overlaps +1 mm into dome)
            translate([0, 0, -lid_lip_h])
                linear_extrude(lid_lip_h + 1.0)
                    stadium_2d(lip_l, lip_w);
            // Low-profile rounded lift handle on top (overlaps into dome)
            translate([0, 0, lid_height - 1])
                rounded_bar_x(84, 10);
        }
        // Hollow underside: continuous profile from bottom of lip up into dome
        translate([0, 0, -lid_lip_h - 1])
            linear_extrude(lid_lip_h + 1.5)
                stadium_2d(cav_l, cav_w);
        translate([0, 0, 0])
            lid_dome_shape(cav_l, cav_w, lid_height - lid_wall);
    }
}

module lid_dovetail_mask(clear = 0) {
    // Center dovetail across the top dome + grab bar at X=0
    translate([0, 0, -lid_lip_h - 1])
        linear_extrude(lid_height + lid_lip_h + 10)
            dovetail_2d(14, 7, clear);
    // Front & back rim alignment dovetails on the inner lip + dome wall
    y_rim = inner_width / 2 - lid_clear - lid_wall / 2;
    for (sy = [-1, 1]) {
        translate([0, sy * y_rim, -lid_lip_h - 1])
            linear_extrude(lid_lip_h + 10)
                dovetail_2d(3.2, 5.5, clear);
    }
}

module lid_half_a() {
    union() {
        intersection() {
            lid_full();
            translate([-500, -250, -30]) cube([500, 500, 200]);
        }
        intersection() {
            lid_full();
            lid_dovetail_mask(clear = 0);
        }
    }
}

module lid_half_b() {
    difference() {
        intersection() {
            lid_full();
            translate([0, -250, -30]) cube([500, 500, 200]);
        }
        lid_dovetail_mask(clear = joint_clear);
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
    // Lid shown slightly lifted (+28 mm) to show alignment lip & grip clearance
    translate([0, 0, floor_thick + inner_depth + 28]) {
        color("#C8D4E0") lid_half_a();
        color("#B0C0D0") translate([6, 0, 0]) lid_half_b();
    }
} else if (part_mode == "half_a") {
    translate([75, 0, 0]) half_a();
} else if (part_mode == "half_b") {
    translate([-75, 0, 0]) half_b();
} else if (part_mode == "lid_half_a") {
    translate([75, 0, lid_lip_h]) lid_half_a();
} else if (part_mode == "lid_half_b") {
    translate([-75, 0, lid_lip_h]) lid_half_b();
}
