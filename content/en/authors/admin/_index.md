---
# Display name
title: Mehdi LATIF

# Username (this should match the folder name)
authors:
- admin
# Is this the primary user of the site?
superuser: true
# Role/position
role: "PhD in Signal Processing · Statistical reconstruction, inverse problems and optimization"
job: "PhD in Signal Processing"

# Organizations/Affiliations
organizations:
  # - name: SiMS - LS2N
  #   url: "https://www.ls2n.fr/equipe/sims/"
  # - name: Nuclear Oncology - CRCI2NA
  #   url: "https://crci2na.univ-nantes.fr/en/research/team-2"

# Short bio (displayed in user profile at end of posts)
bio: "" # PhD in Signal Processing working on inverse problems, tomographic reconstruction, optimization and statistical modelling.

interests:
  - Inverse problems
  - Statistical reconstruction
  - Tomographic imaging
  - Monte Carlo simulations
  - Optimization
  - Computational imaging

education:
  courses:
    - course: "PhD in Signal, Image and Vision"
      institution: "École Centrale de Nantes"
      year: 2026
    - course: "MSc in Computer Science - Optimization and Operations Research"
      institution: "Nantes Université / Université libre de Bruxelles"
      year: 2020
    - course: "BSc in Computer Science, Mathematics track"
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
#   link: "mailto:mehdi.latif@ls2n.fr?cc=mehdi.latif@ls2n.fr"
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

I develop **statistical and combinatorial methods for ill-posed inverse problems** in which the data are heterogeneous, incomplete or low-count, and I turn them into working research code. I have applied them to **hybrid PET/Compton tomography** (PhD) and to **sparse spectral unmixing**.

**I am looking for a postdoctoral position** in inverse problems, computational imaging, statistical reconstruction or optimization, in France or abroad. See my [CV](/files/cv_mlatif_en.pdf) or [get in touch](/en/contact/).

{{< figure src="/img/principle_3gamma.png" width="300" caption="Three-photon (3γ) imaging: the PET line of response (blue) and the Compton cone of the third photon (red) intersect near the emission point. Figure from my PhD thesis." >}}

#### Main contributions

* **Multi-class list-mode reconstruction.** A list-mode maximum-likelihood EM framework that reconstructs a *single* activity image from *all* classes of detected events (PET coincidences, single Compton events, complete and partial three-photon events). Earlier methods for such systems used only fully detected events or combined classes suboptimally. Implemented in the [CASToR](https://castor-project.org/) reconstruction platform. ([Fully3D 2023](/en/publication/23_F3D/), [PhD thesis](/en/publication/26_PHD/))
* **Information analysis.** Closed-form multi-class Fisher information matrix with Monte Carlo estimators. It shows how much each event class contributes to the image and gives Cramér–Rao bounds.
* **Fast Compton projector.** An analytical approximation of the Compton projection operator based on voxel deformation, plus an analytical screening algorithm that discards non-contributing voxels. The screening alone accelerated projector evaluation by 2.1× to 3.8× in preliminary tests.
* **Exact sparse optimization.** A branch-and-bound algorithm that solves ℓ0-constrained spectral unmixing *exactly* under nonnegativity and sum-to-one constraints, released as an open-source C++ solver [packaged on conda-forge](https://anaconda.org/conda-forge/mimosa). ([EUSIPCO 2025](/en/publication/25_EUSIPCO/))
* **Simulation and tooling.** Monte Carlo simulators for three-photon imaging ([POLLUX](/en/software/pollux/), [ORION](/en/software/orionconverter/)) and NEMA NU 4 phantom generation. See [Software](/en/software/).

#### Background

* **PhD (2021–2026):** [LS2N](https://www.ls2n.fr/equipe/sims/) and [CRCI$^{\text{2}}$NA](https://crci2na.univ-nantes.fr/en/research/team-2/), École Centrale de Nantes, supervised by [Jérôme Idier](https://pagespersowp.ls2n.fr/jeromeidier/en/jerome-idier-3/), [Simon Stute](https://scholar.google.com/citations?user=-OXk9BcAAAAJ&hl) and [Thomas Carlier](https://scholar.google.fr/citations?user=XbbDY1cAAAAJ&hl). Thesis on tomographic reconstruction for the XEMIS2 liquid-xenon PET/Compton camera, defended on 4 March 2026.
* **Before the PhD:** research engineer at [LS2N](https://www.ls2n.fr/equipe/sims/) with [Sébastien Bourguignon](https://pagespersowp.ls2n.fr/sebastienbourguignon/) (ANR MIMOSA project) on exact sparse optimization. Earlier training in operations research (MSc, Nantes Université / Université libre de Bruxelles).
