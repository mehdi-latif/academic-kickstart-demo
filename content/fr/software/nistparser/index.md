---
title: "NIST PARSER"
summary: "Un script Bash qui interroge la base NIST XCOM et écrit dans une table texte les sections efficaces des photons pour un élément et une plage d'énergie donnés, telles qu'utilisées par les simulateurs Monte Carlo 3γ."
tags:
  - Tools
research_areas:
  - Monte Carlo simulations
  - PET
  - Compton
  - $3\gamma$
software_stack:
  - Bash
date: '2022-09-01T00:00:00Z'
# The list title links to this page; the Code button links to the repository.
external_link: ''
url_code: 'https://gitlab.com/mlatif/nist_parser'
image:
  caption: ''
  focal_point: Smart
---

**NIST PARSER** automatise la récupération des sections efficaces d'interaction des photons depuis la base [NIST XCOM](https://physics.nist.gov/PhysRefData/Xcom/html/xcom1.html), autrement interrogée à la main via un formulaire web.

* **Entrées :** numéro atomique (1–100), et en option une plage et un pas d'énergie en keV, et une sortie en barn plutôt qu'en cm²/g.
* **Sortie :** une table texte avec une ligne par énergie : diffusion cohérente (Rayleigh) et incohérente (Compton), absorption photoélectrique, production de paires dans les champs nucléaire et électronique, et atténuation totale avec et sans diffusion cohérente.
* Utilisé pour produire les sections efficaces du xénon (Z = 54) pour [POLLUX](/fr/software/pollux/) et [ORION](/fr/software/orionconverter/).
