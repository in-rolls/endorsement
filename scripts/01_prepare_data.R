# Builds the two analysis files from Blair et al.'s replication data. The survey codes 1 = "a great deal"
# through 5 = "not at all", with 98 and 99 for don't know and no response; the analysis file reverses
# the scale so that 5 is the most support. A respondent enters the sample with exactly one
# substantive answer to each policy and a recorded interviewer.
source("R/setup.R", chdir = TRUE)
raw <- foreign::read.dta("data/dataverse/fms09-data-weighted-20june.dta", convert.factors = FALSE)
attributed <- !is.na(raw$name)

labels <- attr(raw, "label.table")
label <- function(variable) trimws(names(labels[[variable]])[match(raw[[variable]], labels[[variable]])])
respondents <- data.frame(
  respondent = seq_len(nrow(raw)), province = label("d23"), district = label("d24"),
  interviewer = raw$name, female = as.integer(raw$d22 == 2), rural = as.integer(raw$d25 == 2)
)
keep <- attributed
for (policy in policies) {
  values <- as.matrix(raw[paste0(source_items[[policy]], conditions)])
  values[!(values %in% 1:5)] <- NA
  keep <- keep & rowSums(!is.na(values)) == 1L
  respondents[paste(policy, conditions, sep = ".")] <- 6L - values
}
write.csv(respondents[keep, ], "data/pakistan_endorsement.csv", row.names = FALSE)
invisible(read_responses())

# Every closed-ended question asked of at least half of respondents, for the near-duplicate check. Don't know
# and no response stay as their own codes, because a copied interview copies them too.
items <- grep("^q", names(raw), value = TRUE)
usable <- function(column) mean(!is.na(column)) >= 0.5 && length(unique(stats::na.omit(column))) > 1
items <- items[sapply(raw[items], usable)]
questionnaire <- data.frame(respondent = seq_len(nrow(raw)), point = raw$spn, interviewer = raw$name, raw[items])
write.csv(questionnaire[attributed, ], "data/questionnaire.csv", row.names = FALSE)
