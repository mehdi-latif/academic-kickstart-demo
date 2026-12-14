---
title: "NEMA Script"
summary: "Un script Bash qui génère les fantômes numériques NEMA NU 4-2008 (qualité d'image, section 6 ; résolution spatiale, section 3) avec un masque binaire par région, prêts pour les chaînes CASToR et POLLUX."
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

**NEMA Script** génère les versions numériques des deux fantômes TEP petit animal définis par la norme **NEMA NU 4-2008**, pour des expériences de reconstruction :

* le **fantôme de qualité d'image** (section 6 de la norme) ;
* le **fantôme de résolution spatiale** (section 3).

### Fonctionnalités

* Taille de voxel isotrope au choix ; les dimensions de l'image sont calculées automatiquement.
* Padding symétrique et surpixellisation indépendante selon chaque axe, pour des bords de volume partiel plus réguliers.
* Valeurs d'activité distinctes pour les régions chaudes et froides.
* Un **masque binaire par élément géométrique** (même matrice, taille de voxel et centrage que le fantôme), pour l'analyse par régions d'intérêt.
* Export au format d'entrée du simulateur [POLLUX](/fr/software/pollux/). Les images sont au format Interfile (`.hdr`/`.img` en flottants 32 bits), lisible par CASToR et ImageJ.
* Nommage systématique des sorties selon le type de fantôme, la taille de voxel, le padding et la surpixellisation.

### Prérequis

Le script s'appuie sur l'exécutable `create_phantom`, initialement développé par S. Stute et modifié pour le projet POLLUX (inclus dans le dépôt POLLUX, compilé avec `make`). Le README documente toutes les options et donne des exemples commentés.
