# Easy extras

**Data Analysis in R using Agentic AI Assistants**

> **What this is.** A list of short videos, games and web pages made by other people. They explain the same ideas as our classes (regression, samples, p-values) in an easier and more entertaining way.
>
> **Where to start.** If you only have fifteen minutes, try these three, which are games and need no maths: [*Guess the Correlation*](https://guessthecorrelation.com/), [*Spurious Correlations*](https://tylervigen.com/spurious-correlations) and [*Hack Your Way to Scientific Glory*](https://web.archive.org/web/20221222183157/https://projects.fivethirtyeight.com/p-hacking/).
>
> **In bold:** what we use in class on Monday 7 December. The rest is extra.

## Yes or no outcomes (Sessions 8 and 9)

First come websites to play with, in class or at home. The next headings follow Section 13 of the course reader, *Could It Be Chance?* Examples from political science (elections, wars and coups) come last.

### Play with it in class
 
- **[Logistic Regression, a visual explainer](https://mlu-explain.github.io/logistic-regression/)** · *scroll and click, 10 min*\
  The S-shaped curve, and why a straight line does not work for a yes or no outcome.

### Play with it optionally at home

- **[Logistic regression: log odds, odds and probability](https://csu-statistics.shinyapps.io/logistic_regression_data_generator/)** · *sliders, 10 min*\
  Three panels side by side: the log-odds, the odds and the probability, as in Reader 13.4. Try this:
  1. Move the slope β₁. The log-odds stay a straight line; the odds and the probability bend.
  2. Set x₁ and x₂ one unit apart and move both along together. The odds ratio in the box on the right stays the same; the two probabilities, and the gap between them, do not.

  This is why one odds ratio can describe the whole curve, while a change in probability depends on where you start.
- [A Neural Network Playground](https://playground.tensorflow.org/) · *game, 10 min*\
  A small neural network in the browser. Take it apart until it is close to a logistic regression, and see what it can and cannot do. Try this:
  1. Press the minus sign next to "Hidden layers" until there are none. What is left is close to a logistic regression: a straight line bent into an S.
  2. Pick the data set with two separate clouds of dots and press play. The boundary between orange and blue is a straight line, and it works.
  3. Pick the circle and press play. A straight boundary cannot go round it. Now also click X₁² and X₂² (the squares of the two inputs) and press play again.

  The model is still a logistic regression; the squared variables let its boundary bend.

### First look

- [Machine Learning Crash Course: Logistic Regression](https://www.youtube.com/watch?v=72AHKztZN44) · *video, 3 min*\
  Google: predicting the probability that an email is spam.
- [The Sigmoid Function Explained in 80 Seconds](https://www.youtube.com/shorts/HdiKxlBJLbE) · *short, 1 min*\
  DailyMathVisuals: the S-curve formula and why its output stays between 0 and 1. Machine-learning framing.
- [Machine Learning Crash Course: Logistic Regression](https://developers.google.com/machine-learning/crash-course/logistic-regression) · *reading, 35 min*\
  Same Google's module but with more text and interactive self-tests: sigmoid, log loss, regularisation, with short quizzes. Machine-learning framing.

- [Logistic Regression \[Simply explained\]](https://www.youtube.com/watch?v=C5268D9t9Ak) · *video, 14 min*\
  numiqo; 311,000 views.
- [Logistic Regression (and why it's different from Linear Regression)](https://www.youtube.com/watch?v=3bvM3NyMiE0) · *video, 8 min*\
  In this case, the video touches upon logistic regression with multiple independent variables.  Will a student pass or fail an exam? Why a straight line does a poor job here, and what the S-curve does instead. Swap the exam for a country's decision to send troops to Iraq and you have Reader 13.1.

### A straight line through zeros and ones (Reader 13.2, 13.3 and 13.8)

- [The linear probability model – an introduction](https://www.youtube.com/watch?v=RY31VsA67Uc) · *video, 5 min*\
  The straight line through zeros and ones, as in Reader 13.2.

### Probability, odds and log-odds (Reader 13.4)

- [Odds vs. Probability in One Minute](https://www.youtube.com/watch?v=p1nag2uix4s) · *video, 1 min*\
  Odds and probability are not the same thing.
- [A Guide To Odds Ratios](https://www.youtube.com/watch?v=ixKhS0Silb4) · *video, 7 min*\
  Same material, higher quality but longer. David Spiegelhalter on what odds ratios are, why they are hard to grasp, and how to turn them into something people understand.

### How the curve is found (Reader 13.5)

- [Logistic Regression Details Pt 2: Maximum Likelihood](https://www.youtube.com/watch?v=BfKanl1aSG0) · *video, 10 min*\
  StatQuest: how the S-curve is fitted to the data. Assumes Part 1.

### Reading the numbers (Reader 13.7)

- [Logistic Regression Details Pt1: Coefficients](https://www.youtube.com/watch?v=vN5cNN2-HWE) · *video, 19 min*\
  StatQuest: what the coefficients mean, through two examples (log-odds and log odds ratios).
- [Understanding the Summary Output for a Logistic Regression in R](https://www.youtube.com/watch?v=xl5dZo_BSJk) · *video, 7 min*\
  A walk through the `summary()` output of a logistic regression in R.
- [Logistic Regression in R, Clearly Explained!!!!](https://www.youtube.com/watch?v=C4N3_XJJ-jU) · *video, 17 min*\
  From loading a data set to a graph of predicted probabilities, in R.
- [Marginal Effects for Probit and Logit (and Marginal Effects in R)](https://www.youtube.com/watch?v=lJMO5kqWwIo) · *video, 14 min*\
  How to turn logit coefficients into changes in probability that read like the slope of a straight line, with R code.

### Political science examples

- [Quiz: Let Us Predict Whether You're a Democrat or a Republican](https://www.nytimes.com/interactive/2019/08/08/opinion/sunday/party-polarization-quiz.html) · *quiz, 3 min*\
  Answer a few yes or no questions about yourself (race, religion, age, military service and so on) and watch the predicted probability of being a Democrat change after each answer. It was built from surveys of more than 140,000 Americans. The method is a decision tree, not a logistic regression, but the result is the same kind of number: the probability of a yes or no outcome. The New York Times may ask you to log in.
- [Early Warning Project: Ranking of All Countries](https://earlywarningproject.ushmm.org/ranking-of-all-countries) · *browse, 10 min*\
  The US Holocaust Memorial Museum estimates, for every country, the chance that a new mass killing of civilians begins within the next two years. The model is a logistic regression with more than 30 variables (with a penalty that shrinks the coefficients, called "elastic net"). In an average year only about 1 country in 70 sees a new mass killing, so even the highest estimates are small numbers. In class: pick a country, read its estimate, and ask whether its rank surprises you.
- [VIEWS: conflict forecasts](https://data.viewsforecasting.org/) · *map, 10 min*\
  Uppsala University and PRIO forecast armed conflict for every country and month, up to three years ahead. Set "Indicator" to "Predicted probability of state-based armed conflict" and move the month slider. The models are machine-learning models, not a logistic regression, but they give the same kind of number: the probability of a yes or no event.
- [Coups in Africa, by the numbers (VOA)](https://projects.voanews.com/african-coups/) · *click, 10 min*\
  Every coup attempt in Africa since 1950, successful or failed, in a chart you can click and on a map, from the Powell and Thyne data. The table of success rates by decade is the yes or no outcome of Session 9: does a coup attempt succeed?
- [How Coup d'États REALLY Work](https://www.youtube.com/watch?v=_7nIqdwhdqA) · *video, 16 min*\
  How coups are organised and how rulers try to coup-proof their armies. Background for De Bruin (2018) on counterbalancing in Session 9. The video's sources include Luttwak's coup handbook, Quinlivan's article on coup-proofing and the Powell and Thyne coup data.
- [Coup forecasts for 2014](https://web.archive.org/web/20140131063419/http://dartthrowingchimp.wordpress.com/2014/01/25/coup-forecasts-for-2014/) · *blog post, 10 min; archived copy*\
  Jay Ulfelder, a political scientist, gives every country a probability of a coup attempt in 2014: a world map of risk and a dot plot of the top 40. The forecasts are the average of a logistic regression and a random forest. The risks run from under 0.1 percent to about 27 percent. In the comments a reader asks why he did not use a rare-events logit.
- [When We Say 70 Percent, It Really Means 70 Percent](https://web.archive.org/web/20240109001328/https://fivethirtyeight.com/features/when-we-say-70-percent-it-really-means-70-percent/) · *article, 10 min; archived*\
  What a predicted probability promises. FiveThirtyEight checked thousands of its own forecasts: of the things it gave a 70 percent chance, about 70 percent happened.

---

## Why a line in the data is not yet a cause (Session 7)

- [Spurious Correlations](https://tylervigen.com/spurious-correlations) · *browse, 5 min*\
  Stuff Gena has shown you in class. Nicolas Cage films and drownings in swimming pools move together: prepare your tin foil hats!
- [Simpson's Paradox](https://www.youtube.com/watch?v=ebEkn-BiW5k) · *video, 5 min*\
  minutephysics: a relationship that holds in every group can reverse when the groups are pooled. A third variable can change the sign of a line.

## Lines, slopes and regression (Sessions 6 and 7)

- [9 ML Algorithms in 75 Seconds](https://www.youtube.com/shorts/m1XRJZAoKzw) · *short, 75 sec*\
  Where linear regression sits among the other methods. Also very entertaining!
- [Guess the Correlation](https://guessthecorrelation.com/) · *game, 5 min*\
  A scatterplot appears and you guess how strong the relationship is. You get better quickly.
- [Linear Regression, a visual explainer](https://mlu-explain.github.io/linear-regression/) · *scroll and click, 10 min*\
  Drag the dots and watch the line move.
- [Regression (Crash Course Statistics 32)](https://www.youtube.com/watch?v=WWqE7YHR4Jc) · *video, 12 min*\
  Fast and friendly. The example is likes and comments on a YouTube video.
- [How to perform simple linear regression by hand](https://www.youtube.com/watch?v=GhrxgbQnEEU) · *video, 10 min*\
  Old school style classics. The ten students with test scores and attitudes, calculated in a table – the example taught by Gena in class.
- [Mastering Linear Regression: A Comprehensive Guide](https://medium.com/@vk.viswa/mastering-linear-regression-a-comprehensive-guide-885f1de268c3) · *article*\
  A semi-serious written walk through the whole topic, if you prefer reading.

## Samples, chance and p-values (Sessions 4 to 6)

- [9 Statistics Concepts Explained with Everyday Examples](https://www.youtube.com/shorts/28-uLrcyIeE) · *short, 1 min*\
  Standard deviation and friends in one minute.
- [Interpreting Confidence Intervals](https://rpsychologist.com/d3/CI/) · *click, 5 min*\
  Samples are drawn one after another, each with its interval. The vertical line is the true value; an interval that misses it turns red. The page starts with samples of only 5 cases, and the big slider is the confidence level, not the sample size. Try this:
  1. Leave the slider at 95 and watch for a minute. About 1 interval in 20 misses.
  2. Change "Sample size" (lower down, with − and +) to 10, as for our ten students, and then to 100. The intervals get shorter and more alike. The share that misses stays near 5%.
  3. Now drag the slider to 50. The intervals get shorter, and half of them miss.

  The confidence level says how often the method catches the true value. More confidence costs a wider interval; more cases make it narrower.
- [How to calculate the confidence interval for a sample](https://www.youtube.com/watch?v=jR8fSAeuMvA) · *video*\
  Old school style classics. The calculation by hand, step by step.
- [Understanding p-values through simulation](https://rpsychologist.com/pvalue/) · *click, 5 min*\
  VERY cool animations of observations landing as a standard distribution! Draw sample after sample and watch where the p-values land.
- [Hack Your Way to Scientific Glory (FiveThirtyEight)](https://web.archive.org/web/20221222183157/https://projects.fivethirtyeight.com/p-hacking/) · *game, 10 min; archived copy, loads slowly*\
  Does the US economy do better under Democrats or Republicans? Change which data count until you get p below 0.05 for the answer you want. It works in both directions.
- [Seeing Theory](https://seeing-theory.brown.edu/) · *click, any length*\
  A picture book of probability and statistics that you can play with. Chapter 6 is on regression.

## Figures (Session 3)

- [The Datasaurus Dozen](https://jumpingrivers.github.io/datasauRus/) · *pictures, 3 min*\
  Thirteen data sets. Their summary numbers are almost identical: the same average of x, the same average of y, the same spread and the same correlation. A regression line through any of them comes out almost the same. Then you plot them: one is a dinosaur, one a star, one a circle. The numbers and the line do not show the shape of the data, so plot the data before you trust them. The page shows the pictures; the R code below them is optional.
