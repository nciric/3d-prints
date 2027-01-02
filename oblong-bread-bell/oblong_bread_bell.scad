// ============================================================================
// Parametric Oblong Artisan Bread Bell (Cloche) with Adjustable Twist Vent
// Sized for elongated ~1.45 kg loaves (304 x 194 mm ID x 170 mm height)
// 2-piece interlocking base & dome for Bambu Lab X1C (256 x 256 x 256 mm)
// 100% support-free, M6x30 stainless screw + captured hex nut + 24-tooth Hirth lock,
// Dutch-oven side handles, and 45-deg easy-clean airflow base ribs.
// ============================================================================

/* [View / Export Mode] */
part = "assembly"; // ["assembly", "exploded", "base_tray_a", "base_tray_b", "bell_dome_a", "bell_dome_b", "vent_dial", "vent_retainer", "bell_knob", "hardware_plate"]
vent_open_pct = 100; // [0:5:100]

/* [Bread & Bell Envelope (mm)] */
inner_length    = 304.0; // Clear inner length (fits 280 mm loaf + spring)
inner_width     = 194.0; // Clear inner width (fits 170 mm loaf + spring)
interior_height = 170.0; // Clear interior height above base airflow ribs
wall_thickness  = 3.2;   // Bell wall thickness
crown_thickness = 3.6;   // Top crown thickness

/* [Base Tray Dimensions (mm)] */
base_floor_t = 4.0;
rib_height   = 3.5;
seat_z       = 10.0;
spigot_height = 6.5;
bell_spigot_clearance = 0.50;

/* [Dome Shoulder Profile (<= 45 deg overhang)] */
dome_shoulder_h = 46.0;  // Smooth curved/chamfered shoulder from wall to crown
dome_shoulder_inset = 36.0;

/* [Dutch-Oven End Handles (45 deg Support-Free)] */
enable_side_handles = true;
handle_protrusion   = 20.0;
handle_outer_width  = 50.0;
handle_bottom_z     = 88.0;

/* [2-Piece Split & Seam] */
joint_clear = 0.35;        // Smooth-fit clearance for base dovetails
seam_clear  = 0.40;        // Easy push-fit clearance for dome V-groove + glue
enable_crown_bolts = true; // 2x M4x14 horizontal clamping lugs at Y=+/-52 mm
crown_bolt_y = 52.0;

/* [Adjustable Twist-Vent & Stainless-Bolt Knob (mm)] */
fastener_mode = "m6_nut"; // ["m6_nut", "m5_nut"]
screw_length = 30.0;
crown_bore_d = 24.0;
journal_clearance = 0.40;
axial_clearance = 0.30;
vent_r_in = 23.5;
vent_r_out = 39.5;
vent_count = 6;
vent_slot_deg = 24.0;
vent_travel_deg = 30.0;
dial_diameter = 90.0;
dial_thickness = 3.2;
hex_af = 16.0;
hex_clearance = 0.20;
hirth_teeth_count = 24;
hirth_tooth_h = 1.5;
hirth_inner_margin = 1.7;
hirth_outer_margin = 1.4;
stop_orbit_r = 16.0;
stop_pin_d = 3.2;
stop_slot_clearance = 0.30;
knob_base_d = 38.0;
knob_waist_d = 30.0;
knob_cap_d = 48.0;
knob_height = 28.0;

$fn = 64;

// --- Derived Dimensions ---
L_in  = inner_length;
W_in  = inner_width;
L_out = L_in + 2 * wall_thickness;   // 310.4 mm
W_out = W_in + 2 * wall_thickness;   // 200.4 mm

rib_top_z    = base_floor_t + rib_height;            // 7.5 mm
spigot_top_z = seat_z + spigot_height;               // 16.5 mm
spigot_l_out = L_in - 2 * bell_spigot_clearance;     // 303.0 mm
spigot_w_out = W_in - 2 * bell_spigot_clearance;     // 193.0 mm
spigot_l_in  = spigot_l_out - 6.0;                   // 297.0 mm
spigot_w_in  = spigot_w_out - 6.0;                   // 187.0 mm

bell_inner_ceil_z = rib_top_z + interior_height;     // 177.5 mm
bell_top_z        = bell_inner_ceil_z + crown_thickness; // 181.1 mm
bell_print_h      = bell_top_z - seat_z;             // 171.1 mm

// Fastener geometry
is_m6 = (fastener_mode == "m6_nut");
screw_bore_d = is_m6 ? 6.5 : 5.5;
head_cbore_d = is_m6 ? 11.4 : 9.8;
nut_af = is_m6 ? 10.35 : 8.35;
nut_pocket_h = is_m6 ? 5.4 : 4.4;
retainer_flange_t = is_m6 ? 7.0 : 6.0;
stop_slot_r_out = stop_orbit_r + (stop_pin_d / 2 + stop_slot_clearance);
retainer_flange_r = min(vent_r_in - 2.0, stop_slot_r_out + 3.6);
collar_d = crown_bore_d - 2 * journal_clearance;
collar_h = crown_thickness + axial_clearance;
knob_hex_engage = 2.4;
knob_hex_recess = knob_hex_engage + 0.4;
hex_total_h = dial_thickness + knob_hex_engage;
hex_bore_r_circ = (hex_af + 2 * hex_clearance) / (2 * cos(30));
hirth_r_in = hex_bore_r_circ + hirth_inner_margin;
hirth_r_out = (knob_base_d / 2) - hirth_outer_margin;
ret_dial_top_local = retainer_flange_t + collar_h + dial_thickness;
knob_head_seat_local = max(knob_hex_recess + 4.5, (screw_length + 0.4) - ret_dial_top_local);

dial_bot_z = bell_inner_ceil_z + collar_h;
dial_top_z = dial_bot_z + dial_thickness;
knob_bot_z = dial_top_z;
knob_top_z = knob_bot_z + knob_height;
vent_angle = (1 - vent_open_pct / 100) * vent_travel_deg;

// --- 2D & 3D Helpers ---
module stadium_2d(len, wid) {
    r = max(0.5, wid / 2);
    dx = max(0.01, (len - wid) / 2);
    hull() {
        translate([-dx, 0]) circle(r = r);
        translate([ dx, 0]) circle(r = r);
    }
}

module loft_stadium(l1, w1, l2, w2, z1, z2) {
    hull() {
        translate([0, 0, z1]) linear_extrude(0.01) stadium_2d(l1, w1);
        translate([0, 0, z2 - 0.01]) linear_extrude(0.01) stadium_2d(l2, w2);
    }
}

module hexagon_2d(id) {
    r = id / (2 * cos(30));
    circle(r = r, $fn = 6);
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

// ============================================================================
// PART 1: Oblong Base Tray (45 deg easy-clean airflow ribs & crumb moat)
// ============================================================================
module base_tray_full() {
    moat_cove = 3.5;
    rib_w_bot = 6.5;
    rib_w_top = 1.4;
    rib_pitch = 19.0;

    union() {
        // Outer body + spigot with hollow tray cavity down to base_floor_t (4.0 mm)
        difference() {
            union() {
                loft_stadium(L_out - 10.0, W_out - 10.0, L_out, W_out, 0, 5.0);
                translate([0, 0, 5.0])
                    linear_extrude(seat_z - 5.8) stadium_2d(L_out, W_out);
                loft_stadium(L_out, W_out, L_out - 1.6, W_out - 1.6, seat_z - 0.8, seat_z);
                translate([0, 0, seat_z - 0.1])
                    linear_extrude(spigot_height - 1.4) stadium_2d(spigot_l_out, spigot_w_out);
                loft_stadium(spigot_l_out, spigot_w_out, spigot_l_out - 3.0, spigot_w_out - 3.0,
                             spigot_top_z - 1.5, spigot_top_z);
            }
            // Inner tray & 45-deg coved crumb moat cutout (down to Z = base_floor_t)
            translate([0, 0, base_floor_t + moat_cove])
                linear_extrude(spigot_top_z + 2) stadium_2d(spigot_l_in - 3.6, spigot_w_in - 3.6);
            loft_stadium(spigot_l_in - 3.6 - 2*moat_cove, spigot_w_in - 3.6 - 2*moat_cove,
                         spigot_l_in - 3.6, spigot_w_in - 3.6,
                         base_floor_t, base_floor_t + moat_cove + 0.1);
        }

        // Concentric 45 deg slanted oblong airflow ribs with radial V-channels
        difference() {
            union() {
                // Central island
                loft_stadium(36, 22, 29, 15, base_floor_t - 0.01, rib_top_z);
                // Concentric stadium ribs
                for (inset = [22 : rib_pitch : (spigot_w_in / 2 - 18)]) {
                    rl_out = spigot_l_in - 2 * inset;
                    rw_out = spigot_w_in - 2 * inset;
                    if (rw_out > 28) {
                        difference() {
                            loft_stadium(rl_out + rib_w_bot, rw_out + rib_w_bot,
                                         rl_out + rib_w_top, rw_out + rib_w_top,
                                         base_floor_t - 0.01, rib_top_z);
                            loft_stadium(rl_out - rib_w_bot, rw_out - rib_w_bot,
                                         rl_out - rib_w_top, rw_out - rib_w_top,
                                         base_floor_t - 0.1, rib_top_z + 0.1);
                        }
                    }
                }
            }
            // 45-deg V-channels for drainage into moat (including X=0 so no ribs hover over dovetails)
            for (cx = [-90, -45, 45, 90]) {
                translate([cx, 0, base_floor_t - 0.1])
                    hull() {
                        cube([4.0, spigot_w_in, 0.1], center = true);
                        translate([0, 0, rib_height + 0.5])
                            cube([11.0, spigot_w_in, 0.1], center = true);
                    }
            }
            // Clear X=0 seam zone so zero ribs cross or hover over the floor dovetail cutouts
            translate([0, 0, base_floor_t - 0.1])
                hull() {
                    cube([20.0, spigot_w_in, 0.1], center = true);
                    translate([0, 0, rib_height + 0.5])
                        cube([27.0, spigot_w_in, 0.1], center = true);
                }
            for (cy = [0]) {
                translate([0, cy, base_floor_t - 0.1])
                    hull() {
                        cube([spigot_l_in, 4.0, 0.1], center = true);
                        translate([0, 0, rib_height + 0.5])
                            cube([spigot_l_in, 11.0, 0.1], center = true);
                    }
            }
        }
    }
}

module base_dovetail_mask(clear = 0) {
    // 2 bottom floor dovetails (front & back of center, flush with base_floor_t)
    for (sy = [-1, 1]) {
        translate([0, sy * 45, -0.5])
            linear_extrude(base_floor_t + 0.5)
                dovetail_2d(18, 8, clear);
    }
    // 6 mm stepped lap on outer rim wall (centered in Y on the rim)
    for (sy = [-1, 1]) {
        translate([3.0 - 0.1, sy * (W_out / 2 - 2), (spigot_top_z + 2)/2])
            cube([6.0 + clear + 0.2, 8, spigot_top_z + 2], center = true);
    }
}

module base_tray_a() {
    union() {
        intersection() {
            base_tray_full();
            translate([-400, -200, -5]) cube([400, 400, 50]);
        }
        intersection() {
            base_tray_full();
            base_dovetail_mask(clear = 0);
        }
    }
}

module base_tray_b() {
    difference() {
        intersection() {
            base_tray_full();
            translate([0, -200, -5]) cube([400, 400, 50]);
        }
        base_dovetail_mask(clear = joint_clear);
    }
}

// ============================================================================
// PART 2: Oblong Bell Dome with Dutch-Oven End Handles & Twist-Vent Crown
// ============================================================================
module dome_shell(l_wall, w_wall, z_bot, z_top, sh_h, sh_in) {
    z_sh = z_top - sh_h;
    union() {
        translate([0, 0, z_bot])
            linear_extrude(z_sh - z_bot + 0.1) stadium_2d(l_wall, w_wall);
        // Smooth 45-deg-friendly 2-step curved shoulder to flat crown
        hull() {
            translate([0, 0, z_sh])
                linear_extrude(0.1) stadium_2d(l_wall, w_wall);
            translate([0, 0, z_sh + sh_h * 0.55])
                linear_extrude(0.1) stadium_2d(l_wall - 2 * sh_in * 0.45, w_wall - 2 * sh_in * 0.45);
            translate([0, 0, z_top - 0.1])
                linear_extrude(0.1) stadium_2d(l_wall - 2 * sh_in, w_wall - 2 * sh_in);
        }
    }
}

module end_dutch_handle(side = 1) {
    // 45-deg support-free handle when dome prints UPSIDE-DOWN!
    // In upright coordinates: flat top shoulder grows at 45 deg when inverted,
    // and finger-hook lip faces UP when inverted.
    x_wall = side * (L_out / 2 - 2.0);
    z_hook = handle_bottom_z;
    z_pocket = z_hook + 3.0;
    z_bar_top = z_pocket + 9.0;
    z_shoulder_top = z_bar_top + handle_protrusion;

    // 45-deg shoulder + grip bar (prints upside-down with <=45 deg overhang!)
    hull() {
        translate([x_wall, 0, z_shoulder_top])
            cube([4, handle_outer_width + 12, 0.2], center = true);
        translate([x_wall + side * (handle_protrusion - 2), 0, z_bar_top])
            cube([4, handle_outer_width, 0.2], center = true);
        translate([x_wall, 0, z_pocket])
            cube([4, handle_outer_width + 12, 0.2], center = true);
        translate([x_wall + side * (handle_protrusion - 2), 0, z_pocket])
            cube([4, handle_outer_width, 0.2], center = true);
    }
    // Hooked grip lip (prints facing UP when upside-down -> 0 overhang!)
    hull() {
        translate([x_wall + side * (handle_protrusion - 4), 0, z_pocket])
            cube([4, handle_outer_width, 0.2], center = true);
        translate([x_wall + side * (handle_protrusion - 2), 0, z_hook])
            cube([3.5, handle_outer_width - 4, 0.2], center = true);
    }
}

module bell_dome_full() {
    difference() {
        union() {
            dome_shell(L_out, W_out, seat_z, bell_top_z, dome_shoulder_h, dome_shoulder_inset);
            if (enable_side_handles) {
                end_dutch_handle(1);
                end_dutch_handle(-1);
            }
        }

        // Hollow interior
        dome_shell(L_in, W_in, seat_z - 1, bell_inner_ceil_z,
                   dome_shoulder_h - wall_thickness, dome_shoulder_inset);

        // Journal bore, 6 radial vent windows, and 30 deg rotation stop slot at crown
        translate([0, 0, bell_inner_ceil_z - 1]) {
            cylinder(d = crown_bore_d, h = crown_thickness + 2);
            linear_extrude(crown_thickness + 2) {
                for (i = [0 : vent_count - 1]) {
                    rotate([0, 0, i * (360 / vent_count)])
                        sector_slot_2d(vent_r_in, vent_r_out, vent_slot_deg);
                }
                // 30-deg stop slot arc
                for (a = [0 : 3 : vent_travel_deg]) {
                    rotate([0, 0, a])
                        translate([stop_orbit_r, 0])
                            circle(d = stop_pin_d + 2 * stop_slot_clearance);
                }
            }
        }

        // Recessed OPEN (dot) and CLOSED (dash) crown marks
        translate([0, 0, bell_top_z - 0.6]) {
            translate([dial_diameter / 2 + 5.0, 0, 0])
                cylinder(d = 3.2, h = 1.0, $fn = 24);
            rotate([0, 0, vent_travel_deg])
                translate([dial_diameter / 2 + 5.0, 0, 0])
                    cube([4.0, 1.4, 1.0], center = false);
        }
    }
}

module dome_v_tongue(clear = 0) {
    // 45-deg V-tongue along X=0 (<=45 deg everywhere, zero stringing in PETG, pushes straight together along X)
    v_depth = 2.6 + clear;
    v_half  = 1.6 + clear;
    // Vertical wall V-tongues on front & back straight walls
    for (sy = [-1, 1]) {
        translate([0, sy * (W_in / 2 + wall_thickness / 2), seat_z + (bell_top_z - dome_shoulder_h - seat_z) / 2])
            linear_extrude(bell_top_z - dome_shoulder_h - seat_z - 2, center = true)
                polygon([[-0.2, -v_half], [v_depth, 0], [-0.2, v_half]]);
    }
    // Horizontal V-tongue along the flat crown (outside the 24 mm center bore)
    for (sy = [-1, 1]) {
        translate([0, sy * 38, bell_inner_ceil_z + crown_thickness / 2])
            rotate([90, 0, 0])
                linear_extrude(48, center = true)
                    polygon([[-0.2, -v_half], [v_depth, 0], [-0.2, v_half]]);
    }
}

module crown_clamp_lug(side = 1) {
    // 45-deg support-free internal clamping lug (prints UP when upside-down!)
    // M4x14 bolt pulls the two halves directly together along X.
    lug_w = 12.0;
    lug_h = 12.0;
    lug_x = 7.0;
    for (sy = [-1, 1]) {
        translate([side * (lug_x / 2 + 0.2), sy * crown_bolt_y, bell_inner_ceil_z - lug_h / 2 + 0.5])
            cube([lug_x, lug_w, lug_h], center = true);
    }
}

module bell_dome_a() {
    difference() {
        union() {
            intersection() {
                bell_dome_full();
                translate([-400, -250, 0]) cube([400, 500, 250]);
            }
            intersection() {
                bell_dome_full();
                dome_v_tongue(clear = 0);
            }
            if (enable_crown_bolts) crown_clamp_lug(-1);
        }
        if (enable_crown_bolts) {
            for (sy = [-1, 1]) {
                translate([0, sy * crown_bolt_y, bell_inner_ceil_z - 6.0])
                    rotate([0, -90, 0]) {
                        cylinder(d = 4.4, h = 12, $fn = 24);
                        translate([0, 0, 4.5]) cylinder(d = 8.0, h = 6, $fn = 24); // M4 head recess
                    }
            }
        }
    }
}

module bell_dome_b() {
    difference() {
        union() {
            intersection() {
                bell_dome_full();
                translate([0, -250, 0]) cube([400, 500, 250]);
            }
            if (enable_crown_bolts) crown_clamp_lug(1);
        }
        dome_v_tongue(clear = seam_clear);
        if (enable_crown_bolts) {
            for (sy = [-1, 1]) {
                translate([0, sy * crown_bolt_y, bell_inner_ceil_z - 6.0])
                    rotate([0, 90, 0]) {
                        cylinder(d = 4.4, h = 12, $fn = 24);
                        translate([0, 0, 3.8]) linear_extrude(5) hexagon_2d(7.35); // M4 hex nut pocket
                    }
            }
        }
    }
}

// ============================================================================
// PARTS 3, 4, 5: Vent Dial, Captive Retainer & Hirth Knob (Identical Hardware)
// ============================================================================
module sector_slot_2d(r_in, r_out, angle_deg) {
    steps = 12;
    pts = concat(
        [for (i = [0 : steps]) let(a = -angle_deg/2 + angle_deg*(i/steps)) [r_out*cos(a), r_out*sin(a)]],
        [for (i = [steps : -1 : 0]) let(a = -angle_deg/2 + angle_deg*(i/steps)) [r_in*cos(a), r_in*sin(a)]]
    );
    offset(r = 1.8, $fn = 16) offset(delta = -1.8) polygon(pts);
}

module hirth_face_ring(count, r_in, r_out, h, base_frac = 0.82, top_frac = 0.11, z_overlap = 0.15) {
    pitch_deg = 360 / count;
    a_base = (pitch_deg * base_frac) / 2;
    a_top  = (pitch_deg * top_frac) / 2;
    for (i = [0 : count - 1]) {
        rotate([0, 0, i * pitch_deg])
            polyhedron(
                points = [
                    [r_in  * cos(-a_base), r_in  * sin(-a_base), -z_overlap],
                    [r_out * cos(-a_base), r_out * sin(-a_base), -z_overlap],
                    [r_out * cos( a_base), r_out * sin( a_base), -z_overlap],
                    [r_in  * cos( a_base), r_in  * sin( a_base), -z_overlap],
                    [r_in  * cos(-a_top),  r_in  * sin(-a_top),  h],
                    [r_out * cos(-a_top),  r_out * sin(-a_top),  h],
                    [r_out * cos( a_top),  r_out * sin( a_top),  h],
                    [r_in  * cos( a_top),  r_in  * sin( a_top),  h]
                ],
                faces = [
                    [0,1,2],[0,2,3],[7,6,5],[7,5,4],
                    [0,4,5],[0,5,1],[2,6,7],[2,7,3],
                    [1,5,6],[1,6,2],[3,7,4],[3,4,0]
                ]
            );
    }
}

module sequential_bridge_cutout(z_base, span_w, hole_d, layer_h = 0.24) {
    sq_w = hole_d + 0.20;
    translate([0, 0, z_base - 0.05 + (layer_h + 0.08)/2])
        cube([span_w, sq_w, layer_h + 0.08], center = true);
    translate([0, 0, z_base + layer_h - 0.02 + (layer_h + 0.08)/2])
        cube([sq_w, sq_w, layer_h + 0.08], center = true);
}

module vent_dial() {
    r_dial = dial_diameter / 2;
    difference() {
        union() {
            cylinder(d1 = dial_diameter, d2 = dial_diameter - 1.6, h = dial_thickness);
            for (i = [0 : 35]) {
                rotate([0, 0, i * 10])
                    translate([r_dial - 0.2, 0, 0])
                        cylinder(r1 = 0.85, r2 = 0.55, h = dial_thickness - 0.6, $fn = 12);
            }
            hull() {
                translate([r_dial - 1.5, 0, 0]) cylinder(r1 = 2.4, r2 = 1.8, h = dial_thickness, $fn = 20);
                translate([r_dial + 2.6, 0, 0]) cylinder(r1 = 0.9, r2 = 0.6, h = dial_thickness - 0.4, $fn = 16);
            }
            translate([0, 0, dial_thickness])
                hirth_face_ring(hirth_teeth_count, hirth_r_in, hirth_r_out, hirth_tooth_h, 0.82, 0.11, 0.15);
        }
        translate([0, 0, -0.5]) linear_extrude(dial_thickness + 1.0) {
            for (i = [0 : vent_count - 1])
                rotate([0, 0, i * (360 / vent_count)])
                    sector_slot_2d(vent_r_in, vent_r_out, vent_slot_deg);
            hexagon_2d(hex_af + 2 * hex_clearance);
        }
    }
}

module vent_retainer() {
    total_h = retainer_flange_t + collar_h + hex_total_h;
    difference() {
        union() {
            cylinder(r1 = retainer_flange_r - 1.6, r2 = retainer_flange_r, h = 1.6);
            translate([0, 0, 1.6]) cylinder(r = retainer_flange_r, h = retainer_flange_t - 1.6);
            translate([0, 0, retainer_flange_t - 0.01]) cylinder(d = collar_d, h = collar_h + 0.01);
            translate([0, 0, retainer_flange_t + collar_h - 0.02])
                linear_extrude(hex_total_h + 0.02) hexagon_2d(hex_af);
            translate([stop_orbit_r, 0, retainer_flange_t - 0.01])
                cylinder(d1 = stop_pin_d + 0.3, d2 = stop_pin_d - 0.1, h = crown_thickness - 0.4, $fn = 24);
        }
        translate([0, 0, -0.05]) linear_extrude(nut_pocket_h + 0.05) hexagon_2d(nut_af);
        sequential_bridge_cutout(nut_pocket_h, nut_af / cos(30) + 0.4, screw_bore_d);
        translate([0, 0, nut_pocket_h + 0.44]) cylinder(d = screw_bore_d, h = total_h, $fn = 48);
    }
}

module bell_knob() {
    r_base = knob_base_d / 2;
    r_waist = knob_waist_d / 2;
    r_cap = knob_cap_d / 2;
    z_waist = 10.0;
    z_cap_widest = 21.5;
    knob_hex_af = hex_af + 2 * hex_clearance;

    profile_pts = concat(
        [[0, 0], [r_base - 0.6, 0], [r_base, 0.6]],
        [for (i = [1:12]) let(t = i / 12) [r_waist + (r_base - r_waist) * pow(1 - t, 1.8), 0.6 + t * (z_waist - 0.6)]],
        [for (i = [1:14]) let(t = i / 14) [r_waist + (r_cap - r_waist) * (0.5 - 0.5 * cos(t * 180)), z_waist + t * (z_cap_widest - z_waist)]],
        [for (i = [1:14]) let(a = i * 90 / 14) [r_cap * cos(a), z_cap_widest + (knob_height - z_cap_widest) * sin(a)]],
        [[0, knob_height]]
    );

    difference() {
        rotate_extrude() polygon(profile_pts);
        for (i = [0 : 11]) {
            rotate([0, 0, i * 30])
                translate([r_cap + 2.2, 0, z_cap_widest - 2.0])
                    scale([1, 1, 1.5]) sphere(r = 3.0, $fn = 20);
        }
        translate([0, 0, -0.05]) linear_extrude(knob_hex_recess + 0.05) hexagon_2d(knob_hex_af);
        hirth_face_ring(hirth_teeth_count, hirth_r_in - 0.30, hirth_r_out + 0.30, hirth_tooth_h + 0.35, 0.90, 0.05, 0.15);
        sequential_bridge_cutout(knob_hex_recess, knob_hex_af / cos(30) + 0.4, screw_bore_d);
        translate([0, 0, knob_hex_recess + 0.44]) cylinder(d = screw_bore_d, h = knob_height + 1.0, $fn = 48);
        translate([0, 0, knob_head_seat_local]) cylinder(d = head_cbore_d, h = knob_height - knob_head_seat_local + 2.0, $fn = 48);
        translate([0, 0, knob_height - 1.8]) cylinder(d1 = head_cbore_d, d2 = head_cbore_d + 2.8, h = 2.4, $fn = 48);
    }
}

// ============================================================================
// Assembly & Plate Dispatcher
// ============================================================================
module assembly_view(explode = 0) {
    color("#D8CBB8") base_tray_a();
    color("#CEC0AC") translate([explode * 8, 0, 0]) base_tray_b();

    translate([0, 0, explode * 38]) {
        color("#F2ECE1") bell_dome_a();
        color("#E8E0D2") translate([explode * 8, 0, 0]) bell_dome_b();
        rotate([0, 0, vent_angle]) {
            color("#B86B4B") translate([0, 0, bell_inner_ceil_z - retainer_flange_t - explode * 28]) vent_retainer();
            color("#C97B57") translate([0, 0, dial_bot_z + explode * 22]) vent_dial();
            color("#8F4E35") translate([0, 0, knob_bot_z + explode * 46]) bell_knob();
        }
    }
}

if (part == "assembly") {
    assembly_view(0);
} else if (part == "exploded") {
    assembly_view(1);
} else if (part == "base_tray_a") {
    translate([75, 0, 0]) base_tray_a();
} else if (part == "base_tray_b") {
    translate([-75, 0, 0]) base_tray_b();
} else if (part == "bell_dome_a") {
    // Print UPSIDE-DOWN (crown on bed, handle on +X side)
    translate([75, 0, bell_top_z]) rotate([180, 0, 0]) bell_dome_a();
} else if (part == "bell_dome_b") {
    translate([-75, 0, bell_top_z]) rotate([180, 0, 0]) bell_dome_b();
} else if (part == "vent_dial") {
    vent_dial();
} else if (part == "vent_retainer") {
    vent_retainer();
} else if (part == "bell_knob") {
    bell_knob();
} else if (part == "hardware_plate") {
    ret_x = (dial_diameter / 2 + 3.5) + retainer_flange_r + 8.0;
    knob_y = retainer_flange_r + (knob_cap_d / 2) + 12.5;
    vent_dial();
    translate([ret_x, 0, 0]) vent_retainer();
    translate([ret_x, knob_y, 0]) bell_knob();
}
