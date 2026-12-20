# orthogene benchmarks

Code and results behind the benchmarks in the orthogene paper. Each Rmd computes
its results, saves them in `data/`, and draws its figures from the saved files.
Figures are saved in `../figures/`, so they go straight into the paper.

Last full run: 2026-12-19, with g:Profiler `e114_eg62_p19_9dc92ac8`
(Ensembl 114), babelgene 22.9, homologene 1.4.68.19.3.27, MSigDB 2026.1,
`org.*.eg.db` 3.22.0 and biomaRt 2.66.1 (Ensembl 116 and 114). The code needs
orthogene 1.21.1 or later, because earlier versions have bugs that change the
results (see the [release notes](https://github.com/neurogenomics/orthogene/blob/main/NEWS.md)).

## How to read the results

- All backends get the same input genes. Genes, gene sets and datasets that
  cannot be mapped count as failures. They are never dropped.
- **Most of these tests measure agreement, not accuracy.** Many gene annotations
  are themselves inferred by homology. This includes all mouse Reactome pathways
  in MSigDB (projected from human) and all chimp and macaque GO annotations.
  Benchmarks 04 and 07 are therefore repeated with experimental evidence only.
- 08 uses the mammals of the Quest for Orthologs (QfO) species set, but no QfO
  reference orthologs. It is not a gold-standard comparison.

## Benchmarks

| File | Question | Figures |
|------|----------|---------|
| `01_coverage_runtime.Rmd` | How many genes does each backend list and convert to human, and how long does it take? Human and 20 other species | `bench_barplot.pdf` |
| `02_multi_method_consensus.Rmd` | For how many genes do the backends return the same human homolog(s)? 20 species, all HomoloGene genes | `multi_method_consensus.pdf`, `multi_method_conflicts.pdf`, `multi_method_venn.pdf`, counts for Fig. 1e |
| `03_enrichment_casestudy.Rmd` | Do backend and non-1:1 strategy change GO:BP enrichment of 500 mouse microglia marker genes (`exp_mouse`)? | `fig_enrichment_casestudy.pdf` |
| `04_msigdb_native.Rmd` | How similar are converted human gene sets to the mouse gene sets of the same name? 1,291 Reactome pathways, 7,138 GO:BP terms, and 4,490 GO:BP terms with experimental evidence only | `fig_msigdb_native.pdf` |
| `05_gsea_roundtrip.Rmd` | How do enrichment results of 42 human disease datasets change after human -> mouse -> human conversion? | `fig_roundtrip.pdf` |
| `06_pathway_recovery.Rmd` | Is a converted Reactome pathway still closest to its counterpart? 1,291 pathways, human to mouse and mouse to human | `fig_pathway_recovery.pdf` |
| `07_go_multispecies.Rmd` | The same for GO terms (BP, MF, CC) in all 56 directed pairs of 8 species | `fig_go_multispecies.pdf`, `fig_go_species_grid.pdf`, `fig_go_species_grid_bar.pdf`, `fig_divergence.pdf` |
| `08_qfo_species.Rmd` | How much do the mappings of the backends overlap in 6 mammals? | `fig_qfo_benchmark.pdf` |
| `09_method_summary.Rmd` | Summary of 8 measures per backend (Fig. 1f) | `fig_method_summary.pdf` |
| `10_biomart_comparison.Rmd` | What does orthogene add to biomaRt, and where is biomaRt as good or better? | `fig_biomart_comparison.pdf` |
| `11_go_nonhuman_pairs.Rmd` | The subset of 07 between non-human species | - |
| `12_within_species_nomenclature.Rmd` | How much is lost by identifier conversion alone, within human? | - |
| `13_conflicting_assignments.Rmd` | For how many genes do the backends return different homologs, and how much does this change GO:BP enrichment? 42 human disease datasets converted to 5 species | `fig_conflict_effects.pdf` |
| `14_homology_relationships.Rmd` | How do the 8 measures of Fig. 1f change when 1:many, many:1 or many:many homologs are kept, and how reliable is each type alone? | `fig_relationships.pdf` |

## Scripts

| File | Description |
|------|-------------|
| `regenerate_all_plots.R` | Redraws all figures from `data/`, without recomputing anything. Accepts benchmark numbers, e.g. `Rscript benchmark/regenerate_all_plots.R 04 08` |
| `regenerate_fig1.R` | Redraws `fig1_benchmark_panel.pdf` (Fig. 1e,f) from `fig1_venn_counts.csv` and `backend_summary.csv` |
| `load_orthogene.R` | Loads the installed package, or the source code in the folder given by the environment variable `ORTHOGENE_PATH` |
| `radar_plot.R` | Radar chart function and backend colours, used for Fig. 1f and by 09 |

## Data files

| File (`data/`) | Written by | Content |
|------|--------|---------|
| `../bench_res_example.csv` | 01 | Genes and run time per species, backend and function |
| `bench_coverage_*.csv` | 01 | Repeated timings, same-input comparison, first-use timings, missing chromosomes, `plot_orthotree()` percentages |
| `bench_multi_method.csv.gz` | 02 | Per species: genes mapped, genes mapped by two or more backends, and genes with identical homologs |
| `bench_consensus_extras.csv` | 02, 08 | Numbers quoted in the text, e.g. pooled agreement and types of conflict |
| `fig1_venn_counts.csv` | 02 | Regions of the Venn diagram in Fig. 1e |
| `bench_enrichment_terms.csv.gz`, `bench_enrichment_full.csv.gz` | 03 | Significant GO:BP terms, and all tested terms, per backend and strategy |
| `bench_msigdb_native_full.csv.gz` | 04 | F1, Jaccard, precision and recall per gene set, backend and strategy |
| `bench_msigdb_native_experimental.csv.gz` | 04 | The same for GO:BP terms with experimental evidence only |
| `bench_gsea_roundtrip.csv.gz` | 05 | KEGG results and genes retained per dataset, backend and strategy |
| `bench_pathway_recovery.csv.gz` | 06 | Rank of the correct pathway per backend, strategy and direction |
| `bench_go_allpairs_full.csv.gz` | 07 | Rank of the correct term for 56 species pairs (553,028 conversions) |
| `bench_go_multispecies.csv.gz`, `bench_go_allpairs_new.csv.gz` | 07 | Subsets of the file above: human to each species, and the other pairs |
| `bench_go_experimental.csv.gz` | 07 | The same analysis with experimental evidence only, and the control with equally sparse annotations |
| `bench_go_recovery_matched.csv` | 07 | Recovery per backend and divergence time on matched species pairs, with confidence intervals |
| `bench_go_evidence.csv` | 04, 07 | Share of GO annotations per type of evidence and species |
| `bench_go_names_vs_ids.csv` | 07 | Recovery when converted genes are compared by name and by gene ID |
| `bench_go_nonhuman_pairs.csv.gz` | 11 | Subset of `bench_go_allpairs_full.csv.gz` |
| `bench_go_within_species.csv.gz` | 12 | Rank of the correct term after identifier conversion |
| `bench_qfo_pairwise.csv.gz`, `bench_qfo_support.csv.gz` | 08 | Jaccard similarity between backends, and share of pairs confirmed by another backend |
| `bench_sensitivity.csv` | 03-07, 12 | Effect of settings: updated HomoloGene table, babelgene `min_support`, letter-case control |
| `bench_biomart_*.csv.gz` | 10 | Coverage, overlap, supporting databases, gene set match, run time and query log |
| `bench_conflict_*` | 13 | Input gene lists, genes with conflicting homologs, agreement of enriched terms, and the effect of removing genes |
| `backend_summary.csv` | 09 | The 8 measures in Fig. 1f |
| `bench_relationships.csv` | 14 | The 8 measures with each non-1:1 strategy, and scores for each type of relationship alone |
| `silhouettes/` | - | Species silhouettes used in the figures of 07 |

## Running

Computation chunks have `eval=FALSE`, because they query g:Profiler and Ensembl
and can take several minutes. Open an Rmd and run its chunks in order, from
this folder. Run 02, 04-08 before 09, 09 before `regenerate_fig1.R`, and 04-09 before 14.

**Run one benchmark at a time.** Several of them need 3-6 GB of memory, so
running them in parallel can exhaust the memory of a laptop.

## Dependencies

Beyond orthogene's own dependencies:

- **Mapping**: `biomaRt`, `gprofiler2`, `babelgene`, `homologene`
- **Gene sets and annotations**: `msigdbr`, `GO.db`, `org.Hs.eg.db`,
  `org.Pt.eg.db`, `org.Mmu.eg.db`, `org.Mm.eg.db`, `org.Rn.eg.db`,
  `org.Dr.eg.db`, `org.Dm.eg.db`, `org.Ce.eg.db`
- **Disease datasets**: `GSEABenchmarkeR` (with `KEGGdzPathwaysGEO` and
  `KEGGandMetacoreDzPathwaysGEO`)
- **Figures**: `patchwork`, `ggpubr`, `ggforce`, `ggtext`, `eulerr`, `magick`,
  `rphylopic`
- **Other**: `data.table`, `R.utils` (to read the compressed files), `Matrix`,
  `callr`, `httr`, `devtools`

## Image credits

The species silhouettes are from [PhyloPic](https://www.phylopic.org) and in the
public domain, except for those below. `data/bench_coverage_orthotree.csv` lists
the source, author and licence of each image in `orthotree.pdf`.

| Image | Author | Licence |
|-------|--------|---------|
| `data/silhouettes/chimp.png` | [Kai R. Caspar](https://www.phylopic.org/images/34f93016-ee49-428c-8504-c7c4739232bc) | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) |
| `data/silhouettes/mouse.png` | [David Liao](https://www.phylopic.org/images/0f6af3d8-49d2-4d75-8edf-08598387afde) | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) |
| Horse, cow, pig, opossum, chicken and frog in `orthotree.pdf` | See `data/bench_coverage_orthotree.csv` | CC BY, CC BY-SA or CC BY-NC-SA |
