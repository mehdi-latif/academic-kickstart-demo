---
title: "MIMOSA UNMIX"
summary: "Exact branch-and-bound solver for ℓ0-sparse spectral unmixing under nonnegativity and sum-to-one constraints. C++, LGPL-3.0, installable from conda-forge. Accompanies the EUSIPCO 2025 paper."
tags:
  - Software
research_areas:
  - Sparsity
  - Hyperspectral imaging
  - Optimization
  - Unmixing
  - Inverse problems
  - Branch-and-bound
software_stack:
  - Cpp
date: '2025-04-15T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: 'https://gitlab.univ-nantes.fr/ls2n-sims/mimosa-solver'
links:
- name: conda-forge
  url: https://anaconda.org/conda-forge/mimosa
- name: Paper (EUSIPCO 2025)
  url: /en/publication/25_EUSIPCO/
- name: Supplementary material
  url: https://gitlab.univ-nantes.fr/ls2n-sims/l0-sparse-unmix-eusipco-supplementary-materials
- name: C++ prototype (UNMIX)
  url: https://gitlab.com/mlatif/bbhs_ext_cpp
image:
  caption: ''
  focal_point: Smart
---

**MIMOSA UNMIX** solves the cardinality-constrained sparse spectral unmixing problem *exactly*:

$$\min_{\boldsymbol{x}\in[0,1]^{Q}} \ \tfrac{1}{2}\|\boldsymbol{y}-\mathbf{A}\boldsymbol{x}\|_2^2 \quad \text{s.t.}\quad \|\boldsymbol{x}\|_0 \le K,\quad \boldsymbol{1}^\top\boldsymbol{x}=1,$$

where $\mathbf{A}$ is a dictionary of reference spectra and $K$ is the maximum number of active endmembers. This is an NP-hard combinatorial problem. Most of the literature uses relaxations, whereas this solver returns a *certified* global optimum.

### Method

The branch-and-bound explores supports in a search tree. At each node, upper and lower bounds on the optimal value come from sum-to-one constrained nonnegative least-squares problems, which are solved efficiently. The algorithm builds on R. Ben Mhenni's branch-and-bound framework for exact ℓ0 optimization, adapted here to the nonnegativity and sum-to-one constraints of unmixing. In the [EUSIPCO 2025 paper](/en/publication/25_EUSIPCO/), the method outperforms competing approaches in support identification and estimation. It remains computationally tractable when the problem size is limited or the signal-to-noise ratio is high enough.

### Software

* C++ with CMake; depends on Armadillo, dlib and qpOASES. CPLEX is an optional dependency, used only for benchmarking.
* Installable with `conda install conda-forge::mimosa`, or built from source.
* Command-line scripts run one instance or a list of instances (instance = dictionary `A.dat`, data `y.dat`, sparsity `k.dat`) and output the solution plus CSV performance metrics.
* License: LGPL-3.0. Authors: R. Ben Mhenni, M. Latif, G. Samain, S. Bourguignon (LS2N, SiMS team; ANR MIMOSA project).

### History

The method started as my Master's internship project (2020; [MATLAB prototype](https://gitlab.com/mlatif/bbdsp)). I continued it as a research engineer (2020–2021) with a C++ prototype, [UNMIX](https://gitlab.com/mlatif/bbhs_ext_cpp), which offers several lower-bounding solvers (homotopy, active set, CPLEX) and tree-exploration strategies (depth-first, best-first, hybrid). The released solver is the version used for EUSIPCO 2025. The [supplementary material](https://gitlab.univ-nantes.fr/ls2n-sims/l0-sparse-unmix-eusipco-supplementary-materials) contains the benchmark instances. A follow-up method that returns the *K best* supports with guarantees was presented at [WHISPERS 2025](/en/publication/25_WHISPERS/) and [GRETSI 2025](/en/publication/25_GRETSI/) (Python code by N. Foix-Colonier).
