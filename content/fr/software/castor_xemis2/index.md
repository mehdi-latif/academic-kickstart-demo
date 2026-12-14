---
title: "CASToR - XEMIS2"
summary: "Une extension de la plateforme de reconstruction libre CASToR pour l'imagerie multi-classe 3γ TEP/Compton : données continues en mode liste, projecteurs Compton et 3γ avec screening, MLEM multi-classe et estimation de l'information de Fisher."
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
- name: Thèse
  url: /fr/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

[CASToR](https://castor-project.org/) est une plateforme C++ libre de reconstruction tomographique en émission (TEP, TEMP) et en transmission (TDM), conçue pour des détecteurs conventionnels à cristaux scintillateurs. Pour reconstruire les données de la caméra au xénon liquide XEMIS2, je l'ai étendue de manière modulaire :

1. **Modèle de données continu.** Un nouveau format de données en mode liste dans lequel les interactions des photons sont des mesures continues dans ℝ³, et non des indices de cristaux discrets.
2. **Nouveaux projecteurs.** Des opérateurs de projection Compton et 3γ qui implémentent les méthodes de la thèse (projecteur Compton par déformation de voxels, projecteur 3γ combinant ligne et cône), avec le screening analytique ([ARIANE & PROTEUS](/fr/software/ariane_proteus/)).
3. **Reconstruction multi-classe.** L'algorithme MLEM multi-classe en mode liste, qui combine plusieurs classes d'événements, chacune avec son projecteur et sa sensibilité, dans une même reconstruction.
4. **Information de Fisher.** L'estimation de la matrice d'information de Fisher multi-classe (ajoutée après la soutenance ; voir la [note de travail](/fr/publication/note-travail-img3gmc/)).

La chaîne est alimentée par des données simulées avec [POLLUX](/fr/software/pollux/) et par les cartes de sensibilité d'[ORION](/fr/software/orionconverter/).

**État du code :** cette extension n'est pas diffusée publiquement pour le moment.
