// ============================================================================
// Meade Infinity 70 — v3.0 Direct-Hub "Triple-Lock" Universal Tripod Base
// ============================================================================
// Replaces the removed cast Y-fork completely and locks directly onto the
// exposed cast-aluminum central spider hub (Ø31.7 OD / Ø22.4 ID / 55.3 mm H)
// using a zero-play TRIPLE-LOCK mechanical architecture:
//
//   1. Anti-Rotation ("Tri-Wing Crown"):
//      Outer Ø44 mm collar hugs the Ø31.7 mm turret and extends tapered valley
//      wedges down between all 3 cast aluminum radial arms (25.0 mm wide, 120°
//      apart). Absorbs azimuth torque across 6 large cast faces at r ≈ 20-26 mm
//      instead of relying on friction or a single side screw.
//   2. Axial Preload & Bending Stiffness (Steel M10 Tie-Rod):
//      Central Ø22.15 mm pilot + Ø10.5 mm bore accepts an M10x100 Grade 8.8
//      bolt recessed flush into the top deck, clamping through the bottom hub
//      via a printed centering plug + DIN 9021 washer + printed M10 star knob.
//      Steel carries bending tension; PETG works strictly in compression!
//   3. Positive Side M6 Safety Lock (Quick-Release Mode):
//      Blind teardrop pocket aligned to the existing brass M6x1.0 thumbscrew
//      at Z = -11.3 mm (in the +Y valley, 100% clear of the -Y motorized Az
//      drive pod!). Lets light antennas (137 MHz V-dipole) snap on in 5 sec.
//
// Direct All-in-One Ø162 mm × 14 mm Universal Top Deck (Z = +12..+26 mm):
//   - Direct 6× M8 (Ø136 mm BCD) + captive underside hex pockets for
//     motorized-azel-heavy-mount `04_az_base_housing.stl` (no extra adapter!)
//   - 16× M5 universal accessory grid (12× v2.1 legacy + 4× forward symmetric)
//   - 4× M6 heavy payload grid (80×80 mm for Vixen saddle / dish bracket)
//   - Integrated 137 MHz NOAA/METEOR V-dipole (35.0 mm + zip-tie + coax slots)
//   - 2× 1/4"-20 / M6 photo sockets + captive underside hex nut traps
//   - Center Ø22.4 × 10 mm counterbore (recesses M10 head OR drop-in Az
//     centering ring OR drop-in 1/4"-20 quick-release plug)
//
// Verified Caliper Measurements (15 photos + video):
//   - Bore ID: 22.4 mm (old removed alu plug was 21.9 mm -> 0.5 mm play!)
//   - Turret OD: 31.7 mm (wall 4.65 mm; machined top rim = datum Z = 0.0)
//   - Total cast hub height: 55.3 mm (Z = 0.0 .. -55.3)
//   - Side M6 minor ID: 5.2 mm (M6×1.0), top edge -8.7, center -11.3, bot -13.9
//   - 3 cast arms at [30°, 150°, 270°]: width 25.0 mm, flat top Z ≈ -24.5 mm
//   - Arm vertical faces clear of leg hinge clevises from r=15.85 to r=27.2 mm
//   - Outer arm length past turret: 32.3 mm (outer r ≈ 48.15 mm)
//
// Coordinate System (Upright / Assembled):
//   Origin (0, 0, 0) : Center of machined flat top rim of Ø31.7 mm turret
//   +Y (90°)         : Front valley (existing brass M6 thumbscrew faces +Y)
//   -Y (270°)        : Rear arm (Az drive pod on motorized-azel-heavy-mount)
//   +Z               : Up (0.0° dead level)
//
// Printable Parts (all 6 oriented flat on Z = 0, ZERO SUPPORTS required!):
//   - "fit_test_spider"  : ~20 g fast fit & M6 alignment gauge
//   - "universal_base"   : Full Ø162 mm All-in-One Direct-Hub Universal Base
//   - "bottom_plug"      : Bottom hub centering plug + DIN 9021 washer pocket
//   - "star_knob"        : Ø54 mm 5-lobe ergonomic knob (captive M10 hex nut)
//   - "az_centering_ring": Drop-in Ø22.0 dowel ring for 04_az_base_housing
//   - "center_q20_plug"  : Drop-in Ø22.0 center 1/4"-20 nut adapter puck
//
// Visual Scenes (always upright):
//   - "scene_v3_assembly" | "scene_v3_cutaway" | "scene_v3_exploded"
//   - "scene_v3_underside" | "scene_v3_noaa"
// ============================================================================

// --- CLI Dispatch ---
part = "universal_base";
print_orientation = true;

// --- Verified Caliper Dimensions (Meade Infinity 70 Cast Hub) ---
hub_bore_id        = 22.4;    // Central through-bore ID
hub_turret_od      = 31.7;    // Outer cylindrical turret OD (R = 15.85)
hub_turret_r       = hub_turret_od / 2;   // 15.85 mm
hub_height         = 55.3;    // Top machined rim (Z=0) -> bottom boss rim (Z=-55.3)
hub_arm_width      = 25.0;    // Width of each of the 3 radial cast arms
hub_arm_top_z      = -24.5;   // Flat top of radial cast arms below turret rim
hub_arm_ext_len    = 32.3;    // Outer arm extent past turret OD -> R = 48.15
hub_arm_outer_r    = hub_turret_r + hub_arm_ext_len; // 48.15 mm
hub_m6_minor_id    = 5.2;     // Side threaded hole minor ID (M6x1.0)
hub_m6_top_z       = -8.7;    // Top edge of M6 hole from rim
hub_m6_center_z    = -11.3;   // Center axis of M6 brass thumbscrew
hub_arm_angles     = [30, 150, 270]; // Matches meade_infinity70_tripod_showcase.scad
hub_valley_angles  = [90, 210, 330]; // +Y (90°) hosts existing brass M6 thumbscrew

// --- Triple-Lock Fitment & Tolerances (v3.1 Real-World Test Print Calibrated!) ---
pilot_od           = 22.10;   // v3.1: -0.05 mm gentler slip fit inside Ø22.4 bore (was 22.15)
pilot_len          = 46.0;    // Z = 0 .. -46.0 (9.3 mm above bottom rim -> crush gap!)
pilot_chamfer      = 1.5;     // Bottom lead-in chamfer

collar_id          = 32.20;   // v3.1: +0.05 mm/side gentler fit over Ø31.7 turret (was 32.10)
collar_od          = 44.00;   // R = 22.0 mm (clears all M5/M6/NOAA holes)
collar_bottom_z    = -21.0;   // Stops 3.5 mm above arm tops (-24.5) so rim Z=0 seats!

// Reinforced Dual Valley Wedges (v3.1: removed fragile +Y flanking prongs!)
// Two massive unbroken ~140 mm² wedges at 210° & 330° lock ALL 3 cast arms across 4 broad faces.
wedge_outer_r      = 26.0;    // Full wedge outer R (210°/330°) — clears clevises >=1.5 mm
wedge_top_z        = -18.0;   // v3.1: smooth thicker transition into Ø44 collar
wedge_bot_z        = -42.0;   // 17.5 mm vertical engagement on each cast arm wall
arm_clear_top      = 25.30;   // v3.1: +0.075 mm/side calibrated fit (was 25.15 -> too tight in PLA)
arm_clear_bot      = 25.60;   // v3.1: +0.075 mm/side gentler entry flare (was 25.45)
front_slot_w       = 9.6;     // Rounded arch U-slot for M6 brass screw (X = ±4.8)
front_slot_top_z   = -1.5;    // Top of rounded arch (center Z = -6.3)

// Blind Positive M6 Side Lock Pocket (aligned at +Y, Z = -11.3 mm)
m6_pocket_w        = 6.4;     // Width in X (0.2 mm/side around M6 screw)
m6_pocket_h        = 7.6;     // Height (Z = -7.5 .. -15.1) before 45° teardrop roof
m6_pocket_depth    = 4.6;     // Radial depth from pilot OD -> leaves 1.20 mm wall to M10!

// --- Central M10 Tie-Rod & Universal Top Deck (Z = 0..+26 mm) ---
m10_bore_d         = 10.5;    // M10 clearance (100% OPEN straight through!)
m10_cb_d           = 22.4;    // Recesses M10 hex/SHCS head+washer AND Ø22.0 dowel ring!
m10_cb_depth       = 10.0;    // Z = +16.0 .. +26.0 (uses 2-layer open sequential bridge!)

pedestal_top_z     = 12.0;    // 23.3 mm vertical span from M6 axis (-11.3) to deck (+12.0)
deck_od            = 162.0;   // Matches 04_az_base_housing Ø162 mm universal flange
deck_t             = 14.0;    // Solid 14.0 mm PETG deck (Z = +12.0 .. +26.0)
deck_top_z         = pedestal_top_z + deck_t; // 26.0 mm

// --- Universal Deck Mounting Patterns ---
m8_bcd             = 136.0;   // Direct match to motorized-azel-heavy-mount
m8_r               = m8_bcd / 2; // 68.0 mm
m8_angles          = [0, 60, 120, 180, 240, 300];
m8_bore_d          = 8.5;
m8_nut_af          = 13.3;    // ISO M8 hex nut (13.0 + 0.3)
m8_nut_depth       = 7.2;     // Underside captive pocket (Z = +12.0 .. +19.2)

m5_bore_d          = 5.4;
m5_holes = [
    // Legacy v2.1 12-hole grid (shifted to deck center)
    [-52, -40], [-20, -40], [0, -40], [20, -40], [52, -40],
    [-52, -20], [-20, -20], [20, -20], [52, -20],
    [-20,  36], [0,   36],  [20,  36],
    // +4 forward symmetric accessory holes (16× M5 total)
    [-52,  20], [52,  20],  [-52,  40], [52,  40]
];

m6_bore_d          = 6.4;
m6_grid_holes = [
    [-40, -40], [40, -40], [-40, 40], [40, 40] // Exact 80×80 mm payload grid
];

// 137 MHz NOAA / METEOR V-Dipole (exact 35.0 mm spacing, facing +Y)
noaa_y             = 24.0;
noaa_spacing       = 35.0;    // X = ±17.5
noaa_hole_d        = 4.4;     // Fits M4 bolts & 3.6 mm zip ties
noaa_zip_y         = 56.0;    // Outside 30.4 mm semi-circular flange arc
noaa_zip_w         = 6.5;
noaa_zip_d         = 3.2;
noaa_coax_x        = 28.0;
noaa_coax_y        = -6.0;

// 2× 1/4"-20 / M6 Photo Sockets (underside captive 7/16" hex pockets)
q20_bore_d         = 6.8;
q20_nut_af         = 11.4;    // 7/16" (11.1 mm) + 0.3 mm
q20_nut_depth      = 5.5;
q20_ys             = [-56.0, 52.0];

// Radial 45° Gussets (verified hole-free corridors; +Y thumbscrew bay 100% open!)
gusset_thick       = 6.0;
gusset_specs = [
    [10,  50.0],
    [170, 50.0],
    [255, 38.0],
    [285, 38.0]
];

// --- Companion Hardware Part Dimensions ---
plug_pilot_od      = 22.0;    // Bottom clamp plug pilot
plug_pilot_h       = 5.5;     // Enters Z=-55.3..-49.8 (3.8 mm gap below -46.0 main pilot!)
plug_flange_od     = 32.0;    // Seats squarely on bottom cast boss ring
plug_flange_h      = 8.0;
plug_washer_d      = 30.5;    // DIN 9021 M10 fender washer pocket (30 mm OD)
plug_washer_depth  = 2.5;

knob_od            = 54.0;    // Ergonomic 5-lobe M10 star knob
knob_h             = 17.0;
knob_nut_af        = 17.3;    // ISO M10 hex nut (17.0 + 0.3)
knob_nut_depth     = 8.5;

ring_od            = 22.0;    // Az centering dowel ring (fits both v3 cbore & 04 pocket)
ring_id            = 15.0;    // Rigid 3.5 mm radial wall; seats above recessed M10 DIN 933 head
ring_h             = 5.0;     // 3.5 mm inside 04 pocket + 1.5 mm inside v3 top deck (Z=24.5..29.5)

q20_plug_od        = 22.0;    // Drop-in Quick-Release 1/4"-20 center puck
q20_plug_h         = 9.8;     // Flush inside 10.0 mm counterbore

// --- Fit-Test Gauge Dimensions ---
fit_cap_od         = 46.0;    // Clears Ø32 M6 knob radially by 2.8 mm!
fit_cap_t          = 5.0;     // Z = 0 .. +5.0

// --- Mesh Quality & Colors ---
eps = 0.04;
$fn = 64;

c_petg_blue   = [0.16, 0.48, 0.88];
c_petg_orange = [0.93, 0.48, 0.14];
c_petg_teal   = [0.12, 0.62, 0.68];
c_petg_dark   = [0.20, 0.23, 0.28];
c_cast        = [0.15, 0.17, 0.20];
c_steel       = [0.82, 0.85, 0.89];
c_brass       = [0.86, 0.69, 0.24];
c_gold        = [0.92, 0.68, 0.14];

// ============================================================================
// Helper Primitives
// ============================================================================
module rrect_2d(w, d, r) {
    rr = min(r, min(w, d) * 0.45);
    offset(r = rr)
        square([max(w - 2 * rr, 0.1), max(d - 2 * rr, 0.1)], center = true);
}

module hex_pocket(af, depth, z0 = 0) {
    translate([0, 0, z0])
        cylinder(h = depth, r = af / (2 * cos(30)), $fn = 6);
}

module slot_cutout(cx, cy, w, d, z0, h) {
    translate([cx, cy, z0])
        linear_extrude(height = h)
            rrect_2d(w, d, min(w, d) * 0.35);
}

// Open 2-layer sequential bridge counterbore (upside-down print: ZERO supports, ZERO membrane!)
// Leaves Ø10.5 mm bore 100% OPEN straight through while printing cleanly at 0.20 mm layers.
module open_counterbore_cutout(z_seat, cb_d, cb_h, bore_d, lh = 0.20) {
    // Main circular counterbore
    translate([0, 0, z_seat])
        cylinder(h = cb_h + eps, d = cb_d);
    // Layer 1 bridge (closest to bed -> z_seat - lh .. z_seat): straight slot across bore
    intersection() {
        translate([0, 0, z_seat - lh])
            cylinder(h = lh + eps, d = cb_d);
        translate([0, 0, z_seat - lh / 2])
            cube([cb_d + 1.0, bore_d, lh + 2 * eps], center = true);
    }
    // Layer 2 bridge (z_seat - 2*lh .. z_seat - lh): square opening around circular bore
    translate([0, 0, z_seat - 1.5 * lh])
        cube([bore_d, bore_d, lh + 2 * eps], center = true);
}

// ============================================================================
// Shared Triple-Lock Interface Core (Z = 0 down to Z = -46.0 mm)
// ============================================================================
module central_pilot_solid() {
    r_p = pilot_od / 2;
    // Cylindrical body from Z = -(pilot_len - pilot_chamfer) up to Z = +eps
    translate([0, 0, -(pilot_len - pilot_chamfer)])
        cylinder(h = pilot_len - pilot_chamfer + eps, r = r_p);
    // 45° bottom lead-in chamfer (prints upward as narrowing tip -> ZERO supports!)
    translate([0, 0, -pilot_len])
        cylinder(h = pilot_chamfer + eps, r1 = r_p - pilot_chamfer, r2 = r_p);
}

// Radial cast-arm negative cutout (starts at x=0 to clear inner cast corners cleanly!)
module cast_arm_cutout(angle_deg) {
    rotate([0, 0, angle_deg]) {
        hull() {
            // Top face at Z = -24.0 (snug 25.15 mm)
            translate([0.0, -arm_clear_top / 2, -24.0])
                cube([38.0, arm_clear_top, 1.0]);
            // Bottom entry at Z = -43.0 (25.45 mm + 1.0 mm tip chamfer flare)
            translate([0.0, -arm_clear_bot / 2, -43.0])
                cube([38.0, arm_clear_bot, 1.0]);
        }
        // Extra 45° entry lead-in flare at very bottom edge of wedge tip
        translate([0.0, -(arm_clear_bot + 1.2) / 2, -44.0])
            cube([38.0, arm_clear_bot + 1.2, 2.5]);
    }
}

module sector_clip_3d(center_deg, half_span_deg, z0, h, r = 40.0) {
    translate([0, 0, z0])
        linear_extrude(height = h)
            polygon([
                [0, 0],
                [r * cos(center_deg - half_span_deg), r * sin(center_deg - half_span_deg)],
                [r * cos(center_deg - half_span_deg * 0.5), r * sin(center_deg - half_span_deg * 0.5)],
                [r * cos(center_deg), r * sin(center_deg)],
                [r * cos(center_deg + half_span_deg * 0.5), r * sin(center_deg + half_span_deg * 0.5)],
                [r * cos(center_deg + half_span_deg), r * sin(center_deg + half_span_deg)]
            ]);
}

module tri_wing_crown_solid() {
    r_col_in  = collar_id / 2;     // 16.05
    r_col_out = collar_od / 2;     // 22.00
    h_col     = abs(collar_bottom_z); // 21.0

    difference() {
        union() {
            // 1. Main Ø44 mm turret collar (Z = -21.0 .. 0.0)
            translate([0, 0, collar_bottom_z])
                cylinder(h = h_col + eps, r = r_col_out);

            // 2. Two massive unbroken anti-rotation valley wedges at 210° and 330°
            //    (v3.1: fragile +Y flanking prongs removed completely; 4 broad cast faces locked!)
            //    Ramps out smoothly from r=22.0 to r=26.0 (Z=-18..-24, ZERO supports upside-down!)
            for (va = [210, 330]) {
                intersection() {
                    union() {
                        // Upper reinforced ramp (Z = -18 .. -24, blends solidly into collar)
                        translate([0, 0, -24.0])
                            cylinder(h = 6.0 + eps, r1 = wedge_outer_r, r2 = r_col_out);
                        // Main vertical engagement body (Z = -41.0 .. -24.0)
                        translate([0, 0, -41.0])
                            cylinder(h = 17.0 + eps, r = wedge_outer_r);
                        // 1.0 mm bottom tip chamfer (Z = -42.0 .. -41.0)
                        translate([0, 0, wedge_bot_z])
                            cylinder(h = 1.0 + eps, r1 = wedge_outer_r - 1.0, r2 = wedge_outer_r);
                    }
                    // Exact radial sector clip (no stray slivers!)
                    sector_clip_3d(va, 34.0, wedge_bot_z - 1, 28, 40);
                }
            }
        }

        // Hollow turret bore inside collar & wedges (ID = 32.20 mm, exact flush to Z = 0.0!)
        translate([0, 0, wedge_bot_z - 1.0])
            cylinder(h = abs(wedge_bot_z) + 1.0, r = r_col_in);

        // Subtract all 3 tapered cast radial arms (leaves exact 4-face massive valley wedges!)
        for (a = hub_arm_angles) {
            cast_arm_cutout(a);
        }

        // Open +Y front rounded-arch U-slot so user drops base straight over backed-out M6 screw!
        // Open downward (zero overhang when printed upside-down; rounded top eliminates stress risers!)
        arch_r = front_slot_w / 2;
        arch_cz = front_slot_top_z - arch_r;
        translate([-arch_r, r_col_in - 2.0, wedge_bot_z - 2.0])
            cube([front_slot_w, 18.0, abs(wedge_bot_z) + 2.0 + arch_cz]);
        translate([0, r_col_in - 2.0, arch_cz])
            rotate([-90, 0, 0])
                cylinder(h = 18.0, r = arch_r);
    }
}

module triple_lock_negative_cutouts() {
    // 1. Central M10 through-bore (runs from Z = -47.0 up to Z = +deck_top_z)
    translate([0, 0, -(pilot_len + 1.0)])
        cylinder(h = pilot_len + deck_top_z + 2.0, d = m10_bore_d);

    // 2. Blind positive M6 side lock pocket at +Y (90°), Z = -11.3 mm
    //    45° teardrop roof on -Z end (top during upside-down print -> ZERO supports!)
    r_p = pilot_od / 2;
    y_bot = r_p - m6_pocket_depth; // Leaves ~1.225 mm solid barrier to Ø10.5 M10 bore!
    hw = m6_pocket_w / 2;
    hh = m6_pocket_h / 2;
    translate([0, y_bot, hub_m6_center_z])
        rotate([-90, 0, 0])
            linear_extrude(height = m6_pocket_depth + 2.5)
                polygon([
                    [-hw, -hh],
                    [ hw, -hh],
                    [ hw,  hh - 1.2],
                    [ 0,   hh + hw - 1.2],  // 45° self-supporting teardrop peak toward -Z!
                    [-hw,  hh - 1.2]
                ]);
    // Outer entry chamfer on M6 pocket for smooth brass screw engagement
    translate([0, r_p - 0.8, hub_m6_center_z])
        rotate([-90, 0, 0])
            cylinder(h = 2.0, d1 = m6_pocket_w, d2 = m6_pocket_w + 2.2);
}

// ============================================================================
// PART 1: Fast ~20 g Fit-Test & M6 Alignment Gauge (fit_test_spider)
// ============================================================================
module fit_test_spider_upright() {
    difference() {
        union() {
            // Slim Ø46 × 5 mm top test cap (Z = 0 .. +5.0; clears Ø32 M6 knob!)
            cylinder(h = fit_cap_t, d = fit_cap_od);
            // Full Triple-Lock core (exact pilot + collar + 3 valley wedges)
            central_pilot_solid();
            tri_wing_crown_solid();
        }
        triple_lock_negative_cutouts();
        // Top M10 nut/washer test recess (open 2-layer sequential bridge — zero supports!)
        open_counterbore_cutout(fit_cap_t - 3.0, m10_cb_d, 3.0, m10_bore_d);
        // Recessed +Y V-notch marking the M6 thumbscrew front side (zero protrusion!)
        translate([0, fit_cap_od / 2 + 0.5, fit_cap_t / 2])
            rotate([0, 0, 45])
                cube([5.0, 5.0, fit_cap_t + 2.0], center = true);
    }
}

// ============================================================================
// PART 2: Full Ø162 mm All-in-One Direct-Hub Universal Base (universal_base)
// ============================================================================
module deck_gussets() {
    r_ped = collar_od / 2 - 1.0; // Embeds 1 mm into pedestal
    for (g = gusset_specs) {
        ang   = g[0];
        r_out = g[1];
        rotate([0, 0, ang])
            rotate([90, 0, 0])
                linear_extrude(height = gusset_thick, center = true)
                    polygon([
                        [r_ped, pedestal_top_z + eps],
                        [r_out, pedestal_top_z + eps],
                        [r_ped, 0.0] // Clean ~22°–45° slope upside-down -> ZERO supports!
                    ]);
    }
}

module universal_deck_hole_cutouts() {
    z0 = pedestal_top_z - 1.0;
    h  = deck_t + 2.0;

    // 1. Center M10 bore + top Ø22.4 × 10 mm counterbore (open 2-layer sequential bridge!)
    //    Recesses M10 hex/SHCS head + washer flush below Z=26; M10 bore 100% OPEN straight through!
    translate([0, 0, z0])
        cylinder(h = h, d = m10_bore_d);
    open_counterbore_cutout(deck_top_z - m10_cb_depth, m10_cb_d, m10_cb_depth, m10_bore_d);

    // 2. 6× M8 direct motorized-mount flange (Ø136 BCD) + underside captive hex pockets
    for (a = m8_angles) {
        rotate([0, 0, a])
            translate([m8_r, 0, 0]) {
                translate([0, 0, z0])
                    cylinder(h = h, d = m8_bore_d);
                hex_pocket(m8_nut_af, m8_nut_depth + eps, pedestal_top_z - eps);
            }
    }

    // 3. 16× M5 universal accessory grid (12× v2.1 + 4× forward symmetric)
    for (p = m5_holes) {
        translate([p[0], p[1], z0])
            cylinder(h = h, d = m5_bore_d);
    }

    // 4. 4× M6 heavy payload grid (80×80 mm for Vixen saddle / dish bracket)
    for (p = m6_grid_holes) {
        translate([p[0], p[1], z0])
            cylinder(h = h, d = m6_bore_d);
    }

    // 5. Direct 137 MHz NOAA/METEOR V-dipole (35.0 mm + zip-tie return + coax slots)
    for (sx = [-1, 1]) {
        translate([sx * noaa_spacing / 2, noaa_y, z0])
            cylinder(h = h, d = noaa_hole_d);
        slot_cutout(sx * noaa_spacing / 2, noaa_zip_y, noaa_zip_w, noaa_zip_d, z0, h);
        slot_cutout(sx * noaa_coax_x, noaa_coax_y, 3.2, 6.5, z0, h);
    }

    // 6. 2× 1/4"-20 / M6 photo sockets + underside captive hex nut traps
    for (qy = q20_ys) {
        translate([0, qy, z0])
            cylinder(h = h, d = q20_bore_d);
        translate([0, qy, pedestal_top_z - eps])
            rotate([0, 0, 30])
                cylinder(h = q20_nut_depth + eps, r = q20_nut_af / (2 * cos(30)), $fn = 6);
    }

    // 7. Small +Y alignment V-notch mark on outer deck rim (easy visual M6 reference)
    translate([0, deck_od / 2 + 0.5, pedestal_top_z - 1.0])
        rotate([0, 0, 45])
            cube([6.0, 6.0, h], center = true);
}

module universal_base_upright(with_bridge = false) {
    difference() {
        union() {
            // Ø162 × 14 mm solid universal deck (Z = +12.0 .. +26.0)
            translate([0, 0, pedestal_top_z])
                cylinder(h = deck_t, d = deck_od, $fn = 96);

            // Solid Ø44 mm pedestal riser (Z = 0.0 .. +12.0)
            cylinder(h = pedestal_top_z + eps, d = collar_od);

            // Radial stiffening gussets in hole-free corridors
            deck_gussets();

            // Exact Triple-Lock hub engagement core (Z = 0.0 .. -46.0)
            central_pilot_solid();
            tri_wing_crown_solid();
        }

        // Triple-lock M10 bore & blind M6 pocket
        triple_lock_negative_cutouts();

        // Full Ø162 mm universal deck hole array
        universal_deck_hole_cutouts();
    }
}

// ============================================================================
// PART 3: Bottom Hub Centering Plug (bottom_plug)
// ============================================================================
// Seats squarely up against the bottom Ø22.4/Ø31.7 cast aluminum rim (Z=-55.3).
module bottom_plug_upright() {
    // Bottom face of flange at Z = -(hub_height + plug_flange_h) = -63.3
    translate([0, 0, -(hub_height + plug_flange_h)])
        difference() {
            union() {
                // Bearing flange pressing upward against cast aluminum rim
                cylinder(h = plug_flange_h, d = plug_flange_od);
                // Short centering pilot extending up into Ø22.4 bore (stops 3.8 mm below main pilot!)
                translate([0, 0, plug_flange_h - eps])
                    cylinder(h = plug_pilot_h - 1.0 + eps, d = plug_pilot_od);
                translate([0, 0, plug_flange_h + plug_pilot_h - 1.0 - eps])
                    cylinder(h = 1.0 + eps, d1 = plug_pilot_od, d2 = plug_pilot_od - 2.0);
            }
            // M10 through-bore
            translate([0, 0, -1])
                cylinder(h = plug_flange_h + plug_pilot_h + 2, d = m10_bore_d);
            // Recessed DIN 9021 M10 fender washer pocket on underside
            translate([0, 0, -eps])
                cylinder(h = plug_washer_depth + eps, d = plug_washer_d);
        }
}

// ============================================================================
// PART 4: Ergonomic Ø54 mm 5-Lobe M10 Star Knob (star_knob)
// ============================================================================
module star_knob_local() {
    difference() {
        union() {
            // Central hub
            cylinder(h = knob_h, d = 34.0);
            // 5 ergonomic lobes
            for (i = [0 : 4]) {
                rotate([0, 0, i * 72])
                    hull() {
                        translate([0, 0, 0]) cylinder(h = knob_h - 2.0, d = 24.0);
                        translate([18.0, 0, 0]) cylinder(h = knob_h - 2.0, d = 18.0);
                    }
            }
            // Upper chamfer collar bearing against bottom plug washer
            translate([0, 0, knob_h - 2.5])
                cylinder(h = 2.5, d = 28.0);
        }
        // Central M10 through-bore
        translate([0, 0, -1])
            cylinder(h = knob_h + 2, d = m10_bore_d);
        // Captive M10 hex nut pocket on bottom face (prints face-up upside-down -> zero supports)
        hex_pocket(knob_nut_af, knob_nut_depth + eps, -eps);
        // Soft finger scallops between lobes
        for (i = [0 : 4]) {
            rotate([0, 0, i * 72 + 36])
                translate([25.5, 0, -1])
                    cylinder(h = knob_h + 2, d = 13.5);
        }
    }
}

module star_knob_upright() {
    // Positioned below bottom clamp plug (-63.3 - 2.5 washer = -65.8 -> knob top at -65.8)
    translate([0, 0, -(hub_height + plug_flange_h + knob_h)])
        star_knob_local();
}

// ============================================================================
// PART 5: Drop-In Azimuth Centering Dowel Ring (az_centering_ring)
// ============================================================================
// Aligns 04_az_base_housing (Ø22.4 × 3.5 mm pocket) concentrically onto v3.0
// universal deck (Ø22.4 × 10 mm counterbore) while clearing M10 bolt head!
module az_centering_ring_local() {
    difference() {
        union() {
            cylinder(h = ring_h - 0.6, d = ring_od);
            translate([0, 0, ring_h - 0.6 - eps])
                cylinder(h = 0.6 + eps, d1 = ring_od, d2 = ring_od - 1.2);
        }
        translate([0, 0, -1])
            cylinder(h = ring_h + 2, d = ring_id);
    }
}

// ============================================================================
// PART 6: Drop-In Center 1/4"-20 Adapter Puck (center_q20_plug)
// ============================================================================
// Turns the center Ø22.4 counterbore into a flush 1/4"-20 camera/antenna socket
// when running in Quick-Release Mode (without the central M10 tie-rod).
module center_q20_plug_local() {
    difference() {
        union() {
            cylinder(h = q20_plug_h - 0.5, d = q20_plug_od);
            translate([0, 0, q20_plug_h - 0.5 - eps])
                cylinder(h = 0.5 + eps, d1 = q20_plug_od, d2 = q20_plug_od - 1.0);
        }
        translate([0, 0, -1])
            cylinder(h = q20_plug_h + 2, d = q20_bore_d);
        hex_pocket(q20_nut_af, q20_nut_depth + eps, -eps);
    }
}

// ============================================================================
// Accurate Physical Cast Hub Ghost (for Boolean Collision Audit & Renders!)
// ============================================================================
module cast_hub_real_v3() {
    difference() {
        union() {
            // Cylindrical upper turret (Z = -26.0 .. 0.0, OD 31.7 mm)
            translate([0, 0, -26.0])
                cylinder(h = 26.0, d = hub_turret_od);
            // Lower central bore boss extending down to Z = -55.3 (hollow die-cast ring)
            translate([0, 0, -hub_height])
                cylinder(h = hub_height - 25.0, d = 30.8);
            // 3 cast aluminum radial arms (25.0 mm wide, flat top at Z = -24.5 mm)
            for (a = hub_arm_angles) {
                rotate([0, 0, a]) {
                    translate([0, -hub_arm_width / 2, -55.3])
                        cube([hub_arm_outer_r, hub_arm_width, 55.3 + hub_arm_top_z]);
                    // Black leg hinge clevis ears sitting outside r = 27.5 mm & below Z = -31 mm
                    // (Verified conservative envelope matching real photos!)
                    translate([27.8, -(hub_arm_width / 2 + 12.0), -64.0])
                        cube([22.0, hub_arm_width + 24.0, 33.0]);
                    // Outer hinge knob protrusion
                    translate([40.0, hub_arm_width / 2 + 15.0, -47.0])
                        rotate([-90, 0, 0])
                            cylinder(h = 12.0, d = 22.0);
                }
            }
        }
        // Central Ø22.4 mm through-bore (open top & bottom)
        translate([0, 0, -hub_height - 10])
            cylinder(h = hub_height + 20, d = hub_bore_id);
        // Side M6 threaded hole on +Y (90°) at Z = -11.3 mm
        translate([0, 0, hub_m6_center_z])
            rotate([-90, 0, 0])
                cylinder(h = hub_turret_r + 2.0, d = hub_m6_minor_id);
    }
}

// Existing brass M6 thumbscrew & Ø32 mm 3-wing black knob (conservative envelope)
module m6_thumbscrew_real_v3() {
    // Brass shaft from inside blind pocket out to knob (r = 8.0 .. 30.0)
    color(c_brass)
        translate([0, 8.0, hub_m6_center_z])
            rotate([-90, 0, 0])
                cylinder(h = 22.0, d = 6.0);
    // Black Ø32 mm knob (positioned at r = 25.8 .. 36.8 -> matches video 00:18!)
    color(c_cast)
        translate([0, 25.8, hub_m6_center_z])
            rotate([-90, 0, 0])
                cylinder(h = 11.0, d = 32.0);
}

// Central M10x100 Grade 8.8 steel bolt + DIN 125 top washer + DIN 9021 bottom washer
module m10_tierod_steel_v3() {
    color(c_steel) {
        // Top DIN 125 M10 washer seated on Z = +16.0 inside Ø22.4 counterbore
        translate([0, 0, deck_top_z - m10_cb_depth])
            cylinder(h = 2.0, d = 20.0);
        // M10 SHCS/hex head (DIN 933 height 6.4 mm, 16 mm AF / 18.5 mm AC -> sits 1.6 mm below Z=26!)
        translate([0, 0, deck_top_z - m10_cb_depth + 2.0])
            cylinder(h = 6.4, r = 16.0 / (2 * cos(30)), $fn = 6);
        // M10 × 100 shaft extending down from Z = +16.0 to Z = -84.0
        translate([0, 0, deck_top_z - m10_cb_depth - 100.0])
            cylinder(h = 100.0, d = 10.0);
        // Bottom DIN 9021 M10 fender washer seated inside bottom plug pocket (-63.3)
        translate([0, 0, -(hub_height + plug_flange_h) + 0.2])
            cylinder(h = 2.5, d = 30.0);
    }
}

module noaa_vdipole_v3_ghost() {
    // Matches NOAA_137Mhz_antenna_bracket.stl placed at (0, +24, +26)
    color(c_gold)
        translate([0, noaa_y, deck_top_z]) {
            difference() {
                union() {
                    linear_extrude(height = 4.5)
                        hull() {
                            circle(r = 30.0);
                            translate([-11, -40]) square([22, 16]);
                        }
                    for (sx = [-1, 1]) {
                        rotate([0, 0, sx * 60 + 180])
                            translate([-8, -5, 4.0])
                                cube([16, 48, 12]);
                    }
                    translate([-11, -40, 4.0])
                        cube([22, 24, 15]);
                }
                for (sx = [-1, 1])
                    translate([sx * 17.5, 0, -1])
                        cylinder(h = 8, d = 4.0);
            }
            // Twin 534 mm telescoping dipole rods (120° V)
            for (sx = [-1, 1]) {
                rotate([0, 0, sx * 60 + 180])
                    translate([0, 22, 10])
                        rotate([-90, 0, 0])
                            color(c_steel) cylinder(h = 520, d = 5.0);
            }
        }
}

// ============================================================================
// Top-Level Export & Visual Scene Dispatch
// ============================================================================
if (part == "fit_test_spider") {
    if (print_orientation)
        translate([0, 0, fit_cap_t])
            rotate([180, 0, 0])
                fit_test_spider_upright();
    else
        fit_test_spider_upright();
} else if (part == "universal_base") {
    if (print_orientation)
        translate([0, 0, deck_top_z])
            rotate([180, 0, 0])
                universal_base_upright(with_bridge = true);
    else
        universal_base_upright(with_bridge = false);
} else if (part == "bottom_plug") {
    if (print_orientation)
        translate([0, 0, hub_height + plug_flange_h])
            bottom_plug_upright();
    else
        bottom_plug_upright();
} else if (part == "star_knob") {
    if (print_orientation)
        translate([0, 0, knob_h])
            rotate([180, 0, 0])
                star_knob_local();
    else
        star_knob_upright();
} else if (part == "az_centering_ring") {
    az_centering_ring_local();
} else if (part == "center_q20_plug") {
    if (print_orientation)
        translate([0, 0, q20_plug_h])
            rotate([180, 0, 0])
                center_q20_plug_local();
    else
        translate([0, 0, deck_top_z - m10_cb_depth])
            center_q20_plug_local();
} else if (part == "cast_hub_real") {
    cast_hub_real_v3();
} else if (part == "m6_thumbscrew_real") {
    m6_thumbscrew_real_v3();
} else if (part == "scene_v3_assembly") {
    color(c_cast) cast_hub_real_v3();
    m6_thumbscrew_real_v3();
    color(c_petg_blue) universal_base_upright();
    color(c_petg_orange) bottom_plug_upright();
    color(c_petg_dark) star_knob_upright();
    m10_tierod_steel_v3();
} else if (part == "scene_v3_cutaway") {
    difference() {
        union() {
            color(c_cast) cast_hub_real_v3();
            m6_thumbscrew_real_v3();
            color(c_petg_blue) universal_base_upright();
            color(c_petg_orange) bottom_plug_upright();
            color(c_petg_dark) star_knob_upright();
            m10_tierod_steel_v3();
        }
        // Cut X > 0 half to expose M10 tie-rod, blind M6 pocket, pilot gap & star knob!
        translate([0, -150, -130])
            cube([150, 300, 220]);
    }
} else if (part == "scene_v3_exploded") {
    color(c_cast) cast_hub_real_v3();
    translate([0, 28, 0]) m6_thumbscrew_real_v3();
    translate([0, 0, 58]) color(c_petg_blue) universal_base_upright();
    translate([0, 0, 96]) color(c_petg_teal) az_centering_ring_local();
    translate([0, 0, 128]) m10_tierod_steel_v3();
    translate([0, 0, -28]) color(c_petg_orange) bottom_plug_upright();
    translate([0, 0, -60]) color(c_petg_dark) star_knob_upright();
} else if (part == "scene_v3_underside") {
    color(c_petg_blue) universal_base_upright();
} else if (part == "scene_v3_noaa") {
    color(c_cast) cast_hub_real_v3();
    m6_thumbscrew_real_v3();
    color(c_petg_blue) universal_base_upright();
    color(c_petg_orange) bottom_plug_upright();
    color(c_petg_dark) star_knob_upright();
    m10_tierod_steel_v3();
    noaa_vdipole_v3_ghost();
}
