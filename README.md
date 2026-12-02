# Microgel Simulations

Computer simulations that predict how **compressible microgels** change size, shape, and arrangement when they are crowded together or squeezed between walls.

Microgels are microscopic beads of soft polymer gel that swell in water and behave like tiny sponges. Unlike hard particles, they shrink, flatten, and press into one another when packed tightly. This changes the structures they form, which matters for materials such as color-reflecting (photonic) coatings and filtration membranes.

This repository contains the Monte Carlo simulation code used in:

> O. E. Alade and A. R. Denton, "Modeling crystallization in concentrated suspensions of compressible microgels," *Soft Matter* **22**, 5463–5479 (2026). https://doi.org/10.1039/d6sm00086j

It also includes the ongoing extension of that work to microgels confined between flat walls.

## What the code does

Each simulation places many microgels in a box and lets them move and change size, one small random step at a time (the Monte Carlo method). A step is kept or rejected based on how it changes the system's energy. The energy includes:

- the elastic (Hertz) repulsion between overlapping microgels,
- the Flory–Rehner free energy that controls how much each microgel swells, and
- the extra free energy when neighboring microgels flatten against each other (faceting) or press into each other (interpenetration).

From many such steps, the programs calculate the particle size distribution, the pressure, structural measures such as the radial distribution function g(r) and the static structure factor S(k), and the free energies of fluid and crystalline (FCC) states. Comparing those free energies shows which arrangement is most stable under given conditions.

## Main programs

All simulation programs are in `src/org/opensourcephysics/sip/Hertz/` (single-size microgels) and `src/org/opensourcephysics/sip/HertzMixture/` (two-size mixtures).

| Program | What it does |
| --- | --- |
| `Hertz/HertzSpheresApp` | Bulk microgel suspension: swelling, structure, and pressure across concentrations |
| `Hertz/HertzSpheresStabilityApp` | Stability of the crystal for the faceting and interpenetration models |
| `Hertz/HertzSpheresLiquidVirialReferenceApp` | Reference free-energy calculation for the fluid phase |
| `Hertz/HertzSpheresSolidPhaseReferenceApp` | Free-energy calculation for the solid (FCC) phase |
| `Hertz/ConfinedMicrogelsApp` | Microgels confined between two flat walls |
| `Hertz/ConfinedMicrogelsStabilityApp` | Stability of confined microgel layers |
| `Hertz/ConfinedMicrogelsCompressionApp` | Confined microgels as one wall moves inward step by step |
| `Hertz/ConfinedHardSpheresApp` | Fixed-size hard spheres between walls (comparison case) |
| `Hertz/VolumeChargedMicrogelsApp` | Charged microgels |
| `HertzMixture/HertzMixtureApp` | Binary mixture of two microgel sizes |

`Hertz/HertzSpheresFacetAndInterpenetrationApp` is under development and does not currently compile.

## Requirements

- Java Development Kit (JDK) 8 or newer
- A desktop display (the programs open a control window and live plots)

The required library `lib/commons-math3-3.6.1.jar` is included.

## How to run

From the repository folder:

```bash
./run.sh Hertz/HertzSpheresApp
```

Replace `Hertz/HertzSpheresApp` with any program from the table above. The script compiles the program and opens its control window. Set the parameters there, then press **Start**.

On Windows, or without the script:

```bash
javac -encoding UTF-8 -d classes -cp "classes:lib/*" -sourcepath src src/org/opensourcephysics/sip/Hertz/HertzSpheresApp.java
java -cp "classes:lib/*" org.opensourcephysics.sip.Hertz.HertzSpheresApp
```

(On Windows, use `;` instead of `:` in the class path.)

### Main parameters

Lengths are in units of the dry microgel radius and energies in units of kT.

| Parameter | Meaning |
| --- | --- |
| `N` | Number of microgels (for an FCC start, N/4 must be a perfect cube, e.g. 32, 108, 256, 500) |
| `Initial configuration` | Starting arrangement, e.g. `FCC` |
| `Dry radius [nm]` | Radius of a fully collapsed microgel |
| `x-link fraction` | Cross-linker fraction (sets how stiff and how swellable each microgel is) |
| `chi` | Flory solvent-quality parameter |
| `Young's calibration` | Scales the elastic stiffness of the microgels |
| `DryVolFracStart`, `DryVolFrac Max`, `DryVolFrac increment` | Range of concentrations to scan |
| `Displacement tolerance`, `Radius change tolerance` | Maximum size of trial moves |
| `Delay`, `Stop`, `Snapshot interval` | Equilibration steps, total steps, and steps between samples |
| `Wall separation Lx` | Distance between walls (confined programs only) |

Published runs typically use a displacement tolerance of 0.1, 10,000 equilibration steps, and 100,000 total steps.

## Repository layout

```
src/org/opensourcephysics/sip/Hertz/         microgel simulation code
src/org/opensourcephysics/sip/HertzMixture/  binary-mixture code
src/org/opensourcephysics/                   Open Source Physics library (graphics, controls, numerics)
lib/                                         third-party library (Apache Commons Math)
run.sh                                       compile-and-run script
```

## Authors

- **Oreoluwa E. Alade**, North Dakota State University
- **Alan R. Denton**, North Dakota State University
- **Matthew Urich**, contributor to the original Hertz and Flory–Rehner simulation code

Individual source files list their own authors.

## How to cite

If you use this code, please cite the *Soft Matter* article above and this software archive (see `CITATION.cff`, or use the "Cite this repository" button on GitHub).

## Funding

This research was supported in part by the National Science Foundation under Award No. DMR-1928073.

## License and credits

This project is released under the **GNU General Public License v3.0 or later** (see `LICENSE`).

The graphics, controls, and numerics packages under `src/org/opensourcephysics/` (outside `sip/`) come from the [Open Source Physics](https://www.compadre.org/osp/) project, Copyright (c) 2007 The Open Source Physics project, and are distributed under the GNU GPL, version 2 or (at your option) any later version. `lib/commons-math3-3.6.1.jar` is Apache Commons Math, distributed under the Apache License 2.0.
