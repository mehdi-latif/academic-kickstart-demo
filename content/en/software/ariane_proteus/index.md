---
title: "ARIANE & PROTEUS"
summary: "Two methods for computing the Compton projection operator efficiently: an analytical screening that excludes non-contributing voxels (ARIANE) and an analytical evaluation of the operator by deforming voxels into spherical boxes (PROTEUS)."
tags:
  - Software
research_areas:
  - Compton
  - Tomographic imaging
software_stack:
  - Matlab
date: '2025-12-01T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: ''
links:
- name: PhD thesis (Ch. 5–6)
  url: /en/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

In Compton imaging, each event constrains the emission point to a cone, which is blurred by energy-measurement uncertainty. Reconstruction needs the **projection operator**: the contribution of every voxel to every event. Computing it accurately for each event and each voxel is the main computational bottleneck.

### PROTEUS: *PRojection Operator based on Transformed Elementary Unit Shapes*

* An analytical derivation of the Compton projection operator for a continuous detector, including the Klein–Nishina factor and angular uncertainty.
* Each cubic voxel is replaced by a **spherical box**: a region whose bounds are separable in the spherical coordinate system attached to the Compton cone. The angular part of the operator then reduces to a one-dimensional polar integral. That integral is evaluated by closed Newton–Cotes quadrature, with an adjustable interpolation degree.
* Compared with voxel-centre and sub-voxelization methods, it improves the trade-off between accuracy and computational cost (thesis, Chapter 5).

### ARIANE: *Analytical Region Identification for Admissible detection in Nuclear Emission*

* Geometric **exclusion tests** decide whether a voxel, or a whole run of voxels along a line, can contribute to a given event. Only the remaining voxels are evaluated.
* The tests account for angular uncertainty through conic shells and a truncation threshold.
* In preliminary tests on a preclinical-size phantom (1 mm voxels, 5 × 10⁴ events), screening reduced the number of evaluated voxels by 2.2× to 4.1× and computation time by 2.1× to 3.8×, depending on the threshold (thesis, Chapter 6).

**Code status:** these methods are implemented in MATLAB, and also in C++ within the [CASToR extension](/en/software/castor_xemis2/). The standalone code has not yet been publicly released. The methods are fully described in Chapters 5 and 6 of the [thesis](/en/publication/26_PHD/).
