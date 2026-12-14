---
title: "POLLUX"
summary: "A Monte Carlo simulator for three-photon (3γ) imaging with the XEMIS2 liquid-xenon camera. It generates list-mode data, classified by detection type, for developing and evaluating multi-class reconstruction in CASToR."
tags:
  - Simulation
research_areas:
  - Monte Carlo simulations
  - PET
  - Compton
  - $3\gamma$
  - XEMIS2
software_stack:
  - Matlab
date: '2022-10-01T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: 'https://gitlab.com/mlatif/tep3g-pollux'
links:
- name: PhD thesis (Sec. 3.5)
  url: /en/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

**POLLUX** is a lightweight Monte Carlo simulator written in MATLAB for three-photon (3γ) imaging with ⁴⁴Sc in the [XEMIS2](https://www.imt-atlantique.fr/fr/recherche-innovation/collaborer/projet/xemis-2) camera. I developed it during my PhD because experimental data were not yet available while the prototype was being built. Compared with a general-purpose toolkit such as Geant4, it gives full control over the physical and geometric choices and produces reproducible data quickly.

### What it simulates

* **Decays** sampled from a voxelized activity distribution. Each decay emits two 511 keV annihilation photons and a 1.157 MeV photon.
* **Positron range** before annihilation (truncated normal law, mean 2.4 mm for ⁴⁴Sc).
* **Photon transport** by ray tracing through a simplified XEMIS2 geometry, with photoelectric and Compton interactions sampled from NIST cross sections. Klein–Nishina sampling uses an acceptance–rejection scheme inspired by Geant4. Rayleigh scattering is neglected.
* **Energy resolution** of the camera.
* **Event classification** by number and type of valid detections: none, single 511 keV, single 1157 keV, two photons forming a line of response, two photons of mixed energy, and complete 3γ. The 1.157 MeV photon counts as valid only if its first interaction is a Compton scattering.

### Output

POLLUX outputs the ordered list of continuous interaction coordinates and deposited energies per event, in a binary list-mode format that the extended CASToR reconstruction reads directly. It can also be compiled into a standalone application that runs with the free MATLAB Runtime. Input phantoms are created with a modified version of S. Stute's `create_phantom` tool (included) or with [NEMA Script](/en/software/nema/).

### Scope

Attenuation and scatter in the imaged object are not simulated, and the detector geometry is simplified. The simulator is meant for methodological validation of reconstruction algorithms, not for quantitative detector studies. The documentation is in French and is being restructured.
