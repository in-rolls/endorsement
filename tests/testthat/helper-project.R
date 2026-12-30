root <- normalizePath(file.path("..", ".."))
source(file.path(root, "R", "setup.R"), chdir = TRUE)
respondents <- read_responses(file.path(root, "data", "pakistan_endorsement.csv"))
