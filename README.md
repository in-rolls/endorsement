# Three Interviewers and the Poverty Gradient

[![ci](https://github.com/in-rolls/endorsement/actions/workflows/ci.yml/badge.svg)](https://github.com/in-rolls/endorsement/actions/workflows/ci.yml)

Blair, Fair, Malhotra, and Shapiro (2013) concluded from a 6,000-person endorsement experiment that poor Pakistanis dislike militant groups more than the middle class does. That difference is smaller and less certain without the interviews of three interviewers. I could see this only because the authors shared complete data and code, including interviewer identifiers. This repository holds the [paper](ms/endorsement.pdf) (also on [gsood.com](https://gsood.com/research/papers/endorsement.pdf)), a companion essay, [Do Pakistanis Hold Militant Groups in "Low Regard"?](essays/low-regard.md), on their second reading of the data, and the code and data behind every number in both.

## Findings

<!-- BEGIN GENERATED RESULTS -->

Three of the survey's 75 interviewers (5.7% of interviews) recorded the same answers in interview after interview, slightly more supportive when a militant group endorsed the policy. Nearly all their respondents were middle or high income.

- **The poverty gradient is smaller and less certain without them.** Blair et al.'s Tables 1–5 are rebuilt from their Stata code (`R/blair.R`) and recomputed without the three. The gap between the poor's and the middle class's reactions to an endorsement (their Table 2) moves from -0.018 (SE 0.010) to -0.008 (0.010) and keeps its sign in all four of that table's specifications. In each, the 95% interval covers both zero and the published value, so the remaining data are consistent with no gap and with the gap they report. The poor's reaction barely changes; the middle class's moves from -0.001 to -0.013. The urban-poor and violent-district contrasts shrink by 22% to 33%.
- **The average effect, which they also report, grows.** With all interviews, a militant endorsement lowers support by 1.3 points on a 0–100 scale (-0.013 on the 0–1 scale, interviewer-clustered SE 0.007); without the three, by 2.1 (-0.021, SE 0.005). The apparent movement out of the middle of the scale in both directions disappears with them.
- **A 2.1-point average can mean several things.** It is consistent with mild dislike by a few, with indifference, and with a favorable minority offset by a larger unfavorable one. The essay works through what the data can and cannot say.

<!-- END GENERATED RESULTS -->

![The survey's interviewers](figs/interviewers.png)

Section 5 of the paper uses Blair et al.'s weights, sample, and survey design. Everything else is unweighted and describes the survey sample, with standard errors clustered by interviewer and bootstrap intervals that resample interviewers.

## Reproducing the Paper

Use R 4.6.0, the package versions in `renv.lock`, XeLaTeX with `latexmk` and BibTeX, and Poppler (`pdftotext`). Run commands from the repository root.

```sh
make restore
make paper
make check
```

`make paper` regenerates the tables, the manuscript's numbers, the results block above, and the essay, then compiles `ms/endorsement.pdf`. `make check` runs lint and tests, confirms that generated text is current, builds the PDF, and checks its references. `make format` applies styler. `make ci-docker` runs the same checks in a standard Rocker image.

The essay's measurement-model estimates come from committed posterior summaries, so rebuilding the paper does not rerun MCMC. `make fit` refits both samples; `Rscript scripts/run.R fit full` (or `clean`, which excludes interviewers 7, 37, and 71) refits one. A fit runs three dispersed chains in parallel for 200,000 iterations, discards 20,000, thins by 40, and takes about 20 minutes; optional iteration settings follow the sample name as three integers. Draws go to the ignored `data/endorse_fits_<spec>.rds`, summaries to the committed `data/endorse_<spec>.csv`. `make summarize` rebuilds summaries from saved draws without fitting.

## Data

`data/pakistan_endorsement.csv` is built from Blair et al.'s replication file, `data/dataverse/fms09-data-weighted-20june.dta`, which records each respondent's interviewer and district. `make prepare` regenerates it: it keeps respondents with one substantive answer to each policy and a recorded interviewer, and reverses the survey's scale so that 5 is the most support. The [endorse](https://CRAN.R-project.org/package=endorse) package's `pakistan` dataset is the same data without interviewer identifiers; a test checks that its respondents are in this file or lack a recorded interviewer.

Endorser codes, confirmed against Blair et al.'s Table 1: a = control, b = Kashmiri tanzeems, c = Afghan Taliban, d = al-Qa'ida, e = sectarian tanzeems. `data/dataverse/` preserves the original replication materials, including their Stata code and third-party R code.

## Repository Layout

```text
R/
  data.R       Input validation, factor coding, and response reshaping
  analysis.R   Interviewer screen, effects, within-respondent patterns, simulated worlds, and bounds
  blair.R      Blair et al.'s Tables 1-5 rebuilt from their Stata code, with and without the three interviewers
  model.R      Three-chain measurement-model fitting and posterior summaries
  paper.R      Tables, figures, numerical macros, the README results, and the essay
scripts/run.R  Single entry point: prepare, fit, summarize, analysis
tests/         testthat checks for data coding, estimands, bounds, model summaries, and the Blair reproduction
data/          Committed inputs and posterior summaries; local draws are ignored
ms/            LaTeX source, bibliography, and compiled paper
essays/        The essay and the template it is generated from
tabs/          Generated tables (LaTeX and Markdown) and numerical macros
figs/          Generated figures
exploration/   Model attempts that did not produce a reportable estimate
DESCRIPTION    Direct R dependencies
renv.lock      Pinned R package versions
Makefile       Build order and checks
```

Calculations live in `R/analysis.R` and `R/blair.R`; `R/paper.R` formats their results. There is one writer for each output.

## Citation

```
Sood, Gaurav. (2026). Three Interviewers and the Poverty Gradient.
https://github.com/in-rolls/endorsement
```

## License

Code, manuscript, and essay are MIT-licensed (see [LICENSE](LICENSE)). The files under `data/dataverse/` are Blair et al.'s replication materials, redistributed for reference under their original terms; `data/pakistan_endorsement.csv` is derived from them.
