# Fits the measurement model and saves its draws. Takes about 20 minutes a sample, so 99_run_all.R leaves it
# out and uses the committed summaries.
# Usage: Rscript scripts/02_fit_model.R [full | clean] [iterations burn thin]
source("R/setup.R", chdir = TRUE)
arguments <- commandArgs(trailingOnly = TRUE)
stopifnot(length(arguments) %in% c(0L, 1L, 4L))
settings <- if (length(arguments) == 4L) as.integer(arguments[2:4]) else c(200000L, 20000L, 40L)
for (spec in chosen_specifications(arguments)) {
  saveRDS(fit_model(read_responses(), spec, settings[1], settings[2], settings[3]), draws_file(spec))
}
