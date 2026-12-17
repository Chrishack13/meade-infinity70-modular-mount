# Meade Infinity 70 — Modular Tripod Mount & Motorized Az/El Platform

[![Interactive 3D Viewer](https://img.shields.io/badge/3D%20Showcase-Live%20GitHub%20Pages-38bdf8?style=for-the-badge&logo=three.js&logoColor=white)](https://chrishack13.github.io/meade-infinity70-modular-mount/)
[![OpenSCAD](https://img.shields.io/badge/CAD-OpenSCAD%20Parametric-f97316?style=for-the-badge)](cad/meade_infinity70_adapter_v2.scad)
[![3D Printable](https://img.shields.io/badge/3D%20Print-Ender%203%20V2%20PLA-22c55e?style=for-the-badge)](stl/v2)
[![Field Proven](https://img.shields.io/badge/Field%20Capture-METEOR--M2--4%2016.1%20dB-a855f7?style=for-the-badge)](https://github.com/Chrishack13/meteor-m2-4-coastal-lrpt-capture)
[![License: MIT](https://img.shields.io/badge/License-MIT-94a3b8?style=for-the-badge)](LICENSE)

![Meade Infinity 70 Modular Tripod Mount Showcase](media/renders/showcase_banner.png)

> **Launch the interactive 3D assembly explorer:** **[chrishack13.github.io/meade-infinity70-modular-mount](https://chrishack13.github.io/meade-infinity70-modular-mount/)** — inspect the full Meade Infinity 70 tripod, explode the `45.6°` flared-lug adapter out of the Y-fork notches, and test live Azimuth/Elevation tracking with swappable telescope and parabolic dish payloads.

---

## Project Overview & Motivation

The **Meade Infinity 70** refractor comes with a sturdy, lightweight extruded-aluminum alt-azimuth tripod featuring a cast-aluminum **Y-fork head**. Without the original optical tube's side trunnions, however, the Y-fork is difficult to repurpose: its twin **U-notches are pitched upward at `45.6°`** and their cast inner walls **flare outward from `16.0 mm` to `16.7 mm`**, causing simple cylindrical pivots or parallel lugs to rock and tilt.

This project converts the stock Meade Infinity 70 tripod into a **zero-play, dead-level (`0.0°`), modular mechanical foundation** using parametric 3D-printed adapters (`v2.1`):

- **Locks mechanically into both flared U-notches** via **3D-tapered flared wedge lugs** (`15.80 mm / 1.5°` at the notch floor → `15.96 mm / 1.85°` at the inner boss rim) and **M8 pivot bolts with captive hex nut traps** — eliminating rotational play.
- **Compensates the `45.6°` Y-fork pitch** to bring the upper mounting deck **dead parallel (`0.0°`)** to the tripod base.
- **Exposes a universal mounting deck** (`128 × 104 × 10 mm`) with a central **`1/4"-20` (or `M6`) tripod socket + captive hex nut trap**, a **`12× M5` unobstructed hole grid**, and an **integrated `35.0 mm` NOAA/METEOR 137 MHz V-dipole mount**.
- **Serves as the Level Base for Future Automation:** Designed from day one to carry arbitrary **RF antennas**, **optical telescopes**, **parabolic satellite dishes**, and an upcoming **motorized 2-axis Azimuth & Elevation (Az/El) stepper GoTo tracker**.

---

## Full 3D Tripod & Modular System Showcase

All 3D models below were built parametrically in OpenSCAD ([`cad/meade_infinity70_tripod_showcase.scad`](cad/meade_infinity70_tripod_showcase.scad)) wrapping the exact printable v2.1 adapter geometry ([`cad/meade_infinity70_adapter_v2.scad`](cad/meade_infinity70_adapter_v2.scad)).

| Universal Level Platform (v2.1) | 45.6° → 0.0° Side Elevation |
| :---: | :---: |
| ![Full Tripod with Universal Adapter](media/renders/hero_tripod_universal_iso.png) | ![Side Elevation Level Alignment](media/renders/hero_tripod_side_level.png) |

| 137 MHz NOAA / METEOR V-Dipole Field Setup | Phase 2/3 Motorized 2-Axis Az/El Concept |
| :---: | :---: |
| ![Tripod with NOAA 137 MHz V-Dipole](media/renders/hero_tripod_noaa_setup.png) | ![Tripod with Motorized 2-Axis GoTo Head](media/renders/hero_tripod_motorized_concept.png) |

| Y-Fork Zero-Play Engagement Close-Up | Underside Nut Traps & Tapered Lugs |
| :---: | :---: |
| ![Adapter Close-Up on Y-Fork](media/renders/adapter_v2_closeup_iso.png) | ![Adapter Underside Features](media/renders/adapter_v2_bottom_features.png) |

### Interactive GitHub 3D Previews (`.stl`)
Click any file below to inspect it directly in GitHub's built-in 3D viewer, or open the **[Full Interactive Three.js Viewer](https://chrishack13.github.io/meade-infinity70-modular-mount/)**:
- [`stl/showcase/meade_infinity70_tripod_only.stl`](stl/showcase/meade_infinity70_tripod_only.stl) — Full Meade Infinity 70 aluminum tripod & cast Y-fork model
- [`stl/showcase/meade_infinity70_tripod_with_adapter.stl`](stl/showcase/meade_infinity70_tripod_with_adapter.stl) — Full tripod fitted with the v2.1 Universal Level Adapter
- [`stl/showcase/meade_infinity70_tripod_motorized_concept.stl`](stl/showcase/meade_infinity70_tripod_motorized_concept.stl) — Full tripod + v2.1 adapter + 2-axis stepper Az/El GoTo head + refractor OTA

---

## Field-Proven Coastal Deployment (`137.9 MHz` METEOR-M2-4)

The printed `v2.1` mount was field-tested outdoors on the **Gulf of Patras shoreline** holding a horizontal `120°` V-dipole during an `84.6°` overhead **METEOR-M2-4 LRPT** pass in coastal rain — achieving **`16.13 dB` Peak Demod SNR** and **`99.79%` post-acquisition CCSDS CADU frame lock**.

> **Explore the full satellite capture, `8.36 GB` baseband analysis & live orbital pass replay:** [**`Chrishack13/meteor-m2-4-coastal-lrpt-capture`**](https://github.com/Chrishack13/meteor-m2-4-coastal-lrpt-capture) ([Interactive Pass Replay](https://chrishack13.github.io/meteor-m2-4-coastal-lrpt-capture/))

| Meade Infinity 70 + 3D-Printed Adapter & 120° V-Dipole | Portable Coastal Ground Station (RTL-SDR Blog V4 + SatDump) |
| :---: | :---: |
| ![Meade Infinity 70 Tripod & V-Dipole on Gulf of Patras Beach](media/field/beach_tripod_vdipole_gulf_of_patras.jpg) | ![Full Portable Beach Station Setup](media/field/beach_station_full_deployment.jpg) |

---

## System Architecture & Project Roadmap

```mermaid
flowchart TB
    T["Meade Infinity 70 Tripod &amp; Cast Y-Fork (45.6° Flared U-Notches)"] --> A["Phase 1 (Complete): v2.1 Zero-Play Level Adapter (0.0° Deck, 1/4-20 + 12x M5 + 35 mm NOAA)"]
    A --> N["Quick Field Rig: Single-Side 137 MHz NOAA/METEOR V-Dipole Mount"]
    A --> P2["Phase 2 (Planned): Modular Payload Rails &amp; Saddles (Vixen Dovetail, Mast Clamps, Dish Brackets)"]
    A --> P3["Phase 3 (Planned): Motorized 2-Axis Az/El GoTo Base (Slewing Ring + Dual NEMA 17 + TMC2209 + ESP32/STM32)"]
    P3 --> P2
    P2 --> OPT["Optical Telescopes &amp; Astro Cameras"]
    P2 --> RF["Directional RF / Yagi / QFH / Helical Antennas"]
    P2 --> DISH["Parabolic Satellite Dishes (L-Band 1.7 GHz HRPT / S-Band / SDR)"]
    P3 --> P4["Phase 4 (Planned): Closed-Loop Tracking (Hamlib rotctld / MeteorTrack / Gpredict / SatDump / LX200 / Stellarium)"]
```

### Roadmap Phases

1. **Phase 1 — Mechanical Foundation (`v2.1` — Complete & Verified)**
   - Zero-play `45.6°` 3D-tapered flared lugs locking into the Meade Infinity 70 Y-fork.
   - `128 × 104 × 10 mm` level platform (`1/4"-20` + hex nut trap, `12× M5` grid, `35.0 mm` NOAA holes).
   - Lightweight single-side `137 MHz` NOAA/METEOR V-dipole quick mount + ultra-fast fit-test gauge.
2. **Phase 2 — Modular Payload Rails & Quick-Release Ecosystem (Planned)**
   - Bolt-on **Vixen / Arca-Swiss dovetail saddles**, mast/boom clamps, and counterbalanced dish yokes matching the `12× M5` grid.
   - Seamless payload swapping between **other optical telescopes**, **Yagi/QFH/helical SDR antennas**, and **offset/prime-focus parabolic dishes**.
3. **Phase 3 — Motorized 2-Axis Azimuth & Elevation Stepper Mount (Planned)**
   - Bolt-on **slewing-ring azimuth turntable** + **dual-cheek elevation yoke** mounted directly onto the v2.1 universal platform.
   - **Dual NEMA 17 stepper motors** driven by **TMC2209 silent microstepping drivers**, high-reduction belt/gear drive, homing limit switches / **AS5600 magnetic encoders**, and an **ESP32 / STM32** motion controller.
4. **Phase 4 — Autonomous Satellite & Astronomical Tracking (Planned)**
   - **Satellite & RF Tracking:** Standard **Hamlib `rotctld`** (`EasyComm II` / `GS-232B`) interface for real-time LEO/MEO pass tracking with [**MeteorTrack**](https://github.com/Chrishack13/MeteorTrack), **Gpredict**, and **SatDump**.
   - **Telescope GoTo:** **LX200 / OnStep / ASCOM / Stellarium** protocol support for automated astronomical slewing and tracking.

---

## Measured Geometry & Real-World Calibration Log

Every tolerance in [`cad/meade_infinity70_adapter_v2.scad`](cad/meade_infinity70_adapter_v2.scad) was measured directly on the physical Meade Infinity 70 tripod with digital calipers and iteratively calibrated across physical Ender 3 V2 PLA test prints, video frame analysis, a physical spirit level, and a digital inclinometer.

### Measured Meade Infinity 70 Y-Fork Dimensions

| Feature | Caliper / Empirical Value | CAD Parameter (`v2.1`) | Notes |
|---|---|---|---|
| **Notch floor-to-floor span** | `107.3 mm` | `fork_floor_span = 107.3` | Outer lug span set to `106.90 mm` (`-0.40 mm`) |
| **Circular fork boss thickness** | `13.7 mm` | `boss_thickness = 13.7` | Outer back wall behind floor = `3.5 mm` |
| **Notch pocket depth** | `10.2 mm` | `notch_depth = 10.2` | `13.7 - 3.5 = 10.2 mm` |
| **Inner gap between fork bosses** | `86.9 mm` | `fork_inner_gap = 86.9` | Cross-bridge width = `85.50 mm` (`-1.40 mm`) |
| **U-notch root width (`r = 0`)** | `16.0 mm` | `notch_width_root = 16.0` | Semicircle at pivot bolt center |
| **U-notch flared mouth (`r ≈ 13 mm`)** | `16.7 mm` | `lug_flare_tip_deg = 1.50°`, `lug_flare_base_deg = 1.85°` | Cast aluminum draft flare |
| **Fork pivot bolt bore** | `8.65 mm` | `bolt_hole_diam = 8.4` | Prints ~`8.15 mm` on Ender 3 V2 for snug M8 slip fit |
| **Calibrated U-notch pitch angle** | **`45.6°`** | `notch_angle_deg = 45.6` | Brings top deck to `0.0°` parallel to tripod base |

### Engineering Iteration History (`v1` → `v2.0` → `v2.1`)

1. **`v1` Baseline (`40.5°`, parallel `15.75 mm` lug):**
   - Test print fit smoothly into the fork arm, but empirical measurement revealed two issues:
     1. Rotational play between **`-1.8°` and `-5.8°`** (**`4.0°` wobble**, midpoint `-3.8°`) caused by the die-cast U-notch flaring from `16.0 mm` at the root to `16.7 mm` at the mouth.
     2. Nominal pitch angle of `40.5°` left the platform tilted forward (`40.5° + 3.8° = 44.3°` true angle).
2. **`v2.0` 3D-Tapered Flared Wedge (`44.3°`):**
   - Replaced the straight `15.75 mm` lug with a **3D-tapered flared wedge** (`15.80 mm / 1.50°` at the floor tip → `15.96 mm / 1.85°` at the inner boss face) and tightened the M8 bore (`8.5 → 8.4 mm`).
   - Physical re-test eliminated **~99.5% of rotational play** before tightening, locking completely solid once the M8 nut was snugged.
   - Spirit-level + inclinometer measurement on the mounted `44.3°` print showed `Y = -1.7°` against the tripod's own base reference of `Y = -0.4°` → net adapter pitch error **`-1.3°`**.
3. **`v2.1` Final Calibrated Release (`45.6°`):**
   - Updated `notch_angle_deg = 44.3 + 1.3 = 45.6°`, bringing the mounting deck dead parallel (`0.0°`) to the tripod base.

| Cast U-Notch Flare Analysis | v2.0 → v2.1 Inclinometer Calibration Delta |
| :---: | :---: |
| ![U-Notch Flare Angle Overlay](media/calibration/flare_angle_analysis.png) | ![v2 Inclinometer Calibration](media/calibration/v2_inclinometer_calibration.jpg) |

---

## Printable Parts (`v2.1`), Hardware & Slicer Settings

All files in [`stl/v2/`](stl/v2) are already oriented **upside-down flat on `Z = 0`** for clean, reliable FDM printing.

| File | Purpose | Dimensions (`mm`) | Est. PLA | Key Features |
|---|---|---|---|---|
| [`1_fit_test_fast_v2.stl`](stl/v2/1_fit_test_fast_v2.stl) | Fast single-arm fit & level check | `18 × 48.5 × 37.5` | ~13 g | ~62% less PLA than v1; 25–30 min print to verify lug & `45.6°` level |
| [`2_noaa_137mhz_single_side_mount.stl`](stl/v2/2_noaa_137mhz_single_side_mount.stl) | Single-arm **NOAA 137 MHz V-Dipole** mount | `56 × 79 × 41` | ~39 g | Exact `35.0 mm` (`Ø4.4 mm`) holes, zip-tie return slots, coax relief slots, self-supporting pass-through tunnel |
| [`3_full_universal_adapter_v2.stl`](stl/v2/3_full_universal_adapter_v2.stl) | **Full Dual-Arm Universal Platform** | `128 × 104 × 45` | ~190 g | Bridges both Y-fork arms; central `1/4"-20` + hex trap, `12× M5` grid, integrated `35.0 mm` NOAA holes & zip-tie slots |

### Mounting the NOAA 137 MHz V-Dipole (`2_noaa_137mhz_single_side_mount.stl`)
1. Bolt the single-side mount onto the **right (`+X`) fork arm** (the arm without the altitude slow-motion rod) using an **M8 bolt** + captive M8 hex nut in the pocket (or washer + external M8 nut).
2. Seat the NOAA 137 MHz V-dipole bracket flat on top with the semi-circular flange facing rearward (over the tripod center of mass) and the coax exit facing forward.
3. Align the bracket's twin `Ø4.0 mm` holes with the mount's `35.0 mm` (`Ø4.4 mm`) holes — both exit into **100% unobstructed open air** underneath.
4. Secure with either **2× M4 bolts + nuts** or **2× zip ties** routed down through the holes, under the plate, back up through the front return slots outside the curved flange, and locked across the top (plus optional 3rd zip tie / coax strain relief via the forward slots or underside pass-through tunnel).

### Recommended Cura / PrusaSlicer Settings (Ender 3 V2 / PLA)
- **Orientation:** As exported (top plate flat on build plate at `Z = 0`).
- **Quick Fit-Test (`1_fit_test_fast_v2.stl`):** `0.24–0.28 mm` layer height, `3` walls, `15–20%` infill, **Supports: Touching Buildplate** (`55°` overhang).
- **Functional Mounts (`2_noaa_...` & `3_full_...`):**
  - Layer Height: `0.20 mm`
  - Wall Line Count: `4–5` walls (`1.6–2.0 mm`)
  - Top / Bottom Layers: `5`
  - Infill: `35–40%` **Gyroid** or **Cubic**
  - Supports: **Touching Buildplate only** (supports only the outer flared lug overhang — the captive M8 nut pockets, `1/4"-20` hex recess, and zip-tie tunnel are 100% self-supporting).

---

## Rebuilding & Customizing via OpenSCAD

Edit any parameter at the top of [`cad/meade_infinity70_adapter_v2.scad`](cad/meade_infinity70_adapter_v2.scad) (e.g., `notch_angle_deg`, `lug_width_tip`, `plate_width`, `bolt_hole_diam`) and regenerate the printable STLs from PowerShell:

```powershell
& 'C:\Program Files (x86)\OpenSCAD\openscad.com' --export-format binstl -o stl/v2/1_fit_test_fast_v2.stl -D 'part="fit_test_fast"' -D 'print_orientation=true' cad/meade_infinity70_adapter_v2.scad
& 'C:\Program Files (x86)\OpenSCAD\openscad.com' --export-format binstl -o stl/v2/2_noaa_137mhz_single_side_mount.stl -D 'part="noaa_single"' -D 'print_orientation=true' cad/meade_infinity70_adapter_v2.scad
& 'C:\Program Files (x86)\OpenSCAD\openscad.com' --export-format binstl -o stl/v2/3_full_universal_adapter_v2.stl -D 'part="adapter"' -D 'print_orientation=true' cad/meade_infinity70_adapter_v2.scad
```

To regenerate all showcase tripod assemblies, web viewer STLs (`docs/models/*.stl`), and high-resolution renders (`media/renders/*.png`), run:

```powershell
python scripts/build_assets.py
```

---

## Repository Structure

```text
meade-infinity70-modular-mount/
├── cad/
│   ├── meade_infinity70_adapter_v2.scad         # Canonical v2.1 parametric OpenSCAD design
│   ├── meade_infinity70_tripod_showcase.scad    # Full tripod + payloads + motorized Az/El showcase
│   └── legacy/
│       └── meade_infinity70_adapter_v1.scad     # Initial v1 prototype (40.5°, straight lug)
├── stl/
│   ├── v2/                                      # Print-ready v2.1 STLs (Z=0 upside-down)
│   ├── showcase/                                # Full-tripod assembly STLs for 3D preview
│   └── legacy/                                  # Archived v1 prototype STLs
├── docs/                                        # GitHub Pages interactive Three.js 3D showcase
│   ├── index.html
│   └── models/                                  # Modular PBR sub-mesh STLs
├── media/
│   ├── renders/                                 # High-resolution CAD renders & banner
│   ├── field/                                   # Outdoor coastal deployment photos (Gulf of Patras)
│   └── calibration/                             # U-notch flare overlay & digital inclinometer delta
├── scripts/
│   └── build_assets.py                          # Reproducible OpenSCAD + Pillow asset pipeline
├── LICENSE
└── README.md
```

---

## Attribution & License

- **Project CAD, Documentation & 3D Showcase:** Released under the [MIT License](LICENSE) — Copyright (c) 2026 Christos (`Chrishack13`).
- **Compatible External Antenna Bracket:** Designed to mate cleanly (`35.0 mm` hole spacing, `Ø4.0 mm` bores) with the community [137 MHz NOAA V-Dipole Antenna Bracket (Thingiverse #4439090)](https://www.thingiverse.com/thing:4439090) by `fiorucci` (CC-BY; external STL not redistributed in this repository).
