### Session 8: Does counterbalancing prevent coups? (De Bruin 2018, Table 3)

################################################################################
### HAVE YOU SET YOUR WORKING DIRECTORY TO THE COURSE FOLDER??? ################
### If not: setwd([put the file path to your course folder here]) ##############
### Windows users: escape \ (\\ instead of \), or replace \ with / #############
################################################################################


### Run the script from the course folder. Data: data/esd_preventingcoups_data.dta

### Packages we will need
library(dplyr) # data manipulation
library(haven) # to read Stata files (.dta)
library(sandwich) # for robust standard errors
library(lmtest) # for robust standard errors
library(stargazer) # to make regression output look nicer

# Step 1: load the data
coups <- read_dta("data/esd_preventingcoups_data.dta")

## Step 1.1: What kind of data? Countries, years, rows

length(unique(coups$country)) # how many countries?
range(coups$year) # what is the time frame?
nrow(coups) # how many observations in total?

### look at the panel:
coups %>%
  group_by(country) %>%
  summarise(first = min(year), last = max(year), years = n()) %>%
  print(n=65)

### What do you notice about the panel (apart from the fact that Argentina is misspelled)?


### The variables we need:
### attempt:          1 = coup attempt in the FOLLOWING year
### newcb:            1 = a new counterweight was created this year
### counterbalancing: log(1 + number of counterweights) 

### A little side quest: Why does De Bruin use the log of the number of counterweights + 1?

# Step 2: linear probability model with the Model 3 variables

## The function you need is lm(), which is simply the function to estimate an OLS regression.
## Fill in the formula in line 50 with the correct elements. Remember, the logic is:
### lpm <- lm([dependent_variable] ~ [independent_variable] + [independent_variable], data = data_set)

lpm <- lm()
summary(lpm)

### What is the average effect of a new counterbalancing force on a coup attempt the following year? 
### Is it significant? What is the substantive interpretation?

# Step 3: logit, Table 3 Model 3

## The function you need is glm(), which stands for generalized linear model.
## Fill in the formula in line 63 with the correct elements. The logic is:
## logit <- glm([dependent_variable] ~ [independent_variable] + [independent_variable], data = [data_set], family="binomial")

logit <- glm(attempt ~ counterbalancing + newcb, data=coups, family="binomial")
summary(logit)

### What is the effect of a new counterbalancing force on a coup attempt the following year? 
### Is it significant? What is the substantive interpretation?

## Step 3.1: Predicted probabilities
## Create fake data to see what the model's predictions are for each combination:
profiles <- data.frame(counterbalancing = log(1+1), newcb = c(0, 1))

### Why do we set counterbalancing to log(1+1)? What does newcb = c(0,1) do? 
### Look at:

profiles 

### What do we compare? 

## Use the predict function to get probabilities from the LPM and the Logit. 
## The logic is: predict([model_name], newdata=[name of fake data], type="response")

predict() # predicted probabilities from the LPM
predict() # predicted probabilities from the Logit

## Step 3.2: Average marginal effect of a new counterweight (logit)
coups_0 <- coups
coups_0$newcb <- 0
coups_1 <- coups
coups_1$newcb <- 1
p_0 <- predict(logit, newdata = coups_0, type = "response")
p_1 <- predict(logit, newdata = coups_1, type = "response")
mean(p_1 - p_0)

### What does the block of code from 87 to 93 do?


## Step 3.3: naive standard errors and standard errors clustered by country
coeftest(logit) # naive
coeftest(logit, vcov = vcovCL(logit, cluster = ~country)) # robust
coeftest(lpm) # naive
coeftest(lpm, vcov = vcovCL(lpm, cluster = ~country)) # robust

### What happens to the standard errors if you compare the naive to the robust version?

# Step 4: country fixed effects (each country compared with itself, the within comparison)

## Country fixed effects: add an indicator (0/1) variable for each country.
## Each country gets its own baseline coup risk, so each country-year is
## compared with that country's own normal level, not with other countries.
## Everything about a country that does not change over time drops out.

## How? Put factor(country) in the regression.
## factor() tells R that country is a category, not a number. R then makes
## one 0/1 dummy per country and leaves one country out as the reference

## Step 4.1: Specify the formula for a fixed-effects LPM in line 119

fe_lpm <- lm()
fe_lpm_robust <- coeftest(fe_lpm, vcov = vcovCL(fe_lpm, cluster = ~country)) # SEs clustered by country

### To make the presentation nicer

stargazer(fe_lpm_robust, type="text", no.space = T)

### How many countries are in the regression? Do not count them (unless you want to), use:

nrow(fe_lpm_robust) # this number, minus 3 is the number of countries (minus 3 because we have 2 IVs and the constant)

### Why this number? If we wanted to interpret 
### the country dummies, what do they tell us?


## Step 4.2: Specify the formula for a fixed-effects logit in line 128. The logic is:
## fe_logit <- glm([dependent_variable] ~ [independent_variable] + [independent_variable] + factor([fe_variable]), data = [data_set], family="binomial")

fe_logit <- glm()
fe_logit_robust <- coeftest(fe_logit, vcov = vcovCL(fe_logit, cluster = ~country))

### To make the presentation nicer

stargazer(fe_logit_robust, type="text", no.space = T)

## Step 4.3: Average marginal effect of a new counterweight (fixed-effects logit)
coups_0 <- coups
coups_0$newcb <- 0
coups_1 <- coups
coups_1$newcb <- 1
p_fe_0 <- predict(fe_logit, newdata = coups_0, type = "response")
p_fe_1 <- predict(fe_logit, newdata = coups_1, type = "response")
mean(p_fe_1 - p_fe_0)

# The fixed-effects LPM on the same 45 countries
coups_fe <- coups %>%
  group_by(country) %>%
  filter(sum(attempt) > 0) %>%
  ungroup()
fe_lpm_45 <- lm(attempt ~ counterbalancing + newcb + factor(country),
                data = coups_fe)
coeftest(fe_lpm_45, vcov = vcovCL(fe_lpm_45, cluster = ~country))[2:3, ]
