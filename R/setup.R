# Loads the shared functions. Paths in R/ and scripts/ are relative to the repository root.
analysis_file <- file.path("data", "derived", "analysis.rds")
for (module in c("data.R", "analysis.R", "blair.R", "model.R", "format.R")) source(module)
