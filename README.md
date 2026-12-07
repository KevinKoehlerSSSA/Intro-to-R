![](dirpolis_logo_eng.png)

# Data Analysis in R using Agentic AI Assistants
Welcome to the GitHub repository for the Data Analysis in R class (AY 26/27). On this site, you will find code, data, and other material we will use in class.
## Syllabus
- [Syllabus](Syllabus.pdf)

## Before the first class
Please install the following before Friday 23 October:
- R: [cran.r-project.org](https://cran.r-project.org/)
- RStudio: [posit.co/download/rstudio-desktop](https://posit.co/download/rstudio-desktop/)
- OpenCode: [opencode.ai/download](https://opencode.ai/download). The desktop app is the simplest option. No account or paid subscription is needed; we will choose a model and connect OpenCode to your R project together in the first session.

Then download the course folder and **extract** it somewhere you will find it again, for example `Documents` (Windows: right-click the zip, *Extract All*; double-clicking the zip only shows a preview, and nothing will work from there).
- [Course folder (zip)](Data-Analysis-in-R.zip)

To start working, always open the folder like this:
- **RStudio:** double-click `Data-Analysis-in-R.Rproj` inside the folder. RStudio opens in the right place and the Console says `Course project OK`. Never use `setwd()` and never type a path.
- **OpenCode:** double-click `start-opencode.bat` (Windows) or `start-opencode.command` (Mac; the first time, right-click it and choose *Open*). If the OpenCode app is installed instead of the command, the window shows the exact folder to pick with *Open folder* in the app.
- Already have the folder from Session 1? Download the zip again and copy `Data-Analysis-in-R.Rproj`, `.Rprofile`, `AGENTS.md` and the two `start-opencode` files into your existing folder.

No prior programming experience is assumed.

## Data and codebook
In the first part of the class, we will work with data on Tunisia. Below are the codebook and the data of a survey we fielded there in 2022 as well as data files containing the results of the 2014 and 2019 legislative elections in Tunisia.
- [Codebook Tunisia Survey](Codebook-TUN-Survey.pdf)
- [Data Tunisia Survey](tunisia_survey.csv)
- [2014 Electoral Results](res2014.csv)
- [2019 Electoral Results](res2019.csv)

## Sessions
| # | Date | Time | Topic |
|---|------|------|-------|
| 1 | Fri 23 Oct | 16:00–18:00 | Getting set up |
| 2 | Fri 30 Oct | 16:00–18:00 | Data management |
| 3 | Fri 6 Nov | 16:00–18:00 | Visualization |
| 4 | Fri 13 Nov | 14:00–16:00 | Hypothesis testing |
| 5 | Mon 16 Nov | 16:00–18:00 | Exploring data |
| 6 | Mon 23 Nov | 16:00–18:00 | Linear regression |
| 7 | Mon 30 Nov | 09:00–11:00 | Replication I: U.S. Soft-Power and Foreign Policy Behavior (OLS) |
| 8 | Mon 7 Dec | 16:00–18:00 | Regression models for binary outcomes |
| 9 | Mon 14 Dec | 16:00–18:00 | Final workshop |

The final code file is due on the last day of class, Monday 14 December.

## Slides and code files
### Session 1: Getting set up
- [Slides session 1](Session-1-2026.pdf)
- [Prompts and commands session 1](Session-1-prompts.md)
- [Adding the MiniMax models to OpenCode](OpenCode_MiniMax_setup.pdf)
- Readings: Kennedy and Waggoner 2021, Introduction and Chapter 2.

### Session 2: Data management
- [Slides session 2](Session-2-2026.pdf)
- [Lab instructions session 2](Session-2-Lab-Instructions.pdf)
- [Lab solution session 2](Session-2-Lab-Solution.pdf)
- Readings: Kennedy and Waggoner 2021, Chapter 3.

### Session 3: Visualization
- [Prompts and commands session 3](Session-3-prompts.md)
- [In-class activity: correct, but misleading (figures, scripts, data)](Session-3-gallery/)
- [Annotated Lab 2 student script: what went right, and why the table has only conflict years](Session-3-Lab-2-annotated-script.R)
- Readings: Kennedy and Waggoner 2021, Chapter 4.
- [ggplot2 cheat sheet](https://github.com/rstudio/cheatsheets/blob/main/data-visualization.pdf)

### Session 4: Hypothesis testing
- [Prompts and commands session 4](Session-4-prompts.md)
- Reading: [*Could It Be Chance? A plain-language guide to hypothesis testing*](Reader-Hypothesis-Testing.pdf) (course reader). Read Sections 1–6 before class; Sections 7–10 and the appendix (your Session 3 figures, with comments) after.
- Annotated Step 5 scripts from Session 3, one per figure in the reader appendix: [A](Session-4-annotated-script-A.R) · [B](Session-4-annotated-script-B.R) · [C](Session-4-annotated-script-C.R) · [D](Session-4-annotated-script-D.R) · [E](Session-4-annotated-script-E.R) · [F1](Session-4-annotated-script-F1.R) · [F2](Session-4-annotated-script-F2.R) · [G](Session-4-annotated-script-G.R). Lines starting with `# >>` are my comments.
- Optional: Kennedy and Waggoner 2021, Chapter 7, sections 7.1–7.3.
- Data: we keep working with [lab2_full_table.csv](Session-3-gallery/lab2_full_table.csv). Put a copy in your project's `data/` folder. It is also in the updated course folder zip.
- New from this session: OpenCode may still run scripts to test them, but every script now shows its plots in RStudio instead of only saving them to files. Open the script in RStudio and run it line by line with Ctrl+Enter (Mac: Cmd+Enter); plots appear in the Plots pane. To get this behaviour, copy the new `AGENTS.md` from the [course folder zip](Data-Analysis-in-R.zip) into your course folder, replacing the old one.

### Session 5: Exploring data
- Readings: Kennedy and Waggoner 2021, Chapter 6.
- Code for the first hour (hypothesis testing, step by step): [session5_recap.R](session5_recap.R). It reads `data/lab2_full_table.csv`.

### Session 6: Linear regression
- [Slides session 6](Session-6-2026-merged.pdf): the session slides, with the ten-students example (slides S3.1 to S6.5) after slide 6.5.
- Reading: Section 11, "From a gap to a line: linear regression", of the course reader [*Could It Be Chance?*](Reader-Hypothesis-Testing.pdf). The reader has been updated with this new section: download it again.
- Readings: Kennedy and Waggoner 2021, Chapter 7 (focus on section 7.5 Ordinary Least Squares Regression).
- Code: [session6_regression.R](session6_regression.R). Put it in your project's `scripts/` folder and run it line by line.
- Data: [data_2011-07-26.dta](data_2011-07-26.dta), the replication data of Goldsmith and Horiuchi (2012). Put it in your project's `data/` folder.
- A second, smaller example for sections 3 to 6 (ten students, every step by hand): [slides](Session-6-students.pdf) and code [session6_students_regressions.R](session6_students_regressions.R). It needs no data file.
- Extra code: [session6_push_pull.R](session6_push_pull.R) lists all 58 countries with their products: who pushes the slope up and who pulls it down.

### Session 7: Replication I: U.S. Soft-Power and Foreign Policy Behavior

We will reproduce the analysis in the article below. Make sure to read it carefully before class.

-  Goldsmith, Benjamin E. and Yusaku Horiuchi. 2012. "In Search of Soft Power: Does Foreign Public Opinion Matter for US Foreign Policy?" *World Politics* 64 (3): 555-585. [doi:10.1017/S0043887112000123](https://www.cambridge.org/core/journals/world-politics/article/in-search-of-soft-power-does-foreign-public-opinion-matter-for-us-foreign-policy/0C9DB5A0FB1EF43767932DE4E2C4DCEF)
-  The data are available [here](https://github.com/joshuaalley/cross-sectional-ols)
- [Slides session 7](Session-7-2026.pdf): the regression recap (how sure can we be about 15.78?) and the introduction to panel data.
- [Lab instructions session 7](Session-7-Lab.md): reproduce Models 5 and 6 and write up a regression table with a short interpretation.
- Reading: Section 12, "Panel structure: the same units, again and again", of the course reader [*Could It Be Chance?*](Reader-Hypothesis-Testing.pdf). The reader has been updated with this new section: download it again.

### Session 8: Regression models for binary outcomes
- Main reading: Section 13, "Yes or no: from a straight line to logistic regression", of the course reader [*Could It Be Chance?*](Reader-Hypothesis-Testing.pdf). The reader has been updated with this new section: download it again.
- Additional reading: Kennedy and Waggoner 2021, Chapter 7 (focus on section 7.6 Binary Response Models).
-  De Bruin, Erica. 2018. "Preventing Coups d'état: How Counterbalancing Works." *Journal of Conflict Resolution* 62 (7): 1433–58. [doi: 10.1177/0022002717692652](https://doi.org/10.1177/0022002717692652)
-  The data are available at the [journal website](https://journals.sagepub.com/doi/abs/10.1177/0022002717692652)
- [Code session 8](session8_coups.R): the R script we use in class.
- [Data session 8](esd_preventingcoups_data.dta): De Bruin's replication data. Save it in the `data` folder of your course folder.
- [Lab session 8](session8_lab.R): the lab worksheet, with gaps to fill. Save it in the `scripts` folder of your course folder and open it in RStudio.

### Session 9: Final workshop
- [Final assessment](Final-Assessment.pdf): what to prepare. **Send your replication package (code and data) to kevin.koehler@santannapisa.it by Friday 11 December**, then present and explain your work in class on Monday 14 December.

Slides and code for each session will be posted here before class.

## Easy extras
- [Easy extras](Easy-extras.md): short videos, games and web pages on the topics of the class. Optional.

## Previous years
- [AY 24/25 materials](AY_24-25.md)
