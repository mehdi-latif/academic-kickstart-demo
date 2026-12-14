---
# Display name
title: Mehdi LATIF

# Username (this should match the folder name)
authors:
- admin
# Is this the primary user of the site?
superuser: true
# Role/position
role: "Docteur en Traitement du Signal · Reconstruction statistique, problèmes inverses et optimisation"
job: "Docteur en Traitement du Signal"

# Organizations/Affiliations
organizations:
  # - name: SiMS - LS2N
  #   url: "https://www.ls2n.fr/equipe/sims/"
  # - name: Nuclear Oncology - CRCI$^{2}$NA
  #   url: "https://crci2na.univ-nantes.fr/en/research/team-2"

# Short bio (displayed in user profile at end of posts)
bio: "" # Docteur en Traitement du Signal, spécialisé en problèmes inverses, reconstruction tomographique, optimisation et modélisation statistique.

interests:
  - Problèmes inverses
  - Reconstruction statistique
  - Imagerie tomographique
  - Simulations Monte Carlo
  - Optimisation
  - Imagerie computationnelle

education:
  courses:
    - course: "Doctorat en Signal, Image, Vision"
      institution: "École Centrale de Nantes"
      year: 2026
    - course: "Master Informatique - Optimisation en Recherche Opérationnelle"
      institution: "Nantes Université / Université libre de Bruxelles"
      year: 2020
    - course: "Licence Informatique, parcours Mathématiques"
      institution: "Nantes Université"
      year: 2018

# Social/Academic Networking
# For available icons, see: https://sourcethemes.com/academic/docs/page-builder/#icons
#   For an email link, use "fas" icon pack, "envelope" icon, and a link in the
#   form "mailto:your-email@example.com" or "#contact" for contact widget.

# Pack academicicons : https://jpswalsh.github.io/academicons/ voir ai
social:
- icon: gitlab
  icon_pack: fab
  link: https://gitlab.com/mlatif
- icon: orcid
  icon_pack: ai
  link: https://orcid.org/0009-0001-1480-9770
# - icon: researchgate
#   icon_pack: ai
#   link: https://www.researchgate.net/profile/Mehdi-Latif
- icon: google-scholar
  icon_pack: ai
  link: https://scholar.google.com/citations?user=GqB6M5MAAAAJ
- icon: linkedin-in
  icon_pack: fab
  link: https://www.linkedin.com/in/mehdilatif/
# - icon: envelope
#   icon_pack: fas
#   link: https://mlatif.fr/#contact #"mailto:mehdi.latif@ls2n.fr?cc=mehdi.latif@ls2n.fr"
# - icon: hal-square
#   icon_pack: ai
#   link: https://hal.science/search/index/q/*/authFullName_s/Mehdi+Latif

# Link to a PDF of your resume/CV from the About widget.
# To enable, copy your resume/CV to `static/files/cv.pdf` and uncomment the lines below.
# - icon: cv
#  icon_pack: ai
#  link: files/CV_LM.pdf
# - icon: researchgate
#  icon_pack: ai
#  link: https://www.researchgate.net/profile/Mehdi_Latif

avatar: "/img/avatar.jpg" 

# Enter email to display Gravatar (if Gravatar enabled in Config)
email: "latifm[.]pro[@]gmail[.]com"
# Organizational groups that you belong to (for People widget)
#   Set this to `[]` or comment out if you are not using People widget.
user_groups:
- Researchers
---

Je développe des **méthodes statistiques et combinatoires pour les problèmes inverses mal posés** dont les données sont hétérogènes, incomplètes ou à faible comptage, et je les mets en œuvre dans des codes de recherche. Je les ai appliquées à la **tomographie hybride TEP/Compton** (doctorat) et au **démélange spectral parcimonieux**.

**Je recherche un postdoctorat** en problèmes inverses, imagerie computationnelle, reconstruction statistique ou optimisation, en France ou à l'international. Voir mon [CV](/files/cv_mlatif_fr.pdf) ou me [contacter](/fr/contact/).

{{< figure src="/img/principle_3gamma.png" width="300" caption="Imagerie à trois photons (3γ) : la ligne de réponse TEP (bleu) et le cône Compton du troisième photon (rouge) se croisent au voisinage du point d'émission. Figure issue de mon manuscrit de thèse." >}}

#### Contributions principales

* **Reconstruction multi-classe en mode liste.** Un cadre EM du maximum de vraisemblance en mode liste qui reconstruit une *unique* image d'activité à partir de *toutes* les classes d'événements détectés (coïncidences TEP, événements Compton isolés, événements trois photons complets et partiels). Les méthodes antérieures pour ces systèmes n'exploitaient que les événements complets, ou combinaient les classes de façon sous-optimale. Implémenté dans la plateforme de reconstruction [CASToR](https://castor-project.org/). ([Fully3D 2023](/fr/publication/23_F3D/), [thèse](/fr/publication/26_PHD/))
* **Analyse de l'information.** Expressions explicites de la matrice d'information de Fisher multi-classe et estimateurs Monte Carlo. Elles mesurent l'apport de chaque classe d'événements et donnent les bornes de Cramér–Rao.
* **Projecteur Compton rapide.** Une approximation analytique de l'opérateur de projection Compton par déformation des voxels, et un algorithme de screening analytique qui écarte les voxels non contributifs. Le screening seul a accéléré l'évaluation du projecteur d'un facteur 2,1 à 3,8 lors de tests préliminaires.
* **Optimisation parcimonieuse exacte.** Un algorithme de branch-and-bound qui résout *exactement* le démélange spectral sous contrainte ℓ0, de non-négativité et de somme unitaire, diffusé sous forme de solveur C++ libre [disponible sur conda-forge](https://anaconda.org/conda-forge/mimosa). ([EUSIPCO 2025](/fr/publication/25_EUSIPCO/))
* **Simulation et outils.** Simulateurs Monte Carlo pour l'imagerie à trois photons ([POLLUX](/fr/software/pollux/), [ORION](/fr/software/orionconverter/)) et génération de fantômes NEMA NU 4. Voir [Logiciels](/fr/software/).

#### Parcours

* **Doctorat (2021–2026) :** [LS2N](https://www.ls2n.fr/equipe/sims/) et [CRCI$^{\text{2}}$NA](https://crci2na.univ-nantes.fr/en/research/team-2/), École Centrale de Nantes, sous la direction de [Jérôme Idier](https://pagespersowp.ls2n.fr/jeromeidier/en/jerome-idier-3/), [Simon Stute](https://scholar.google.com/citations?user=-OXk9BcAAAAJ&hl) et [Thomas Carlier](https://scholar.google.fr/citations?user=XbbDY1cAAAAJ&hl). Thèse sur la reconstruction tomographique pour la caméra TEP/Compton au xénon liquide XEMIS2, soutenue le 4 mars 2026.
* **Avant le doctorat :** ingénieur d'étude au [LS2N](https://www.ls2n.fr/equipe/sims/) avec [Sébastien Bourguignon](https://pagespersowp.ls2n.fr/sebastienbourguignon/) (projet ANR MIMOSA) sur l'optimisation parcimonieuse exacte. Formation initiale en recherche opérationnelle (Master, Nantes Université / Université libre de Bruxelles).
