source("R/setup.R", chdir = TRUE)
analysis <- readRDS(analysis_file)
ink <- "#2b2b2b"
muted <- "#8a8984"
accent <- "#c2410c"
theme <- ggplot2::theme_minimal(base_size = 9) + ggplot2::theme(
  panel.grid.minor = ggplot2::element_blank(), panel.grid.major.x = ggplot2::element_blank(),
  legend.position = "none", plot.title = ggplot2::element_text(colour = ink, size = 9, face = "bold"),
  axis.text = ggplot2::element_text(colour = muted), axis.title = ggplot2::element_text(colour = muted)
)
save_pdf <- function(name, height, draw) {
  grDevices::pdf(file.path("figs", paste0(name, ".pdf")), width = 7.5, height = height, useDingbats = FALSE)
  draw()
  invisible(grDevices::dev.off())
}

# Four views of the interviewers: how many interviews each recorded, how often each recorded a single answer
# pattern against how often respondents in the same districts give it, how each interviewer's interviews split
# between the two versions of the questionnaire, and how often each recorded the 4-0-0-4 block and its
# endorsed counterpart.
screen <- analysis$screen
suspect_label <- paste("Interviewers", suspect_list)
colours <- stats::setNames(c("#c9c8c3", muted, accent), c("Not flagged", "Other flagged", suspect_label))
screen$group <- ifelse(screen$flagged, "Other flagged", "Not flagged")
screen$group[screen$suspect] <- suspect_label
screen$group <- factor(screen$group, names(colours))
screen$rank <- rank(screen$interviews, ties.method = "first")
screen$versions <- screen$control + screen$endorsed
screen$control_share <- screen$control / screen$versions
screen$side <- ifelse(screen$interviewer == 7L, 1.6, -0.4)
funnel <- data.frame(n = seq(5, max(screen$versions), by = 1))
overall <- sum(screen$control) / sum(screen$versions)
funnel$lower <- stats::qbinom(0.025, funnel$n, overall) / funnel$n
funnel$upper <- stats::qbinom(0.975, funnel$n, overall) / funnel$n

panel <- function(mapping, title, x, y, under = NULL) {
  ggplot2::ggplot(screen, mapping) +
    under +
    ggplot2::geom_point(ggplot2::aes(colour = group), size = 1.6) +
    ggplot2::geom_text(
      data = screen[screen$suspect, ], ggplot2::aes(label = interviewer, hjust = side), colour = accent,
      size = 2.6, vjust = 0.4
    ) +
    ggplot2::scale_colour_manual(values = colours) +
    ggplot2::labs(title = title, x = x, y = y) +
    theme
}
panels <- list(
  panel(
    ggplot2::aes(rank, interviews), "A. Interviews per interviewer",
    "Interviewers, ordered by interviews", "Interviews"
  ),
  panel(
    ggplot2::aes(100 * expected, 100 * share), "B. Most repeated answer pattern",
    "Expected from same districts (% of interviews)", "Recorded (% of interviews)",
    under = ggplot2::geom_abline(slope = 1, intercept = 0, colour = muted, linewidth = 0.3, linetype = "dashed")
  ) + ggplot2::coord_cartesian(xlim = c(0, 70), ylim = c(0, 70)),
  panel(
    ggplot2::aes(versions, 100 * control_share), "C. Interviews without endorsements",
    "Interviews in either version", "Share without (%)",
    under = ggplot2::geom_ribbon(
      data = funnel, ggplot2::aes(n, ymin = 100 * lower, ymax = 100 * upper), inherit.aes = FALSE, fill = "#ecebe7"
    )
  ),
  panel(
    ggplot2::aes(100 * block_control, 100 * block_endorsed), "D. The 4-0-0-4 block",
    "Without endorsements: 4-0-0-4 (%)", "With endorsements: 4-1-0-4 (%)"
  ) + ggplot2::coord_cartesian(xlim = c(0, 100), ylim = c(0, 100))
)
draw_panels <- function() {
  grid::grid.newpage()
  grid::pushViewport(grid::viewport(layout = grid::grid.layout(2, 2)))
  for (index in seq_along(panels)) {
    print(panels[[index]], vp = grid::viewport(layout.pos.row = (index + 1) %/% 2, layout.pos.col = 2 - index %% 2))
  }
}
save_pdf("interviewers", 6.2, draw_panels)
# A raster copy for the README; the manuscript uses the PDF.
grDevices::png("figs/interviewers.png", width = 7.5, height = 6.2, units = "in", res = 150)
draw_panels()
invisible(grDevices::dev.off())

# Each interviewer's distance between the answer patterns of the two versions, against the middle 95% of
# distances from reshuffled version labels. Each interviewer is centered on their own median reshuffled share,
# because small interviewers have high shares by chance and would otherwise dominate the picture.
switch <- analysis$switch
switch$excess <- 100 * (switch$distance - switch$middle)
switch$order <- rank(switch$excess, ties.method = "first")
suspects <- switch[switch$suspect, ]
save_pdf("arm_switch", 3, function() {
  print(
    ggplot2::ggplot(switch, ggplot2::aes(order)) +
      ggplot2::geom_hline(yintercept = 0, colour = muted, linewidth = 0.3) +
      ggplot2::geom_linerange(
        ggplot2::aes(ymin = 100 * (lower - middle), ymax = 100 * (upper - middle)),
        colour = "#d6d5d0", linewidth = 1.6
      ) +
      ggplot2::geom_point(ggplot2::aes(y = excess, colour = suspect), size = 1.5) +
      ggplot2::annotate("text",
        x = min(suspects$order) - 1, y = mean(suspects$excess), label = suspect_label, hjust = 1, colour = accent,
        size = 2.8
      ) +
      ggplot2::scale_colour_manual(values = c(`FALSE` = "#4a4a48", `TRUE` = accent)) +
      ggplot2::labs(
        x = "Interviewers, ordered by observed minus median reshuffled share",
        y = "Observed minus median\nreshuffled share (points)"
      ) +
      theme
  )
})
