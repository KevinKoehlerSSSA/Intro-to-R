# Session 8 Lab: De Bruin's model of coup success
# Erica De Bruin, "Preventing Coups d'etat", Model 2 of Table 2.
#
# This script has gaps, marked ___ . Fill each gap before you run its line.
# Most gaps ask for a number that you read in the output just above.
# Run the script line by line with Ctrl+Enter (Mac: Cmd+Enter) and read
# every output. Running the whole script at once will not work until all
# gaps are filled.
# Stuck on a gap? Ask OpenCode to explain the line, not to fill it in.

library(haven)

# Read the data and keep the coup attempts
coups    <- read_dta("data/esd_preventingcoups_data.dta")
attempts <- subset(coups, attempt == 1)
nrow(attempts)


# ---- Step 1. The model ----

# counterbalancing: number of counterweights, on a log scale
# top: 1 if the coup came from the highest officers
# middle: 1 if it came from middle-ranking officers

# GAP 1: the outcome is a yes or no. Which family tells glm that?
m_full <- glm(success ~ counterbalancing + top + middle,
              data = attempts, family = "___")
summary(m_full)

# GAP 2: turn the coefficients into odds ratios
odds_ratios <- exp(___)
round(odds_ratios, 2)

# GAP 3: copy the odds ratio of top from the line above
or_top <- ___

# By how many percent does a coup by the highest officers change the odds?
(or_top - 1) * 100


# ---- Step 2. Does the model predict well? ----

# GAP 4: above which probability do we say "predicted success"?
# (The weather page used the same cut.)
predicted <- as.numeric(fitted(m_full) > ___)
table(predicted, observed = attempts$success)

# GAP 5: add the two cells where predicted and observed agree
right <- ___ + ___
right / nrow(attempts)

# Somebody who always says "the coup will fail": how often are they right?
table(attempts$success)

# GAP 6: how many attempts failed?
always_fail <- ___
always_fail / nrow(attempts)


# ---- Step 3. Average marginal effects ----

# install.packages("margins")    # once
library(margins)

# factor() tells margins that top and middle are switches: it compares 1 with 0
m_ame <- glm(success ~ counterbalancing + factor(top) + factor(middle),
             data = attempts, family = "binomial")
summary(margins(m_ame))

# GAP 7: copy the AME of top (the row top1), then turn it into points
ame_top <- ___
ame_top * 100


# ---- Your report ----

# Fill in the two sentences, as you would write them in a paper:
#
# A coup led by the highest officers has ___ times the odds of success of
# a coup by low-ranking soldiers. On average, its probability of success
# is ___ points higher.
#
# One more unit of counterbalancing multiplies the odds of success by ___.
# On average, it changes the probability of success by ___ points.


# ---- Step 4, if there is time: plot the average marginal effects ----

# Ask OpenCode:
#   In scripts/session8_lab.R, after Step 3, add a plot of the average
#   marginal effects from summary(margins(m_ame)): one point per variable
#   with its confidence interval as a line, and a vertical line at zero.
#   Use ggplot2. Then explain each line of the new code to me.
