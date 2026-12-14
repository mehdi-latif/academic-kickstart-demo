---
title: "NIST PARSER"
summary: "A Bash script that queries the NIST XCOM database and writes photon cross sections for a chosen element and energy range to a text table, as used by the 3γ Monte Carlo simulators."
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

**NIST PARSER** automates the retrieval of photon interaction cross sections from the [NIST XCOM](https://physics.nist.gov/PhysRefData/Xcom/html/xcom1.html) database, which is otherwise queried by hand through a web form.

* **Input:** atomic number (1–100), and optionally an energy range and step in keV, and output in barn instead of cm²/g.
* **Output:** a text table with one line per energy: coherent (Rayleigh) and incoherent (Compton) scattering, photoelectric absorption, pair production in the nuclear and electron fields, and total attenuation with and without coherent scattering.
* Used to produce the xenon (Z = 54) cross sections for [POLLUX](/en/software/pollux/) and [ORION](/en/software/orionconverter/).
