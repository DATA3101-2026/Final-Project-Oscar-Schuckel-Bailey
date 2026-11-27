library(car)
library(quest)
library(psych)

source("C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/study_variables.R")
#R script to pull variables of interest, and create raw data files


# ----- Filter raw data -----

# CCHS 2002
CCHS_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/PUMF-Datasets_of_interest/CCHS_2002_Cycle_12_Mental-Health_and_Well-being/Canadian Community Health Survey, 2002 Cycle 12, Mental Health and Well-being.csv", header = TRUE, stringsAsFactors = FALSE)

CCHS_2002_selected <- subset(CCHS_2002_raw, select = c(CCHS_2002_PUMF_variables))

# CCHS 2012
CCHS_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/PUMF-Datasets_of_interest/CCHS_2012_Mental_Health/Canadian Community Health Survey, 2012 Mental Health.csv", header = TRUE, stringsAsFactors = FALSE)

CCHS_2012_selected <- subset(CCHS_2012_raw, select = c(CCHS_2012_PUMF_variables))

# MHACS 2022
MHACS_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/PUMF-Datasets_of_interest/MHACS_2022/Mental Health and Access to Care Survey, 2022 [Canada].csv", header = TRUE, stringsAsFactors = FALSE)

MHACS_2022_selected <- subset(MHACS_2022_raw, select = c(MHACS_2022_PUMF_variables))

 
# Export raw data, filtered variables
write.csv(CCHS_2002_selected, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/raw/CCHS_2002_filtered.csv", row.names = FALSE)
write.csv(CCHS_2012_selected, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/raw/CCHS_2012_filtered.csv", row.names = FALSE)
write.csv(MHACS_2022_selected, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/raw/MHACS_2022_filtered.csv", row.names = FALSE)

# ----- Recoding and prepping CCHS 2002, CCHS 2012, MHACS 2022 -----
#----2002----
CCHS_2002 <- data.frame(
  survey_year = 2002,
  master_weight = CCHS_2002_selected$WTSB_M, # survey master weight, no recode
  mental_health = recode(CCHS_2002_selected$SCRB_082,"1 = 5; 2 = 4; 3 = 3; 4 = 2; 5 = 1; else = NA"), # reversed: 5 = excellent, 1 = poor; 7/8/9 = NA.
  
  belonging_community = recode(CCHS_2002_selected$GENB_10, "1 = 4; 2 = 3; 3 = 2; 4 = 1; else = NA"), # reversed: 4 = very strong, 1 = very weak; 7/8/9 = NA
  physical_activity = recode(CCHS_2002_selected$PACBDFM, "0:3 = 0; 4:222 = 1; 999 = NA"), # 4+ sessions/month = 1 (active), 0-3 = 0; 999 = NA
  
  spiritual_belief_importance = recode(CCHS_2002_selected$SPVB_1, "1 = 1; 2 = 0; 7 = NA; 8 = NA; 9 = NA"), # 1 = yes, 0 = no
  
  age = factor(recode(CCHS_2002_selected$DHHBGAGE, 
               "1 = 1; 2 = 2; 3 = 3; 4 = 4; 5 = 5; 6 = 5; 7 = 6; 8 = 6; 9 = 7; 10 = 7;
               11 = 8; 12 = 8; 13 = 8; 14 = 8")),# 14 groups collapsed to 2022's 8 (15-19 ... 65+)
  sex = factor(recode(CCHS_2002_selected$DHHB_SEX, "1 = 1; 2 = 2")), # 1 = male, 2 = female
  #income = cchs_2002_selected$INCBGHH, # income dropped: control only, not tied to a hypothesis
  level_education = factor(recode(CCHS_2002_selected$EDUBDR04, "1 = 1; 2 = 2; 3 = 2; 4 = 3; 9 = NA")), # 1 = < high school, 2 = high school/some post-sec, 3 = post-sec grad
  marital_status = factor(recode(CCHS_2002_selected$DHHBGMS, "1 = 1; 2 = 2; 3 = 3; 4 = 4; 9 = NA")) # 1 = married, 2 = common-law, 3 = widowed/sep/div, 4 = single
)


# ----2012----

CCHS_2012 <- data.frame(
  survey_year = 2012,
  master_weight = CCHS_2012_selected$WTS_M, # survey master weight, no recode
  mental_health = recode(CCHS_2012_selected$SCR_082, "1 = 5; 2 = 4; 3 = 3; 4 = 2; 5 = 1; else = NA"), # reversed: 5 = excellent, 1 = poor; 7/8/9 = NA
  belonging_community = recode(CCHS_2012_selected$GEN_10, "1 = 4; 2 = 3; 3 = 2; 4 = 1; else = NA"), # reversed: 4 = very strong, 1 = very weak; 7/8/9 = NA
  physical_activity = recode(CCHS_2012_selected$PHSFPPA, "1 = 1; 2 = 0; 9 = NA"), # moderate/vigorous activity past 7 days: 1 = yes, 0 = no
  spiritual_belief_importance = recode(CCHS_2012_selected$SPT_01, "1 = 1; 2 = 1; 3 = 0; 4 = 0; 7 = NA; 8 = NA; 9 = NA"), # very/somewhat important = 1, not very/not at all = 0
  age = factor(recode(CCHS_2012_selected$DHHGAGE,"1 = 1; 2 = 2; 3 = 3; 4 = 4; 5 = 5; 6 = 5; 7 = 6; 8 = 6; 9 = 7; 10 = 7;
                11 = 8; 12 = 8; 13 = 8; 14 = 8")), # 14 groups collapsed to 2022's 8 (15-19 ... 65+)
  sex = factor(recode(CCHS_2012_selected$DHH_SEX, "1 = 1; 2 = 2")), # 1 = male, 2 = female
  #income = cchs_2012_selected$INCGHH, # income dropped: control only, not tied to a hypothesis
  level_education = factor(recode(CCHS_2012_selected$EDUDR04, "1 = 1; 2 = 2; 3 = 2; 4 = 3; 9 = NA")), # 1 = < high school, 2 = high school/some post-sec, 3 = post-sec grad
  marital_status = factor(recode(CCHS_2012_selected$DHHGMS, "1 = 1; 2 = 2; 3 = 3; 4 = 3; 5 = 4; 9 = NA")) # 1 = married, 2 = common-law, 3 = widowed/sep/div, 4 = single
)

# ----2022----

MHACS_2022 <- data.frame(
  survey_year = 2022,
  master_weight = MHACS_2022_selected$WTS_M, # survey master weight, no recode
  mental_health = recode(MHACS_2022_selected$GEN_08B, "1 = 5; 2 = 4; 3 = 3; 4 = 2; 5 = 1; else = NA"), # reversed: 5 = excellent, 1 = poor; 7/8/9 = NA
  belonging_community = recode(MHACS_2022_selected$GEN_10, "1 = 4; 2 = 3; 3 = 2; 4 = 1; else = NA"), # reversed: 4 = very strong, 1 = very weak; 7/8/9 = NA
  physical_activity = recode(MHACS_2022_selected$PHSFPPA, "1 = 1; 2 = 0; 9 = NA"), # moderate/vigorous activity past 7 days: 1 = yes, 0 = no
  spiritual_belief_importance = recode(MHACS_2022_selected$SPI_01, "1 = 1; 2 = 1; 3 = 0; 4 = 0; 7 = NA; 8 = NA; 9 = NA"), # very/somewhat important = 1, not very/not at all = 0
  age = factor(recode(MHACS_2022_selected$DHHGAGE, "01 = 1; 02 = 2; 03 = 3; 04 = 4; 05 = 5; 06 = 6; 07 = 7; 08 = 8")), # already 8 groups, no change
  sex = factor(recode(MHACS_2022_selected$GENDER, "1 = 1; 2 = 2; 9 = NA")), # gender: 1 = men+, 2 = women+
  #income = MHACS_2022_selected$GENDER, # income dropped: control only, not tied to a hypothesis
  level_education = factor(recode(MHACS_2022_selected$EDU_05, "01 = 1; 02 = 2; 03 = 3; 04 = 3; 05 = 3; 06 = 3; 07 = 3; 99 = NA")), # 1 = < high school, 2 = high school/some post-sec, 3 = post-sec grad
  marital_status = factor(recode(MHACS_2022_selected$DHHGMS, "01 = 1; 02 = 2; 03 = 4; 04 = 3; 05 = 3; 99 = NA")) # 1 = married, 2 = common-law, 3 = widowed/sep/div, 4 = single.
)



# ----- Verification: raw vs recoded -----

# CCHS 2002
table(CCHS_2002_selected$SCRB_082, CCHS_2002$mental_health, useNA = "ifany")
table(CCHS_2002_selected$GENB_10,  CCHS_2002$belonging_community,         useNA = "ifany")
table(CCHS_2002$physical_activity, useNA = "ifany")   # expect 1: 30,690 / 0: 6,288 / NA: 6
table(CCHS_2002_selected$SPVB_1,   CCHS_2002$spiritual_belief_importance, useNA = "ifany")
table(CCHS_2002_selected$DHHBGAGE, CCHS_2002$age,                         useNA = "ifany")
table(CCHS_2002_selected$DHHB_SEX, CCHS_2002$sex,                         useNA = "ifany")
table(CCHS_2002_selected$EDUBDR04, CCHS_2002$level_education,             useNA = "ifany")
table(CCHS_2002_selected$DHHBGMS,  CCHS_2002$marital_status,              useNA = "ifany")

# CCHS 2012
table(CCHS_2012_selected$SCR_082, CCHS_2012$mental_health, useNA = "ifany")
table(CCHS_2012_selected$GEN_10,  CCHS_2012$belonging_community,          useNA = "ifany")
table(CCHS_2012_selected$PHSFPPA, CCHS_2012$physical_activity,            useNA = "ifany")
table(CCHS_2012_selected$SPT_01,  CCHS_2012$spiritual_belief_importance,  useNA = "ifany")
table(CCHS_2012_selected$DHHGAGE, CCHS_2012$age,                          useNA = "ifany")
table(CCHS_2012_selected$DHH_SEX, CCHS_2012$sex,                          useNA = "ifany")
table(CCHS_2012_selected$EDUDR04, CCHS_2012$level_education,              useNA = "ifany")
table(CCHS_2012_selected$DHHGMS,  CCHS_2012$marital_status,               useNA = "ifany")

# MHACS 2022
table(MHACS_2022_selected$GEN_08B, MHACS_2022$mental_health, useNA = "ifany")
table(MHACS_2022_selected$GEN_10,  MHACS_2022$belonging_community,         useNA = "ifany")
table(MHACS_2022_selected$PHSFPPA, MHACS_2022$physical_activity,           useNA = "ifany")
table(MHACS_2022_selected$SPI_01,  MHACS_2022$spiritual_belief_importance, useNA = "ifany")
table(MHACS_2022_selected$DHHGAGE, MHACS_2022$age,                         useNA = "ifany")
table(MHACS_2022_selected$GENDER,  MHACS_2022$sex,                         useNA = "ifany")
table(MHACS_2022_selected$EDU_05,  MHACS_2022$level_education,             useNA = "ifany")
table(MHACS_2022_selected$DHHGMS,  MHACS_2022$marital_status,              useNA = "ifany")




write.csv(CCHS_2002, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/CCHS_2002_clean.csv", row.names = FALSE)
saveRDS(CCHS_2002, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/CCHS_2002_clean.rds")

write.csv(CCHS_2012, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/CCHS_2012_clean.csv", row.names = FALSE)
saveRDS(CCHS_2012, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/CCHS_2012_clean.rds")

write.csv(MHACS_2022, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/MHACS_2022_clean.csv", row.names = FALSE)
saveRDS(MHACS_2022, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/MHACS_2022_clean.rds")






