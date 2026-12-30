# Do Pakistanis Hold Militant Groups in "Low Regard"?

*Gaurav Sood. A companion note to [Three Interviewers and the Poverty Gradient](../ms/endorsement.pdf), a reanalysis of Blair, Fair, Malhotra and Shapiro's (2013) Pakistan endorsement experiment. Every number is generated from the repository's code; the template is `essays/low-regard.template.md`.*

Blair, Fair, Malhotra and Shapiro (2013) report that when a Pakistani policy was said to have a militant group's backing, stated support for it fell, and they read the small negative effect as evidence that Pakistanis hold the groups in low regard. The effect is small: 1.3 points on a 0–100 scale with all interviews, 2.1 without three interviewers who recorded nearly the same four policy answers in most of their interviews (the companion paper). This note asks what a small average effect can and cannot say about how a population regards the endorser. The answer is that it says little. An effect this size is consistent with mild dislike by a minority, with indifference, and with sizable groups who like and dislike the groups and nearly cancel. The data from this experiment do not settle which, and the standard measurement model's answer, that 38% react favorably, follows from the model's assumptions rather than from anything in the data that can be checked.

## What a small average can mean

Suppose a proportion $p$ of respondents reacts favorably to an endorsement and the rest unfavorably, with average effects $\delta^+$ and $\delta^-$ on the observed answer. The average treatment effect is

$$\beta = p\,\delta^+ + (1-p)\,\delta^-.$$

One observed mean cannot determine three unknowns (Manski 1990; Lu, Ding and Dasgupta 2018), and endorsements by divisive actors do move different respondents in opposite directions (Nicholson 2012). Mild disapproval ($p$ near zero, small negative $\delta^-$), indifference ($\delta^+$ and $\delta^-$ near zero), and offsetting reactions (large $\delta^+$ and $\delta^-$ of opposite sign) all produce the same $\beta$.

Two things narrow the range. First, the effect's size. A 2.1-point drop is what 9% of respondents moving every answer one step down, or 35% moving one answer in four, would produce; widespread strong disapproval would move the average many times further. If opponents moved to the bottom of the scale, 98% of respondents would have to be unaffected. Whatever dislike the experiment detects is either rare or slight. Second, each respondent answers four policy questions, and a reaction carried across all four moves the average of their answers further than independent noise on each answer does. The joint distribution of a respondent's answers therefore carries information the mean does not.

## Within-respondent patterns

The analysis below excludes interviewers 7, 37, and 71, leaving 5,166 respondents and 72 interviewers. It is unweighted and describes the sample. Standard errors are clustered by interviewer, and every bootstrap interval resamples interviewers.

If reactions were independent across a respondent's questions, the correlation between answers to two policies would be the same with and without endorsements, apart from small changes the mean shift causes on a discrete scale. A reaction carried across all four questions raises the correlations. 4 of six correlations rise under endorsement, but only 1 of the six changes has an interval that excludes zero. The data are consistent with reactions carried across questions, and they do not establish them.

| Policy pair | Control | Endorsed | Difference | 95% interval |
| :--- | ---: | ---: | ---: | ---: |
| Polio – FCR | 0.25 | 0.22 | -0.03 | [-0.09, +0.04] |
| Polio – Durand | 0.19 | 0.21 | +0.02 | [-0.03, +0.08] |
| Polio – Curriculum | 0.16 | 0.21 | +0.06 | [-0.01, +0.12] |
| FCR – Durand | 0.55 | 0.50 | -0.05 | [-0.10, +0.01] |
| FCR – Curriculum | 0.33 | 0.39 | +0.07 | [+0.01, +0.12] |
| Durand – Curriculum | 0.33 | 0.37 | +0.03 | [-0.02, +0.08] |

*Pearson correlations between rescaled answers to two policies, across respondents within each condition, excluding interviewers 7, 37, and 71 and respondents with both control and endorsed items. Intervals are 95% bootstrap intervals for the difference, resampling interviewers.*

The distribution of each respondent's average answer is more telling. Indifference predicts no change. Offsetting reactions that are large and common enough empty the middle of the scale in both directions. Opposition alone moves respondents down, and because respondents arriving from above replace those who leave, it leaves the share at the middle roughly unchanged. Without the three interviewers, the share averaging the middle changes by +0.5 [-1.1, +1.8] points and the share one step above by +0.5 [-0.7, +1.9]. The clear gains are below: +2.2 [+1.1, +3.4] points one step below the middle and +1.6 [+0.4, +2.8] points further down. These are net changes between randomized groups, so they cannot show that no one moved up, only that the net movement out of the middle in both directions seen with all interviews is gone. With all interviews, the share at the middle fell by 3.5 points and both neighbors gained; the three interviewers' answers average exactly the middle without endorsements and one step above with them, and they account for that pattern.

| Mean answer | Control | Endorsed | Difference (pp) | 95% interval |
| :--- | ---: | ---: | ---: | ---: |
| \leq 6/16 | 3.5% | 5.1% | +1.6 | [+0.4, +2.8] |
| 7/16 | 2.9% | 5.1% | +2.2 | [+1.1, +3.4] |
| 8/16 | 6.6% | 7.0% | +0.5 | [-1.1, +1.8] |
| 9/16 | 7.5% | 8.0% | +0.5 | [-0.7, +1.9] |
| 10/16 | 12.6% | 12.5% | -0.1 | [-1.9, +1.8] |
| 11/16–13/16 | 34.1% | 31.6% | -2.4 | [-5.3, +0.2] |
| 14/16–15/16 | 15.8% | 14.4% | -1.4 | [-3.0, 0.0] |
| 16/16 | 17.2% | 16.3% | -0.9 | [-2.7, +0.9] |

*Average of a respondent's four answers on the 0–1 scale, which moves in steps of 1/16; the middle of the scale is 8/16. Sparse bins are pooled. Excludes interviewers 7, 37, and 71. Differences are in percentage points of respondents; intervals are 95% bootstrap intervals resampling interviewers.*

The table below compares these changes with endorsed conditions simulated from the respondents who saw no endorsements. In each simulated condition, a reacting respondent moves each answer one step in their direction with a fixed probability, and the share of opponents is set so the expected average effect equals the observed one. Opposition alone produces changes at the middle of +0.5 to +0.8 points and one step above of +0.3 to +1.1 points, in line with what is observed. Simulated conditions in which up to 30% react favorably produce changes at the middle of +0.3 to +0.6 points, which also fit. The observed rise in spread fits both kinds of condition. The observed gain one step below the middle is larger than the average gain in any simulated condition (at most +1.5 points), so neither kind reproduces it fully. Without the three interviewers, the comparison does not require favorable reactions, and it cannot rule them out.

| Endorsed arm | Oppose | Favor | Answers moved | Spread (× 100) | Midpoint (pp) | One below (pp) | One above (pp) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Observed |  |  |  | +0.5 [+0.1, +0.8] | +0.5 [-1.1, +1.8] | +2.2 [+1.1, +3.4] | +0.5 [-0.7, +1.9] |
| Opposition only | 35% | 0% | 25% | +0.1 [-0.1, +0.4] | +0.7 [-0.8, +2.1] | +1.0 [0.0, +1.9] | +1.1 [-0.3, +2.5] |
| Opposition only | 17% | 0% | 50% | +0.2 [-0.1, +0.5] | +0.8 [-0.5, +2.1] | +1.0 [0.0, +2.0] | +0.7 [-0.8, +2.1] |
| Opposition only | 9% | 0% | 100% | +0.4 [+0.1, +0.7] | +0.5 [-0.8, +1.9] | +0.8 [-0.1, +1.8] | +0.3 [-1.2, +1.7] |
| Both directions | 23% | 10% | 50% | +0.3 [0.0, +0.6] | +0.6 [-0.8, +1.9] | +1.1 [+0.1, +2.1] | +0.7 [-0.8, +2.0] |
| Both directions | 30% | 20% | 50% | +0.4 [+0.1, +0.6] | +0.4 [-0.9, +1.9] | +1.3 [+0.3, +2.4] | +0.5 [-0.9, +2.1] |
| Both directions | 36% | 30% | 50% | +0.4 [+0.2, +0.7] | +0.3 [-1.3, +1.5] | +1.5 [+0.5, +2.6] | +0.5 [-0.9, +2.2] |

*Changes from the control condition, excluding interviewers 7, 37, and 71. The first row is observed, with 95% bootstrap intervals resampling interviewers. Other rows are simulated endorsed conditions built by resampling control respondents to the size of the endorsed condition. A reacting respondent moves each answer one step (0.25) down if opposed or up if favorable, with the probability shown as answers moved, truncated at the ends of the scale. The opposed share is set so the expected average effect equals the observed one. Simulated rows report the mean and the 2.5th and 97.5th percentiles over 500 simulated samples. Spread is the variance of a respondent's average answer. Midpoint, one below, and one above are the shares whose answers average 8/16, 7/16, and 9/16.*

## The measurement model

The measurement model of Bullock, Imai and Shapiro (2011) relates ordinal policy answers to a latent policy position $x_i$ for each respondent and a reaction $s_{ijk}$ to group $k$'s endorsement of question $j$, which shifts the position before it is mapped to an answer through question-specific loadings and cutpoints. In the baseline specification,

$$s_{ijk} \sim \mathcal{N}(\lambda_k, \omega_k^2), \qquad P(s_{ijk} > 0) = \Phi(\lambda_k / \omega_k).$$

Blair, Imai and Lyall (2014) proposed reading the probability of a positive reaction as the share of respondents who support the endorser, and Rosenfeld, Imai and Shapiro (2016) treat it as the model's main quantity of interest. The mean and variance of the reaction are common across policies, and each reaction is drawn independently across a respondent's questions. A positive latent reaction need not move an answer into a higher category, so $P(s_{ijk} > 0)$ is not the share of answers an endorsement raises.

I fit the baseline model with the `endorse` package (Shiraito and Imai 2022), with and without the three interviewers. Each fit uses three chains with starting values dispersed across negative, zero, and positive mean reactions; each chain runs for 200,000 iterations, discards 20,000, and retains every 40th draw. The largest Gelman–Rubin statistic across the mean and variance parameters in either fit is 1.04, and the smallest effective sample size across mean reactions is 1,389. The fits use the package's default settings. For this specification, `endorse` 1.6.2 does not apply its documented scaled inverse-chi-squared prior to the reaction variance; its code draws the variance under a flat prior on (0, 10], and changing the documented prior's arguments leaves the draws unchanged. The posterior reaction variances lie well below 1, so the truncation does not bind, and the share of positive reactions is set by the data and the model's form, not by a prior.

Without the three interviewers, the probability of a positive latent reaction, averaged equally over the four groups, is 38% (95% credible interval 29%–45%); with all interviews it is 43%. The Afghan Taliban have the lowest estimate, 27% (4%–41%). For comparison, in Pew's 2009 survey of Pakistan, 10% of respondents said they viewed the Taliban favorably and 20% gave no answer (Pew Research Center 2009), though a stated opinion and a latent reaction to an endorsement are different quantities.

| Endorser | P(s > 0) | 95% CrI | Mean reaction (ideal-point SDs) | Reaction SD (ideal-point SDs) |
| :--- | ---: | ---: | ---: | ---: |
| Kashmiri tanzeems | 37% | [23%, 47%] | -0.11 | 0.36 |
| Afghan Taliban | 27% | [4%, 41%] | -0.16 | 0.29 |
| Al-Qaeda | 45% | [38%, 50%] | -0.08 | 0.57 |
| Sectarian tanzeems | 42% | [29%, 51%] | -0.07 | 0.36 |
| Average | 38% | [29%, 45%] | -0.10 | 0.39 |

*Unweighted sample excluding interviewers 7, 37, and 71, n = 5,166. CrI denotes a 95% credible interval. Mean reaction and reaction SD are posterior means in ideal-point SD units. The average row weights the four endorsers equally.*

The model's estimate of how many react favorably comes from its normal reaction distribution and its independence assumption, not from features of the data checked here. With a mean reaction this close to zero, the normal form does most of the work: whatever the spread, close to half of a normal distribution centered near zero lies above zero, and the simulations above show that a population in which no one reacts favorably reproduces the observed answer patterns as well. The quantity is not always near one half. In Afghanistan, Blair, Imai and Lyall (2014) estimate 17.5% support for international forces from an endorsement experiment and 16% from a list experiment on the same respondents, where the mean reaction is clearly negative; in a validation against a referendum, Rosenfeld, Imai and Shapiro (2016) estimate 52% from an endorsement experiment against a 65% vote. Its reading as a share is weakest where the mean reaction is small, as here.

## Bounds and restrictions

Without a model, the experiment identifies the distributions of answers with and without endorsements but not how they pair within a person. Allowing every pairing bounds the fraction of answers an endorsement raises between 0% and 59%, the sharp bounds for an ordinal outcome of Lu, Ding and Dasgupta (2018).

Fixing the sizes of favorable and unfavorable effects in the decomposition above turns the average effect into a share. The table collects several such restrictions. The implied shares run from 15% to 98%. The response ceiling widens the range: 41% of answers without endorsements are at the top of the scale, where a favorable reaction cannot show. If favorable and unfavorable respondents both move one category, truncation at the top implies a favorable share of 57% despite a negative mean.

| Restriction | Assumption | Implied fraction |
| :--- | :--- | :--- |
| Extreme opponent reaction | δ⁻ = -1, δ⁺ = 0 | 98% |
| Binary switching | All supporters → 1, opponents → 0 | 73% |
| 5-point scale, 2-step shift | Shift ± 2 categories, truncated | 65% |
| 5-point scale, 1-step shift | Shift ± 1 category, truncated | 57% |
| Normal heterogeneity (σ = 0.05) | δᵢ ~ N(β, 0.05²) | 34% |
| Symmetric effects (d = 0.05) | δ⁺ = +0.05, δ⁻ = -0.05 | 29% |
| Symmetric effects (d = 0.03) | δ⁺ = +0.03, δ⁻ = -0.03 | 15% |

*All rows use the average effect excluding interviewers 7, 37, and 71, -0.021, and, where required, the control mean 0.746. Fractions refer to the class defined by each restriction. Binary switching is contradicted by the observed interior categories. The normal row is a continuous approximation to individual effects on the observed scale; the extreme row is an unaffected fraction. Category shifts assign both classes the control distribution and truncate at the ends of the scale.*

## What would settle it

The favorable share needs a different design. Randomizing whether the group is said to support or oppose the policy separates reactions to the group from a general push away from the middle of the scale: a respondent who favors the group should move in opposite directions under the two cues. Policies with intermediate baseline support, or a finer response scale, leave room for favorable reactions to appear; here 41% of control answers are already at the top. Asking the policy questions without endorsements in an earlier wave would observe each respondent's own shift. Repeated-measures designs in survey experiments have generally not altered treatment effects (Clifford, Sheagley and Piston 2021), although consistency pressure across waves would need to be checked.

## Conclusion

"Low regard" is a reading of a 2.1-point effect. The effect rules out strong disapproval by many respondents, and it is consistent with mild dislike by a few, with indifference, and with a favorable minority offset by a larger unfavorable one. The within-respondent patterns do not require favorable reactions and cannot exclude them up to about 30%. The standard measurement model's 38% is what a normal distribution centered near zero gives, whatever the data. How Pakistanis regard these groups is a question this experiment was not built to answer.

## References

- Blair, Graeme, C. Christine Fair, Neil Malhotra, and Jacob N. Shapiro. 2013. "Poverty and Support for Militant Politics: Evidence from Pakistan." *American Journal of Political Science* 57(1): 30–48. https://doi.org/10.1111/j.1540-5907.2012.00604.x
- Blair, Graeme, Kosuke Imai, and Jason Lyall. 2014. "Comparing and Combining List and Endorsement Experiments: Evidence from Afghanistan." *American Journal of Political Science* 58(4): 1043–1063. https://doi.org/10.1111/ajps.12086
- Bullock, Will, Kosuke Imai, and Jacob N. Shapiro. 2011. "Statistical Analysis of Endorsement Experiments: Measuring Support for Militant Groups in Pakistan." *Political Analysis* 19(4): 363–384. https://doi.org/10.1093/pan/mpr031
- Clifford, Scott, Geoffrey Sheagley, and Spencer Piston. 2021. "Increasing Precision without Altering Treatment Effects: Repeated Measures Designs in Survey Experiments." *American Political Science Review* 115(3): 1048–1065. https://doi.org/10.1017/S0003055421000241
- Lu, Jiannan, Peng Ding, and Tirthankar Dasgupta. 2018. "Treatment Effects on Ordinal Outcomes: Causal Estimands and Sharp Bounds." *Journal of Educational and Behavioral Statistics* 43(5): 540–567. https://doi.org/10.3102/1076998618776435
- Manski, Charles F. 1990. "Nonparametric Bounds on Treatment Effects." *American Economic Review* 80(2): 319–323.
- Nicholson, Stephen P. 2012. "Polarizing Cues." *American Journal of Political Science* 56(1): 52–66. https://doi.org/10.1111/j.1540-5907.2011.00541.x
- Pew Research Center. 2009. *Spring 2009 Pew Global Attitudes Survey*, Pakistan sample. Weighted shares computed from the respondent-level file.
- Rosenfeld, Bryn, Kosuke Imai, and Jacob N. Shapiro. 2016. "An Empirical Validation Study of Popular Survey Methodologies for Sensitive Questions." *American Journal of Political Science* 60(3): 783–802. https://doi.org/10.1111/ajps.12205
- Shiraito, Yuki, and Kosuke Imai. 2022. *endorse: Bayesian Measurement Models for Analyzing Endorsement Experiments*. R package version 1.6.2. https://CRAN.R-project.org/package=endorse
