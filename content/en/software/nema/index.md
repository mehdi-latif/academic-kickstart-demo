---
title: "NEMA Script"
summary: "A Bash script that generates NEMA NU 4-2008 digital phantoms (image quality, section 6; spatial resolution, section 3) with binary masks for each region, ready for CASToR and POLLUX workflows."
tags:
  - Tools
research_areas:
  - Tomographic imaging
  - Statistical reconstruction
software_stack:
  - Bash
  - CASToR
  - POLLUX
date: '2025-12-30T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: 'https://gitlab.com/mlatif/nema_script'
image:
  caption: ''
  focal_point: Smart
---

**NEMA Script** generates digital versions of the two small-animal PET phantoms defined by the **NEMA NU 4-2008** standard, for reconstruction experiments:

* the **image-quality phantom** (section 6 of the standard);
* the **spatial-resolution phantom** (section 3).

### Features

* Isotropic voxel size of your choice; image dimensions are computed automatically.
* Symmetric padding and independent super-sampling along each axis, for smoother partial-volume edges.
* Separate activity values for hot and cold regions.
* A **binary mask for each geometric element** (same matrix, voxel size and centring as the phantom), for region-of-interest analysis.
* Export to the [POLLUX](/en/software/pollux/) simulator input format. Images use the Interfile format (32-bit float `.hdr`/`.img`), readable by CASToR and ImageJ.
* Systematic output naming that encodes the phantom type, voxel size, padding and super-sampling.

### Requirements

The script relies on the `create_phantom` executable, initially developed by S. Stute and modified for the POLLUX project (included in the POLLUX repository and built with `make`). The README (in French) documents every option and gives worked examples.
