source("R/setup.R", chdir = TRUE)
analysis <- readRDS(analysis_file)

without <- paste("Without", suspect_list)

summaries <- analysis$summaries
changes <- c("midpoint", "above", "below")
estimates <- cbind(
  c("All interviews", without, "Without flagged", paste0(without, ", duplicating")),
  count(summaries$respondents), summaries$interviewers, in_math(summaries$ate),
  sapply(changes, function(name) points(summaries[[name]]))
)
uncertainty <- cbind(
  "", "", "", paste0("(", fmt(summaries$se_interviewer, "scale"), ")"),
  sapply(changes, function(name) named_interval(summaries, name))
)
# Estimates and their uncertainty on separate lines keep the table at the body font size.
rows <- do.call(rbind, lapply(seq_len(nrow(estimates)), function(index) {
  rbind(estimates[index, ], uncertainty[index, ])
}))
write_table(
  "interviewer_samples", c(
    "Sample", "Respondents", "Interviewers", "Average effect", "Midpoint (pp)", "One above (pp)",
    "One below (pp)"
  ),
  rows, "lrrrrrr",
  breaks = c(3L, 5L, 7L), separator = "\\addlinespace"
)

effects <- analysis$effects
top <- effects[effects$tested, ]
top <- top[order(-abs(top$z)), ][1:8, ]
write_table(
  "interviewer_effects", c("Interviewer", "Respondents", "Effect (points)", "SE", "$z$", "Shift when left out"),
  cbind(
    top$interviewer, top$respondents, points(top$effect), fmt(top$se, "points"),
    fmt(top$z, "statistic", signed = TRUE), points(top$shift)
  ), "rrrrrr"
)

methods <- analysis$methods
write_table(
  "method_comparison", c("Restriction", "Assumption", "Implied fraction"),
  cbind(methods$restriction, methods$assumption, fmt(methods$fraction, "percent")), "lll"
)

moments <- analysis$moments
write_table(
  "within_correlation", c("Policy pair", "Control", "Endorsed", "Difference", "95\\% interval"),
  cbind(
    paste(moments$first, moments$second, sep = " -- "), fmt(moments$control, "correlation"),
    fmt(moments$treated, "correlation"), fmt(moments$difference, "correlation", signed = TRUE),
    bracket(fmt(moments$lower, "correlation", signed = TRUE), fmt(moments$upper, "correlation", signed = TRUE))
  ), "lrrrr"
)

bins <- analysis$person_means$bins
write_table(
  "person_means", c("Mean answer", "Control", "Endorsed", "Difference (pp)", "95\\% interval"),
  cbind(
    bins$bin, fmt(bins$control, "respondents"), fmt(bins$treated, "respondents"), points(bins$difference),
    points_interval(bins$lower, bins$upper)
  ), "lrrrr"
)

worlds <- analysis$reaction_worlds
# Spread is a variance on the 0-1 scale, printed times 100 so that it shares the points precision.
cell <- function(name) estimate_interval(worlds, name)
share <- function(value) replace(rep("", length(value)), !is.na(value), fmt(value[!is.na(value)], "percent"))
write_table(
  "reaction_worlds", c(
    "Endorsed arm", "Oppose", "Favor", "Answers moved", "Spread ($\\times 100$)", "Midpoint (pp)",
    "One below (pp)", "One above (pp)"
  ),
  cbind(
    worlds$world, share(worlds$oppose), share(worlds$favour), share(worlds$moved),
    cell("spread"), cell("midpoint"), cell("below"), cell("above")
  ), "lrrrrrrr", c(2L, 5L)
)

blair <- analysis$blair
with_se <- function(estimate, se) paste0(in_math(estimate), " (", fmt(se, "scale"), ")")
location <- paste0("Table ", blair$table, ifelse(blair$table == 1L, "", paste0(", col. ", blair$column)))
write_table(
  "blair_findings", c("Blair et al.", "Quantity", "All interviews", without),
  cbind(location, blair$label, with_se(blair$estimate, blair$se), with_se(blair$estimate_without, blair$se_without)),
  "llrr",
  breaks = which(diff(blair$table) != 0) + 1L, separator = "\\addlinespace"
)
posterior <- analysis$posteriors$clean
write_table(
  "endorse_results", c(
    "Endorser", "$P(s > 0)$", "95\\% CrI",
    "\\shortstack[r]{Mean reaction\\\\(ideal-point SDs)}",
    "\\shortstack[r]{Reaction SD\\\\(ideal-point SDs)}"
  ),
  cbind(
    posterior$group, fmt(posterior$p_mean, "percent"),
    bracket(fmt(posterior$p_lo, "percent"), fmt(posterior$p_hi, "percent")),
    fmt(posterior$mu_mean, "ideal", signed = TRUE), fmt(posterior$omega_mean, "ideal")
  ),
  "lrrrr", 5L
)
