# Runs every step except the two for the measurement model (02 and 03), whose summaries are committed.
steps <- c("01_prepare_data.R", "04_estimate.R", "05_figures.R", "06_tables.R", "07_text.R")
for (step in steps) {
  message("Running ", step)
  sys.source(file.path("scripts", step), envir = new.env(parent = globalenv()))
}
