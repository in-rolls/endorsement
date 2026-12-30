policies <- c("Polio", "FCR", "Durand", "Curriculum")
endorsers <- c(
  b = "Kashmiri tanzeems", c = "Afghan Taliban",
  d = "Al-Qaeda", e = "Sectarian tanzeems"
)
# Suffixes of the answer columns: a is the control version, the rest name the endorser.
conditions <- c("a", names(endorsers))
# Survey items in Blair et al.'s file; suffixes a-e follow the endorser codes above.
source_items <- c(Polio = "q800", FCR = "q810", Durand = "q830", Curriculum = "q840")
# The three interviewers whose recorded answers produce the midpoint pattern (see the manuscript).
suspect_interviewers <- c(7L, 37L, 71L)
suspect_list <- paste(suspect_interviewers, collapse = ", ")
# Samples the measurement model is fit to: all interviews, and those without the three interviewers.
specifications <- c("full", "clean")
response_categories <- seq(0, 1, by = 0.25)
response_columns <- function() as.vector(t(outer(policies, conditions, paste, sep = ".")))
model_questions <- function() {
  setNames(lapply(policies, function(policy) {
    paste(policy, conditions, sep = ".")
  }), paste0("Q", seq_along(policies)))
}

read_responses <- function(path = "data/pakistan_endorsement.csv") {
  respondents <- read.csv(path, check.names = FALSE)
  required <- c("respondent", "province", "district", "interviewer", "female", "rural", response_columns())
  stopifnot(all(required %in% names(respondents)))
  for (column in response_columns()) {
    observed <- respondents[[column]][!is.na(respondents[[column]])]
    if (!all(observed %in% 1:5)) stop("Invalid category in ", column)
    respondents[[column]] <- factor(respondents[[column]], levels = 1:5)
  }
  for (columns in model_questions()) {
    if (any(rowSums(!is.na(respondents[columns])) != 1L)) {
      stop("Each respondent must have exactly one observed response per policy")
    }
  }
  if (anyNA(respondents[c("province", "district", "interviewer")])) {
    stop("Every respondent needs a province, district, and interviewer")
  }
  respondents
}

reshape_responses <- function(respondents) {
  pieces <- lapply(response_columns(), function(column) {
    observed <- which(!is.na(respondents[[column]]))
    data.frame(
      respondent = observed,
      interviewer = respondents$interviewer[observed],
      policy = sub("\\.[a-e]$", "", column),
      endorser = sub("^.*\\.", "", column),
      response = (as.integer(as.character(respondents[[column]][observed])) - 1) / 4
    )
  })
  responses <- do.call(rbind, pieces)
  rownames(responses) <- NULL
  stopifnot(nrow(responses) == length(policies) * nrow(respondents))
  responses
}

read_posteriors <- function() {
  lapply(setNames(nm = specifications), function(spec) {
    posterior <- read.csv(posterior_file(spec))
    expected <- c(unname(endorsers), "Average")
    stopifnot(!anyDuplicated(posterior$group), setequal(posterior$group, expected))
    posterior[match(expected, posterior$group), ]
  })
}

without_suspects <- function(respondents) respondents[!respondents$interviewer %in% suspect_interviewers, ]
