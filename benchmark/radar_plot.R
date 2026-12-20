## Radar chart of data/backend_summary.csv, used by Fig. 1f (regenerate_fig1.R)
## and the supplementary summary figure (09_method_summary.Rmd).
## The axis is the real 0-100% scale. It is not stretched per metric, so small
## differences between backends look small.

method_cols <- c(babelgene = "#87CEEB", gprofiler = "#F5A623",
                 homologene = "#4A3B8F")

plot_radar <- function(summary_tab, title = "Backend performance across benchmarks") {
    d <- data.table::copy(summary_tab)
    metrics <- unique(d$metric)
    angle_of <- function(m) pi / 2 - (match(m, metrics) - 1) * 2 * pi / length(metrics)
    d[, `:=`(x = value / 100 * cos(angle_of(metric)),
             y = value / 100 * sin(angle_of(metric)))]
    closed <- d[, rbind(.SD, .SD[1]), by = backend]
    levels <- c(25, 50, 75, 100)
    theta <- seq(0, 2 * pi, length.out = 200)
    rings <- data.table::rbindlist(lapply(levels / 100, function(r)
        data.table::data.table(r = r, x = r * cos(theta), y = r * sin(theta))))
    spokes <- data.table::data.table(metric = metrics, a = angle_of(metrics))
    ## Text grows away from the circle
    spokes[, hjust := data.table::fcase(cos(a) > 0.1, 0, cos(a) < -0.1, 1,
                                        default = 0.5)]
    ## Ring labels sit between the first two spokes
    a_lab <- pi / 2 - pi / length(metrics)
    ring_labels <- data.table::data.table(
        x = levels / 100 * cos(a_lab), y = levels / 100 * sin(a_lab),
        label = paste0(levels, "%"))
    ggplot() +
        geom_path(data = rings, aes(x, y, group = r), colour = "grey82",
                  linewidth = 0.35) +
        geom_segment(data = spokes, aes(x = 0, y = 0, xend = cos(a), yend = sin(a)),
                     colour = "grey82", linewidth = 0.35) +
        geom_path(data = closed, aes(x, y, colour = backend, linetype = backend),
                  linewidth = 1) +
        geom_point(data = d, aes(x, y, colour = backend, shape = backend), size = 2.4) +
        geom_label(data = ring_labels, aes(x, y, label = label), size = 3,
                   colour = "grey45", fill = "white", linewidth = 0,
                   label.padding = unit(0.08, "lines")) +
        geom_text(data = spokes, aes(1.07 * cos(a), 1.14 * sin(a), hjust = hjust,
                                     label = sub(" \\(", "\n(", metric)),
                  size = 3.8, lineheight = 0.9, colour = "grey20") +
        scale_colour_manual(values = method_cols, name = NULL) +
        scale_linetype_manual(values = c(babelgene = "solid", gprofiler = "longdash",
                                         homologene = "dotted"), name = NULL) +
        scale_shape_manual(values = c(babelgene = 15, gprofiler = 16,
                                      homologene = 17), name = NULL) +
        coord_fixed(xlim = c(-1.75, 1.75), ylim = c(-1.22, 1.22), clip = "off") +
        labs(title = title) +
        theme_void(base_size = 13) +
        theme(legend.position = "bottom", legend.key.width = unit(2.2, "lines"),
              legend.text = element_text(size = 12),
              plot.title = element_text(hjust = 0.5, size = 14))
}
