---
title: "MIMOSA UNMIX"
summary: "Solveur branch-and-bound exact pour le démélange spectral parcimonieux ℓ0 sous contraintes de non-négativité et de somme unitaire. C++, LGPL-3.0, installable depuis conda-forge. Accompagne l'article EUSIPCO 2025."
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
- name: Article (EUSIPCO 2025)
  url: /fr/publication/25_EUSIPCO/
- name: Matériel supplémentaire
  url: https://gitlab.univ-nantes.fr/ls2n-sims/l0-sparse-unmix-eusipco-supplementary-materials
- name: Prototype C++ (UNMIX)
  url: https://gitlab.com/mlatif/bbhs_ext_cpp
image:
  caption: ''
  focal_point: Smart
---

**MIMOSA UNMIX** résout *exactement* le problème de démélange spectral parcimonieux sous contrainte de cardinalité :

$$\min_{\boldsymbol{x}\in[0,1]^{Q}} \ \tfrac{1}{2}\|\boldsymbol{y}-\mathbf{A}\boldsymbol{x}\|_2^2 \quad \text{s.c.}\quad \|\boldsymbol{x}\|_0 \le K,\quad \boldsymbol{1}^\top\boldsymbol{x}=1,$$

où $\mathbf{A}$ est un dictionnaire de spectres de référence et $K$ le nombre maximal de composantes actives. Ce problème combinatoire est NP-difficile. La littérature recourt le plus souvent à des relaxations, alors que ce solveur fournit un optimum global *certifié*.

### Méthode

Le branch-and-bound explore les supports dans un arbre de recherche. À chaque nœud, les bornes supérieure et inférieure de la valeur optimale sont obtenues par des problèmes de moindres carrés non négatifs sous contrainte de somme unitaire, résolus efficacement. L'algorithme s'appuie sur le cadre branch-and-bound de R. Ben Mhenni pour l'optimisation ℓ0 exacte, adapté ici aux contraintes de non-négativité et de somme unitaire du démélange. Dans l'[article EUSIPCO 2025](/fr/publication/25_EUSIPCO/), la méthode surpasse les approches concurrentes en identification du support et en estimation. Elle reste exploitable en temps de calcul tant que la taille du problème est limitée ou que le rapport signal sur bruit est suffisant.

### Logiciel

* C++ avec CMake ; dépendances : Armadillo, dlib et qpOASES. CPLEX est une dépendance optionnelle, utilisée uniquement pour les comparaisons.
* Installation avec `conda install conda-forge::mimosa`, ou compilation depuis les sources.
* Des scripts en ligne de commande traitent une instance ou une liste d'instances (instance = dictionnaire `A.dat`, données `y.dat`, parcimonie `k.dat`) et renvoient la solution ainsi que des métriques de performance au format CSV.
* Licence : LGPL-3.0. Auteurs : R. Ben Mhenni, M. Latif, G. Samain, S. Bourguignon (LS2N, équipe SiMS ; projet ANR MIMOSA).

### Historique

La méthode est née de mon stage de Master 2 (2020 ; [prototype MATLAB](https://gitlab.com/mlatif/bbdsp)). Je l'ai poursuivie comme ingénieur d'étude (2020–2021) avec un prototype C++, [UNMIX](https://gitlab.com/mlatif/bbhs_ext_cpp), qui propose plusieurs solveurs de bornes inférieures (homotopie, ensemble actif, CPLEX) et stratégies d'exploration de l'arbre (profondeur, meilleur d'abord, hybride). Le solveur diffusé est la version utilisée pour EUSIPCO 2025. Le [matériel supplémentaire](https://gitlab.univ-nantes.fr/ls2n-sims/l0-sparse-unmix-eusipco-supplementary-materials) contient les instances de test. Une méthode dérivée, qui renvoie avec garantie les *K meilleurs* supports, a été présentée à [WHISPERS 2025](/fr/publication/25_WHISPERS/) et au [GRETSI 2025](/fr/publication/25_GRETSI/) (code Python de N. Foix-Colonier).
