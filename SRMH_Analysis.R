# Primary Hypothesis testing and analysis document

library(psych)
library(correlation)
library(car)
library(ppcor)
library(rstatix)
library(tidyverse)
library(cowplot)

PUMF_2002 <- readRDS("data/clean/CCHS_2002_clean.rds")
PUMF_2012 <- readRDS("data/clean/CCHS_2012_clean.rds")
PUMF_2022 <- readRDS("data/clean/MHACS_2022_clean.rds")


pumf_data <- rbind(PUMF_2002, PUMF_2012, PUMF_2022) # combine all PUMF data into a single dataframe


# check that each level appears in every year
table(pumf_data$age, pumf_data$survey_year)
table(pumf_data$sex, pumf_data$survey_year)
table(pumf_data$level_education, pumf_data$survey_year)
table(pumf_data$marital_status, pumf_data$survey_year)

# Make survey year a factor
pumf_data$year <- factor(pumf_data$survey_year)


# Set up 3 age groups: 15-24, 25-64, 65+. 25-64 will be the comparison group
pumf_data$age_group3 <- car::recode(as.numeric(pumf_data$age), "1:2 = 2; 3:7 = 1; 8 = 3")
pumf_data$age_group3 <- factor(pumf_data$age_group3, levels = 1:3, labels = c("25-64", "15-24", "65+"))


# Word labels for sex, education, and marital status
pumf_data$sex <- factor(pumf_data$sex, levels = 1:2, labels = c("Male", "Female")) # 2022 is gender not sex
pumf_data$level_education <- factor(pumf_data$level_education, levels = 1:3, labels = c("< High School", "High School/some Post-secondary", "Post-Secondary grad"))
pumf_data$marital_status <- factor(pumf_data$marital_status, levels = 1:4, labels = c("Married", "Common-law", "Widowed/separated/divorced", "Single"))

table(pumf_data$age_group3, pumf_data$year)
table(pumf_data$age, pumf_data$age_group3)
levels(pumf_data$age_group3)
nrow(pumf_data)


# ----- Task 1: Describe the samples -----
# Q1.  Which variable has the most missing values in each year?
# Q2.  Is mental health negatively skewed (most people rate it good or better)? Note the skew and kurtosis for the Norman (2010) point in the limitations.
# Q3.  Which factor correlates most with mental health in each year?


# Subset by year
PUMF_data_2002 <- subset(pumf_data, survey_year == 2002)
PUMF_data_2012 <- subset(pumf_data, survey_year == 2012)
PUMF_data_2022 <- subset(pumf_data, survey_year == 2022)


# Describe 2002 Data:
summary(PUMF_data_2002) # gives num NA values
study_vars_2002 <- subset(PUMF_data_2002, select = c(mental_health, belonging_community, physical_activity, spiritual_belief_importance))
correlation(study_vars_2002, p_adjust = "none") # Correlation table for all the varaibles selected in study_vars_2002

# 2002 mental health 
describe(PUMF_data_2002$mental_health) # Descriptive stats
hist(PUMF_data_2002$mental_health) # histogram of SRMH frequency, note this is frequency not a % of responses
table(PUMF_data_2002$mental_health, useNA = "ifany") # n responses for each category
table(PUMF_data_2002$mental_health, useNA = "ifany") / nrow(PUMF_data_2002) * 100  # % responses for each category
# belonging community
describe(PUMF_data_2002$belonging_community)
table(PUMF_data_2002$belonging_community, useNA = "ifany")  
table(PUMF_data_2002$belonging_community, useNA = "ifany") / nrow(PUMF_data_2002) * 100 
# physical activity
describe(PUMF_data_2002$physical_activity)
table(PUMF_data_2002$physical_activity, useNA = "ifany")
table(PUMF_data_2002$physical_activity, useNA = "ifany") / nrow(PUMF_data_2002) * 100 
# spiritual belief
describe(PUMF_data_2002$spiritual_belief_importance)
table(PUMF_data_2002$spiritual_belief_importance, useNA = "ifany") 
table(PUMF_data_2002$spiritual_belief_importance, useNA = "ifany") / nrow(PUMF_data_2002) * 100 
# age
table(PUMF_data_2002$age, useNA = "ifany") 
table(PUMF_data_2002$age, useNA = "ifany") / nrow(PUMF_data_2002) * 100 
# sex
table(PUMF_data_2002$sex, useNA = "ifany") 
table(PUMF_data_2002$sex, useNA = "ifany") / nrow(PUMF_data_2002) * 100 
# Education levels 
table(PUMF_data_2002$level_education, useNA = "ifany") 
table(PUMF_data_2002$level_education, useNA = "ifany") / nrow(PUMF_data_2002) * 100 
# marital status
table(PUMF_data_2002$marital_status, useNA = "ifany") 
table(PUMF_data_2002$marital_status, useNA = "ifany") / nrow(PUMF_data_2002) * 100 


# Describe 2012 data:

summary(PUMF_data_2012) # gives num NA values
study_vars_2012 <- subset(PUMF_data_2012, select = c(mental_health, belonging_community, physical_activity, spiritual_belief_importance))
correlation(study_vars_2012, p_adjust = "none") # correlation table for selected 2012 variables

# 2012 mental health 
describe(PUMF_data_2012$mental_health) # Descriptive stats
hist(PUMF_data_2012$mental_health) # histogram of SRMH frequency, note this is frequency not a % of responses
table(PUMF_data_2012$mental_health, useNA = "ifany") # n responses for each category
table(PUMF_data_2012$mental_health, useNA = "ifany") / nrow(PUMF_data_2012) * 100 # % responses for each category
# belonging community
describe(PUMF_data_2012$belonging_community)
table(PUMF_data_2012$belonging_community, useNA = "ifany") 
table(PUMF_data_2012$belonging_community, useNA = "ifany") / nrow(PUMF_data_2012) * 100 
# physical activity
describe(PUMF_data_2012$physical_activity)
table(PUMF_data_2012$physical_activity, useNA = "ifany")
table(PUMF_data_2012$physical_activity, useNA = "ifany") / nrow(PUMF_data_2012) * 100 
# spiritual belief
describe(PUMF_data_2012$spiritual_belief_importance)
table(PUMF_data_2012$spiritual_belief_importance, useNA = "ifany") 
table(PUMF_data_2012$spiritual_belief_importance, useNA = "ifany") / nrow(PUMF_data_2012) * 100 
# age
table(PUMF_data_2012$age, useNA = "ifany") 
table(PUMF_data_2012$age, useNA = "ifany") / nrow(PUMF_data_2012) * 100 
# sex
table(PUMF_data_2012$sex, useNA = "ifany") 
table(PUMF_data_2012$sex, useNA = "ifany") / nrow(PUMF_data_2012) * 100 
# Education levels 
table(PUMF_data_2012$level_education, useNA = "ifany") 
table(PUMF_data_2012$level_education, useNA = "ifany") / nrow(PUMF_data_2012) * 100 
# marital status
table(PUMF_data_2012$marital_status, useNA = "ifany") 
table(PUMF_data_2012$marital_status, useNA = "ifany") / nrow(PUMF_data_2012) * 100 


# Describe 2022 data:


summary(PUMF_data_2022) # gives num NA values
study_vars_2022 <- subset(PUMF_data_2022, select = c(mental_health, belonging_community, physical_activity, spiritual_belief_importance))
correlation(study_vars_2022, p_adjust = "none") # correlation table for selected 2022 variables

# 2022 mental health 
describe(PUMF_data_2022$mental_health) # Descriptive stats
hist(PUMF_data_2022$mental_health) # histogram of SRMH frequency, note this is frequency not a % of responses
table(PUMF_data_2022$mental_health, useNA = "ifany") # n responses for each category
table(PUMF_data_2022$mental_health, useNA = "ifany") / nrow(PUMF_data_2022) * 100 # % responses for each category
# belonging community
describe(PUMF_data_2022$belonging_community)
table(PUMF_data_2022$belonging_community, useNA = "ifany") 
table(PUMF_data_2022$belonging_community, useNA = "ifany") / nrow(PUMF_data_2022) * 100 
# physical activity
describe(PUMF_data_2022$physical_activity)
table(PUMF_data_2022$physical_activity, useNA = "ifany")
table(PUMF_data_2022$physical_activity, useNA = "ifany") / nrow(PUMF_data_2022) * 100 
# spiritual belief
describe(PUMF_data_2022$spiritual_belief_importance)
table(PUMF_data_2022$spiritual_belief_importance, useNA = "ifany") 
table(PUMF_data_2022$spiritual_belief_importance, useNA = "ifany") / nrow(PUMF_data_2022) * 100 
# age
table(PUMF_data_2022$age, useNA = "ifany") 
table(PUMF_data_2022$age, useNA = "ifany") / nrow(PUMF_data_2022) * 100 
# sex
table(PUMF_data_2022$sex, useNA = "ifany") 
table(PUMF_data_2022$sex, useNA = "ifany") / nrow(PUMF_data_2022) * 100 
# Education levels 
table(PUMF_data_2022$level_education, useNA = "ifany") 
table(PUMF_data_2022$level_education, useNA = "ifany") / nrow(PUMF_data_2022) * 100 
# marital status
table(PUMF_data_2022$marital_status, useNA = "ifany") 
table(PUMF_data_2022$marital_status, useNA = "ifany") / nrow(PUMF_data_2022) * 100 



# ---- H1: ----
# From 2002 to 2022, self-rated mental health fell more among youth (15-24)
# than among adults (25-64) and older adults (65+), mostly between 2012 and 2022.
#1.  Is z for 2002 vs 2012 inside ±2.39, and are the two z's that involve 2022 below −2.39?
#2.  How large is the youth gap in each year, and how much variance does age group explain (R²)?
#3.  Is Fmax under 4?
#4.  Does G1 show the same pattern as the b's: youth and adults close together in 2012, and youth lowest in 2022?



h1_2002 <- lm(mental_health ~ age_group3, data = PUMF_data_2002, weights = master_weight) 
h1_2002 # fitting a linear model with mental health as the outcome/criterion and age group as the predictor
summary(h1_2002)
confint(h1_2002, level = 0.95) # 95% confidence interval for the linear model

plot(h1_2002, ask = FALSE)

h1_2012 <- lm(mental_health ~ age_group3, data = PUMF_data_2012, weights = master_weight)
h1_2012 # fitting a linear model with mental health as the outcome/criterion and age group as the predictor
summary(h1_2012)
confint(h1_2012, level = 0.95) # 95% confidence interval for the linear model

plot(h1_2012, ask = FALSE)

h1_2022 <- lm(mental_health ~ age_group3, data = PUMF_data_2022, weights = master_weight)
h1_2022 # fitting a linear model with mental health as the outcome/criterion and age group as the predictor
summary(h1_2022)
confint(h1_2022, level = 0.95) # 95% confidence interval for the linear model
 
plot(h1_2022, ask = FALSE)


# Save each year's youth gap row (b, SE, t, p) and its Confidence Interval
# Saving the difference in averages between youth and older groups between the linear regression results
gap_2002 <- summary(h1_2002)$coefficients["age_group315-24", ]
gap_2012 <- summary(h1_2012)$coefficients["age_group315-24", ]
gap_2022 <- summary(h1_2022)$coefficients["age_group315-24", ]

h1_gaps <- data.frame( # saving the gap between age groups into a single dataframe for analysis
  year      = c(2002, 2012, 2022), 
  b         = c(gap_2002[1], gap_2012[1], gap_2022[1]), # the raw, unstandardized effect size 
  se        = c(gap_2002[2], gap_2012[2], gap_2022[2]), # standard error of the gap
  r_squared = c(summary(h1_2002)$r.squared, # R^2 (variance) of the effect between outcome/predictor in terms of  the gap between age group
                summary(h1_2012)$r.squared,
                summary(h1_2022)$r.squared)
)
h1_gaps$ci_low  <- h1_gaps$b - 1.96 * h1_gaps$se # computing the lower 95% CI (bottom 2.5%)
h1_gaps$ci_high <- h1_gaps$b + 1.96 * h1_gaps$se # computing the upper 95% CI (top 2.5%)
h1_gaps


# z tests z = (b2 - b1) / sqrt(SE2^2 + SE1^2). for 3 tests Bonferroni to correct multiple comparisons problem |Z| > 2.39

h1_z <- data.frame(
  comparison = c("2002 vs 2012", "2012 vs 2022", "2002 vs 2022"),
  z = c((gap_2012[1] - gap_2002[1]) / sqrt(gap_2012[2]^2 + gap_2002[2]^2), # computing the Z-score between 2002 and 2012 linear models
        (gap_2022[1] - gap_2012[1]) / sqrt(gap_2022[2]^2 + gap_2012[2]^2), # computing the z-score between 2012 and 2022 linear models
        (gap_2022[1] - gap_2002[1]) / sqrt(gap_2022[2]^2 + gap_2002[2]^2)) # computing the z-score between 2002 and 2022 linear models
)

h1_z$significant <- abs(h1_z$z) > 2.39  # 2.39 is the critical value needed to reject Null hypothesis and claim significance at a 95% CI
h1_z
# the Zcritical value is different than a normal 2-tailed t-test in this case because we want to prove significance ACROSS 3 different studies
# Critical threshold is now .05/3 = 0.0167. Which has a tail area of .0167/2 = 0.00833
# the corresponding Zcritical score for a 1 tail of .00833 is +- 2.39, verified independently of any AI recommendations



write.csv(h1_gaps, "H1_youth_gaps.csv", row.names = FALSE) #writing the export csv files
write.csv(h1_z, "H1_z_tests.csv", row.names = FALSE)

# 2002
G1_2002 <- subset(pumf_data, survey_year == 2002, select = c(age_group3, mental_health, master_weight))
G1_2002 <- na.omit(G1_2002)

youth_2002 <- subset(G1_2002, age_group3 == "15-24") # 15-24 represents "youth" in this analysis
adult_2002 <- subset(G1_2002, age_group3 == "25-64") # 25-64 was the chosen range for an adult age group
older_2002 <- subset(G1_2002, age_group3 == "65+") # final and oldest respondent age range

G1_means_2002 <- data.frame(
  year       = 2002,
  age_group3 = c("15-24", "25-64", "65+"),
  mean = c( # population weighted mean
    weighted.mean(youth_2002$mental_health, youth_2002$master_weight), #explanation of population weighted mean is in the following 2012 comments
    weighted.mean(adult_2002$mental_health, adult_2002$master_weight),
    weighted.mean(older_2002$mental_health, older_2002$master_weight)),
  sd = c(
    sd(youth_2002$mental_health),
    sd(adult_2002$mental_health),
    sd(older_2002$mental_health)),
  n = c(nrow(youth_2002), nrow(adult_2002), nrow(older_2002))
)

# 2012
G1_2012 <- subset(pumf_data, survey_year == 2012, select = c(age_group3, mental_health, master_weight))
G1_2012 <- na.omit(G1_2012)

youth_2012 <- subset(G1_2012, age_group3 == "15-24")
adult_2012 <- subset(G1_2012, age_group3 == "25-64")
older_2012 <- subset(G1_2012, age_group3 == "65+")

G1_means_2012 <- data.frame( #building the 9 summary rows needed for the figure 1 (G1)
  year       = 2012,
  age_group3 = c("15-24", "25-64", "65+"),
  mean = c( # population weighted average
    weighted.mean(youth_2012$mental_health, youth_2012$master_weight), # these are population weighted means. 
    weighted.mean(adult_2012$mental_health, adult_2012$master_weight), # NOTE: This is calculated after including the master weights extracted from Statcan
    weighted.mean(older_2012$mental_health, older_2012$master_weight)), # The weights are calculated by Statcan to reflect a better estimate of the Canadian population, not just the individuals who responded to the survey
  sd = c( # standard deviation of sample (not weighted)
    sd(youth_2012$mental_health),
    sd(adult_2012$mental_health),
    sd(older_2012$mental_health)),
  n = c(nrow(youth_2012), nrow(adult_2012), nrow(older_2012)) # number of respondents from the survey. NOT population weighted
)

# 2022
G1_2022 <- subset(pumf_data, survey_year == 2022, select = c(age_group3, mental_health, master_weight))
G1_2022 <- na.omit(G1_2022)

youth_2022 <- subset(G1_2022, age_group3 == "15-24")
adult_2022 <- subset(G1_2022, age_group3 == "25-64")
older_2022 <- subset(G1_2022, age_group3 == "65+")

G1_means_2022 <- data.frame(
  year       = 2022,
  age_group3 = c("15-24", "25-64", "65+"),
  mean = c( # population weighted mean
    weighted.mean(youth_2022$mental_health, youth_2022$master_weight),
    weighted.mean(adult_2022$mental_health, adult_2022$master_weight),
    weighted.mean(older_2022$mental_health, older_2022$master_weight)),
  sd = c( # standard deviation of sample
    sd(youth_2022$mental_health),
    sd(adult_2022$mental_health),
    sd(older_2022$mental_health)),
  n = c(nrow(youth_2022), nrow(adult_2022), nrow(older_2022)) # number of respondents from the 2022 survey, not population weighted
)

# Stack the three years, then SE and 95% CI
g1_data <- rbind(G1_means_2002, G1_means_2012, G1_means_2022)
g1_data$year <- factor(g1_data$year)

g1_data$se      <- g1_data$sd / sqrt(g1_data$n)
g1_data$ci_low  <- g1_data$mean - 1.96 * g1_data$se
g1_data$ci_high <- g1_data$mean + 1.96 * g1_data$se

g1_data
max(g1_data$sd^2) / min(g1_data$sd^2) # Fmax, this is used to test the homogeneity of variance assumption
# the result of 1.40 means that it doesn' violate the assumption of homogeneity

g1 <- ggplot(g1_data, aes(x = year, y = mean, colour = age_group3, group = age_group3)) + 
  geom_line() +
  geom_pointrange(aes(ymin = ci_low, ymax = ci_high)) +
  labs(title = "Self-rated mental health by age group, 2002 to 2022",
       x = "Survey year", y = "Mean self-rated mental health (1 to 5)", colour = "Age group",
       caption = "Source: Statistics Canada, CCHS 2002 and 2012, MHACS 2022 (PUMF)") +
  scale_color_brewer(palette = "Dark2")
g1 # GGplot to visualize mental health trends over time by age groups
ggsave("images/G1_mental_health_by_age.png", g1)






# ----- H2: Protective factors in each year -----
# Hierarchical multiple regression


# In each survey year, belonging, physical activity and spiritual importance together
# explain variance in self-rated mental health beyond age, sex, education and marital
# status (delta R2 > 0). Belonging and physical activity have positive bs.
# Bonferroni for 12 tests (delta R2 + 3 bs, in 3 years): p < .05 / 12 = .004




factors <- c("belonging_community", "physical_activity", "spiritual_belief_importance")


# 2002
H2_2002 <- subset(pumf_data, survey_year == 2002, select = c(mental_health, age, sex, level_education, marital_status,
                                                             belonging_community, physical_activity, spiritual_belief_importance, master_weight)) #subset variables of interest
H2_2002 <- na.omit(H2_2002) # same people in both steps

# step 1: Simultaneous multiple regression predicting SRMH with demographic information
step_one_2002 <- lm(mental_health ~ age + sex + level_education + marital_status,
                    data = H2_2002, weights = master_weight) 
# Step 2:Simultaneous multiple regression predicting SRMH with demographic information and protective factors
step_two_2002 <- lm(mental_health ~ age + sex + level_education + marital_status +
                      belonging_community + physical_activity + spiritual_belief_importance,
                    data = H2_2002, weights = master_weight)

summary(step_one_2002) # Descriptive statistics for the step 1 model
summary(step_two_2002) # descriptive statistics for the step 2 model
confint(step_two_2002, level = 0.95) # confidence interval of r

change_2002 <- anova(step_one_2002, step_two_2002) # Hierarchical multiple regression step comparing the two models F tests (significance of models)
change_2002
delta_r2_2002 <- summary(step_two_2002)$r.squared - summary(step_one_2002)$r.squared 
delta_r2_2002 # subtracts step 1s R^2 from step 2s R^2 to calculate the change in explained variance

plot(step_two_2002, ask = FALSE)
vif(step_two_2002)                # Variance inflation factor - checking for multicollinearity
sum(abs(rstandard(step_two_2002)) > 3)     # number of individuals with Standard residuals more than 3 SDs fro the mean

coefs_2002 <- summary(step_two_2002)$coefficients[factors, ]
ci_2002    <- confint(step_two_2002)[factors, ]


# 2012
H2_2012 <- subset(pumf_data, survey_year == 2012, select = c(mental_health, age, sex, level_education, marital_status,
                                                             belonging_community, physical_activity, spiritual_belief_importance, master_weight))
H2_2012 <- na.omit(H2_2012)

# Step 1: Simultaneous multiple regression predicting SRMH with demographic information
step_one_2012 <- lm(mental_health ~ age + sex + level_education + marital_status,
                    data = H2_2012, weights = master_weight)

# Step 2: Simultaneou multiple regression predicting SRMH with demographic information and protective factors
step_two_2012 <- lm(mental_health ~ age + sex + level_education + marital_status +
                      belonging_community + physical_activity + spiritual_belief_importance,
                    data = H2_2012, weights = master_weight)

summary(step_one_2012)
summary(step_two_2012)
confint(step_two_2012, level = 0.95)

# Hierarchical multiple regression check evaluating the difference between the two models
change_2012 <- anova(step_one_2012, step_two_2012)
change_2012
delta_r2_2012 <- summary(step_two_2012)$r.squared - summary(step_one_2012)$r.squared 
delta_r2_2012# subtracts step 1s R^2 from step 2s R^2 to calculate the change in explained variance

plot(step_two_2012, ask = FALSE)
vif(step_two_2012)
sum(abs(rstandard(step_two_2012)) > 3) # counts the number of respondents with standardized residuals more than 3SDs from the mean

coefs_2012 <- summary(step_two_2012)$coefficients[factors, ]
ci_2012    <- confint(step_two_2012)[factors, ]


# 2022
H2_2022 <- subset(pumf_data, survey_year == 2022, select = c(mental_health, age, sex, level_education, marital_status,
                                                             belonging_community, physical_activity, spiritual_belief_importance, master_weight))
H2_2022 <- na.omit(H2_2022)

step_one_2022 <- lm(mental_health ~ age + sex + level_education + marital_status,
                    data = H2_2022, weights = master_weight)
step_two_2022 <- lm(mental_health ~ age + sex + level_education + marital_status +
                      belonging_community + physical_activity + spiritual_belief_importance,
                    data = H2_2022, weights = master_weight)

summary(step_one_2022)
summary(step_two_2022)
confint(step_two_2022, level = 0.95)

change_2022 <- anova(step_one_2022, step_two_2022)
change_2022
delta_r2_2022 <- summary(step_two_2022)$r.squared - summary(step_one_2022)$r.squared
delta_r2_2022

plot(step_two_2022, ask = FALSE)
vif(step_two_2022)
sum(abs(rstandard(step_two_2022)) > 3)

coefs_2022 <- summary(step_two_2022)$coefficients[factors, ] # grabbing the three rows matching protective factors from the full regression table
ci_2022    <- confint(step_two_2022)[factors, ] # extracts the 95% confidence intervals for those 3 protective factors from the full regression table


# The 12 tests in one table: delta R2 (change in variance explained) then the 3 bs (unstandardized change explained by predictor), for each year
h2_tests <- data.frame(
  year = c(2002, 2002, 2002, 2002, 2012, 2012, 2012, 2012, 2022, 2022, 2022, 2022),
  test = c("Delta R2", "Belonging", "Physical activity", "Spiritual importance"),
  estimate = c(delta_r2_2002, coefs_2002[, 1],
               delta_r2_2012, coefs_2012[, 1],
               delta_r2_2022, coefs_2022[, 1]),
  ci_low   = c(NA, ci_2002[, 1], NA, ci_2012[, 1], NA, ci_2022[, 1]),
  ci_high  = c(NA, ci_2002[, 2], NA, ci_2012[, 2], NA, ci_2022[, 2]),
  p        = c(change_2002$"Pr(>F)"[2], coefs_2002[, 4],
               change_2012$"Pr(>F)"[2], coefs_2012[, 4],
               change_2022$"Pr(>F)"[2], coefs_2022[, 4])
)
h2_tests$significant <- h2_tests$p < .004
h2_tests

write.csv(h2_tests, "H2_tests.csv", row.names = FALSE)


# G2: each factor's b with 95% CI by year (the 9 b rows of the table)
g2_data <- subset(h2_tests, test != "Delta R2")
g2_data$year <- factor(g2_data$year)

g2 <- ggplot(g2_data, aes(x = year, y = estimate)) +
  geom_pointrange(aes(ymin = ci_low, ymax = ci_high)) +
  facet_wrap(~ test) +
  labs(title = "Protective factors and self-rated mental health, 2002 to 2022",
       x = "Survey year", y = "b (points on the 1 to 5 scale), 95% CI",
       caption = "Source: Statistics Canada, CCHS 2002 and 2012, MHACS 2022 (PUMF).\nThe 2002 physical activity and spirituality questions were different.") + 
  geom_hline(yintercept = 0, linetype = "dashed")
g2
ggsave("images/G2_protective_factors.png", g2, width = 8, height = 5, dpi = 300)




# Task 4 - RTRA Check
# Secondary question: do the PUMF weighted % match the RTRA (full file) % for every analysis variable?

RTRA <- readRDS("data/clean/RTRA_oneway.rds")

# ---- 2002 ----
RTRA_2002  <- subset(RTRA, survey_year == 2002)
check_2002 <- data.frame() # empty table, one block of rows added per variable

for (v in unique(RTRA_2002$variable)) { # for loop to iterate through each variable in 2002
  
  # PUMF side: same subset + na.omit as before, for variable v
  pumf_v <- na.omit(subset(PUMF_data_2002, select = c(v, "master_weight"))) # grabs the variable v for the current iteration, corresponding master weights, and omits NA values
  pumf_v$code  <- as.numeric(pumf_v[, v]) # labels (sex, education, marital) back to codes 1, 2, 3...
  pumf_v_total <- sum(pumf_v$master_weight) # bottom of the percentage
  
  # subsets the RTRA variable v's rows for  2002
  rtra_v <- subset(RTRA_2002, variable == v)
  
  # one weighted PUMF percentage for each RTRA code, in the RTRA's order
  pumf_pct <- c()
  for (k in rtra_v$code) {
    pumf_pct <- c(pumf_pct, sum(subset(pumf_v, code == k)$master_weight) / pumf_v_total * 100)
  }
  print(c(v, sum(pumf_pct))) # check: should be 100
  
  check_v <- data.frame( #building a comparison table for variable v pairing PUMF weighted % with RTRA benchmarks
    survey_year = 2002,
    variable    = v,
    code        = rtra_v$code,
    pumf_pct    = pumf_pct,
    pumf_valid_respondents = nrow(pumf_v),
    rtra_pct         = rtra_v$pct,
    rtra_pct_se      = rtra_v$pct_se,
    rtra_pct_ci_low  = rtra_v$pct_ci_low,
    rtra_pct_ci_high = rtra_v$pct_ci_high
  )
  check_2002 <- rbind(check_2002, check_v) # appending variable v's rows onto the comparison table for 2002
}
check_2002

# ---- 2012 ----
RTRA_2012  <- subset(RTRA, survey_year == 2012)
check_2012 <- data.frame()

for (v in unique(RTRA_2012$variable)) {# for loop to iterate through each variable in 2012
  
  pumf_v <- na.omit(subset(PUMF_data_2012, select = c(v, "master_weight")))
  pumf_v$code  <- as.numeric(pumf_v[, v])
  pumf_v_total <- sum(pumf_v$master_weight)
  
  rtra_v <- subset(RTRA_2012, variable == v)
  
  pumf_pct <- c()
  for (k in rtra_v$code) {
    pumf_pct <- c(pumf_pct, sum(subset(pumf_v, code == k)$master_weight) / pumf_v_total * 100)
  }
  print(c(v, sum(pumf_pct))) # education will not be 100: RTRA only gave code 3
  
  check_v <- data.frame( #building a comparison table for variable v pairing PUMF weighted % with RTRA benchmarks
    survey_year = 2012,
    variable    = v,
    code        = rtra_v$code,
    pumf_pct    = pumf_pct,
    pumf_valid_respondents = nrow(pumf_v),
    rtra_pct         = rtra_v$pct,
    rtra_pct_se      = rtra_v$pct_se,
    rtra_pct_ci_low  = rtra_v$pct_ci_low,
    rtra_pct_ci_high = rtra_v$pct_ci_high
  )
  check_2012 <- rbind(check_2012, check_v) # appending variable v's rows onto the comparison table for 2012
}
check_2012

# ---- 2022 ----
RTRA_2022  <- subset(RTRA, survey_year == 2022)
check_2022 <- data.frame()

for (v in unique(RTRA_2022$variable)) { # for loop to iterate through each variable in 2022
  
  pumf_v <- na.omit(subset(PUMF_data_2022, select = c(v, "master_weight"))) # Omit master weights from comparison in every dataset
  pumf_v$code  <- as.numeric(pumf_v[, v])
  pumf_v_total <- sum(pumf_v$master_weight)
  
  rtra_v <- subset(RTRA_2022, variable == v)
  
  pumf_pct <- c()
  for (k in rtra_v$code) {
    pumf_pct <- c(pumf_pct, sum(subset(pumf_v, code == k)$master_weight) / pumf_v_total * 100)
  }
  print(c(v, sum(pumf_pct)))
  
  check_v <- data.frame( #building a comparison table for variable v pairing PUMF weighted % with RTRA benchmarks
    survey_year = 2022,
    variable    = v,
    code        = rtra_v$code,
    pumf_pct    = pumf_pct,
    pumf_valid_respondents = nrow(pumf_v),
    rtra_pct         = rtra_v$pct,
    rtra_pct_se      = rtra_v$pct_se,
    rtra_pct_ci_low  = rtra_v$pct_ci_low,
    rtra_pct_ci_high = rtra_v$pct_ci_high
  )
  check_2022 <- rbind(check_2022, check_v) # appending variable v's rows onto the comparison table for 2022
}
check_2022

# ---- All years together ----
RTRA_check <- rbind(check_2002, check_2012, check_2022)

# Standard Error of each PUMF %, then 95% CI = percent +- 1.96 standard errors
RTRA_check$pumf_pct_se      <- sqrt(RTRA_check$pumf_pct * (100 - RTRA_check$pumf_pct) / RTRA_check$pumf_valid_respondents)
RTRA_check$pumf_pct_ci_low  <- RTRA_check$pumf_pct - 1.96 * RTRA_check$pumf_pct_se
RTRA_check$pumf_pct_ci_high <- RTRA_check$pumf_pct + 1.96 * RTRA_check$pumf_pct_se

# Checks to see if the value is wihti
RTRA_check$rtra_in_pumf_ci <- RTRA_check$rtra_pct >= RTRA_check$pumf_pct_ci_low & RTRA_check$rtra_pct <= RTRA_check$pumf_pct_ci_high # binary result checking if the RTRA variable was in the PUMF CI
RTRA_check$pumf_in_rtra_ci <- RTRA_check$pumf_pct >= RTRA_check$rtra_pct_ci_low & RTRA_check$pumf_pct <= RTRA_check$rtra_pct_ci_high # binary result checking if the PUMF varriable was in the RTRA CI
RTRA_check$gap             <- RTRA_check$rtra_pct - RTRA_check$pumf_pct # calculate the gap between RTRA and PUMF values
RTRA_check$design_effect   <- (RTRA_check$rtra_pct_se / RTRA_check$pumf_pct_se)^2 # ratio of survey variance (RTRA) to PUMF variance

RTRA_check
write.csv(RTRA_check, "RTRA_check.csv", row.names = FALSE)

table(RTRA_check$survey_year, RTRA_check$rtra_in_pumf_ci) # how many RTRA % fall inside the PUMF CI, per year
summary(subset(RTRA_check, survey_year == 2002)$design_effect) # typical design effect in the true validation year

# ---- Plot 3: mental health, PUMF vs RTRA ----
g3_data <- subset(RTRA_check, variable == "mental_health")

g3 <- ggplot(g3_data, aes(x = code, y = pumf_pct)) +
  geom_pointrange(aes(ymin = pumf_pct_ci_low, ymax = pumf_pct_ci_high)) +
  geom_point(aes(y = rtra_pct), colour = "red", shape = 4, size = 3) + # red X = RTRA %
  facet_wrap(~ survey_year) +
  labs(title = "Self-rated mental health: PUMF vs RTRA (full file), 2002 to 2022",
       x = "Self-rated mental health (1 = poor, 5 = excellent)",
       y = "% of valid answers",
       caption = "Black: PUMF % with 95% CI. Red X: RTRA %. Source: Statistics Canada, CCHS 2002 and 2012, MHACS 2022.")
g3
ggsave("images/G3_RTRA_check.png", g3, width = 8, height = 5, dpi = 300)
