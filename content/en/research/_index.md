---
title: "Research"
summary: "Inverse problems, statistical reconstruction, optimization and Monte Carlo modelling."
research_areas:
  - Inverse problems
  - Statistical reconstruction
  - Tomographic imaging
  - Monte Carlo simulations
  - Optimization
tags:
  - Inverse problems
  - Tomographic reconstruction
  - Medical imaging
  - Monte Carlo simulations
  - Optimization
  - Statistical inference
---

## On this page

* [Scientific positioning](#scientific-positioning)
* [PhD thesis in brief](#phd-thesis-in-brief)
* [Current work and next steps](#current-work-and-next-steps)
* [Research areas](#research-areas)
* [Transferring the methods: a research proposal](#transferring-the-methods-a-research-proposal)

## Scientific positioning

{{< figure src="/img/triquetra_EN.svg" width="450" alt="Mathematics, Physics and Computer Science" >}}

My research lies at the intersection of inverse problems, statistical reconstruction, optimization and scientific computing.

I am interested in statistical and numerical methods for ill-posed inverse problems, beyond a specific imaging modality or application context. These questions involve tools at the interface between modelling, statistics, optimization, numerical analysis and scientific computing, especially when information has to be reconstructed from indirect, noisy or incomplete data.

In this framework, I develop probabilistic models and algorithmic methods for tomographic reconstruction, with a particular interest in low-count regimes, Monte Carlo simulations, sensitivity estimation and physically informed system models.

My PhD research was conducted under the supervision of Jérôme Idier (LS2N — SiMS team), Simon Stute and Thomas Carlier (CRCI$^{\text{2}}$NA — Nuclear Oncology team). It focused on statistical tomographic reconstruction for three-photon PET imaging and hybrid PET/Compton cameras, in the context of the XEMIS2 system.

## PhD thesis in brief

*Tomographic reconstruction for 3-photon imaging based on hybrid PET/Compton cameras*, École Centrale de Nantes, defended on 4 March 2026 ([manuscript, in French](/files/PhD_manuscrit_mlatif.pdf); [defence slides](/files/PhD_slides_mlatif.pdf); [HAL](https://theses.hal.science/tel-05899745v1)).

**Context.** XEMIS2 is a preclinical camera that uses a monolithic liquid-xenon detector, built for three-photon (3γ) imaging with ⁴⁴Sc. Each decay emits two 511 keV annihilation photons, which give a PET line of response, and a 1.157 MeV photon. When that third photon undergoes Compton scattering, its direction is constrained to a cone. Intersecting the line and the cone localizes the emission point. In practice, many events are only partially detected, which produces several classes of events (PET-only, Compton-only, mixed, complete 3γ). Previous reconstruction approaches for such systems used only the complete events or combined classes suboptimally. The detector is also continuous rather than pixelated, which changes how the system model must be written.

**Contributions.**

1. *Forward model.* A multi-class probabilistic forward model in list mode, with a projection operator and a sensitivity vector for each class.
2. *Sensitivities.* Monte Carlo estimation of class-wise sensitivity vectors for the continuous detector, using the [POLLUX](/en/software/pollux/) and [ORION](/en/software/orionconverter/) simulators developed for the thesis.
3. *Compton projector.* An analytical derivation of the Compton projection operator and an original approximation based on voxel deformation into spherical boxes. It improves the accuracy/computational-cost trade-off compared with standard voxel-centre and sub-voxelization methods.
4. *Screening.* An analytical screening algorithm that excludes voxels that cannot contribute to a Compton event, including angular uncertainty. In preliminary tests on a preclinical-size phantom, it reduced the number of evaluated voxels by 2.2× to 4.1× and the computation time by 2.1× to 3.8×, depending on the truncation threshold.
5. *3γ projector.* A projection operator that combines the line-of-response and cone-of-response constraints without excluding any type of detected event.
6. *Reconstruction.* A multi-class and multi-sequence list-mode MLEM algorithm, derived generically beyond the XEMIS2 case. Each class has its own projector and sensitivity, and the order of photon interactions in the detector is handled as a latent variable.
7. *Information.* The Fisher information matrix for multi-class data. It decomposes additively over classes, which makes it possible to compare the information carried by each class and to compute Cramér–Rao bounds.

All of these methods were implemented in C++ in the open-source [CASToR](https://castor-project.org/) platform. That work added a continuous list-mode data model, the new Compton and 3γ projectors with screening, and the multi-class algorithm.

**Scope.** XEMIS2 was still being commissioned during the thesis, so all results are based on simulated data. The reconstruction framework currently neglects attenuation, scatter in the object and background events.

## Current work and next steps

Since the defence, I have continued this work in a [working note](/en/publication/note-travail-img3gmc/) (December 2026, in French) with Jérôme Idier, Thomas Carlier and Simon Stute, in preparation for scientific publications. It adds:

* positron-range modelling in the projection operators and in the multi-class reconstruction;
* the derivation and CASToR implementation of the multi-class Fisher information matrix;
* a study of the truncation threshold used in Compton screening.

The perspectives identified in the thesis are:

* quantitative evaluation of multi-class reconstruction on digital phantoms (I have since released [NEMA Script](/en/software/nema/), which generates NEMA NU 4 phantoms for this purpose);
* a comparison of the estimator's empirical covariance with the Cramér–Rao bound;
* extending the Fisher information to the multi-sequence case;
* regularization strategies adapted to multi-class data;
* richer physics (attenuation, scatter, background) once experimental data are available.

## Research areas

### Inverse problems and tomographic reconstruction

I am interested in the mathematical and computational formulation of inverse problems arising in imaging systems. My work focuses on the construction of direct models, system operators and reconstruction algorithms adapted to complex acquisition geometries.

### Statistical reconstruction

A central part of my research concerns statistical reconstruction methods, especially list-mode maximum-likelihood methods and EM-type algorithms. I am particularly interested in multi-class observation models, low-count data and probabilistic descriptions of the acquisition process.

### Monte Carlo simulations

I use Monte Carlo simulation to model detection processes, estimate class-dependent sensitivities and validate reconstruction pipelines. This includes the development of simulation tools and data conversion workflows for tomographic imaging systems.

### Optimization and algorithmic methods

My background in combinatorial and continuous optimization strongly influences my research. I am interested in exact and approximate algorithms, numerical optimization, sparse modelling and algorithmic strategies for large-scale inverse problems.


## Transferring the methods: a research proposal

The same questions (separating components with different statistical signatures, model misspecification, quantifying reliability) arise outside medical imaging. As an exercise in transferring these methods, I wrote an independent research proposal on robust separation of the cosmological 21-cm signal with Gaussian-process regression (GPR and ML-GPR), structured contaminant models and Bayesian evaluation: [read the proposal summary](/en/project/research-proposal-21cm/) (document in French).
