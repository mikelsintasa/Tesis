# Correlative AFM–TIRF Microscopy for the Study of Biological Macromolecules

LaTeX source for the doctoral dissertation **"Correlative AFM-TIRF microscopy for the study of biological macromolecules"** by **Mikel Marín Baquero** ([ORCID](https://orcid.org/0000-0003-3161-1122)).

> **Note — Post-defense revised edition**
> This repository hosts an edited post-defense LaTeX edition (editorial cleanup, expanded glossary of acronyms, and redrawn schematics; all experimental data and quantitative results remain unchanged).
> The **official version of record** defended on **September 17, 2024** is archived in Biblos-e Archivo, the institutional repository of the Universidad Autónoma de Madrid:
> [`http://hdl.handle.net/10486/716296`](http://hdl.handle.net/10486/716296) ([UAM record](https://repositorio.uam.es/entities/publication/86255d60-262f-483c-a991-83285dc8a24d)).

The compiled PDF (`main.pdf`) of this revised edition is excluded from Git tracking and provided under [Releases](../../releases).

## Thesis Metadata

- **Author:** Mikel Marín Baquero ([0000-0003-3161-1122](https://orcid.org/0000-0003-3161-1122))
- **Supervisor:** Fernando Moreno Herrero (CNB-CSIC)
- **Tutor:** Julio Gómez Herrero (UAM)
- **Program:** PhD in Condensed Matter Physics, Nanoscience and Biophysics, Universidad Autónoma de Madrid
- **Defense date:** September 17, 2024
- **Funding:** FPI Fellowship `PRE2018-083464` (Ministry of Science, Spain)

## Repository Layout

- `main.tex` — Root LaTeX document (`XeLaTeX` entry point).
- `config/` — Preamble (`preamble.tex`) and acronym definitions (`acronyms.tex`).
- `frontmatter/` — Title page and bilingual abstract (English / Spanish).
- `chapters/` — Introduction, General Objectives, Chapters 2–5, and Conclusions.
- `backmatter/` — Appendix A (control GUIs and APLF purification protocol) and List of Publications.
- `bibliography/` — BibLaTeX database (`references.bib`).
- `figures/` — Figures grouped by chapter, plus vector diagram sources in `figures/tikz/`.

## Building from Source

Requires a recent TeX distribution (MiKTeX or TeX Live) with `xelatex`, `biber`, and `makeglossaries`.

With `latexmk` (recommended):

```bash
latexmk main.tex
```

Manual build (MiKTeX on Windows):

```powershell
mkdir build -Force | Out-Null
xelatex -interaction=nonstopmode -aux-directory=build main.tex
biber --input-directory=build --output-directory=build main
makeglossaries -d build main
xelatex -interaction=nonstopmode -aux-directory=build main.tex
xelatex -interaction=nonstopmode -aux-directory=build main.tex
```

On TeX Live (Linux/macOS), use `-output-directory=build` instead of `-aux-directory=build` and move `build/main.pdf` to the root directory.

## Associated Publications

1. Marin-Gonzalez, A., Aicart-Ramos, C., **Marin-Baquero, M.**, Martín-González, A., Suomalainen, M., Kannan, A., Vilhena, J. G., Greber, U. F., Moreno-Herrero, F., & Pérez, R. (2020). Double-stranded RNA bending by AU-tract sequences. *Nucleic Acids Research*, 48(22), 12917–12928. https://doi.org/10.1093/nar/gkaa1128
2. Unfried, J. P., **Marín-Baquero, M.**, Rivera-Calzada, Á., Razquin, N., Martín-Cuevas, E. M., de Bragança, S., Aicart-Ramos, C., McCoy, C., Prats-Mari, L., Arribas-Bosacoma, R., Lee, L., Caruso, S., Zucman-Rossi, J., Sangro, B., Williams, G., Moreno-Herrero, F., Llorca, Ó., Lees-Miller, S. P., & Fortes, P. (2021). Long noncoding RNA NIHCOLE promotes ligation efficiency of DNA double-strand breaks in hepatocellular carcinoma. *Cancer Research*, 81(19), 4910–4925. https://doi.org/10.1158/0008-5472.CAN-21-0463
3. De Bragança, S., Aicart-Ramos, C., Arribas-Bosacoma, R., Rivera-Calzada, Á., Unfried, J. P., Prats-Mari, L., **Marin-Baquero, M.**, Fortes, P., Llorca, Ó., & Moreno-Herrero, F. (2023). APLF and long non-coding RNA NIHCOLE promote stable DNA synapsis in non-homologous end joining. *Cell Reports*, 42(1), 111917. https://doi.org/10.1016/j.celrep.2022.111917

## Citation

For academic citations, please reference the official version of record archived at Universidad Autónoma de Madrid:

```bibtex
@phdthesis{marinbaquero2024correlative,
  author  = {Marin-Baquero, Mikel},
  title   = {Correlative AFM-TIRF microscopy for the study of biological macromolecules},
  school  = {Universidad Aut{\'o}noma de Madrid},
  year    = {2024},
  month   = sep,
  url     = {http://hdl.handle.net/10486/716296}
}
```

## License

Consistent with the institutional deposit in Biblos-e Archivo, the thesis text and original author figures are distributed under the **Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)** license — see [LICENSE](LICENSE). Institutional logos and figures adapted or reproduced from previously published articles remain subject to their respective rights and licenses.
