---
title: "CASToR - XEMIS2"
summary: "An extension of the open-source CASToR reconstruction platform for multi-class 3γ PET/Compton imaging: continuous list-mode data, Compton and 3γ projectors with screening, multi-class MLEM and Fisher information estimation."
tags:
  - Software
research_areas:
  - Inverse problems
  - Tomographic imaging
  - Statistical reconstruction
  - PET
  - Compton
  - XEMIS2
software_stack:
  - Cpp
  - Bash
date: '2025-12-31T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: ''
links:
- name: CASToR
  url: https://castor-project.org/
- name: PhD thesis
  url: /en/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

[CASToR](https://castor-project.org/) is an open-source C++ platform for tomographic reconstruction in emission (PET, SPECT) and transmission (CT) imaging, designed for conventional scintillator-crystal detectors. To reconstruct data from the XEMIS2 liquid-xenon camera, I extended it in a modular way:

1. **Continuous data model.** A new list-mode data format in which photon interactions are continuous measurements in ℝ³, rather than indices of discrete crystals.
2. **New projectors.** Compton and 3γ projection operators implementing the methods of the thesis (voxel-deformation Compton projector, combined line/cone 3γ projector), together with the analytical screening ([ARIANE & PROTEUS](/en/software/ariane_proteus/)).
3. **Multi-class reconstruction.** The multi-class list-mode MLEM algorithm, which combines several event classes, each with its own projector and sensitivity, in a single reconstruction.
4. **Fisher information.** Estimation of the multi-class Fisher information matrix (added after the defence; see the [working note](/en/publication/note-travail-img3gmc/)).

The pipeline is fed with simulated data from [POLLUX](/en/software/pollux/) and with sensitivity maps from [ORION](/en/software/orionconverter/).

**Code status:** this extension is not publicly available at the moment.
