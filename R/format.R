# Decimal places for every number the paper prints, one setting per kind of quantity. Each is set near the
# first significant digit of the typical standard error for that kind, so printed digits carry information
# (Clymo 2014; Gelman's "digit soup"). Every table and macro formats through fmt() below.
precision <- c(
  scale = 3L, # effects, standard errors, and means on the 0-1 answer scale; SEs are about 0.005
  points = 1L, # changes in percentage points, and effects expressed as points of a 0-100 scale
  percent = 0L, # model shares and survey-wide shares, whose intervals span several points
  respondents = 1L, # shares of respondents printed beside a change in percentage points
  correlation = 2L,
  ideal = 2L, # measurement-model parameters in ideal-point standard deviations
  statistic = 1L, # z and chi-squared statistics
  p = 3L,
  rhat = 2L
)
hundredths <- c("points", "percent", "respondents")

fmt <- function(x, kind, signed = FALSE) {
  digits <- precision[[kind]]
  if (anyNA(x)) stop("Missing value passed to fmt()")
  rounded <- round(if (kind %in% hundredths) 100 * x else x, digits)
  if (kind == "p" && any(rounded == 0)) stop("A p-value rounds to zero; report it as an inequality")
  rounded[rounded == 0] <- 0
  out <- sprintf(paste0("%", if (signed) "+" else "", ".", digits, "f"), rounded)
  out[rounded == 0] <- sprintf(paste0("%.", digits, "f"), 0)
  if (kind %in% c("percent", "respondents")) out <- paste0(out, "\\%")
  if (signed) paste0("$", out, "$") else out
}

count <- function(x) format(x, big.mark = ",", scientific = FALSE, trim = TRUE)
none_or_count <- function(x) if (round(x) == 0) "none" else count(round(x))

# A p-value written with its relation, so that one too small for the configured precision prints as a bound.
p_relation <- function(p) {
  floor <- 10^-precision[["p"]]
  if (p < floor) paste0("<", fmt(floor, "p")) else paste0("=", fmt(p, "p"))
}

points <- function(value) fmt(value, "points", signed = TRUE)
bracket <- function(lower, upper) paste0("[", lower, ", ", upper, "]")
points_interval <- function(lower, upper) bracket(points(lower), points(upper))
# The interval stored beside an estimate, in columns named for it.
named_interval <- function(rows, name) {
  points_interval(rows[[paste0(name, "_lower")]], rows[[paste0(name, "_upper")]])
}
estimate_interval <- function(rows, name) paste(points(rows[[name]]), named_interval(rows, name))
in_math <- function(value) paste0("$", fmt(value, "scale"), "$")

# LaTeX cell text rendered for Markdown: math delimiters and escapes removed, the few symbols used spelled out.
plain_text <- function(text) {
  symbols <- c(
    "\\\\delta\\^-" = "\u03b4\u207b", "\\\\delta\\^\\+" = "\u03b4\u207a", "\\\\delta_i" = "\u03b4\u1d62",
    "\\\\beta" = "\u03b2", "\\\\to" = "\u2192",
    "\\\\mathcal\\{N\\}" = "N", "\\\\sigma" = "\u03c3", "\\\\pm" = "\u00b1", "\\\\times" = "\u00d7",
    "\\\\sim" = "~", "\\\\shortstack\\[r\\]\\{" = "", "\\\\\\\\" = " ", "\\\\%" = "%", "\\$" = "",
    "\\^2" = "\u00b2", "\\{" = "", "\\}" = "", "--" = "\u2013"
  )
  for (pattern in names(symbols)) text <- gsub(pattern, symbols[[pattern]], text)
  text
}

# Each table is written as LaTeX for the manuscript and as Markdown for the essay.
write_table <- function(name, headings, rows, align, breaks = integer(), separator = "\\midrule") {
  body <- unlist(lapply(seq_len(nrow(rows)), function(index) {
    c(if (index %in% breaks) separator, paste0(paste(rows[index, ], collapse = " & "), " \\\\"))
  }))
  writeLines(c(
    paste0("\\begin{tabular}{", align, "}"), "\\toprule",
    paste0(paste(headings, collapse = " & "), " \\\\"), "\\midrule", body,
    "\\bottomrule", "\\end{tabular}"
  ), file.path("tabs", paste0(name, ".tex")))
  line <- function(cells) paste0("| ", paste(plain_text(cells), collapse = " | "), " |")
  justify <- ifelse(strsplit(align, "")[[1]] == "r", "---:", ":---")
  writeLines(c(
    line(headings), paste0("| ", paste(justify, collapse = " | "), " |"),
    sapply(seq_len(nrow(rows)), function(index) line(rows[index, ]))
  ), file.path("tabs", paste0(name, ".md")))
}
