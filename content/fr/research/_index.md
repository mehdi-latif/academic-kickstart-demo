---
title: "Recherche"
summary: "Problèmes inverses, reconstruction statistique, optimisation et simulation Monte-Carlo."
research_areas:
  - Problèmes inverses
  - Reconstruction statistique
  - Imagerie tomographique
  - Simulations Monte-Carlo
  - Optimisation
tags:
  - Problèmes inverses
  - Reconstruction tomographique
  - Imagerie médicale
  - Optimisation
  - Inférence statistique
---

## Sur cette page 
* [Positionnement scientifique](#positionnement-scientifique)
* [La thèse en bref](#la-thèse-en-bref)
* [Travaux en cours et perspectives](#travaux-en-cours-et-perspectives)
* [Axes de recherche](#axes-de-recherche)
* [Transfert des méthodes : un projet de recherche](#transfert-des-méthodes--un-projet-de-recherche)

## Positionnement scientifique

{{< figure src="/img/triquetra_FR.svg" width="450" alt="Mathématiques, Physique et Informatique" >}}

Mes recherches se situent à l’intersection des problèmes inverses, de la reconstruction statistique, de l’optimisation et du calcul scientifique.

Je m’intéresse aux méthodes statistiques et numériques pour les problèmes inverses mal posés, au-delà d’une modalité d’imagerie ou d’un contexte applicatif particulier. Ces questions mobilisent des outils à l’interface entre modélisation, statistiques, optimisation, analyse numérique et calcul scientifique, notamment lorsque l’information doit être reconstruite à partir de données indirectes, bruitées ou incomplètes.

Dans ce cadre, je développe des modèles probabilistes et des méthodes algorithmiques pour la reconstruction tomographique, avec un intérêt particulier pour les régimes à faibles statistiques, la simulation Monte-Carlo et les modèles directs physiquement cohérents.

Mes travaux de doctorat, réalisés sous la direction de Jérôme Idier ([LS2N - équipe SiMS](https://www.ls2n.fr/equipe/sims/)), Simon Stute et Thomas Carlier ([CRCI$^\text{2}$NA - équipe Nuclear oncology](https://crci2na.univ-nantes.fr/en/research/team-2)), ont porté sur la reconstruction tomographique statistique pour l’imagerie TEP 3-photons et les caméras hybrides TEP/Compton, dans le contexte du système [XEMIS2](https://www.imt-atlantique.fr/fr/recherche-innovation/collaborer/projet/xemis-2).

## La thèse en bref

*Reconstruction tomographique pour l'imagerie 3-photons basée sur des caméras hybrides TEP/Compton*, École Centrale de Nantes, soutenue le 4 mars 2026 ([manuscrit](/files/PhD_manuscrit_mlatif.pdf) ; [planches de soutenance](/files/PhD_slides_mlatif.pdf) ; [HAL](https://theses.hal.science/tel-05899745v1)).

**Contexte.** XEMIS2 est une caméra préclinique à détecteur monolithique au xénon liquide, dédiée à l'imagerie à trois photons (3γ) avec le ⁴⁴Sc. Chaque désintégration émet deux photons d'annihilation à 511 keV, qui définissent une ligne de réponse TEP, et un photon à 1,157 MeV. Lorsque ce troisième photon subit une diffusion Compton, sa direction est contrainte sur un cône. L'intersection de la ligne et du cône localise le point d'émission. En pratique, de nombreux événements ne sont que partiellement détectés, ce qui produit plusieurs classes d'événements (TEP seuls, Compton seuls, mixtes, 3γ complets). Les approches de reconstruction antérieures pour ces systèmes n'exploitaient que les événements complets, ou combinaient les classes de façon sous-optimale. Le détecteur est par ailleurs continu et non pixélisé, ce qui modifie l'écriture du modèle système.

**Contributions.**

1. *Modèle direct.* Un modèle direct probabiliste multi-classe en mode liste, avec un opérateur de projection et un vecteur de sensibilité par classe.
2. *Sensibilités.* Estimation Monte Carlo des vecteurs de sensibilité par classe pour un détecteur continu, à l'aide des simulateurs [POLLUX](/fr/software/pollux/) et [ORION](/fr/software/orionconverter/) développés pendant la thèse.
3. *Projecteur Compton.* Une dérivation analytique de l'opérateur de projection Compton et une approximation originale par déformation des voxels en boîtes sphériques. Elle améliore le compromis précision/coût de calcul par rapport aux méthodes standard (centre de voxel, survoxelisation).
4. *Screening.* Un algorithme de screening analytique qui exclut les voxels ne pouvant pas contribuer à un événement Compton, en intégrant l'incertitude angulaire. Lors de tests préliminaires sur un fantôme de taille préclinique, il a réduit le nombre de voxels évalués d'un facteur 2,2 à 4,1 et le temps de calcul d'un facteur 2,1 à 3,8, selon le seuil de troncature.
5. *Projecteur 3γ.* Un opérateur de projection qui combine les contraintes de ligne et de cône de réponse sans exclure aucun type d'événement détecté.
6. *Reconstruction.* Un algorithme LM-MLEM multi-classe et multi-séquence, dérivé de façon générique au-delà du cas XEMIS2. Chaque classe dispose de son propre projecteur et de sa sensibilité, et l'ordre des interactions dans le détecteur est traité comme une variable latente.
7. *Information.* La matrice d'information de Fisher dans le cadre multi-classe. Elle se décompose additivement par classe, ce qui permet de comparer l'information portée par chaque classe et de calculer les bornes de Cramér–Rao.

Toutes ces méthodes ont été implémentées en C++ dans la plateforme libre [CASToR](https://castor-project.org/). Ce travail a ajouté un modèle de données continu en mode liste, les nouveaux projecteurs Compton et 3γ avec screening, et l'algorithme multi-classe.

**Périmètre.** XEMIS2 était en cours de mise en service pendant la thèse : tous les résultats reposent donc sur des données simulées. Le cadre de reconstruction néglige actuellement l'atténuation, la diffusion dans l'objet et le bruit de fond.

## Travaux en cours et perspectives

Depuis la soutenance, je poursuis ces travaux dans une [note de travail](/fr/publication/note-travail-img3gmc/) (décembre 2026) avec Jérôme Idier, Thomas Carlier et Simon Stute, en vue de publications scientifiques. Elle ajoute :

* la modélisation du parcours du positon dans les opérateurs de projection et dans la reconstruction multi-classe ;
* la dérivation et l'implémentation dans CASToR de la matrice d'information de Fisher multi-classe ;
* une étude du seuil de troncature du screening Compton.

Les perspectives identifiées dans la thèse sont :

* l'évaluation quantitative de la reconstruction multi-classe sur fantômes numériques (j'ai depuis publié [NEMA Script](/fr/software/nema/), qui génère des fantômes NEMA NU 4 à cet effet) ;
* la comparaison de la covariance empirique de l'estimateur à la borne de Cramér–Rao ;
* l'extension de l'information de Fisher au cas multi-séquence ;
* des stratégies de régularisation adaptées aux données multi-classes ;
* une physique enrichie (atténuation, diffusion, bruit de fond) dès que des données expérimentales seront disponibles.

## Axes de recherche

### Problèmes inverses et reconstruction tomographique

Je m’intéresse à la formulation mathématique et numérique de problèmes inverses issus de systèmes d’imagerie. Mes travaux portent notamment sur la construction de modèles directs, d’opérateurs système et d’algorithmes de reconstruction adaptés à des géométries d’acquisition complexes.

### Reconstruction statistique

Une partie centrale de mes recherches concerne les méthodes de reconstruction statistique, en particulier les méthodes de maximum de vraisemblance en mode liste et les algorithmes de type EM. Je m’intéresse notamment aux modèles d’observation multi-classes, aux données à faibles statistiques et à la description probabiliste du processus d’acquisition.

### Simulation Monte-Carlo

J’utilise la simulation Monte-Carlo pour modéliser les processus de détection, estimer des sensibilités dépendantes des classes d’événements et valider des chaînes de reconstruction. Cela inclut le développement d’outils de simulation et de conversion de données pour l’imagerie tomographique.

### Optimisation et algorithmique

Ma formation en optimisation combinatoire et continue influence fortement mes travaux. Je m’intéresse aux algorithmes exacts et approchés, à l’optimisation numérique, aux modèles parcimonieux et aux stratégies algorithmiques pour les problèmes inverses de grande dimension.


## Transfert des méthodes : un projet de recherche

Les mêmes questions (séparer des composantes aux signatures statistiques différentes, erreurs de modèle, quantification de la fiabilité) se posent hors de l'imagerie médicale. À titre d'exercice de transfert de ces méthodes, j'ai rédigé un projet de recherche indépendant sur la séparation robuste du signal cosmologique à 21 cm par régression par processus gaussiens (GPR et ML-GPR), modélisation structurée des contaminants et évaluation bayésienne : [voir le résumé du projet](/fr/project/research-proposal-21cm/).
