## Redraw every benchmark figure from the saved results in data/.
## Nothing is recomputed and no server is queried.
##
## Usage, from the package root:
##   Rscript benchmark/regenerate_all_plots.R          # all figures
##   Rscript benchmark/regenerate_all_plots.R 04 08    # selected benchmarks
##
## Chunks run in one R process at a time, so memory is released in between.

plots <- list(
    "01_coverage_runtime.Rmd" = c("setup", "plot"),
    "02_multi_method_consensus.Rmd" = c("plot", "plot_euler"),
    "03_enrichment_casestudy.Rmd" = "plot",
    "04_msigdb_native.Rmd" = "plot",
    "05_gsea_roundtrip.Rmd" = "plot",
    "06_pathway_recovery.Rmd" = "plot",
    "07_go_multispecies.Rmd" = c("plot_setup", "plot_multispecies",
                                 "plot_grid", "fig1_divergence"),
    "08_qfo_species.Rmd" = c("helpers", "plot"),
    "09_method_summary.Rmd" = c("summary", "plot"),
    "10_biomart_comparison.Rmd" = c("functions", "plot"),
    "13_conflicting_assignments.Rmd" = "plot",
    "14_homology_relationships.Rmd" = "plot"
)

## Code of the named chunks of an Rmd
get_chunks <- function(file, chunks) {
    lines <- readLines(file)
    start <- grep("^```\\{r", lines)
    end <- vapply(start, function(i) i + which(lines[-seq_len(i)] == "```")[1],
                  numeric(1))
    labels <- sub("^```\\{r *([^,} ]*).*", "\\1", lines[start])
    i <- match(chunks, labels)
    if (anyNA(i)) stop("Chunk not found in ", file, ": ",
                       paste(chunks[is.na(i)], collapse = ", "))
    unlist(lapply(i, function(k) lines[seq(start[k] + 1, end[k] - 1)]))
}

if (dir.exists("benchmark")) setwd("benchmark")
selected <- commandArgs(trailingOnly = TRUE)
if (length(selected) > 0) plots <- plots[substr(names(plots), 1, 2) %in% selected]
rscript <- file.path(R.home("bin"), "Rscript")
failed <- character()
for (file in names(plots)) {
    message("== ", file)
    script <- tempfile(fileext = ".R")
    writeLines(get_chunks(file, plots[[file]]), script)
    if (system2(rscript, script) != 0) failed <- c(failed, file)
}
if (length(selected) == 0 || "09" %in% selected) {
    message("== regenerate_fig1.R")
    if (system2(rscript, "regenerate_fig1.R") != 0) failed <- c(failed, "regenerate_fig1.R")
}
if (length(failed) > 0) stop("Failed: ", paste(failed, collapse = ", "))
message("All figures redrawn.")
