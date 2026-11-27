# RTRA formatting file -- AI REFERENCE / ANSWER KEY
#
# Written by Claude (AI) - see AI use log.
# This is a finished version of RTRA_cleaning.R, same sections, same style,
# so I can compare my own "YOUR TURN" code against it AFTER trying it myself.
# Outputs are saved with a "_reference" suffix so they never overwrite mine.
#
# Things to know about RTRA files:
#   - One csv = one table. Columns: <VARIABLE>, _COUNT_, _QI_, _SE_, _CILB_, _CIUB_, _BSWCNT_
#   - read.csv() renames columns starting with "_", so _COUNT_ becomes X_COUNT_, _SE_ becomes X_SE_ etc.
#   - _COUNT_ is a WEIGHTED estimate (number of Canadians represented), not number of respondents.
#   - The first row of every table has a blank code: that row is the TOTAL, not a category.
#   - Counts and percentages can be added together; SEs can NOT.
#     So when categories are regrouped (sections 5, 7, 8), pct_se and the CI are set to NA.
#
# Job number in the file names = survey year:
#   RTRA1435559 = 2002,  RTRA9502154 = 2012,  RTRA2686305 = 2022

library(car)


# ===== 1. WORKED EXAMPLE: self-rated mental health (SRMH), 2002 =====

SRMH_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_SRMH.csv", header = TRUE, stringsAsFactors = FALSE)

SRMH_2002_valid <- subset(SRMH_2002_raw, SCRB_082 >= 1 & SCRB_082 <= 5)   # drops total row and 7/8
SRMH_2002_total <- sum(SRMH_2002_valid$X_COUNT_)

SRMH_2002 <- data.frame(
  survey_year = 2002,
  variable    = "mental_health",
  code        = SRMH_2002_valid$SCRB_082,
  label       = recode(SRMH_2002_valid$SCRB_082, "1 = 'Excellent'; 2 = 'Very good'; 3 = 'Good'; 4 = 'Fair'; 5 = 'Poor'"),
  count       = SRMH_2002_valid$X_COUNT_,
  pct         = SRMH_2002_valid$X_COUNT_ / SRMH_2002_total * 100,
  pct_se      = SRMH_2002_valid$X_SE_ / SRMH_2002_total * 100,
  quality     = SRMH_2002_valid$X_QI_
)

SRMH_2002$pct_ci_low  <- SRMH_2002$pct - 1.96 * SRMH_2002$pct_se
SRMH_2002$pct_ci_high <- SRMH_2002$pct + 1.96 * SRMH_2002$pct_se

SRMH_2002
sum(SRMH_2002$pct)


# ===== 2. SRMH, 2012 and 2022 =====

# --- 2012 ---
SRMH_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_SRMH.csv", header = TRUE, stringsAsFactors = FALSE)

SRMH_2012_valid <- subset(SRMH_2012_raw, GEN_02B >= 1 & GEN_02B <= 5)     # drops total row and 7/8/9
SRMH_2012_total <- sum(SRMH_2012_valid$X_COUNT_)

SRMH_2012 <- data.frame(
  survey_year = 2012,
  variable    = "mental_health",
  code        = SRMH_2012_valid$GEN_02B,
  label       = recode(SRMH_2012_valid$GEN_02B, "1 = 'Excellent'; 2 = 'Very good'; 3 = 'Good'; 4 = 'Fair'; 5 = 'Poor'"),
  count       = SRMH_2012_valid$X_COUNT_,
  pct         = SRMH_2012_valid$X_COUNT_ / SRMH_2012_total * 100,
  pct_se      = SRMH_2012_valid$X_SE_ / SRMH_2012_total * 100,
  quality     = SRMH_2012_valid$X_QI_
)

SRMH_2012$pct_ci_low  <- SRMH_2012$pct - 1.96 * SRMH_2012$pct_se
SRMH_2012$pct_ci_high <- SRMH_2012$pct + 1.96 * SRMH_2012$pct_se

sum(SRMH_2012$pct)

# --- 2022 ---
SRMH_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_SRMH.csv", header = TRUE, stringsAsFactors = FALSE)

SRMH_2022_valid <- subset(SRMH_2022_raw, GEN_05 >= 1 & GEN_05 <= 5)       # drops total row and 9
SRMH_2022_total <- sum(SRMH_2022_valid$X_COUNT_)

SRMH_2022 <- data.frame(
  survey_year = 2022,
  variable    = "mental_health",
  code        = SRMH_2022_valid$GEN_05,
  label       = recode(SRMH_2022_valid$GEN_05, "1 = 'Excellent'; 2 = 'Very good'; 3 = 'Good'; 4 = 'Fair'; 5 = 'Poor'"),
  count       = SRMH_2022_valid$X_COUNT_,
  pct         = SRMH_2022_valid$X_COUNT_ / SRMH_2022_total * 100,
  pct_se      = SRMH_2022_valid$X_SE_ / SRMH_2022_total * 100,
  quality     = SRMH_2022_valid$X_QI_
)

SRMH_2022$pct_ci_low  <- SRMH_2022$pct - 1.96 * SRMH_2022$pct_se
SRMH_2022$pct_ci_high <- SRMH_2022$pct + 1.96 * SRMH_2022$pct_se

sum(SRMH_2022$pct)


# ===== 3. Sense of belonging to local community (SBLC), all years =====

SBLC_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_SBLC.csv", header = TRUE, stringsAsFactors = FALSE)
SBLC_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_SBLC.csv", header = TRUE, stringsAsFactors = FALSE)
SBLC_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_SBLC.csv", header = TRUE, stringsAsFactors = FALSE)

# --- 2002 ---
SBLC_2002_valid <- subset(SBLC_2002_raw, GENB_10 >= 1 & GENB_10 <= 4)
SBLC_2002_total <- sum(SBLC_2002_valid$X_COUNT_)

SBLC_2002 <- data.frame(
  survey_year = 2002,
  variable    = "belonging_community",
  code        = SBLC_2002_valid$GENB_10,
  label       = recode(SBLC_2002_valid$GENB_10, "1 = 'Very strong'; 2 = 'Somewhat strong'; 3 = 'Somewhat weak'; 4 = 'Very weak'"),
  count       = SBLC_2002_valid$X_COUNT_,
  pct         = SBLC_2002_valid$X_COUNT_ / SBLC_2002_total * 100,
  pct_se      = SBLC_2002_valid$X_SE_ / SBLC_2002_total * 100,
  quality     = SBLC_2002_valid$X_QI_
)
SBLC_2002$pct_ci_low  <- SBLC_2002$pct - 1.96 * SBLC_2002$pct_se
SBLC_2002$pct_ci_high <- SBLC_2002$pct + 1.96 * SBLC_2002$pct_se
sum(SBLC_2002$pct)

# --- 2012 ---
SBLC_2012_valid <- subset(SBLC_2012_raw, GEN_10 >= 1 & GEN_10 <= 4)
SBLC_2012_total <- sum(SBLC_2012_valid$X_COUNT_)

SBLC_2012 <- data.frame(
  survey_year = 2012,
  variable    = "belonging_community",
  code        = SBLC_2012_valid$GEN_10,
  label       = recode(SBLC_2012_valid$GEN_10, "1 = 'Very strong'; 2 = 'Somewhat strong'; 3 = 'Somewhat weak'; 4 = 'Very weak'"),
  count       = SBLC_2012_valid$X_COUNT_,
  pct         = SBLC_2012_valid$X_COUNT_ / SBLC_2012_total * 100,
  pct_se      = SBLC_2012_valid$X_SE_ / SBLC_2012_total * 100,
  quality     = SBLC_2012_valid$X_QI_
)
SBLC_2012$pct_ci_low  <- SBLC_2012$pct - 1.96 * SBLC_2012$pct_se
SBLC_2012$pct_ci_high <- SBLC_2012$pct + 1.96 * SBLC_2012$pct_se
sum(SBLC_2012$pct)

# --- 2022 ---
SBLC_2022_valid <- subset(SBLC_2022_raw, GEN_20 >= 1 & GEN_20 <= 4)
SBLC_2022_total <- sum(SBLC_2022_valid$X_COUNT_)

SBLC_2022 <- data.frame(
  survey_year = 2022,
  variable    = "belonging_community",
  code        = SBLC_2022_valid$GEN_20,
  label       = recode(SBLC_2022_valid$GEN_20, "1 = 'Very strong'; 2 = 'Somewhat strong'; 3 = 'Somewhat weak'; 4 = 'Very weak'"),
  count       = SBLC_2022_valid$X_COUNT_,
  pct         = SBLC_2022_valid$X_COUNT_ / SBLC_2022_total * 100,
  pct_se      = SBLC_2022_valid$X_SE_ / SBLC_2022_total * 100,
  quality     = SBLC_2022_valid$X_QI_
)
SBLC_2022$pct_ci_low  <- SBLC_2022$pct - 1.96 * SBLC_2022$pct_se
SBLC_2022$pct_ci_high <- SBLC_2022$pct + 1.96 * SBLC_2022$pct_se
sum(SBLC_2022$pct)


# ===== 4. Sex, all years =====

Sex_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Sex.csv", header = TRUE, stringsAsFactors = FALSE)
Sex_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Sex.csv", header = TRUE, stringsAsFactors = FALSE)
Sex_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_Sex.csv", header = TRUE, stringsAsFactors = FALSE)

# --- 2002 ---
Sex_2002_valid <- subset(Sex_2002_raw, DHHB_SEX >= 1 & DHHB_SEX <= 2)     # only drops the total row
Sex_2002_total <- sum(Sex_2002_valid$X_COUNT_)

Sex_2002 <- data.frame(
  survey_year = 2002,
  variable    = "sex",
  code        = Sex_2002_valid$DHHB_SEX,
  label       = recode(Sex_2002_valid$DHHB_SEX, "1 = 'Male'; 2 = 'Female'"),
  count       = Sex_2002_valid$X_COUNT_,
  pct         = Sex_2002_valid$X_COUNT_ / Sex_2002_total * 100,
  pct_se      = Sex_2002_valid$X_SE_ / Sex_2002_total * 100,
  quality     = Sex_2002_valid$X_QI_
)
Sex_2002$pct_ci_low  <- Sex_2002$pct - 1.96 * Sex_2002$pct_se
Sex_2002$pct_ci_high <- Sex_2002$pct + 1.96 * Sex_2002$pct_se
sum(Sex_2002$pct)

# --- 2012 ---
Sex_2012_valid <- subset(Sex_2012_raw, DHH_SEX >= 1 & DHH_SEX <= 2)
Sex_2012_total <- sum(Sex_2012_valid$X_COUNT_)

Sex_2012 <- data.frame(
  survey_year = 2012,
  variable    = "sex",
  code        = Sex_2012_valid$DHH_SEX,
  label       = recode(Sex_2012_valid$DHH_SEX, "1 = 'Male'; 2 = 'Female'"),
  count       = Sex_2012_valid$X_COUNT_,
  pct         = Sex_2012_valid$X_COUNT_ / Sex_2012_total * 100,
  pct_se      = Sex_2012_valid$X_SE_ / Sex_2012_total * 100,
  quality     = Sex_2012_valid$X_QI_
)
Sex_2012$pct_ci_low  <- Sex_2012$pct - 1.96 * Sex_2012$pct_se
Sex_2012$pct_ci_high <- Sex_2012$pct + 1.96 * Sex_2012$pct_se
sum(Sex_2012$pct)

# --- 2022 ---
Sex_2022_valid <- subset(Sex_2022_raw, DHH_SEX >= 1 & DHH_SEX <= 2)
Sex_2022_total <- sum(Sex_2022_valid$X_COUNT_)

Sex_2022 <- data.frame(
  survey_year = 2022,
  variable    = "sex",
  code        = Sex_2022_valid$DHH_SEX,
  label       = recode(Sex_2022_valid$DHH_SEX, "1 = 'Male'; 2 = 'Female'"),
  count       = Sex_2022_valid$X_COUNT_,
  pct         = Sex_2022_valid$X_COUNT_ / Sex_2022_total * 100,
  pct_se      = Sex_2022_valid$X_SE_ / Sex_2022_total * 100,
  quality     = Sex_2022_valid$X_QI_
)
Sex_2022$pct_ci_low  <- Sex_2022$pct - 1.96 * Sex_2022$pct_se
Sex_2022$pct_ci_high <- Sex_2022$pct + 1.96 * Sex_2022$pct_se
sum(Sex_2022$pct)


# ===== 5. Education, all years =====

Edu_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Edu.csv", header = TRUE, stringsAsFactors = FALSE)
Edu_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Edu.csv", header = TRUE, stringsAsFactors = FALSE)
Edu_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_Edu.csv", header = TRUE, stringsAsFactors = FALSE)

# --- 2002: regrouped to the 3 PUMF groups, so counts are summed and SE is NA ---
Edu_2002_valid <- subset(Edu_2002_raw, EDUBDR04 >= 1 & EDUBDR04 <= 4)     # drops total row and 9
Edu_2002_valid$group <- recode(Edu_2002_valid$EDUBDR04, "1 = 1; 2 = 2; 3 = 2; 4 = 3")
Edu_2002_total <- sum(Edu_2002_valid$X_COUNT_)

Edu_2002_count <- c(sum(subset(Edu_2002_valid, group == 1)$X_COUNT_),
                    sum(subset(Edu_2002_valid, group == 2)$X_COUNT_),
                    sum(subset(Edu_2002_valid, group == 3)$X_COUNT_))

Edu_2002 <- data.frame(
  survey_year = 2002,
  variable    = "level_education",
  code        = c(1, 2, 3),
  label       = c("< high school", "high school/some post-sec", "post-sec grad"),
  count       = Edu_2002_count,
  pct         = Edu_2002_count / Edu_2002_total * 100,
  pct_se      = NA,      # SEs can't be added when categories are combined
  quality     = NA
)
Edu_2002$pct_ci_low  <- NA
Edu_2002$pct_ci_high <- NA
sum(Edu_2002$pct)

# --- 2012: EDU_4A codes 1-7. Code 96 (valid skip) is EXCLUDED here with 97/98/99.
#     If the codebook says 96 = "no post-secondary", change the subset to keep it.
Edu_2012_valid <- subset(Edu_2012_raw, EDU_4A >= 1 & EDU_4A <= 7)
Edu_2012_total <- sum(Edu_2012_valid$X_COUNT_)

Edu_2012 <- data.frame(
  survey_year = 2012,
  variable    = "level_education",
  code        = Edu_2012_valid$EDU_4A,
  label       = Edu_2012_valid$EDU_4A,   # REPLACE with labels from the 2012 codebook
  count       = Edu_2012_valid$X_COUNT_,
  pct         = Edu_2012_valid$X_COUNT_ / Edu_2012_total * 100,
  pct_se      = Edu_2012_valid$X_SE_ / Edu_2012_total * 100,
  quality     = Edu_2012_valid$X_QI_
)
Edu_2012$pct_ci_low  <- Edu_2012$pct - 1.96 * Edu_2012$pct_se
Edu_2012$pct_ci_high <- Edu_2012$pct + 1.96 * Edu_2012$pct_se
sum(Edu_2012$pct)

# --- 2022: EDDVR3 codes 1-3, special code 9 ---
Edu_2022_valid <- subset(Edu_2022_raw, EDDVR3 >= 1 & EDDVR3 <= 3)
Edu_2022_total <- sum(Edu_2022_valid$X_COUNT_)

Edu_2022 <- data.frame(
  survey_year = 2022,
  variable    = "level_education",
  code        = Edu_2022_valid$EDDVR3,
  label       = Edu_2022_valid$EDDVR3,   # REPLACE with labels from the 2022 codebook
  count       = Edu_2022_valid$X_COUNT_,
  pct         = Edu_2022_valid$X_COUNT_ / Edu_2022_total * 100,
  pct_se      = Edu_2022_valid$X_SE_ / Edu_2022_total * 100,
  quality     = Edu_2022_valid$X_QI_
)
Edu_2022$pct_ci_low  <- Edu_2022$pct - 1.96 * Edu_2022$pct_se
Edu_2022$pct_ci_high <- Edu_2022$pct + 1.96 * Edu_2022$pct_se
sum(Edu_2022$pct)


# ===== 6. Household income, all years =====

Income_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Income.csv", header = TRUE, stringsAsFactors = FALSE)
Income_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Income.csv", header = TRUE, stringsAsFactors = FALSE)
Income_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_Income.csv", header = TRUE, stringsAsFactors = FALSE)

# --- 2002: codes 1-11 (9 is a REAL bracket), special code 99 ---
Income_2002_valid <- subset(Income_2002_raw, INCBDHH >= 1 & INCBDHH <= 11)
Income_2002_total <- sum(Income_2002_valid$X_COUNT_)

Income_2002 <- data.frame(
  survey_year = 2002,
  variable    = "income",
  code        = Income_2002_valid$INCBDHH,
  label       = Income_2002_valid$INCBDHH,   # REPLACE with labels from the 2002 codebook
  count       = Income_2002_valid$X_COUNT_,
  pct         = Income_2002_valid$X_COUNT_ / Income_2002_total * 100,
  pct_se      = Income_2002_valid$X_SE_ / Income_2002_total * 100,
  quality     = Income_2002_valid$X_QI_
)
Income_2002$pct_ci_low  <- Income_2002$pct - 1.96 * Income_2002$pct_se
Income_2002$pct_ci_high <- Income_2002$pct + 1.96 * Income_2002$pct_se
sum(Income_2002$pct)

# --- 2012: codes 1-15, no special codes ---
Income_2012_valid <- subset(Income_2012_raw, INCDHH >= 1 & INCDHH <= 15)
Income_2012_total <- sum(Income_2012_valid$X_COUNT_)

Income_2012 <- data.frame(
  survey_year = 2012,
  variable    = "income",
  code        = Income_2012_valid$INCDHH,
  label       = Income_2012_valid$INCDHH,    # REPLACE with labels from the 2012 codebook
  count       = Income_2012_valid$X_COUNT_,
  pct         = Income_2012_valid$X_COUNT_ / Income_2012_total * 100,
  pct_se      = Income_2012_valid$X_SE_ / Income_2012_total * 100,
  quality     = Income_2012_valid$X_QI_
)
Income_2012$pct_ci_low  <- Income_2012$pct - 1.96 * Income_2012$pct_se
Income_2012$pct_ci_high <- Income_2012$pct + 1.96 * Income_2012$pct_se
sum(Income_2012$pct)

# --- 2022: codes 1-15, no special codes ---
Income_2022_valid <- subset(Income_2022_raw, INCDVHH >= 1 & INCDVHH <= 15)
Income_2022_total <- sum(Income_2022_valid$X_COUNT_)

Income_2022 <- data.frame(
  survey_year = 2022,
  variable    = "income",
  code        = Income_2022_valid$INCDVHH,
  label       = Income_2022_valid$INCDVHH,   # REPLACE with labels from the 2022 codebook
  count       = Income_2022_valid$X_COUNT_,
  pct         = Income_2022_valid$X_COUNT_ / Income_2022_total * 100,
  pct_se      = Income_2022_valid$X_SE_ / Income_2022_total * 100,
  quality     = Income_2022_valid$X_QI_
)
Income_2022$pct_ci_low  <- Income_2022$pct - 1.96 * Income_2022$pct_se
Income_2022$pct_ci_high <- Income_2022$pct + 1.96 * Income_2022$pct_se
sum(Income_2022$pct)


# ===== 7. Marital status (2002 and 2012 only - not in the 2022 request) =====

Marit_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Marit.csv", header = TRUE, stringsAsFactors = FALSE)
Marit_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Marit.csv", header = TRUE, stringsAsFactors = FALSE)

# 4 PUMF groups: 1 = married, 2 = common-law, 3 = widowed/sep/div, 4 = single
# (assumes 3 = widowed, 4 = separated, 5 = divorced - check the codebook)

# --- 2002 ---
Marit_2002_valid <- subset(Marit_2002_raw, DHHB_MS >= 1 & DHHB_MS <= 6)   # drops total row and 97/98
Marit_2002_valid$group <- recode(Marit_2002_valid$DHHB_MS, "1 = 1; 2 = 2; 3:5 = 3; 6 = 4")
Marit_2002_total <- sum(Marit_2002_valid$X_COUNT_)

Marit_2002_count <- c(sum(subset(Marit_2002_valid, group == 1)$X_COUNT_),
                      sum(subset(Marit_2002_valid, group == 2)$X_COUNT_),
                      sum(subset(Marit_2002_valid, group == 3)$X_COUNT_),
                      sum(subset(Marit_2002_valid, group == 4)$X_COUNT_))

Marit_2002 <- data.frame(
  survey_year = 2002,
  variable    = "marital_status",
  code        = c(1, 2, 3, 4),
  label       = c("Married", "Common-law", "Widowed/separated/divorced", "Single"),
  count       = Marit_2002_count,
  pct         = Marit_2002_count / Marit_2002_total * 100,
  pct_se      = NA,
  quality     = NA
)
Marit_2002$pct_ci_low  <- NA
Marit_2002$pct_ci_high <- NA
sum(Marit_2002$pct)

# --- 2012 ---
Marit_2012_valid <- subset(Marit_2012_raw, DHH_MS >= 1 & DHH_MS <= 6)     # drops total row and 97/98/99
Marit_2012_valid$group <- recode(Marit_2012_valid$DHH_MS, "1 = 1; 2 = 2; 3:5 = 3; 6 = 4")
Marit_2012_total <- sum(Marit_2012_valid$X_COUNT_)

Marit_2012_count <- c(sum(subset(Marit_2012_valid, group == 1)$X_COUNT_),
                      sum(subset(Marit_2012_valid, group == 2)$X_COUNT_),
                      sum(subset(Marit_2012_valid, group == 3)$X_COUNT_),
                      sum(subset(Marit_2012_valid, group == 4)$X_COUNT_))

Marit_2012 <- data.frame(
  survey_year = 2012,
  variable    = "marital_status",
  code        = c(1, 2, 3, 4),
  label       = c("Married", "Common-law", "Widowed/separated/divorced", "Single"),
  count       = Marit_2012_count,
  pct         = Marit_2012_count / Marit_2012_total * 100,
  pct_se      = NA,
  quality     = NA
)
Marit_2012$pct_ci_low  <- NA
Marit_2012$pct_ci_high <- NA
sum(Marit_2012$pct)


# ===== 8. Physical activity (2002 only) =====

Phys_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Phys.csv", header = TRUE, stringsAsFactors = FALSE)

Phys_2002_valid <- subset(Phys_2002_raw, PACBDFM >= 0 & PACBDFM <= 222)   # drops total row and 999
Phys_2002_valid$group <- recode(Phys_2002_valid$PACBDFM, "0:3 = 0; 4:222 = 1")
Phys_2002_total <- sum(Phys_2002_valid$X_COUNT_)

Phys_2002_count <- c(sum(subset(Phys_2002_valid, group == 0)$X_COUNT_),
                     sum(subset(Phys_2002_valid, group == 1)$X_COUNT_))

Phys_2002 <- data.frame(
  survey_year = 2002,
  variable    = "physical_activity",
  code        = c(0, 1),
  label       = c("Inactive (0-3 times/month)", "Active (4+ times/month)"),
  count       = Phys_2002_count,
  pct         = Phys_2002_count / Phys_2002_total * 100,
  pct_se      = NA,
  quality     = NA
)
Phys_2002$pct_ci_low  <- NA
Phys_2002$pct_ci_high <- NA
sum(Phys_2002$pct)


# ===== 9. Spiritual values (SB, 2002 only) =====

SB_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_SB.csv", header = TRUE, stringsAsFactors = FALSE)

SB_2002_valid <- subset(SB_2002_raw, SPVB_1 >= 1 & SPVB_1 <= 2)           # drops total row and 7/8/9
SB_2002_total <- sum(SB_2002_valid$X_COUNT_)

SB_2002 <- data.frame(
  survey_year = 2002,
  variable    = "spiritual_belief_importance",
  code        = SB_2002_valid$SPVB_1,
  label       = recode(SB_2002_valid$SPVB_1, "1 = 'Yes'; 2 = 'No'"),
  count       = SB_2002_valid$X_COUNT_,
  pct         = SB_2002_valid$X_COUNT_ / SB_2002_total * 100,
  pct_se      = SB_2002_valid$X_SE_ / SB_2002_total * 100,
  quality     = SB_2002_valid$X_QI_
)
SB_2002$pct_ci_low  <- SB_2002$pct - 1.96 * SB_2002$pct_se
SB_2002$pct_ci_high <- SB_2002$pct + 1.96 * SB_2002$pct_se
sum(SB_2002$pct)


# ===== 10. Mental health by age group (SRMH x Age cross-tabs) =====

SRMH_Age_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_SRMH_Age.csv", header = TRUE, stringsAsFactors = FALSE)
SRMH_Age_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_SRMH_Age.csv", header = TRUE, stringsAsFactors = FALSE)
SRMH_Age_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_SRMH_Age.csv", header = TRUE, stringsAsFactors = FALSE)

age_group_labels <- c("15-19", "20-24", "25-29", "30-34", "35-44", "45-54", "55-64", "65+")

# --- 2002 ---
# both columns must be real codes: drops totals (blank SRMH or blank age) and SRMH 7/8
SRMH_Age_2002_valid <- subset(SRMH_Age_2002_raw, SCRB_082 >= 1 & SCRB_082 <= 5 & DHHB_AGE >= 15)
SRMH_Age_2002_valid$age_group <- recode(SRMH_Age_2002_valid$DHHB_AGE, "15:19 = 1; 20:24 = 2; 25:29 = 3; 30:34 = 4; 35:44 = 5; 45:54 = 6; 55:64 = 7; 65:hi = 8")

SRMH_Age_2002 <- data.frame(
  survey_year   = 2002,
  age_group     = age_group_labels,
  pct_fair_poor = c(
    sum(subset(SRMH_Age_2002_valid, age_group == 1 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 1)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 2 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 2)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 3 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 3)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 4 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 4)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 5 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 5)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 6 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 6)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 7 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 7)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2002_valid, age_group == 8 & SCRB_082 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2002_valid, age_group == 8)$X_COUNT_) * 100
  )
)
SRMH_Age_2002

# --- 2012 ---
SRMH_Age_2012_valid <- subset(SRMH_Age_2012_raw, GEN_02B >= 1 & GEN_02B <= 5 & DHH_AGE >= 15)
SRMH_Age_2012_valid$age_group <- recode(SRMH_Age_2012_valid$DHH_AGE, "15:19 = 1; 20:24 = 2; 25:29 = 3; 30:34 = 4; 35:44 = 5; 45:54 = 6; 55:64 = 7; 65:hi = 8")

SRMH_Age_2012 <- data.frame(
  survey_year   = 2012,
  age_group     = age_group_labels,
  pct_fair_poor = c(
    sum(subset(SRMH_Age_2012_valid, age_group == 1 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 1)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 2 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 2)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 3 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 3)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 4 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 4)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 5 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 5)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 6 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 6)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 7 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 7)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2012_valid, age_group == 8 & GEN_02B >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2012_valid, age_group == 8)$X_COUNT_) * 100
  )
)
SRMH_Age_2012

# --- 2022 ---
SRMH_Age_2022_valid <- subset(SRMH_Age_2022_raw, GEN_05 >= 1 & GEN_05 <= 5 & AWCAGE >= 15)
SRMH_Age_2022_valid$age_group <- recode(SRMH_Age_2022_valid$AWCAGE, "15:19 = 1; 20:24 = 2; 25:29 = 3; 30:34 = 4; 35:44 = 5; 45:54 = 6; 55:64 = 7; 65:hi = 8")

SRMH_Age_2022 <- data.frame(
  survey_year   = 2022,
  age_group     = age_group_labels,
  pct_fair_poor = c(
    sum(subset(SRMH_Age_2022_valid, age_group == 1 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 1)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 2 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 2)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 3 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 3)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 4 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 4)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 5 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 5)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 6 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 6)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 7 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 7)$X_COUNT_) * 100,
    sum(subset(SRMH_Age_2022_valid, age_group == 8 & GEN_05 >= 4)$X_COUNT_) / sum(subset(SRMH_Age_2022_valid, age_group == 8)$X_COUNT_) * 100
  )
)
SRMH_Age_2022


# ===== 11. Stack and save =====

# Just mental health, all years
RTRA_mental_health <- rbind(SRMH_2002, SRMH_2012, SRMH_2022)
table(RTRA_mental_health$survey_year, RTRA_mental_health$label)

# All one-way tables together (they share the same columns)
RTRA_oneway <- rbind(SRMH_2002, SRMH_2012, SRMH_2022,
                     SBLC_2002, SBLC_2012, SBLC_2022,
                     Sex_2002, Sex_2012, Sex_2022,
                     Edu_2002, Edu_2012, Edu_2022,
                     Income_2002, Income_2012, Income_2022,
                     Marit_2002, Marit_2012,
                     Phys_2002,
                     SB_2002)
table(RTRA_oneway$variable, RTRA_oneway$survey_year)

# Mental health by age group, all years
RTRA_mental_health_by_age <- rbind(SRMH_Age_2002, SRMH_Age_2012, SRMH_Age_2022)
RTRA_mental_health_by_age

# Saved with "_reference" so these never overwrite my own outputs
write.csv(RTRA_mental_health, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health_reference.csv", row.names = FALSE)
saveRDS(RTRA_mental_health, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health_reference.rds")

write.csv(RTRA_oneway, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_oneway_reference.csv", row.names = FALSE)
saveRDS(RTRA_oneway, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_oneway_reference.rds")

write.csv(RTRA_mental_health_by_age, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health_by_age_reference.csv", row.names = FALSE)
saveRDS(RTRA_mental_health_by_age, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health_by_age_reference.rds")
