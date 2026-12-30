# Every number in the paper, the README, and the essay. Each macro is defined once here, so the three cannot
# disagree.
source("R/setup.R", chdir = TRUE)
analysis <- readRDS(analysis_file)

# Macros <name>Min and <name>Max for the range of a set of values.
extent <- function(name, values, kind, signed = FALSE) {
  stats::setNames(fmt(range(values), kind, signed), paste0(name, c("Min", "Max")))
}
# Macros for one of Blair et al.'s quantities, with all interviews and without the three.
with_and_without <- function(name, row) {
  stats::setNames(
    c(
      in_math(row$estimate), fmt(row$se, "scale"), in_math(row$estimate_without), fmt(row$se_without, "scale")
    ),
    paste0(name, c("Full", "FullSE", "Without", "WithoutSE"))
  )
}

# The interviewers
summaries <- split(analysis$summaries, analysis$summaries$sample)
screen <- analysis$screen
suspect <- screen[screen$suspect, ]
counts <- analysis$midpoint_counts
balance <- stats::binom.test(
  sum(suspect$control), sum(suspect$control + suspect$endorsed),
  sum(screen$control) / sum(screen$control + screen$endorsed)
)
blocks <- analysis$blocks
nearby <- attr(blocks, "nearby")
bonferroni <- max(blocks$log10_p) + log10(attr(blocks, "searched"))
switch <- analysis$switch
switch_others <- switch[!switch$suspect & switch$p_family < 0.05, ]
interviewers <- c(
  FullSampleSize = count(summaries$full$respondents), SampleSize = count(analysis$respondents),
  InterviewerCount = count(nrow(screen)), CleanInterviewerCount = count(summaries$clean$interviewers),
  FlaggedCount = count(sum(screen$flagged)),
  MedianInterviews = count(stats::median(screen$interviews)), MinInterviews = count(min(screen$interviews)),
  MaxInterviews = count(max(screen$interviews)), SuspectInterviews = count(sum(suspect$interviews)),
  SuspectShare = fmt(sum(suspect$interviews) / sum(screen$interviews), "respondents"),
  SuspectControl = count(counts[["suspect_control"]]), SuspectEndorsed = count(counts[["suspect_endorsed"]]),
  SuspectBalanceP = fmt(balance$p.value, "p"),
  SuspectVolumeRanks = paste(sort(rank(-screen$interviews, ties.method = "min")[screen$suspect]), collapse = ", "),
  MidpointCountControl = count(counts[["control"]]), MidpointCountSuspect = count(counts[["control_suspect"]]),
  MidpointCountEndorsed = count(counts[["endorsed"]]),
  MidpointCountEndorsedSuspect = count(counts[["endorsed_suspect"]]),
  OtherBlockMax = fmt(max(screen$block_control[!screen$suspect]), "percent"),
  OtherBlockEndorsedMax = fmt(max(screen$block_endorsed[!screen$suspect]), "percent"),
  extent("SuspectBlock", suspect$block_control, "percent"),
  extent("SuspectBlockEndorsed", suspect$block_endorsed, "percent"),
  BlockNearbyInterviews = count(nearby[["interviews"]]), BlockNearbyMatches = none_or_count(nearby[["matches"]]),
  BlockSurveyRate = fmt(attr(blocks, "survey_rate"), "respondents"),
  BlockSearched = count(attr(blocks, "searched")), BlockLogBound = count(floor(-max(blocks$log10_p))),
  BlockBonferroniBound = count(floor(-bonferroni)),
  SwitchTested = count(nrow(switch)), SwitchPermutations = count(attr(switch, "permutations")),
  # The three's p-values sit at the reshuffling floor, so the family-wise value is reported as a bound.
  SwitchFamilyP = fmt(ceiling(1000 * max(switch$p_family[switch$suspect])) / 1000, "p"),
  SwitchOthers = paste(sort(switch_others$interviewer), collapse = " and "),
  SwitchOthersModalMax = fmt(max(switch_others$modal), "percent"),
  SwitchSuspectModalMin = fmt(min(switch$modal[switch$suspect]), "percent"),
  SwitchOtherShare = fmt(mean(switch$p[!switch$suspect] < 0.05), "percent")
)

# The average effect and how it varies across interviewers
effects <- analysis$effects
tested <- effects[effects$tested, ]
test <- attr(effects, "test")
reshuffled <- attr(effects, "permutation")
with_mixed <- analysis$effects_with_mixed
stopifnot(isTRUE(all.equal(reshuffled[["statistic"]], test[["statistic"]], check.names = FALSE)))
suspect_ranks <- function(rows, column) {
  paste(sort(rank(-abs(rows[[column]]))[match(suspect_interviewers, rows$interviewer)]), collapse = ", ")
}
matches <- analysis$matches
duplicates <- matches$duplicates[order(-matches$duplicates$pairs), ]
average_effect <- c(
  FullATE = fmt(summaries$full$ate, "scale"), FullATEPoints = fmt(-summaries$full$ate, "points"),
  FullSE = fmt(summaries$full$se_interviewer, "scale"),
  PooledATE = fmt(summaries$clean$ate, "scale"), PooledATEPoints = fmt(-summaries$clean$ate, "points"),
  PooledInterviewerSE = fmt(analysis$se_interviewer, "scale"),
  UnflaggedATE = fmt(summaries$unflagged$ate, "scale"), UnduplicatedATE = fmt(summaries$unduplicated$ate, "scale"),
  FullMidpointChange = estimate_interval(summaries$full, "midpoint"),
  FullMidpointDrop = fmt(-summaries$full$midpoint, "points"),
  BaselineMean = fmt(analysis$alpha, "scale"),
  HeterogeneityStat = fmt(test[["statistic"]], "statistic"), HeterogeneityDF = count(test[["df"]]),
  HeterogeneityChiP = p_relation(test[["p"]]), HeterogeneityTested = count(nrow(tested)),
  HeterogeneityP = p_relation(reshuffled[["p"]]), HeterogeneityPermutations = count(reshuffled[["permutations"]]),
  HeterogeneityStatClean = fmt(attr(effects, "test_without_suspects")[["statistic"]], "statistic"),
  HeterogeneityPClean = p_relation(attr(effects, "permutation_without_suspects")[["p"]]),
  MixedRespondents = count(analysis$mixed),
  HeterogeneityStatMixed = fmt(attr(with_mixed, "test")[["statistic"]], "statistic"),
  HeterogeneityPMixed = p_relation(attr(with_mixed, "permutation")[["p"]]),
  SuspectSEMixedRatio = fmt(
    with_mixed$se[with_mixed$interviewer == 71L] / effects$se[effects$interviewer == 71L] - 1, "respondents"
  ),
  ZeroVarianceCount = count(attr(effects, "zero_variance")),
  SuspectZRanks = suspect_ranks(tested, "z"), SuspectShiftRanks = suspect_ranks(effects, "shift"),
  extent("SuspectEffect", effects$effect[effects$interviewer %in% suspect_interviewers], "points", signed = TRUE),
  QuestionnaireItems = count(matches$items), MatchMedian = fmt(matches$median, "percent"),
  MatchEightyFive = fmt(matches$at_85, "percent"), MatchNinety = fmt(matches$at_90, "percent"),
  MatchTwins = fmt(matches$twins, "respondents"), DuplicatePairs = count(matches$exact_pairs),
  DuplicatingInterviewers = count(nrow(duplicates)),
  TopDuplicators = paste(head(duplicates$interviewer, 3), collapse = ", "),
  TopDuplicatorPairs = paste(head(duplicates$pairs, 3), collapse = ", ")
)

# Blair et al.'s estimates
blair <- analysis$blair
pick <- function(table, column, pattern) {
  row <- blair[blair$table == table & blair$column == column & grepl(pattern, blair$label), ]
  stopifnot(nrow(row) == 1L)
  row
}
is_gap <- grepl("^Gap", blair$label)
gap <- pick(2L, 1L, "^Gap")
middle <- pick(2L, 1L, "^Effect, middle")
low <- pick(2L, 1L, "^Effect, low")
urban_gap <- pick(4L, 3L, "^Gap")
gaps <- blair[blair$table == 2L & is_gap, ]
gaps_controls <- gaps[gaps$column > 1L, ]
cues <- blair[blair$table == 1L, ]
violent <- blair[blair$table == 5L, ]
placebo <- attr(blair, "placebo")
exclusions <- attr(blair, "exclusions")
unflagged <- exclusions[exclusions$exclusion == "flagged", ]
unduplicated <- exclusions[exclusions$exclusion == "duplicated", ]
three <- attr(blair, "three")
# Group names appear mid-sentence; only the sectarian label is a common noun.
cue_group <- function(label) sub("^Sectarian", "sectarian", sub("^Endorsement effect, ", "", label))
cost <- function(value) -blair_scale * value
shrinkage <- function(rows) 1 - rows$estimate_without / rows$estimate
z_full <- function(rows) abs(rows$estimate / rows$se)
z_without <- function(rows) abs(rows$estimate_without / rows$se_without)
replication <- c(
  with_and_without("BlairGap", gap), with_and_without("BlairGapControls", pick(2L, 3L, "^Gap")),
  with_and_without("BlairMiddle", middle), with_and_without("BlairLow", low),
  with_and_without("BlairDistrictGap", pick(3L, 1L, "^Gap")),
  with_and_without("BlairUrbanMiddle", pick(4L, 3L, "urban middle")),
  with_and_without("BlairUrbanLow", pick(4L, 3L, "urban low")), with_and_without("BlairUrbanGap", urban_gap),
  with_and_without("BlairViolent", violent[1, ]),
  BlairGapFullPoints = fmt(cost(gap$estimate), "points"),
  BlairGapWithoutPoints = fmt(cost(gap$estimate_without), "points"),
  BlairMiddleWithoutPoints = fmt(cost(middle$estimate_without), "points"),
  BlairLowWithoutPoints = fmt(cost(low$estimate_without), "points"),
  # The smallest and largest gap in size; the gaps are negative.
  BlairGapControlsFullMin = in_math(max(gaps_controls$estimate)),
  BlairGapControlsFullMax = in_math(min(gaps_controls$estimate)),
  extent("BlairGapCut", shrinkage(gaps), "percent"),
  BlairGapTFirstFull = fmt(z_full(gap), "statistic"), BlairGapTFirstWithout = fmt(z_without(gap), "statistic"),
  extent("BlairGapTControlsFull", z_full(gaps_controls), "statistic"),
  extent("BlairGapTControlsWithout", z_without(gaps_controls), "statistic"),
  BlairGapUnflagged = in_math(unflagged$estimate), BlairGapUnflaggedSE = fmt(unflagged$se, "scale"),
  BlairFlaggedInterviewers = count(unflagged$interviewers),
  BlairGapUnduplicated = in_math(unduplicated$estimate), BlairGapUnduplicatedSE = fmt(unduplicated$se, "scale"),
  BlairDuplicatedInterviewers = count(unduplicated$interviewers),
  extent("BlairCueFull", cost(cues$estimate), "points"),
  extent("BlairCueWithout", cost(cues$estimate_without), "points"),
  BlairCueWeakest = cue_group(cues$label[which.max(cues$estimate)]),
  BlairCueStrongest = cue_group(cues$label[which.min(cues$estimate)]),
  BlairUrbanGapCut = fmt(shrinkage(urban_gap), "percent"), extent("BlairViolentCut", shrinkage(violent), "percent"),
  extent("BlairOtherCut", shrinkage(blair[blair$table %in% 4:5 & is_gap, ]), "percent"),
  BlairPlaceboDraws = count(placebo$draws[1]),
  BlairPlaceboGapLower = in_math(placebo$lower[1]), BlairPlaceboGapUpper = in_math(placebo$upper[1]),
  BlairPlaceboGapCount = none_or_count(placebo$share_as_close[1] * placebo$draws[1]),
  BlairPlaceboUrbanCount = none_or_count(placebo$share_as_close[2] * placebo$draws[2]),
  BlairPlaceboAsLargeCount = count(round(placebo$share_as_large[1] * placebo$draws[1])),
  BlairPlaceboGapCountAsLarge = none_or_count(
    placebo$share_as_close_as_large[1] * placebo$share_as_large[1] * placebo$draws[1]
  ),
  BlairThreeIncomeRespondents = count(three[["respondents"]]), BlairThreeNotLow = fmt(three[["not_low"]], "percent"),
  BlairThreeMiddle = fmt(three[["middle"]], "percent"), BlairThreeHigh = fmt(three[["high"]], "percent"),
  BlairThreeShareOfMiddle = fmt(three[["share_of_middle"]], "percent"),
  BlairNFull = count(gap$n), BlairNWithout = count(gap$n_without)
)

# What the average can mean
posterior_row <- function(spec, group) {
  rows <- analysis$posteriors[[spec]]
  rows[rows$group == group, ]
}
primary <- posterior_row("clean", "Average")
afghan <- posterior_row("clean", "Afghan Taliban")
credible <- function(row) paste(fmt(c(row$p_lo, row$p_hi), "percent"), collapse = "--")
posteriors <- do.call(rbind, analysis$posteriors)
moments <- analysis$moments
bins <- analysis$person_means$bins
bin_change <- function(label) {
  row <- bins[bins$bin == label, ]
  paste(points(row$difference), points_interval(row$lower, row$upper))
}
worlds <- analysis$reaction_worlds
one_sided <- worlds[worlds$world == "Opposition only", ]
two_sided <- worlds[worlds$world == "Both directions", ]
interpretation <- c(
  PrimaryShare = fmt(primary$p_mean, "percent"), PrimaryInterval = credible(primary),
  FullPrimaryShare = fmt(posterior_row("full", "Average")$p_mean, "percent"),
  AfghanShare = fmt(afghan$p_mean, "percent"), AfghanInterval = credible(afghan),
  MaxRhat = fmt(max(posteriors$rhat_max_lambda, posteriors$rhat_max_omega2), "rhat"),
  MinESS = count(round(min(posteriors$ess_min_lambda))),
  SmallSymmetricShare = fmt(analysis$methods$fraction[7], "percent"),
  ExtremeShare = fmt(analysis$methods$fraction[1], "percent"),
  CeilingShare = fmt(tail(analysis$control_distribution, 1), "percent"),
  DiscreteOneShare = fmt(analysis$discrete$fraction[1], "percent"),
  LowerBound = fmt(analysis$bounds[["lower"]], "percent"), UpperBound = fmt(analysis$bounds[["upper"]], "percent"),
  CorrelationsRising = count(sum(moments$difference > 0)),
  CorrelationsExcludingZero = count(sum(moments$lower > 0 | moments$upper < 0)),
  MidpointChange = bin_change("8/16"), BelowMidpointChange = bin_change("7/16"),
  AboveMidpointChange = bin_change("9/16"), LowerTailChange = bin_change("$\\leq 6/16$"),
  extent("OneSidedOppose", one_sided$oppose, "percent"),
  extent("OneSidedMidpoint", one_sided$midpoint, "points", signed = TRUE),
  extent("OneSidedAbove", one_sided$above, "points", signed = TRUE),
  extent("TwoSidedMidpoint", two_sided$midpoint, "points", signed = TRUE),
  WorldBelowMax = points(max(worlds$below[-1])), TwoSidedTopFavour = fmt(max(two_sided$favour), "percent")
)

macros <- c(interviewers, average_effect, replication, interpretation)
stopifnot(!anyDuplicated(names(macros)))
writeLines(paste0("\\newcommand{\\", names(macros), "}{", macros, "}"), "tabs/numbers.tex")

# The README's results block
plain <- gsub("\\\\%", "%", gsub("\\$", "", macros))
value <- function(name) plain[[name]]
lines <- c(
  paste0(
    "Three of the survey's ", value("InterviewerCount"), " interviewers (", value("SuspectShare"), " of interviews) ",
    "recorded the same answers in interview after interview, slightly more supportive when a militant group ",
    "endorsed the policy. Nearly all their respondents were middle or high income."
  ), "",
  paste0(
    "- **The poverty gradient is smaller and less certain without them.** Blair et al.'s Tables 1–5 are ",
    "rebuilt from their Stata code (`R/blair.R`) and recomputed without the three. The gap between ",
    "the poor's and the middle class's ",
    "reactions to an endorsement (their Table 2) moves from ", value("BlairGapFull"), " (SE ",
    value("BlairGapFullSE"), ") to ", value("BlairGapWithout"), " (", value("BlairGapWithoutSE"),
    ") and keeps its sign in all four of that table's specifications. In each, the 95% interval covers ",
    "both zero and the published value, so the remaining data are consistent with no gap and with the gap they ",
    "report. The poor's reaction barely changes; the middle class's moves from ",
    value("BlairMiddleFull"), " to ", value("BlairMiddleWithout"),
    ". The urban-poor and violent-district contrasts shrink by ", value("BlairOtherCutMin"), " to ",
    value("BlairOtherCutMax"), "."
  ),
  paste0(
    "- **The average effect, which they also report, grows.** With all interviews, a militant endorsement lowers ",
    "support by ",
    value("FullATEPoints"), " points on a 0–100 scale (", value("FullATE"), " on the 0–1 scale, ",
    "interviewer-clustered SE ", value("FullSE"), "); without the three, by ", value("PooledATEPoints"), " (",
    value("PooledATE"), ", SE ", value("PooledInterviewerSE"), "). The apparent movement out of the middle of ",
    "the scale in both directions disappears with them."
  ),
  paste0(
    "- **A ", value("PooledATEPoints"), "-point average can mean several things.** It is consistent with mild ",
    "dislike by a few, with indifference, and with a favorable minority offset by a larger unfavorable one. ",
    "The essay works through what the data can and cannot say."
  )
)
readme <- readLines("README.md", warn = FALSE)
start <- which(readme == "<!-- BEGIN GENERATED RESULTS -->")
end <- which(readme == "<!-- END GENERATED RESULTS -->")
stopifnot(length(start) == 1L, length(end) == 1L, start < end)
writeLines(c(readme[seq_len(start)], "", lines, "", readme[end:length(readme)]), "README.md")

# The essay is a Markdown template whose {{Name}} placeholders are the macros and whose {{table:name}}
# placeholders are the Markdown tables from 06_tables.R.
essay <- paste(readLines("essays/low-regard.template.md", warn = FALSE), collapse = "\n")
plain <- plain_text(macros)
for (name in names(plain)) essay <- gsub(paste0("{{", name, "}}"), plain[[name]], essay, fixed = TRUE)
placeholders <- regmatches(essay, gregexpr("\\{\\{table:[a-z_]+\\}\\}", essay))[[1]]
for (placeholder in unique(placeholders)) {
  name <- sub("^\\{\\{table:(.*)\\}\\}$", "\\1", placeholder)
  table <- paste(readLines(file.path("tabs", paste0(name, ".md")), warn = FALSE), collapse = "\n")
  essay <- gsub(placeholder, table, essay, fixed = TRUE)
}
unresolved <- regmatches(essay, gregexpr("\\{\\{[^}]*\\}\\}", essay))[[1]]
if (length(unresolved)) stop("Unresolved essay placeholders: ", paste(unresolved, collapse = ", "))
writeLines(essay, "essays/low-regard.md")
