---
title: "ARIANE & PROTEUS"
summary: "Deux méthodes pour calculer efficacement l'opérateur de projection Compton : un screening analytique qui écarte les voxels non contributifs (ARIANE) et une évaluation analytique de l'opérateur par déformation des voxels en boîtes sphériques (PROTEUS)."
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
- name: Thèse (chap. 5–6)
  url: /fr/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

En imagerie Compton, chaque événement contraint le point d'émission sur un cône, élargi par l'incertitude sur la mesure des énergies. La reconstruction requiert l'**opérateur de projection** : la contribution de chaque voxel à chaque événement. Son calcul précis pour chaque événement et chaque voxel est le principal goulot d'étranglement numérique.

### PROTEUS : *PRojection Operator based on Transformed Elementary Unit Shapes*

* Une dérivation analytique de l'opérateur de projection Compton pour un détecteur continu, intégrant le facteur de Klein–Nishina et l'incertitude angulaire.
* Chaque voxel cubique est remplacé par une **boîte sphérique** : une région à bornes séparables dans le repère sphérique associé au cône Compton. La partie angulaire de l'opérateur se ramène alors à une intégrale polaire à une dimension. Cette intégrale est évaluée par quadrature de Newton–Cotes fermée, de degré d'interpolation ajustable.
* Par rapport aux méthodes centre de voxel et survoxelisation, elle améliore le compromis entre précision et coût de calcul (thèse, chapitre 5).

### ARIANE : *Analytical Region Identification for Admissible detection in Nuclear Emission*

* Des **tests d'exclusion** géométriques déterminent si un voxel, ou toute une suite de voxels le long d'une ligne, peut contribuer à un événement donné. Seuls les voxels restants sont évalués.
* Les tests intègrent l'incertitude angulaire au moyen de coquilles coniques et d'un seuil de troncature.
* Lors de tests préliminaires sur un fantôme de taille préclinique (voxels de 1 mm, 5 × 10⁴ événements), le screening a réduit le nombre de voxels évalués d'un facteur 2,2 à 4,1 et le temps de calcul d'un facteur 2,1 à 3,8, selon le seuil (thèse, chapitre 6).

**État du code :** ces méthodes sont implémentées en MATLAB, et en C++ dans l'[extension de CASToR](/fr/software/castor_xemis2/). Le code autonome n'a pas encore été diffusé publiquement. Les méthodes sont entièrement décrites aux chapitres 5 et 6 de la [thèse](/fr/publication/26_PHD/).
