// ============================================================================
// Meade Infinity 70 Full Tripod, Adapter & Future Motorized Az/El Showcase
// ============================================================================
// Imports the canonical v2.1 parametric adapter modules from:
//   meade_infinity70_adapter_v2.scad
// and places them onto an accurate 3D model of the original Meade Infinity 70
// alt-azimuth aluminum tripod, along with:
//   1. Procedural 137 MHz NOAA/METEOR V-dipole payload
//   2. Phase 2/3 Motorized 2-Axis Az/El GoTo stepper mount concept
//   3. Swappable Vixen-dovetail optical telescope & parabolic satellite dish
//
// Coordinate Convention (world upright frame):
//   Origin (0, 0, 0) : Midpoint between left & right Y-fork pivot bolt holes
//   +X               : Right fork arm (no altitude slow-motion rod)
//   +Y               : Forward (toward open mouth of U-notches)
//   +Z               : Up (0.0 deg level reference)
// ============================================================================

use <meade_infinity70_adapter_v2.scad>
use <meade_infinity70_direct_hub_v3.scad>

// --- Export Selector ---
// Composite scenes (colored for PNG previews or full-scene showcase STLs):
//   "scene_universal" | "scene_noaa" | "scene_motorized_telescope" |
//   "scene_motorized_dish" | "scene_tripod_only" | "scene_adapter_closeup" |
//   "scene_adapter_bottom"
// Individual PBR sub-meshes (for docs/models/*.stl):
//   "part_tripod_aluminum" | "part_tripod_black" | "part_adapter_universal" |
//   "part_adapter_noaa" | "part_adapter_fittest" | "part_hardware_bolts" |
//   "part_noaa_vdipole_single" | "part_motorized_az_base" |
//   "part_motorized_az_turret_local" | "part_motorized_el_saddle_local" |
//   "part_payload_telescope_local" | "part_payload_dish_local"
export_part = "scene_universal";

// --- Interactive / Render Pose Controls ---
demo_az = -28;   // Azimuth rotation (deg around +Z)
demo_el = 32;    // Elevation pitch up from horizon (deg around +X)

$fn = 36;
eps = 0.05;

// --- Shared Tripod & Fork Reference Dimensions ---
fork_angle       = 45.6;
fork_floor_span  = 107.3;
boss_thick       = 13.7;
boss_back        = 3.5;
notch_depth      = boss_thick - boss_back;          // 10.2
fork_inner_gap   = fork_floor_span - 2 * notch_depth; // 86.9
boss_diam        = 36.5;
notch_w_root     = 16.0;
bolt_hole_d      = 8.65;

// Azimuth column & tripod hub coordinates
hub_x            = 0.0;
hub_y            = -74.0;
cradle_z         = -78.0;
az_col_top_z     = -84.0;
az_col_bot_z     = -156.0;
crown_top_z      = -156.0;
crown_bot_z      = -196.0;

// Tripod leg geometry
leg_angles       = [30, 150, 270];
leg_hinge_r      = 44.0;
leg_hinge_z      = -182.0;
leg_tilt_deg     = 21.0;
leg_upper_len    = 480.0;
leg_lower_start  = 465.0;
leg_lower_end    = 810.0;
leg_foot_len     = 22.0;
tray_spreader_s  = 320.0;

// Motorized 2-axis Az/El pivot world coordinates
az_pivot_x       = 0.0;
az_pivot_y       = -8.0;
az_base_bot_z    = 34.0;   // Rests directly on top of universal adapter (Z = 34.0)
az_pivot_z       = 58.0;   // Top of azimuth slewing bearing
el_pivot_local_z = 90.0;   // Elevation pivot above az_pivot_z (world Z = 148.0)

// Color palette (OpenCSG preview renders)
c_alu      = [0.78, 0.81, 0.85];
c_steel    = [0.85, 0.87, 0.90];
c_cast     = [0.14, 0.16, 0.19];
c_rubber   = [0.09, 0.10, 0.12];
c_pla      = [0.18, 0.50, 0.92];
c_pla_noaa = [0.16, 0.62, 0.88];
c_meade    = [0.08, 0.28, 0.65];
c_gold     = [0.86, 0.68, 0.24];
c_motor    = [0.22, 0.25, 0.30];
c_copper   = [0.76, 0.45, 0.22];
c_dish     = [0.90, 0.92, 0.95];

// ============================================================================
// Helper Primitives
// ============================================================================

module rrect_2d(w, d, r) {
    offset(r = r)
        square([w - 2 * r, d - 2 * r], center = true);
}

module hex_knob(r_outer = 14, h = 14) {
    cylinder(h = h, r = r_outer * 0.55);
    for (a = [0, 120, 240]) {
        rotate([0, 0, a])
            hull() {
                cylinder(h = h, r = r_outer * 0.42);
                translate([r_outer * 0.62, 0, 0])
                    cylinder(h = h, r = r_outer * 0.28);
            }
    }
}

module nema17_stepper() {
    // 42x42x40 mm NEMA 17 stepper centered at XY=(0,0), Z in [0, 40], shaft +Z
    color(c_motor) {
        translate([0, 0, 20])
            linear_extrude(height = 40, center = true)
                rrect_2d(42, 42, 3.5);
        translate([0, 0, 40])
            cylinder(h = 2.5, d = 22);
    }
    color(c_steel) {
        translate([0, 0, 42.5])
            cylinder(h = 18, d = 5);
        for (sx = [-15.5, 15.5], sy = [-15.5, 15.5]) {
            translate([sx, sy, 39])
                cylinder(h = 2, d = 3.2);
        }
    }
}

module spur_gear_2d(r_pitch = 20, teeth = 24, tooth_h = 2.4) {
    union() {
        circle(r = r_pitch - tooth_h * 0.45);
        for (i = [0 : teeth - 1]) {
            rotate([0, 0, i * 360 / teeth])
                polygon([
                    [r_pitch - tooth_h * 0.5, -1.6],
                    [r_pitch + tooth_h * 0.55, -0.85],
                    [r_pitch + tooth_h * 0.55,  0.85],
                    [r_pitch - tooth_h * 0.5,  1.6]
                ]);
        }
    }
}

// ============================================================================
// 1. Meade Infinity 70 Cast Y-Fork & Azimuth Column
// ============================================================================

module fork_boss_and_arm_plus_x() {
    x_in    = fork_inner_gap / 2;   // 43.45
    x_floor = fork_floor_span / 2;  // 53.65
    x_out   = x_floor + boss_back;  // 57.15

    difference() {
        union() {
            // Circular cast boss at pivot
            translate([x_in, 0, 0])
                rotate([0, 90, 0])
                    cylinder(h = boss_thick, d = boss_diam);

            // Tapered cast arm sweeping down at 45.6 deg into the U-cradle elbow
            hull() {
                translate([x_out - 9.5, 0, 0])
                    rotate([fork_angle, 0, 0])
                        translate([0, -14, -10])
                            cube([9.5, 14, 20]);
                translate([x_out - 11.0, hub_y + 2, cradle_z + 10])
                    cube([11.0, 26, 22]);
            }
        }
        // Realistic flared U-notch (16.0 mm root flaring 1.8 deg/side toward mouth)
        translate([x_in - eps, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = notch_depth + eps)
                    rotate([0, 0, fork_angle])
                        hull() {
                            circle(d = notch_w_root);
                            translate([36, 0])
                                circle(r = notch_w_root / 2 + 36 * sin(1.8));
                        }
        // Pivot bolt bore
        translate([x_in - 1, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = boss_thick + 2, d = bolt_hole_d);
    }
}

module yfork_black_assembly() {
    x_out = fork_floor_span / 2 + boss_back; // 57.15
    color(c_cast) {
        fork_boss_and_arm_plus_x();
        mirror([1, 0, 0]) fork_boss_and_arm_plus_x();

        // Curved horizontal U-cradle bridging left & right arms into azimuth column
        hull() {
            translate([-x_out, hub_y - 12, cradle_z - 6])
                cube([2 * x_out, 28, 16]);
            translate([hub_x, hub_y, az_col_top_z])
                cylinder(h = 10, d = 46);
        }

        // Smooth transition neck + azimuth bearing collar
        translate([hub_x, hub_y, az_col_bot_z])
            cylinder(h = az_col_top_z - az_col_bot_z + 2, d = 36);

        // Azimuth lock knob boss (-Y rear)
        translate([hub_x, hub_y - 18, -138])
            rotate([90, 0, 0])
                cylinder(h = 14, d = 14);
        translate([hub_x, hub_y - 34, -138])
            rotate([-90, 0, 0])
                hex_knob(r_outer = 14, h = 11);

        // 3-way cast tripod crown hub
        translate([hub_x, hub_y, crown_bot_z])
            cylinder(h = crown_top_z - crown_bot_z, d = 66);

        // 3 leg clevis yokes + hinge clamp knobs
        for (a = leg_angles) {
            translate([hub_x, hub_y, 0])
                rotate([0, 0, a]) {
                    hull() {
                        translate([18, -18, crown_bot_z + 2])
                            cube([28, 36, 36]);
                        translate([leg_hinge_r, 0, leg_hinge_z])
                            rotate([90, 0, 0])
                                cylinder(h = 36, d = 22, center = true);
                    }
                    // Leg pivot bolt & knob
                    translate([leg_hinge_r, 20, leg_hinge_z])
                        rotate([-90, 0, 0])
                            hex_knob(r_outer = 11, h = 9);
                }
        }
    }
}

module yfork_silver_rod() {
    // Altitude slow-motion rod & clamp block attached to -X arm (as seen on real Meade 70)
    x_in = fork_inner_gap / 2; // 43.45
    color(c_steel) {
        // Clamp cylinder bolted to inner face of -X fork arm
        translate([-(x_in - 2.0), -36, -34])
            rotate([0, 90, 0])
                cylinder(h = 11, d = 12, center = true);
        // Slow-motion threaded rod + coaxial rear thumb knob
        translate([-(x_in - 6.0), -36, -34])
            rotate([76, 0, 0]) {
                cylinder(h = 155, d = 6.5, center = true);
                translate([0, 0, 77.5])
                    cylinder(h = 12, d = 16, center = true);
            }
    }
}

// ============================================================================
// 2. Tripod Aluminum Legs, Locking Collars, Feet & Eyepiece Tray
// ============================================================================

module single_leg_aluminum(a) {
    translate([hub_x, hub_y, leg_hinge_z])
        rotate([0, 0, a])
            translate([leg_hinge_r, 0, 0])
                rotate([0, 180 - leg_tilt_deg, 0]) {
                    // Twin upper extruded aluminum rails (slight inward taper)
                    for (sy = [-1, 1]) {
                        hull() {
                            translate([0, sy * 15, 0])
                                cube([10, 8.5, 1], center = true);
                            translate([0, sy * 12.5, leg_upper_len])
                                cube([10, 8.5, 1], center = true);
                        }
                    }
                    // Single lower sliding aluminum extrusion
                    translate([0, 0, (leg_lower_start + leg_lower_end) / 2])
                        cube([12, 17, leg_lower_end - leg_lower_start], center = true);
                }
}

module single_leg_black_parts(a) {
    translate([hub_x, hub_y, leg_hinge_z])
        rotate([0, 0, a])
            translate([leg_hinge_r, 0, 0])
                rotate([0, 180 - leg_tilt_deg, 0]) {
                    // Mid-leg locking collar
                    translate([0, 0, leg_upper_len - 5]) {
                        linear_extrude(height = 38, center = true)
                            rrect_2d(22, 42, 4);
                        // Leg lock knob
                        translate([11, 0, 0])
                            rotate([0, 90, 0])
                                hex_knob(r_outer = 11, h = 9);
                    }
                    // Eyepiece tray spreader collar clamp
                    translate([0, 0, tray_spreader_s])
                        linear_extrude(height = 20, center = true)
                            rrect_2d(18, 38, 3);
                    // Tapered rubber foot
                    translate([0, 0, leg_lower_end])
                        cylinder(h = leg_foot_len, d1 = 22, d2 = 16);
                }
}

module eyepiece_tray_black() {
    tray_z = leg_hinge_z - tray_spreader_s * cos(leg_tilt_deg);
    spreader_r = leg_hinge_r + tray_spreader_s * sin(leg_tilt_deg);

    color(c_cast) {
        // Triangular accessory tray with raised rim and 3 eyepiece holes
        translate([hub_x, hub_y, tray_z]) {
            difference() {
                hull() {
                    for (a = leg_angles) {
                        rotate([0, 0, a])
                            translate([102, 0, 0])
                                cylinder(h = 16, r = 18);
                    }
                }
                // Inner recessed pocket
                translate([0, 0, 4])
                    hull() {
                        for (a = leg_angles) {
                            rotate([0, 0, a])
                                translate([96, 0, 0])
                                    cylinder(h = 16, r = 14);
                        }
                    }
                // 3 x 1.25" eyepiece holder holes
                for (a = leg_angles) {
                    rotate([0, 0, a + 60])
                        translate([50, 0, -1])
                            cylinder(h = 10, d = 32.5);
                }
            }
            // Central hub boss under tray
            cylinder(h = 14, d = 28);
            // 3 spreader struts connecting tray corners to leg clamps
            for (a = leg_angles) {
                rotate([0, 0, a])
                    translate([88, -6, 3])
                        cube([spreader_r - 88, 12, 7]);
            }
        }
    }
}

module tripod_aluminum_assembly() {
    color(c_alu) {
        for (a = leg_angles)
            single_leg_aluminum(a);
    }
    yfork_silver_rod();
}

module tripod_black_assembly() {
    yfork_black_assembly();
    color(c_cast) {
        for (a = leg_angles)
            single_leg_black_parts(a);
    }
    eyepiece_tray_black();
}

// ============================================================================
// 3. Hardware (M8 Hex Bolts & Washers)
// ============================================================================

module m8_bolt_plus_x() {
    x_outer = fork_floor_span / 2 + boss_back; // 57.15
    color(c_steel) {
        // Washer against outer boss
        translate([x_outer, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = 2.0, d = 17.0);
        // Hex bolt head (13 mm AF)
        translate([x_outer + 2.0, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = 5.5, r = 13.0 / (2 * cos(30)), $fn = 6);
        // Bolt shaft engaging captive M8 nut at X=36
        translate([32.0, 0, 0])
            rotate([0, 90, 0])
                cylinder(h = x_outer - 32.0, d = 8.0);
    }
}

module hardware_bolts_assembly(dual = true) {
    m8_bolt_plus_x();
    if (dual) {
        mirror([1, 0, 0]) m8_bolt_plus_x();
    }
}

// ============================================================================
// 4. Procedural 137 MHz NOAA / METEOR V-Dipole Antenna Payload
// ============================================================================

module noaa_vdipole_local() {
    // Bottom flat at Z=0, mounting holes centered at X=+-17.5, Y=0 (35.0 mm spacing)
    // Semi-circular flange extends toward -Y (radius 30.4 mm); V-arms extend toward +Y at +-60 deg.
    color([0.92, 0.68, 0.14]) {
        difference() {
            union() {
                // Base flange (semicircle toward -Y + forward neck)
                linear_extrude(height = 4.5)
                    hull() {
                        translate([0, 0]) circle(r = 30.0);
                        translate([-11, 24]) square([22, 16]);
                    }
                // V-dipole rod socket channels (120 deg included angle -> +-60 deg from +Y)
                for (sx = [-1, 1]) {
                    rotate([0, 0, sx * 60])
                        translate([-8, -5, 4.0])
                            cube([16, 48, 12]);
                }
                // Coax feed housing at V-apex
                translate([-11, 16, 4.0])
                    cube([22, 24, 15]);
            }
            // Twin 4.0 mm mounting holes at 35.0 mm spacing
            for (sx = [-1, 1]) {
                translate([sx * 17.5, 0, -1])
                    cylinder(h = 8, d = 4.0);
            }
        }
    }

    // Two 534 mm x 5 mm aluminum V-dipole elements (truncated slightly or full 534 mm)
    rod_len = 534.0;
    for (sx = [-1, 1]) {
        rotate([0, 0, sx * 60]) {
            color(c_alu)
                translate([0, 14, 10.5])
                    rotate([-90, 0, 0])
                        cylinder(h = rod_len, d = 5.0);
            // Protective black rod end cap (matching Christos's 4.9 mm rod cap project!)
            color(c_rubber)
                translate([0, 14 + rod_len - 10, 10.5])
                    rotate([-90, 0, 0])
                        cylinder(h = 14, d = 9.2);
        }
    }

    // Coax cable stub exiting front apex
    color(c_rubber)
        translate([0, 40, 10])
            rotate([-115, 0, 0])
                cylinder(h = 45, d = 5.2);
}

// ============================================================================
// 5. Phase 2/3 Motorized 2-Axis Azimuth & Elevation Stepper GoTo Mount
// ============================================================================

module motorized_az_base() {
    // World coordinates: bolts onto universal adapter top plate (Z=34) centered at (0, -8)
    translate([az_pivot_x, az_pivot_y, az_base_bot_z]) {
        // Adapter-bolting base plate spanning M5 grid
        color(c_cast) {
            linear_extrude(height = 8)
                rrect_2d(118, 92, 6);
            // Slewing bearing outer housing
            translate([0, 0, 8])
                cylinder(h = 16, d = 96);
            // Stepper mounting bracket wing (+X side, elevated cleanly above adapter plate)
            translate([44, -22, 0])
                cube([46, 44, 28]);
        }
        // Slewing ring brass/gold bearing race accent
        color(c_gold)
            translate([0, 0, 22])
                cylinder(h = 2.5, d = 88);

        // 4 x M5 stainless socket bolts fastening base to adapter
        color(c_steel) {
            for (bx = [-52, 52], by = [-20, 20]) {
                translate([bx, by, 8])
                    cylinder(h = 4, d = 8.5);
            }
        }

        // Azimuth NEMA 17 stepper mounted inverted on wing (Z=28..68), shaft down into Z=24 ring gear
        translate([68, 0, 68])
            rotate([180, 0, 0])
                nema17_stepper();
        color(c_gold)
            translate([68, 0, 24])
                linear_extrude(height = 8)
                    spur_gear_2d(r_pitch = 16, teeth = 20, tooth_h = 2.2);
    }
}

module motorized_az_turret_local() {
    // Local origin (0,0,0) = Azimuth rotation pivot (world 0, -8, 58)
    // Driven azimuth ring gear
    color(c_steel)
        linear_extrude(height = 8)
            spur_gear_2d(r_pitch = 51, teeth = 48, tooth_h = 2.2);

    color(c_cast) {
        // Turret deck plate
        translate([0, 0, 8])
            cylinder(h = 10, d = 102);

        // Twin upright structural yoke cheeks up to elevation axis (Z = 90)
        for (sx = [-1, 1]) {
            hull() {
                translate([sx * 44, 0, 18])
                    cube([14, 58, 6], center = true);
                translate([sx * 44, 0, el_pivot_local_z])
                    rotate([0, 90, 0])
                        cylinder(h = 14, d = 34, center = true);
            }
        }

        // Rear ESP32/STM32 + TMC2209 controller enclosure (-Y face)
        translate([0, -44, 48])
            cube([62, 20, 48], center = true);
    }

    // Gold status LED / connector panel accent on controller box
    color(c_gold)
        translate([0, -54.5, 48])
            cube([38, 1.5, 22], center = true);

    // Elevation NEMA 17 stepper mounted on +X yoke cheek (exact 49.0 mm center distance to el_pivot=90)
    translate([51, -21, 45.7])
        rotate([0, 90, 0])
            nema17_stepper();
    // Elevation drive pinion on stepper shaft
    color(c_gold)
        translate([66, -21, 45.7])
            rotate([0, 90, 0])
                linear_extrude(height = 7)
                    spur_gear_2d(r_pitch = 14, teeth = 18, tooth_h = 2.0);
}

module motorized_el_saddle_local() {
    // Local origin (0,0,0) = Elevation tilt pivot (world 0, -8, 148)
    // Cross-trunnion shaft
    color(c_steel)
        rotate([0, 90, 0])
            cylinder(h = 128, d = 16, center = true);

    // Large elevation driven spur gear on +X side (meshes with pinion at dy=-20, dz=-44)
    color(c_steel)
        translate([66, 0, 0])
            rotate([0, 90, 0])
                linear_extrude(height = 7)
                    spur_gear_2d(r_pitch = 35, teeth = 42, tooth_h = 2.0);

    // Vixen-style universal dovetail clamp saddle (bottom at Z=8, clamp pocket Z=18..32)
    color(c_cast) {
        translate([0, 0, 14])
            cube([64, 126, 16], center = true);
        // Dovetail side jaws
        translate([25, 0, 25])
            cube([14, 126, 12], center = true);
        translate([-25, 0, 25])
            cube([14, 126, 12], center = true);
    }

    // Twin brass locking thumbscrews on -X side of saddle
    color(c_gold) {
        for (sy = [-34, 34]) {
            translate([-38, sy, 25])
                rotate([0, -90, 0])
                    cylinder(h = 12, d = 14);
        }
    }
}

module vixen_dovetail_bar() {
    // Universal Vixen dovetail bar resting in saddle (Z = 20..32)
    color(c_cast)
        translate([0, 0, 26])
            cube([42, 138, 12], center = true);
}

module payload_telescope_local() {
    // Local origin (0,0,0) = Elevation pivot. Points along +Y when el=0.
    vixen_dovetail_bar();

    ota_z = 78.0;
    // Twin cradle rings
    color(c_cast) {
        for (ry = [-45, 45]) {
            translate([0, ry, ota_z])
                rotate([-90, 0, 0])
                    cylinder(h = 16, d = 86, center = true);
            translate([0, ry, (32 + ota_z) / 2])
                cube([28, 16, ota_z - 32], center = true);
        }
    }

    // Meade-blue anodized optical tube (OTA)
    color(c_meade)
        translate([0, -210, ota_z])
            rotate([-90, 0, 0])
                cylinder(h = 460, d = 76);

    // Front black dew shield (+Y)
    color(c_cast)
        translate([0, 235, ota_z])
            rotate([-90, 0, 0])
                cylinder(h = 115, d = 90);
    // Objective glass tint inside dew shield
    color([0.15, 0.45, 0.65])
        translate([0, 260, ota_z])
            rotate([-90, 0, 0])
                cylinder(h = 4, d = 72);

    // Focuser assembly + twin silver focus wheels (-Y)
    color(c_cast)
        translate([0, -260, ota_z])
            rotate([-90, 0, 0])
                cylinder(h = 52, d = 54);
    color(c_steel) {
        translate([0, -280, ota_z])
            rotate([0, 90, 0])
                cylinder(h = 92, d = 6);
        for (sx = [-44, 44]) {
            translate([sx, -280, ota_z])
                rotate([0, 90, 0])
                    cylinder(h = 10, d = 28, center = true);
        }
    }

    // 90-deg star diagonal & eyepiece
    color(c_cast) {
        translate([0, -295, ota_z])
            cube([32, 38, 32], center = true);
        translate([0, -295, ota_z + 16])
            cylinder(h = 34, d = 32);
    }
    color(c_steel)
        translate([0, -295, ota_z + 48])
            cylinder(h = 16, d = 26);

    // Red-dot finder scope on top
    color(c_cast) {
        translate([0, -145, ota_z + 46])
            cube([14, 24, 22], center = true);
        translate([0, -145, ota_z + 64])
            rotate([-90, 0, 0])
                cylinder(h = 95, d = 24, center = true);
    }
}

module payload_dish_local() {
    // Local origin (0,0,0) = Elevation pivot. Dish boresight along +Y when el=0.
    vixen_dovetail_bar();

    dish_y = 42.0;
    dish_z = 92.0;
    dish_r = 210.0;  // 420 mm compact portable L-band / S-band parabolic dish
    focal  = 165.0;  // Focal length f (parabola y = r^2 / (4*f))

    // Rear mounting yoke connecting dovetail bar to dish back hub
    color(c_cast) {
        hull() {
            translate([0, 0, 34]) cube([40, 110, 8], center = true);
            translate([0, dish_y - 12, dish_z]) rotate([-90, 0, 0]) cylinder(h = 18, d = 96);
        }
    }

    // Parabolic dish reflector built as rotational step rings
    color(c_dish) {
        translate([0, dish_y, dish_z])
            rotate([-90, 0, 0]) {
                steps = 12;
                for (i = [0 : steps - 1]) {
                    r0 = dish_r * i / steps;
                    r1 = dish_r * (i + 1) / steps;
                    z0 = (r0 * r0) / (4 * focal);
                    z1 = (r1 * r1) / (4 * focal);
                    hull() {
                        translate([0, 0, z0])
                            cylinder(h = 2.6, r = max(r0, 1));
                        translate([0, 0, z1])
                            cylinder(h = 2.6, r = r1);
                    }
                }
            }
    }

    // 3 feed support struts + helical/patch L-band feed horn at focal point
    feed_y = dish_y + focal;
    for (a = [90, 210, 330]) {
        sx = dish_r * 0.88 * cos(a);
        sz = dish_r * 0.88 * sin(a);
        sy = (dish_r * 0.88) * (dish_r * 0.88) / (4 * focal);
        color(c_alu) {
            hull() {
                translate([sx, dish_y + sy, dish_z + sz]) sphere(d = 6);
                translate([0, feed_y - 10, dish_z]) sphere(d = 6);
            }
        }
    }
    // Feed horn cylinder + gold helical coil accent
    color(c_cast)
        translate([0, feed_y - 26, dish_z])
            rotate([-90, 0, 0])
                cylinder(h = 34, d = 44);
    color(c_gold)
        translate([0, feed_y + 8, dish_z])
            rotate([-90, 0, 0])
                cylinder(h = 36, d = 24);
}

// ============================================================================
// 6. Assembled Scene Composition Helpers
// ============================================================================

module motorized_full_assembly(payload = "telescope") {
    motorized_az_base();
    translate([az_pivot_x, az_pivot_y, az_pivot_z])
        rotate([0, 0, demo_az]) {
            motorized_az_turret_local();
            translate([0, 0, el_pivot_local_z])
                rotate([demo_el, 0, 0]) {
                    motorized_el_saddle_local();
                    if (payload == "telescope") {
                        payload_telescope_local();
                    } else if (payload == "dish") {
                        payload_dish_local();
                    }
                }
        }
}

module tripod_complete() {
    tripod_aluminum_assembly();
    tripod_black_assembly();
}

// ============================================================================
// Top-Level Export Dispatch
// ============================================================================

if (export_part == "scene_tripod_only") {
    tripod_complete();
} else if (export_part == "scene_universal") {
    tripod_complete();
    color(c_pla) full_adapter_upright();
    hardware_bolts_assembly(dual = true);
} else if (export_part == "scene_noaa") {
    tripod_complete();
    color(c_pla_noaa) noaa_single_upright();
    hardware_bolts_assembly(dual = false);
    translate([43.0, 0.0, 30.0])
        noaa_vdipole_local();
} else if (export_part == "scene_motorized_telescope") {
    tripod_complete();
    color(c_pla) full_adapter_upright();
    hardware_bolts_assembly(dual = true);
    motorized_full_assembly(payload = "telescope");
} else if (export_part == "scene_motorized_dish") {
    tripod_complete();
    color(c_pla) full_adapter_upright();
    hardware_bolts_assembly(dual = true);
    motorized_full_assembly(payload = "dish");
} else if (export_part == "scene_adapter_closeup") {
    yfork_black_assembly();
    yfork_silver_rod();
    color(c_pla) full_adapter_upright();
    hardware_bolts_assembly(dual = true);
} else if (export_part == "scene_adapter_bottom") {
    color(c_pla) full_adapter_upright();
} else if (export_part == "part_tripod_aluminum") {
    tripod_aluminum_assembly();
} else if (export_part == "part_tripod_black") {
    tripod_black_assembly();
} else if (export_part == "part_adapter_universal") {
    full_adapter_upright();
} else if (export_part == "part_adapter_noaa") {
    noaa_single_upright();
} else if (export_part == "part_adapter_fittest") {
    fit_test_fast_upright();
} else if (export_part == "part_hardware_bolts") {
    hardware_bolts_assembly(dual = true);
} else if (export_part == "part_noaa_vdipole_single") {
    translate([43.0, 0.0, 30.0])
        noaa_vdipole_local();
} else if (export_part == "part_motorized_az_base") {
    motorized_az_base();
} else if (export_part == "part_motorized_az_turret_local") {
    motorized_az_turret_local();
} else if (export_part == "part_motorized_el_saddle_local") {
    motorized_el_saddle_local();
} else if (export_part == "part_payload_telescope_local") {
    payload_telescope_local();
} else if (export_part == "part_payload_dish_local") {
    payload_dish_local();
}

// ============================================================================
// 7. v3.0 Direct-Hub Triple-Lock Tripod Showcase (Y-Fork Removed!)
// ============================================================================
// Origin (0, 0, 0) : Center of machined flat top rim of Ø31.7 mm cast turret.
// Legs shifted by (0, +74, +135) -> hinge pins align at Z = -47.0, floor Z = -824.

module v3_tripod_alu() {
    translate([0, 74, 135]) {
        color(c_alu)
            for (a = leg_angles)
                single_leg_aluminum(a);
    }
}

module v3_tripod_black() {
    color(c_cast) cast_hub_real_v3();
    m6_thumbscrew_real_v3();
    translate([0, 74, 135]) {
        color(c_cast)
            for (a = leg_angles)
                single_leg_black_parts(a);
        eyepiece_tray_black();
    }
}

module v3_bottom_hardware_world() {
    color(c_pla_noaa) bottom_plug_upright();
    color(c_cast) star_knob_upright();
    m10_tierod_steel_v3();
}

module v3_noaa_payload_world() {
    translate([0, 24.0, 26.0])
        rotate([0, 0, 180])
            noaa_vdipole_local();
}

if (export_part == "part_v3_tripod_alu") {
    v3_tripod_alu();
} else if (export_part == "part_v3_tripod_black") {
    v3_tripod_black();
} else if (export_part == "part_v3_universal_base") {
    color(c_pla) universal_base_upright();
} else if (export_part == "part_v3_bottom_hardware") {
    v3_bottom_hardware_world();
} else if (export_part == "part_v3_noaa_payload") {
    v3_noaa_payload_world();
} else if (export_part == "scene_v3_tripod_universal") {
    v3_tripod_alu();
    v3_tripod_black();
    color(c_pla) universal_base_upright();
    v3_bottom_hardware_world();
} else if (export_part == "scene_v3_tripod_noaa") {
    v3_tripod_alu();
    v3_tripod_black();
    color(c_pla) universal_base_upright();
    v3_bottom_hardware_world();
    v3_noaa_payload_world();
} else if (export_part == "scene_v3_tripod_motorized_telescope") {
    v3_tripod_alu();
    v3_tripod_black();
    color(c_pla) universal_base_upright();
    v3_bottom_hardware_world();
    translate([0, 8, -8]) motorized_full_assembly(payload = "telescope");
} else if (export_part == "scene_v3_tripod_motorized_dish") {
    v3_tripod_alu();
    v3_tripod_black();
    color(c_pla) universal_base_upright();
    v3_bottom_hardware_world();
    translate([0, 8, -8]) motorized_full_assembly(payload = "dish");
} else if (export_part == "scene_v3_closeup") {
    color(c_cast) cast_hub_real_v3();
    m6_thumbscrew_real_v3();
    color(c_pla) universal_base_upright();
    v3_bottom_hardware_world();
}
