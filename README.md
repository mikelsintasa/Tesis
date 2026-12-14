# Correlative AFM–TIRF Microscopy for the Study of Biological Macromolecules

[![LaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080.svg)](https://tug.org/xetex/)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-lightgrey.svg)](LICENSE)
[![Institution](https://img.shields.io/badge/UAM%20%7C%20CNB--CSIC-PhD%20Thesis%20(2024)-003366.svg)](#)

LaTeX source code, vector TikZ diagrams, and figure assets for the doctoral dissertation **"Correlative AFM-TIRF microscopy for the study of biological macromolecules"** by **Mikel Marín Baquero**.

| Field | Details |
| --- | --- |
| **Author** | Mikel Marín Baquero |
| **Supervisor** | Prof. Dr. Fernando Moreno Herrero (Department of Macromolecular Structures, CNB-CSIC) |
| **Tutor** | Prof. Dr. Julio Gómez Herrero (Department of Condensed Matter Physics, UAM) |
| **Program** | PhD in Condensed Matter Physics, Nanoscience and Biophysics — Universidad Autónoma de Madrid (UAM) |
| **Defense Date** | May 2024 |
| **Funding** | Ministry of Science (Spain) — FPI Fellowship `PRE2018-083464` |

---

## Compiled PDF

The compiled dissertation PDF (`main.pdf`, 179 pages, ~58 MB) is excluded from Git version history via `.gitignore` and distributed as a release asset under [**GitHub Releases**](../../releases).

---

## Overview & Structure

The dissertation combines custom single-molecule instrumentation engineering with nanoscale structural biology of human DNA double-strand break (DSB) repair:

- **Frontmatter (`frontmatter/`)**: Title page, acknowledgements (Spanish), bilingual abstract (English / Spanish), and table of contents.
- **Part I — Introduction and Objectives**
  - *Chapter 1 (`chapters/01_introduction.tex`)*: Thermodynamic and biophysical motivation for single-molecule methods, comparison of single-molecule force and fluorescence techniques, state of the art in correlative AFM–TIRF, and introduction to eukaryotic DSB repair via Non-Homologous End Joining (NHEJ).
  - *General Objectives (`chapters/01_objectives.tex`)*: Five specific experimental objectives and thesis roadmap.
- **Part II — Development of a Correlative AFM–TIRF Microscope**
  - *Chapter 2 (`chapters/02_tirf_microscope.tex`)*: Design, assembly, Nyquist-compliant tube-lens optimization ($f_{\mathrm{TL}} = 750\text{ mm}$, $226\times$ on EM-CCD), 3D PSF mapping, single quantum dot blinking, and SMLM validation of a custom open-top $100\times / 1.49\text{ NA}$ objective-type TIRF microscope.
  - *Chapter 3 (`chapters/03_afm_integration.tex`)*: Mechanical and electronic integration of an amplitude-modulated AFM with central-aperture nanopositioning (PI P-733.3), decoupled high-bandwidth $Z$-actuation, vibrational noise characterization, hydrated B-form dsDNA imaging on transparent mica–coverslip substrates, chiral nanolithography, and initial AFM–TIRF bead correlation.
  - *Chapter 4 (`chapters/04_correlative_imaging.tex`)*: Validation of $60 \times 50 \times 4\text{ nm}$ rectangular DNA origami nanostructures as dual-modality biomolecular fiducial markers and quantitative analysis of fluorophore photobleaching/quenching factors.
- **Part III — Single-Molecule AFM Study of Human Ku70/80 in NHEJ**
  - *Chapter 5 (`chapters/05_ku70_80_nhej.tex`)*: Evolutionary conservation and AlphaFold modeling of Ku70's acidic N-terminal gating lid, high-resolution AFM of full-length Ku70/80, end-specific dsDNA threading vs. circular DNA and A-form dsRNA, stoichiometric modulation by APLF, and scaffolding by the oncogenic lncRNA NIHCOLE and its conserved SM3 hairpin.
- **Part IV — Conclusions (`chapters/conclusions.tex`)**: Bilingual synthesis of results (English / Spanish) and future perspectives toward simultaneous liquid AFM–DNA-PAINT imaging.
- **Appendix & Backmatter (`backmatter/`)**: Supplementary control interfaces (LabVIEW / Andor SOLIS), recombinant human APLF purification protocol, List of Acronyms (121 entries), List of Publications, Lists of Figures/Tables, and Bibliography (236 references).

---

## Repository Layout

```text
.
├── main.tex                          # Root LaTeX document (XeLaTeX entry point)
├── .latexmkrc                        # latexmk configuration (XeLaTeX + aux_dir=build + makeglossaries)
├── .gitignore                        # Ignores build/, /main.pdf, and TeX/OS temporary files
├── LICENSE                           # CC BY 4.0 license
├── README.md
├── config/
│   ├── preamble.tex                  # Packages, typography (KOMA-Script), siunitx, biblatex, hyperref
│   └── acronyms.tex                  # 121 glossary/acronym definitions
├── frontmatter/
│   ├── titlepage.tex                 # UAM title page and institutional credits
│   ├── acknowledgements.tex          # Acknowledgements (Spanish)
│   └── abstract.tex                  # Bilingual abstract (English & Spanish)
├── chapters/
│   ├── 01_introduction.tex           # Chapter 1: Introduction
│   ├── 01_objectives.tex             # Unnumbered chapter: General Objectives
│   ├── 02_tirf_microscope.tex        # Chapter 2: Open-top objective-type TIRF microscope
│   ├── 03_afm_integration.tex        # Chapter 3: Decoupled-Z AM-AFM integration
│   ├── 04_correlative_imaging.tex    # Chapter 4: Correlative AFM-TIRF with DNA origami fiducials
│   ├── 05_ku70_80_nhej.tex           # Chapter 5: Ku70/80, APLF, and lncRNA NIHCOLE in NHEJ
│   └── conclusions.tex               # Conclusions & Future Perspectives (English & Spanish)
├── backmatter/
│   ├── appendix.tex                  # Appendix A: Control GUIs & recombinant APLF purification
│   └── publications.tex              # List of peer-reviewed publications
├── bibliography/
│   └── references.bib                # BibLaTeX database (236 references)
└── figures/
    ├── frontmatter/                  # Institutional logos (UAM, CNB-CSIC, FPI)
    ├── ch1_introduction/             # Chapter 1 figures
    ├── ch2_tirf/                     # Chapter 2 figures (including tirf_bfp_vec.pdf)
    ├── ch3_afm/                      # Chapter 3 figures
    ├── ch4_correlation/              # Chapter 4 figures (including ori_design_vec.pdf)
    ├── ch5_nhej/                     # Chapter 5 figures
    ├── appendix/                     # Appendix A figures
    └── tikz/                         # Standalone TikZ vector sources (tirf_bfp_vec.tex, ori_design_vec.tex)
```

---

## Building from Source

### Requirements

- **TeX distribution**: TeX Live (2023+) or MiKTeX with:
  - `xelatex`
  - `biber`
  - `makeglossaries` (and `makeindex` / Perl)
  - `latexmk` (optional, for one-command builds)
- **Key LaTeX packages**: `scrbook` (KOMA-Script), `polyglossia` (English + Spanish), `microtype`, `siunitx`, `mhchem`, `biblatex`, `glossaries`, `floatrow`, `caption`, `placeins`, `booktabs`, `tabularx`, `adjustbox`, `hyperref`, `tikz` (for standalone figures).

### Option A: Using `latexmk` (recommended)

The included `.latexmkrc` automatically uses `xelatex`, stores all intermediate files in `build/`, invokes `makeindex` for acronyms, and outputs `main.pdf` in the repository root:

```bash
latexmk main.tex
```

### Option B: Manual 5-step build

Create `build/` first if it does not exist (`mkdir -p build` on Linux/macOS or `mkdir build` on Windows).

**MiKTeX (Windows):**

```powershell
mkdir build -Force | Out-Null
xelatex -interaction=nonstopmode -aux-directory=build main.tex
biber --input-directory=build --output-directory=build main
makeglossaries -d build main
xelatex -interaction=nonstopmode -aux-directory=build main.tex
xelatex -interaction=nonstopmode -aux-directory=build main.tex
```

**TeX Live (Linux / macOS):**

```bash
mkdir -p build
xelatex -interaction=nonstopmode -output-directory=build main.tex
biber --input-directory=build --output-directory=build main
makeglossaries -d build main
xelatex -interaction=nonstopmode -output-directory=build main.tex
xelatex -interaction=nonstopmode -output-directory=build main.tex
mv build/main.pdf ./main.pdf
```

### Rebuilding Standalone TikZ Figures

Vector schematics in `figures/tikz/` are already pre-compiled into `figures/ch2_tirf/tirf_bfp_vec.pdf` and `figures/ch4_correlation/ori_design_vec.pdf`. To regenerate either figure after editing its `.tex` source:

```bash
xelatex -interaction=nonstopmode -output-directory=build figures/tikz/tirf_bfp_vec.tex
cp build/tirf_bfp_vec.pdf figures/ch2_tirf/tirf_bfp_vec.pdf

xelatex -interaction=nonstopmode -output-directory=build figures/tikz/ori_design_vec.tex
cp build/ori_design_vec.pdf figures/ch4_correlation/ori_design_vec.pdf
```

---

## Associated Publications

Scientific results from this thesis contributed to the following peer-reviewed articles:

1. **Marin-Gonzalez, A.**, Aicart-Ramos, C., **Marin-Baquero, M.**, Martín-González, A., Suomalainen, M., Kannan, A., Vilhena, J. G., Greber, U. F., Moreno-Herrero, F., & Pérez, R. (2020). Double-stranded RNA bending by AU-tract sequences. *Nucleic Acids Research*, 48(22), 12917–12928. https://doi.org/10.1093/nar/gkaa1128
2. Unfried, J. P., **Marín-Baquero, M.**, Rivera-Calzada, Á., Razquin, N., Martín-Cuevas, E. M., de Bragança, S., Aicart-Ramos, C., McCoy, C., Prats-Mari, L., Arribas-Bosacoma, R., Lee, L., Caruso, S., Zucman-Rossi, J., Sangro, B., Williams, G., Moreno-Herrero, F., Llorca, Ó., Lees-Miller, S. P., & Fortes, P. (2021). Long noncoding RNA NIHCOLE promotes ligation efficiency of DNA double-strand breaks in hepatocellular carcinoma. *Cancer Research*, 81(19), 4910–4925. https://doi.org/10.1158/0008-5472.CAN-21-0463
3. De Bragança, S., Aicart-Ramos, C., Arribas-Bosacoma, R., Rivera-Calzada, Á., Unfried, J. P., Prats-Mari, L., **Marin-Baquero, M.**, Fortes, P., Llorca, Ó., & Moreno-Herrero, F. (2023). APLF and long non-coding RNA NIHCOLE promote stable DNA synapsis in non-homologous end joining. *Cell Reports*, 42(1), 111917. https://doi.org/10.1016/j.celrep.2022.111917

---

## Citation

If you use results, optical designs, or figures from this thesis, please cite:

```bibtex
@phdthesis{marinbaquero2024correlative,
  author  = {Mar{\'i}n Baquero, Mikel},
  title   = {Correlative AFM-TIRF microscopy for the study of biological macromolecules},
  school  = {Universidad Aut{\'o}noma de Madrid},
  year    = {2024},
  month   = may,
  note    = {Performed at Centro Nacional de Biotecnolog{\'i}a (CNB-CSIC)}
}
```

---

## License

This dissertation and its original figures/diagrams are licensed under the **Creative Commons Attribution 4.0 International (CC BY 4.0)** license — see [LICENSE](LICENSE) for full details.
