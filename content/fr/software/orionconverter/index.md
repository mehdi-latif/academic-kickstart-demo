---
title: "ORION"
summary: "Estimation Monte Carlo des cartes de sensibilité par classe pour la caméra XEMIS2, avec une chaîne de post-traitement C++/Bash qui produit des images de sensibilité compatibles CASToR pour la reconstruction multi-classe."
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
- name: Post-traitement (convertisseur)
  url: https://gitlab.com/mlatif/parser-sensibilite
- name: Thèse (chap. 4)
  url: /fr/publication/26_PHD/
image:
  caption: ''
  focal_point: Smart
---

**ORION** (*Observation-based Response Integration for sensitivity estimatiON*) estime la **sensibilité** de la caméra XEMIS2 séparément pour chaque classe d'événements détectés. La sensibilité $s^k_j$ est la probabilité qu'une désintégration dans le voxel $j$ produise un événement détectable de classe $k$. La reconstruction multi-classe en mode liste nécessite une telle carte par classe.

### Pourquoi le Monte Carlo

XEMIS2 possède un milieu de détection continu (monolithique), et non des cristaux discrets. La sensibilité est donc une intégrale multiple sur des positions de détection continues, à bornes couplées et sous conditions géométriques, sans forme analytique commode. ORION l'estime par simulation, en s'appuyant sur la physique de [POLLUX](/fr/software/pollux/).

### Fonctionnalités

* Estimation de la loi jointe $\mathbb{P}(\mathcal{K}=k, \mathcal{J}=j)$ par simulation de désintégrations et réaffectation de chaque détection à son voxel. La thèse montre que cette estimation est équivalente, à un facteur d'échelle global près, à la sensibilité par classe requise pour la reconstruction.
* Un fichier de configuration JSON contrôle le nombre de simulations, la géométrie du champ de vue, le parcours du positon, la diffusion Rayleigh, des coupures angulaires optionnelles sur les événements à 511 keV et 1157 keV, et les graines aléatoires par machine, afin de répartir les calculs sur plusieurs ordinateurs.
* Post-traitement ([dépôt du convertisseur](https://gitlab.com/mlatif/parser-sensibilite)) : un script Bash et de petits programmes C++ qui convertissent les lots de simulation, réaffectent les détections aux voxels, moyennent et normalisent les cartes par classe, et écrivent les en-têtes d'images et des tables de comptage par classe (CSV). Un mode « intelligent » évite de régénérer les sorties existantes.

Développé pendant ma thèse (chapitre 4 du manuscrit). Documentation en français.
