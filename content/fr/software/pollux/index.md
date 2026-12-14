---
title: "POLLUX"
summary: "Un simulateur Monte Carlo pour l'imagerie à trois photons (3γ) avec la caméra au xénon liquide XEMIS2. Il génère des données en mode liste, classées par type de détection, pour développer et évaluer la reconstruction multi-classe dans CASToR."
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
- name: Thèse (sec. 3.5)
  url: /fr/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

**POLLUX** est un simulateur Monte Carlo allégé écrit en MATLAB pour l'imagerie à trois photons (3γ) au ⁴⁴Sc avec la caméra [XEMIS2](https://www.imt-atlantique.fr/fr/recherche-innovation/collaborer/projet/xemis-2). Je l'ai développé pendant ma thèse, faute de données expérimentales pendant la construction du prototype. Par rapport à une boîte à outils généraliste comme Geant4, il offre un contrôle complet des choix physiques et géométriques et produit rapidement des données reproductibles.

### Ce qui est simulé

* **Désintégrations** tirées selon une distribution d'activité voxélisée. Chaque désintégration émet deux photons d'annihilation à 511 keV et un photon à 1,157 MeV.
* **Parcours du positon** avant annihilation (loi normale tronquée, moyenne 2,4 mm pour le ⁴⁴Sc).
* **Transport des photons** par ray-tracing dans une géométrie simplifiée de XEMIS2, avec interactions photoélectriques et Compton tirées selon les sections efficaces NIST. Le tirage de Klein–Nishina utilise une méthode d'acceptation-rejet inspirée de Geant4. La diffusion Rayleigh est négligée.
* **Résolution énergétique** de la caméra.
* **Classification des événements** selon le nombre et le type de détections valides : aucune, 511 keV seul, 1157 keV seul, deux photons formant une ligne de réponse, deux photons d'énergies différentes, et 3γ complet. Le photon à 1,157 MeV n'est valide que si sa première interaction est une diffusion Compton.

### Sorties

POLLUX fournit, pour chaque événement, la liste ordonnée des coordonnées continues des interactions et des énergies déposées, dans un format binaire en mode liste lu directement par la reconstruction CASToR étendue. Il peut aussi être compilé en application autonome qui s'exécute avec le MATLAB Runtime gratuit. Les fantômes d'entrée sont créés avec une version modifiée de l'outil `create_phantom` de S. Stute (incluse) ou avec [NEMA Script](/fr/software/nema/).

### Périmètre

L'atténuation et la diffusion dans l'objet ne sont pas simulées, et la géométrie du détecteur est simplifiée. Le simulateur sert à la validation méthodologique des algorithmes de reconstruction, pas à des études quantitatives du détecteur. La documentation est en français et en cours de restructuration.
