# Meade Infinity 70 — `v3.0 Direct-Hub Triple-Lock` Universal Tripod Base

[![Interactive 3D Viewer](https://img.shields.io/badge/3D%20Showcase-Live%20GitHub%20Pages-38bdf8?style=for-the-badge&logo=three.js&logoColor=white)](https://chrishack13.github.io/meade-infinity70-modular-mount/)
[![Collision Audit](https://img.shields.io/badge/manifold3d%20Audit-16%2F16%20%3D%200.000%20mm%C2%B3-22c55e?style=for-the-badge)](scripts/verify_v3_direct_hub.py)
[![3D Printable](https://img.shields.io/badge/3D%20Print-6%20Zero--Support%20STLs-f97316?style=for-the-badge)](stl/v3)
[![Motorized Companion](https://img.shields.io/badge/Az%2FEl%20Mount-Direct%206%C3%97M8%20Mate-0ea5e9?style=for-the-badge)](https://github.com/Chrishack13/motorized-azel-heavy-mount)
[![Field Proven](https://img.shields.io/badge/Field%20Capture-METEOR--M2--4%2016.1%20dB-a855f7?style=for-the-badge)](https://github.com/Chrishack13/meteor-m2-4-coastal-lrpt-capture)
[![License: MIT](https://img.shields.io/badge/License-MIT-94a3b8?style=for-the-badge)](LICENSE)

![Meade Infinity 70 v3.0 Direct-Hub Triple-Lock Showcase](media/renders/showcase_banner.png)

> **Launch the interactive 3D assembly explorer:** **[chrishack13.github.io/meade-infinity70-modular-mount](https://chrishack13.github.io/meade-infinity70-modular-mount/)** — inspect the new **`v3.0 Direct-Hub Triple-Lock`** base on the Y-fork-free Meade Infinity 70 tripod, drag the **Z-explode slider** to expose the `M10×100` tie-rod & valley wedges, mount the **137 MHz NOAA/METEOR V-dipole**, and test live Az/El tracking with the concentric **`6× M8`** motorized mount!

---

## Why `v3.0 Direct-Hub Triple-Lock` Replaces the Y-Fork

Removing the stock cast-aluminum Y-fork eliminates **`137 mm` of cantilever height**, the **`74 mm` horizontal offset**, and the **`45.6°` pitched U-notch compliance** — seating a **`Ø162 × 14 mm`** dead-level universal platform **directly and concentrically** on the tripod's machined `Ø31.7 mm` central cast spider hub.

Unlike the stock `Ø21.9 mm` aluminum plug (which had **`0.5 mm` radial slop** inside the `Ø22.4 mm` bore and relied purely on friction from a single side screw!), **`v3.0` uses a true Triple-Lock mechanical architecture**:

1. **Anti-Rotation — Dual Unbroken Valley Wedges (`v3.1`, `0.0°` play):**
   An outer `Ø44 mm` collar hugs the `Ø31.7 mm` turret and drops **two massive unbroken `~140 mm²` valley wedges** (`210°` & `330°`, fragile front prongs removed in `v3.1`!) between the three `25.0 mm`-wide cast radial arms (`120°` apart), locking azimuth torque across **4 broad cast aluminum faces** at `r ≈ 21.5 mm` (`581 N/face` vs `2,232 N` point load on a single `M6` screw at `25 N·m`!).
2. **Axial Preload & Bending Stiffness — Steel `M10 × 100` Grade 8.8 Tie-Rod:**
   A central `Ø22.15 mm` pilot carries a flush-recessed `M10×100` steel bolt down through the open bottom bore to a printed centering plug, `DIN 9021` fender washer, and ergonomic 5-lobe star knob (`3.80 mm` internal crush gap). **Steel carries bending tension; PETG works 100% in compression.**
3. **Positive Side `M6` Safety Lock — 5-Second Quick-Release Mode:**
   A blind `45°` teardrop pocket engages the existing brass `M6×1.0` thumbscrew positively (facing `+Y`, 100% clear of the `-Y` motorized Az drive pod!). Light antennas (`137 MHz` V-dipole, action cams) drop on and lock in 5 seconds with zero tools.

| Feature | Legacy `v2.1` (With Y-Fork) | **New `v3.0 Direct-Hub Triple-Lock`** |
| :--- | :---: | :---: |
| **Y-Fork Required?** | Yes (`45.6°` flared lugs) | **No — removed completely!** |
| **Top Deck Offset from Tripod Center** | `74 mm` offset / `+163 mm` height | **`0.0 mm` concentric / `+26 mm` height (`-137 mm`!)** |
| **Azimuth Torque Lock** | Two M8 pivots in cast fork | **6-face Tri-Wing valley wedges + `M10` clamp + blind `M6`** |
| **Motorized Mount Interface (`04_az_base_housing`)** | Requires extra `01_base_adapter_meade_v2.stl` | **Direct `6× M8` (`Ø136 BCD`) + centering ring — ZERO extra adapter!** |
| **Deck Mounting Points** | `12× M5` + `1× 1/4"-20` + `1×` NOAA | **`35` total: `6× M8`, `16× M5`, `4× M6` (`80×80`), NOAA `35 mm` + zip/coax slots, `2× 1/4"-20`, center `M10` / `1/4"-20`** |
| **Supports Required (Ender 3)** | Touching buildplate | **ZERO SUPPORTS (`0`) on all 6 STLs!** |
| **Exact `manifold3d` Collision Audit** | Calibrated empirically | **`16 / 16 = 0.000 mm³` (incl. open `M10` bore, `04_az_base_housing` & `05_az_drive_pod`)** |

---

## `v3.0` CAD Renders, Section Cut & Exploded Assembly

| Full Tripod + `v3.0` Universal Base | Internal Triple-Lock Cross-Section |
| :---: | :---: |
| ![v3.0 Tripod Universal ISO](media/renders/hero_v3_tripod_universal_iso.png) | ![v3.0 Cutaway Section](media/renders/v3_direct_hub_cutaway.png) |

| Exploded Triple-Lock Stack | Underside Hex Pockets & 4 Symmetric Gussets |
| :---: | :---: |
| ![v3.0 Exploded](media/renders/v3_direct_hub_exploded.png) | ![v3.0 Underside](media/renders/v3_direct_hub_underside.png) |

| `137 MHz` NOAA / METEOR V-Dipole Field Setup | Direct Concentric `6× M8` Motorized Az/El Concept |
| :---: | :---: |
| ![v3.0 NOAA Setup](media/renders/hero_v3_tripod_noaa.png) | ![v3.0 Motorized Concept](media/renders/hero_v3_tripod_motorized.png) |

### Interactive GitHub 3D Previews (`.stl`)
- [`stl/showcase/meade_infinity70_v3_direct_hub_tripod.stl`](stl/showcase/meade_infinity70_v3_direct_hub_tripod.stl) — Full Y-fork-free tripod + `v3.0 Direct-Hub Triple-Lock` base
- [`stl/showcase/meade_infinity70_tripod_with_adapter.stl`](stl/showcase/meade_infinity70_tripod_with_adapter.stl) — Legacy `v2.1` Y-fork tripod + level adapter
- [`stl/showcase/meade_infinity70_tripod_motorized_concept.stl`](stl/showcase/meade_infinity70_tripod_motorized_concept.stl) — Legacy `v2.1` motorized concept

---

## Printable Parts (`stl/v3/` — **ZERO Supports, Flat on `Z = 0`**)

> **Πλήρης Ελληνικός & Αγγλικός οδηγός εκτύπωσης, αγορών βιδάδικου (DIN) & συναρμολόγησης:** **[`docs/V3_SHOPPING_AND_ASSEMBLY_GUIDE.md`](docs/V3_SHOPPING_AND_ASSEMBLY_GUIDE.md)**

| # | File | Dimensions (`mm`) | Est. PETG | Purpose |
| :---: | :--- | :---: | :---: | :--- |
| **1** | [`1_v3_fit_test_spider_gauge.stl`](stl/v3/1_v3_fit_test_spider_gauge.stl) | `52 × 46 × 51` | ~`32 g` | **PRINT FIRST!** Tests `Ø22.10` pilot, `Ø32.2` collar, 2 massive wedges & blind `M6` alignment |
| **2** | [`2_v3_direct_hub_universal_base.stl`](stl/v3/2_v3_direct_hub_universal_base.stl) | `162 × 162 × 72` | ~`251 g` | **Flagship `Ø162×14 mm` Universal Base** (`35` holes/slots, open `M10` bore, captive `M8` & `1/4"-20`) |
| **3** | [`3_v3_bottom_clamp_plug.stl`](stl/v3/3_v3_bottom_clamp_plug.stl) | `32 × 32 × 13.5` | ~`5 g` | Bottom centering plug with recessed `Ø30.5 mm` `DIN 9021 M10` fender washer pocket |
| **4** | [`4_v3_m10_star_knob.stl`](stl/v3/4_v3_m10_star_knob.stl) | `51 × 52 × 17` | ~`21 g` | Ergonomic 5-lobe hand knob with captive `17.3 mm` AF `M10` hex nut trap |
| **5** | [`5_v3_az_centering_ring.stl`](stl/v3/5_v3_az_centering_ring.stl) | `22 × 22 × 5.0` | ~`1 g` | Drop-in dowel ring centering `04_az_base_housing` above the recessed `M10` head |
| **6** | [`6_v3_center_q20_adapter_plug.stl`](stl/v3/6_v3_center_q20_adapter_plug.stl) | `22 × 22 × 9.8` | ~`3 g` | Drop-in center `1/4"-20` hex-nut puck for Quick-Release Mode (no `M10` bolt) |

### Recommended Slicer Settings (PETG, `0.4 mm` nozzle)
- `0.20 mm` layer height, **`5` walls (`2.0 mm`)**, `5` top/bottom layers, **`45% Gyroid`** infill, **Supports: `OFF`**.
- *(The `Ø10.5 mm` central `M10` bore uses a **2-layer open sequential bridge** in `v3.1` — **100% open straight through** in your slicer with **zero supports** and **zero punch-out cleanup**!)*

### Quick Hardware Summary (Full DIN Guide in [`docs/V3_SHOPPING_AND_ASSEMBLY_GUIDE.md`](docs/V3_SHOPPING_AND_ASSEMBLY_GUIDE.md))
- **Triple-Lock Core:** `1× M10 × 100 mm DIN 933` (Grade `8.8`!), `1× DIN 125 M10` washer, `1× DIN 9021 M10` fender washer, `1× DIN 934` (+`DIN 985` spare) `M10` hex nut
- **Direct Motorized Mount (`04_az_base_housing`):** `6× M8 × 30 mm DIN 912 A2-70` + `6× M8 DIN 934` captive nuts *(skip `01_base_adapter_meade_v2.stl`!)*
- **NOAA / Accessories:** `2× M4×20–25` (or zip ties), `M5×20–25`, `4× M6×25` (`80×80` grid), `1/4"-20` nuts

---

## Verified Caliper Measurements & Structural Audit

All cast hub dimensions were measured directly on the physical Meade Infinity 70 spider hub (15 photos + video) and verified programmatically via [`scripts/verify_v3_direct_hub.py`](scripts/verify_v3_direct_hub.py):

| Feature | Caliper Value | CAD Parameter (`v3.0`) | Notes |
| :--- | :---: | :---: | :--- |
| **Central through-bore ID** | `22.4 mm` | `pilot_od = 22.15` | `0.125 mm`/side slip fit (stock plug was `21.9 mm` = `0.5 mm` play!) |
| **Upper turret OD** | `31.7 mm` | `collar_id = 32.10` | `0.20 mm`/side fit; machined top rim = `Z = 0.0` axial datum |
| **Total cast hub height** | `55.3 mm` | `pilot_len = 46.0` | Leaves **`3.80 mm` crush gap** above bottom plug pilot |
| **Side `M6×1.0` minor ID / depth** | `5.2 mm` / `-8.7` top | `hub_m6_center_z = -11.3` | Blind `45°` teardrop pocket engages existing brass thumbscrew |
| **3× cast radial arms (`120°`)** | `25.0 mm` W × `32.3 mm` L | `arm_clear_top = 25.15` | Tapers `25.45 → 25.15 mm` for zero-play 6-face valley wedge lock |

### Automated Verification Results (`scripts/verify_v3_direct_hub.py`)
- **Mesh Watertightness:** `6 / 6` printable STLs `watertight = True`, flat on `Z = 0.00`, fits `≤ 162 × 162 × 72 mm`.
- **Exact `manifold3d` Volumetric Collisions:** **`16 / 16 = 0.000 mm³`** (incl. **open `M10` through-bore** on `#1` & `#2`, cast hub, `Ø32` M6 knob, bottom plug, star knob, centering ring, **`04_az_base_housing.stl`**, and **`05_az_drive_pod.stl`**).
- **2D Deck Clearances (`35` holes/slots):** Min bore-to-bore wall **`6.10 mm`**, min nut/washer gap **`2.15 mm`**, min outer rim wall **`8.75 mm`**, min gusset-to-nut clearance **`2.77 mm`**.
- **Closed-Form Structural Safety Factors (Conservative PETG bounds):**
  - **Dual unbroken valley wedges @ `25 N·m`:** `581.4 N/face` → bearing `3.50 MPa` (**FoS `12.9×`**), interlayer shear `4.15 MPa` (**FoS `4.3×`**) *(vs `2,232 N` point load on legacy single M6 screw!)*
  - **`M10` Grade `8.8` tie-rod (`8 kN` clamp + `40 N·m` gust):** proof `33.6 kN` (**FoS `3.1×`**)
  - **`Ø31.7 mm` turret rim compression:** `20.2 MPa` (**FoS `2.7×`**, 100% compressive)

> **`v3.1` Real-World Test-Print Calibration:** Removed the 2 thin `+Y` flanking prongs (leaving the 2 massive unbroken `210°`/`330°` wedges), added a rounded-arch `+Y` `M6` slot, eased fitment slightly (`pilot_od 22.15 → 22.10`, `collar_id 32.10 → 32.20`, `arm_clear 25.15/25.45 → 25.30/25.60`), and replaced the solid `0.20 mm` bridge membrane with a 2-layer open sequential `M10` counterbore bridge.

---

## Companion Projects & Field Capture

- **[`Chrishack13/motorized-azel-heavy-mount`](https://github.com/Chrishack13/motorized-azel-heavy-mount)** — Heavy-duty `66.0:1` dual-stage belt Az/El GoTo tracker (`4× 30205` tapered roller bearings, `ESP32-S3 + TMC2209 + AS5600`) that now bolts **directly** onto this `v3.0 Direct-Hub` base via `6× M8×30`! *(Note: respect the Meade tripod's ~`5 kg` wind/weight limit — use the Heavy Pier for a `1.0 m` dish!)*
- **[`Chrishack13/meteor-m2-4-coastal-lrpt-capture`](https://github.com/Chrishack13/meteor-m2-4-coastal-lrpt-capture)** — Outdoor Gulf of Patras `137.9 MHz` **METEOR-M2-4 LRPT** capture (`16.13 dB` Peak SNR, `99.79%` CADU lock) recorded on the Meade Infinity 70 tripod!

| Meade Infinity 70 + 3D-Printed Mount & `120°` V-Dipole | Portable Coastal Ground Station |
| :---: | :---: |
| ![Meade Infinity 70 Tripod & V-Dipole on Gulf of Patras Beach](media/field/beach_tripod_vdipole_gulf_of_patras.jpg) | ![Full Portable Beach Station Setup](media/field/beach_station_full_deployment.jpg) |

---

## Legacy `v2.1` (If Keeping the Stock Y-Fork)

If you still have the cast Y-fork installed on your Meade Infinity 70 tripod, all calibrated `v2.1` (`45.6°` 3D-tapered flared lugs) files remain intact in [`cad/meade_infinity70_adapter_v2.scad`](cad/meade_infinity70_adapter_v2.scad) and [`stl/v2/`](stl/v2):
- [`stl/v2/1_fit_test_fast_v2.stl`](stl/v2/1_fit_test_fast_v2.stl) (~13 g fast test)
- [`stl/v2/2_noaa_137mhz_single_side_mount.stl`](stl/v2/2_noaa_137mhz_single_side_mount.stl) (~39 g single-side NOAA V-dipole mount)
- [`stl/v2/3_full_universal_adapter_v2.stl`](stl/v2/3_full_universal_adapter_v2.stl) (~190 g dual-arm `128×104` level platform)

| Cast U-Notch Flare Analysis (`v2.1`) | `v2.0 → v2.1` Inclinometer Calibration |
| :---: | :---: |
| ![U-Notch Flare Angle Overlay](media/calibration/flare_angle_analysis.png) | ![v2 Inclinometer Calibration](media/calibration/v2_inclinometer_calibration.jpg) |

---

## Rebuilding & Verifying Assets

```powershell
# Export all 6 stl/v3/*.stl, run 14 manifold3d boolean checks + 2D clearances + PNG renders:
python scripts/verify_v3_direct_hub.py

# Rebuild v3.0 showcase STLs, docs/models/v3_*.stl, hero renders & showcase banner:
python scripts/build_assets.py
```

---

## Repository Structure

```text
meade-infinity70-modular-mount/
├── cad/
│   ├── meade_infinity70_direct_hub_v3.scad      # Canonical v3.0 Direct-Hub Triple-Lock CAD
│   ├── meade_infinity70_adapter_v2.scad         # Legacy v2.1 Y-fork adapter (45.6°)
│   ├── meade_infinity70_tripod_showcase.scad    # Full v3.0 + v2.1 tripod showcase assemblies
│   └── legacy/meade_infinity70_adapter_v1.scad  # Archived v1 prototype
├── stl/
│   ├── v3/                                      # 6 zero-support print-ready v3.0 STLs (Z=0)
│   ├── v2/                                      # Legacy v2.1 Y-fork STLs
│   ├── showcase/                                # Full-tripod assembly STLs for GitHub 3D preview
│   └── legacy/                                  # Archived v1 STLs
├── docs/
│   ├── V3_SHOPPING_AND_ASSEMBLY_GUIDE.md        # Complete Greek/English print, DIN & build guide
│   ├── index.html                               # GitHub Pages interactive Three.js 3D viewer
│   └── models/                                  # Modular PBR sub-mesh STLs (v3 + legacy v2.1)
├── media/                                       # Renders, field photos & calibration images
├── scripts/
│   ├── verify_v3_direct_hub.py                  # Automated STL, manifold3d, clearance & FoS audit
│   └── build_assets.py                          # Reproducible showcase & banner pipeline
├── LICENSE
└── README.md
```

## License & Attribution

Released under the [MIT License](LICENSE) — Copyright (c) 2026 Christos (`Chrishack13`). Compatible (`35.0 mm` hole spacing, `Ø4.0 mm` bores) with the community [137 MHz NOAA V-Dipole Antenna Bracket (Thingiverse #4439090)](https://www.thingiverse.com/thing:4439090) by `fiorucci` (CC-BY; external STL not redistributed).
