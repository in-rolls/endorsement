# Summarizes the saved draws from 02_fit_model.R.
# Usage: Rscript scripts/03_summarize_model.R [full | clean]
source("R/setup.R", chdir = TRUE)
for (spec in chosen_specifications(commandArgs(trailingOnly = TRUE))) {
  posterior <- summarize_fits(readRDS(draws_file(spec)), spec)
  write.csv(posterior, posterior_file(spec), row.names = FALSE)
  print(posterior, row.names = FALSE)
}
