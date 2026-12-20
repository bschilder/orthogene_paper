# orthogene: manuscript and benchmarks

LaTeX source, figures and benchmark code for the paper:

> Brian M. Schilder, Alan E. Murphy, Nathan G. Skene (2026).
> *orthogene: a Bioconductor package to easily map genes within and across hundreds of species.*
> bioRxiv, <https://doi.org/10.64898/2026.01.17.700094>

`orthogene` is an R package that maps genes between identifier systems and between species.

## Links

- **Preprint:** [bioRxiv](https://doi.org/10.64898/2026.01.17.700094)
- **R package:** [Bioconductor](https://bioconductor.org/packages/orthogene)
- **Source code:** [GitHub](https://github.com/neurogenomics/orthogene)
- **Documentation:** [orthogene website](https://neurogenomics.github.io/orthogene/)

The manuscript in this repository may be newer than the preprint.

## Contents

| Path | Content |
|------|---------|
| `main.tex` | Main text |
| `supp.tex` | Supplementary material |
| `bibliography.bib` | References |
| `figures/` | Figures of the main text and supplement |
| [`benchmark/`](benchmark/README.md) | Code and results of the 13 benchmarks |
| `assets/` | LaTeX class and bibliography styles |
| `old_versions/` | Earlier drafts |

## Build the PDFs

```bash
latexmk -pdf supp.tex
latexmk -pdf main.tex
```

## Redraw the benchmark figures

This uses the saved results, so nothing is recomputed. It needs orthogene 1.21.1 or later.

```bash
Rscript benchmark/regenerate_all_plots.R
```

See the [benchmark README](benchmark/README.md) for how to run the benchmarks themselves, the packages they need, and the image credits.

## Licence

[GPL-3](LICENSE), like the `orthogene` package. Third-party files keep their own licences:

- The LaTeX files in `assets/` and `naturemag-doi.bst`. See the header of each file.
- Some species silhouettes from [PhyloPic](https://www.phylopic.org), in `benchmark/data/silhouettes/` and in the figures. See the [image credits](benchmark/README.md#image-credits).
