---
title: "ORION"
summary: "Monte Carlo estimation of class-wise sensitivity maps for the XEMIS2 camera, with a C++/Bash post-processing pipeline that produces CASToR-compatible sensitivity images for multi-class reconstruction."
tags:
  - Simulation
research_areas:
  - PET
  - Compton
  - $3\gamma$
  - Monte Carlo simulations
  - XEMIS2
software_stack:
  - Matlab
  - Cpp
  - Bash
date: '2024-10-01T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: 'https://gitlab.com/mlatif/orion_sensib_3g'
links:
- name: Post-processing (converter)
  url: https://gitlab.com/mlatif/parser-sensibilite
- name: PhD thesis (Ch. 4)
  url: /en/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

**ORION** (*Observation-based Response Integration for sensitivity estimatiON*) estimates the **sensitivity** of the XEMIS2 camera separately for each class of detected events. The sensitivity $s^k_j$ is the probability that a decay in voxel $j$ produces a detectable event of class $k$. Multi-class list-mode reconstruction needs one such map per class.

### Why Monte Carlo

XEMIS2 has a continuous (monolithic) detection medium, not discrete crystals. The sensitivity is therefore a multiple integral over continuous detection positions, with coupled bounds and geometric conditions that have no convenient closed form. ORION estimates it by simulation instead, building on the physics of [POLLUX](/en/software/pollux/).

### Features

* Estimates the joint law $\mathbb{P}(\mathcal{K}=k, \mathcal{J}=j)$ by simulating decays and reassigning each detection to its voxel. The thesis shows that this estimate is equivalent, up to a global scale factor, to the class-wise sensitivity needed for reconstruction.
* A JSON configuration file controls the number of simulations, the field-of-view geometry, positron range, Rayleigh scattering, optional angular cuts on 511 keV and 1157 keV events, and per-machine random seeds, so that runs can be spread over several computers.
* Post-processing ([converter repository](https://gitlab.com/mlatif/parser-sensibilite)): a Bash driver and small C++ programs that convert raw simulation batches, reassign detections to voxels, average and normalize per-class maps, and write image headers and per-class count tables (CSV). A "smart" mode skips outputs that already exist.

Developed for my PhD (Chapter 4 of the thesis). The documentation is in French.
