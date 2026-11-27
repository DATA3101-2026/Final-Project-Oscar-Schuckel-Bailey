# RTRA formatting file
#
# Cleans the Statistics Canada RTRA frequency tables (CCHS 2002, 2012, 2022).
# Section 1 is a worked example written with help from Claude (AI) - see AI use log.
# Every "# YOUR TURN:" section is mine to write, by copying the worked example.
# (RTRA_cleaning_AI_reference.R is a finished AI version to compare against afterwards.)
#
# Things to know about RTRA files:
#   - One csv = one table. Columns: <VARIABLE>, _COUNT_, _QI_, _SE_, _CILB_, _CIUB_, _BSWCNT_
#   - read.csv() renames columns starting with "_", so _COUNT_ becomes X_COUNT_, _SE_ becomes X_SE_ etc.
#   - _COUNT_ is a WEIGHTED estimate (number of Canadians represented), not number of respondents.
#   - The first row of every table has a blank code: that row is the TOTAL, not a category.
#   - Counts and percentages can be added together; SEs can NOT.
#
# Job number in the file names = survey year:
#   RTRA1435559 = 2002,  RTRA9502154 = 2012,  RTRA2686305 = 2022

library(car)


# ===== 1. WORKED EXAMPLE: self-rated mental health (SRMH), 2002 =====

# Read the table. Same read.csv() as in PUMF_cleaning.R, but with the full path instead of file.choose()
SRMH_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_SRMH.csv", header = TRUE, stringsAsFactors = FALSE)

SRMH_2002_raw   # print it: the first column is SCRB_082, the codes are 1-5 plus 7 and 8, row 1 is the total

# Keep only the real answers (codes 1-5).
# This drops the total row (its code is NA, and subset() drops NA rows)
# and the special codes 7 = don't know and 8 = refused.
SRMH_2002_valid <- subset(SRMH_2002_raw, SCRB_082 >= 1 & SCRB_082 <= 5)

# Total number of people with a real answer = the bottom of the percentage
SRMH_2002_total <- sum(SRMH_2002_valid$X_COUNT_)

# Build the clean table, same idea as data.frame() in PUMF_cleaning.R
SRMH_2002 <- data.frame(
  survey_year = 2002,                                   # so the years can be stacked later
  variable    = "mental_health",                        # which question this table is
  code        = recode(SRMH_2002_valid$SCRB_082, "1 = 5; 2 = 4; 3 = 3; 4 = 2; 5 = 1"),               # PUMF code: 5 = excellent
  label       = recode(SRMH_2002_valid$SCRB_082, "1 = 'Excellent'; 2 = 'Very good'; 3 = 'Good'; 4 = 'Fair'; 5 = 'Poor'"),  # code -> words
  count       = SRMH_2002_valid$X_COUNT_,               # weighted count (Canadians represented)
  pct         = SRMH_2002_valid$X_COUNT_ / SRMH_2002_total * 100,  # percent of valid answers
  pct_se      = SRMH_2002_valid$X_SE_ / SRMH_2002_total * 100,     # SE of that percent (approximate)
  quality     = SRMH_2002_valid$X_QI_                   # StatCan grade: a = best ... e = use with caution
)

# 95% CI = percent plus/minus 1.96 standard errors
SRMH_2002$pct_ci_low  <- SRMH_2002$pct - 1.96 * SRMH_2002$pct_se
SRMH_2002$pct_ci_high <- SRMH_2002$pct + 1.96 * SRMH_2002$pct_se

SRMH_2002          # print to check
sum(SRMH_2002$pct) # check: should be 100


# ===== 2. SRMH, 2012 and 2022 =====

SRMH_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_SRMH.csv", header = TRUE, stringsAsFactors = FALSE)
# YOUR TURN:
#   - first column is GEN_02B (not SCRB_082)
#   - keep codes 1-5; drop the total row and special codes 7, 8, 9
#   - total, data.frame() with survey_year = 2012, CI lines, check sum = 100

SRMH_2012_raw

# subset valid answers
SRMH_2012_valid <- subset(SRMH_2012_raw, GEN_02B >= 1 & GEN_02B <= 5)

# Total number of people with a real answer = the bottom of the percentage
SRMH_2012_total <- sum(SRMH_2012_valid$X_COUNT_)


SRMH_2012 <- data.frame(
  survey_year = 2012,                                   # so the years can be stacked later
  variable    = "mental_health",                        # which question this table is
  code        = recode(SRMH_2012_valid$GEN_02B,  "1 = 5; 2 = 4; 3 = 3; 4 = 2; 5 = 1"),               # PUMF code: 5 = excellent
  label       = recode(SRMH_2012_valid$GEN_02B, "1 = 'Excellent'; 2 = 'Very good'; 3 = 'Good'; 4 = 'Fair'; 5 = 'Poor'"),  # code -> words
  count       = SRMH_2012_valid$X_COUNT_,               # weighted count (Canadians represented)
  pct         = SRMH_2012_valid$X_COUNT_ / SRMH_2012_total * 100,  # percent of valid answers
  pct_se      = SRMH_2012_valid$X_SE_ / SRMH_2012_total * 100,     # SE of that percent (approximate)
  quality     = SRMH_2012_valid$X_QI_                   # StatCan grade: a = best ... e = use with caution
)

# 95% CI = percent plus/minus 1.96 standard errors
SRMH_2012$pct_ci_low  <- SRMH_2012$pct - 1.96 * SRMH_2012$pct_se
SRMH_2012$pct_ci_high <- SRMH_2012$pct + 1.96 * SRMH_2012$pct_se

SRMH_2012          # print to check
sum(SRMH_2012$pct) # check: should be 100



SRMH_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_SRMH.csv", header = TRUE, stringsAsFactors = FALSE)
# YOUR TURN:
#   - first column is GEN_05
#   - keep codes 1-5; drop the total row and special code 9
#   - same steps as above, survey_year = 2022

SRMH_2022_raw

SRMH_2022_valid <- subset(SRMH_2022_raw, GEN_05 >= 1 & GEN_05 <= 5)

SRMH_2022_total <- sum(SRMH_2022_valid$X_COUNT_)

SRMH_2022 <- data.frame(
  survey_year = 2022,
  variable    = "mental_health",
  code        = recode(SRMH_2022_valid$GEN_05,   "1 = 5; 2 = 4; 3 = 3; 4 = 2; 5 = 1"),
  label       = recode(SRMH_2022_valid$GEN_05, "1 = 'Excellent'; 2 = 'Very good'; 3 = 'Good'; 4 = 'Fair'; 5 = 'Poor'"),
  count       = SRMH_2022_valid$X_COUNT_,
  pct         = SRMH_2022_valid$X_COUNT_ / SRMH_2022_total * 100,
  pct_se      = SRMH_2022_valid$X_SE_ / SRMH_2022_total * 100,
  quality     = SRMH_2022_valid$X_QI_
)


# 95% CI = percent plus/minus 1.96 standard errors
SRMH_2022$pct_ci_low  <- SRMH_2022$pct - 1.96 * SRMH_2022$pct_se
SRMH_2022$pct_ci_high <- SRMH_2022$pct + 1.96 * SRMH_2022$pct_se

SRMH_2022          # print to check
sum(SRMH_2022$pct) # check: should be 100




# ===== 3. Sense of belonging to local community (SBLC), all years =====

SBLC_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_SBLC.csv", header = TRUE, stringsAsFactors = FALSE)
SBLC_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_SBLC.csv", header = TRUE, stringsAsFactors = FALSE)
SBLC_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_SBLC.csv", header = TRUE, stringsAsFactors = FALSE)
# YOUR TURN (one block per year, like section 1):
#   - first column: GENB_10 (2002), GEN_10 (2012), GEN_20 (2022)
#   - keep codes 1-4. Special codes: 2002 = 7, 8;  2012 = 7, 8, 9;  2022 = 9
#   - labels: 1 = Very strong, 2 = Somewhat strong, 3 = Somewhat weak, 4 = Very weak
#   - variable = "belonging_community"

SBLC_2002_raw
SBLC_2002_valid <- subset(SBLC_2002_raw, GENB_10 >= 1 & GENB_10 <= 4)
SBLC_2002_total <- sum(SBLC_2002_valid$X_COUNT_)

SBLC_2002 <- data.frame(
  survey_year = 2002,
  variable    = "belonging_community",
  code        = recode(SBLC_2002_valid$GENB_10, "1 = 4; 2 = 3; 3 = 2; 4 = 1"),
  label       = recode(SBLC_2002_valid$GENB_10, "1 = 'Very strong'; 2 = 'Somewhat strong'; 3 = 'Somewhat weak'; 4 = 'Very weak'"),
  count       = SBLC_2002_valid$X_COUNT_,
  pct         = SBLC_2002_valid$X_COUNT_ / SBLC_2002_total * 100,
  pct_se      = SBLC_2002_valid$X_SE_ / SBLC_2002_total * 100,
  quality     = SBLC_2002_valid$X_QI_
)


SBLC_2002$pct_ci_low  <- SBLC_2002$pct - 1.96 * SBLC_2002$pct_se
SBLC_2002$pct_ci_high <- SBLC_2002$pct + 1.96 * SBLC_2002$pct_se
sum(SBLC_2002$pct)

SBLC_2012_raw
SBLC_2012_valid <- subset(SBLC_2012_raw, GEN_10 >= 1 & GEN_10 <= 4)
SBLC_2012_total <- sum(SBLC_2012_valid$X_COUNT_)

SBLC_2012 <- data.frame(
  survey_year = 2012,
  variable    = "belonging_community",
  code        = recode(SBLC_2012_valid$GEN_10,  "1 = 4; 2 = 3; 3 = 2; 4 = 1"),
  label       = recode(SBLC_2012_valid$GEN_10, "1 = 'Very strong'; 2 = 'Somewhat strong'; 3 = 'Somewhat weak'; 4 = 'Very weak'"),
  count       = SBLC_2012_valid$X_COUNT_,
  pct         = SBLC_2012_valid$X_COUNT_ / SBLC_2012_total * 100,
  pct_se      = SBLC_2012_valid$X_SE_ / SBLC_2012_total * 100,
  quality     = SBLC_2012_valid$X_QI_
)

SBLC_2012$pct_ci_low  <- SBLC_2012$pct - 1.96 * SBLC_2012$pct_se
SBLC_2012$pct_ci_high <- SBLC_2012$pct + 1.96 * SBLC_2012$pct_se
sum(SBLC_2012$pct)



SBLC_2022_raw
SBLC_2022_valid <- subset(SBLC_2022_raw, GEN_20 >= 1 & GEN_20 <= 4)
SBLC_2022_total <- sum(SBLC_2022_valid$X_COUNT_)

SBLC_2022 <- data.frame(
  survey_year = 2022,
  variable    = "belonging_community",
  code        = recode(SBLC_2022_valid$GEN_20,  "1 = 4; 2 = 3; 3 = 2; 4 = 1"),
  label       = recode(SBLC_2022_valid$GEN_20, "1 = 'Very strong'; 2 = 'Somewhat strong'; 3 = 'Somewhat weak'; 4 = 'Very weak'"),
  count       = SBLC_2022_valid$X_COUNT_,
  pct         = SBLC_2022_valid$X_COUNT_ / SBLC_2022_total * 100,
  pct_se      = SBLC_2022_valid$X_SE_ / SBLC_2022_total * 100,
  quality     = SBLC_2022_valid$X_QI_
)


# 95% CI = percent plus/minus 1.96 standard errors
SBLC_2022$pct_ci_low  <- SBLC_2022$pct - 1.96 * SBLC_2022$pct_se
SBLC_2022$pct_ci_high <- SBLC_2022$pct + 1.96 * SBLC_2022$pct_se

SBLC_2022          # print to check
sum(SBLC_2022$pct) # check: should be 100



# ===== 4. Sex, all years =====

sex_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Sex.csv", header = TRUE, stringsAsFactors = FALSE)
sex_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Sex.csv", header = TRUE, stringsAsFactors = FALSE)
sex_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_Sex.csv", header = TRUE, stringsAsFactors = FALSE)
# YOUR TURN:
#   - first column: DHHB_SEX (2002), DHH_SEX (2012, 2022)
#   - codes 1 = Male, 2 = Female. No special codes, only the total row to drop

sex_2002_raw
sex_2002_valid <- subset(sex_2002_raw, DHHB_SEX >= 1 & DHHB_SEX <= 2)
sex_2002_total <- sum(sex_2002_valid$X_COUNT_)

sex_2002 <- data.frame(
  survey_year = 2002,
  variable    = "sex",
  code        = sex_2002_valid$DHHB_SEX,
  label       = recode(sex_2002_valid$DHHB_SEX, "1 = 'Male'; 2 = 'Female'"),
  count       = sex_2002_valid$X_COUNT_,
  pct         = sex_2002_valid$X_COUNT_ / sex_2002_total * 100,
  pct_se      = sex_2002_valid$X_SE_ / sex_2002_total * 100,
  quality     = sex_2002_valid$X_QI_
)

sex_2002$pct_ci_low  <- sex_2002$pct - 1.96 * sex_2002$pct_se
sex_2002$pct_ci_high <- sex_2002$pct + 1.96 * sex_2002$pct_se
sum(sex_2002$pct)


sex_2012_raw
sex_2012_valid <- subset(sex_2012_raw, DHH_SEX >= 1 & DHH_SEX <= 2)
sex_2012_total <- sum(sex_2012_valid$X_COUNT_)

sex_2012 <- data.frame(
  survey_year = 2012,
  variable    = "sex",
  code        = sex_2012_valid$DHH_SEX,
  label       = recode(sex_2012_valid$DHH_SEX, "1 = 'Male'; 2 = 'Female'"),
  count       = sex_2012_valid$X_COUNT_,
  pct         = sex_2012_valid$X_COUNT_ / sex_2012_total * 100,
  pct_se      = sex_2012_valid$X_SE_ / sex_2012_total * 100,
  quality     = sex_2012_valid$X_QI_
)

sex_2012$pct_ci_low  <- sex_2012$pct - 1.96 * sex_2012$pct_se
sex_2012$pct_ci_high <- sex_2012$pct + 1.96 * sex_2012$pct_se
sum(sex_2012$pct)


sex_2022_raw
sex_2022_valid <- subset(sex_2022_raw, DHH_SEX >= 1 & DHH_SEX <= 2)
sex_2022_total <- sum(sex_2022_valid$X_COUNT_)

sex_2022 <- data.frame(
  survey_year = 2022,
  variable    = "sex",
  code        = sex_2022_valid$DHH_SEX,
  label       = recode(sex_2022_valid$DHH_SEX, "1 = 'Male'; 2 = 'Female'"),
  count       = sex_2022_valid$X_COUNT_,
  pct         = sex_2022_valid$X_COUNT_ / sex_2022_total * 100,
  pct_se      = sex_2022_valid$X_SE_ / sex_2022_total * 100,
  quality     = sex_2022_valid$X_QI_
)

# 95% CI = percent plus/minus 1.96 standard errors
sex_2022$pct_ci_low  <- sex_2022$pct - 1.96 * sex_2022$pct_se
sex_2022$pct_ci_high <- sex_2022$pct + 1.96 * sex_2022$pct_se

sex_2022          # print to check
sum(sex_2022$pct) # check: should be 100




# ===== 5. Education, all years =====

edu_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Edu.csv", header = TRUE, stringsAsFactors = FALSE)
edu_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Edu.csv", header = TRUE, stringsAsFactors = FALSE)
edu_2022_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA2686305_Frequency_Edu.csv", header = TRUE, stringsAsFactors = FALSE)
# YOUR TURN:
#   - 2002 EDUBDR04: codes 1-4, special code 9. Same recode as PUMF_cleaning.R: "1 = 1; 2 = 2; 3 = 2; 4 = 3"
#   - 2012 EDU_4A:   codes 1-7, special codes 96 (valid skip - CHECK CODEBOOK what it means), 97, 98, 99
#   - 2022 EDDVR3:   codes 1-3, special code 9
#   - look up the 2012 and 2022 labels in the codebooks


edu_2002_valid <- subset(edu_2002_raw, EDUBDR04 >= 1 & EDUBDR04 <= 4)     # drops total row and 9
edu_2002_valid$group <- recode(edu_2002_valid$EDUBDR04, "1 = 1; 2 = 2; 3 = 2; 4 = 3")
edu_2002_total <- sum(edu_2002_valid$X_COUNT_)

edu_2002_count <- c(sum(subset(edu_2002_valid, group == 1)$X_COUNT_),
                    sum(subset(edu_2002_valid, group == 2)$X_COUNT_),
                    sum(subset(edu_2002_valid, group == 3)$X_COUNT_))

edu_2002 <- data.frame(
  survey_year = 2002,
  variable    = "level_education",
  code        = c(1, 2, 3),
  label       = c("< high school", "high school/some post-sec", "post-sec grad"),
  count       = edu_2002_count,
  pct         = edu_2002_count / edu_2002_total * 100,
  pct_se      = NA,      # SEs can't be added when categories are combined
  quality     = NA
)

edu_2002$pct_ci_low  <- NA
edu_2002$pct_ci_high <- NA
sum(edu_2002$pct)


# --- 2012: EDU_4A codes 1-7. Code 96 is kept and means no post secondary credential

edu_2012_valid <- subset(edu_2012_raw, (EDU_4A >= 1 & EDU_4A <= 7) | EDU_4A == 96)
edu_2012_valid$group <- recode(edu_2012_valid$EDU_4A, "1:2 = NA; 96 = NA; 3:7 = 3")
edu_2012_total <- sum(edu_2012_valid$X_COUNT_)

edu_2012_count <- sum(subset(edu_2012_valid, group == 3)$X_COUNT_)

edu_2012 <- data.frame(
  survey_year = 2012,
  variable    = "level_education",
  code        = 3,
  label       = "post-sec grad",
  count       = edu_2012_count,
  pct         = edu_2012_count / edu_2012_total * 100,
  pct_se      = NA,
  quality     = NA
)

edu_2012$pct_ci_low  <- NA
edu_2012$pct_ci_high <- NA
sum(edu_2012$pct)

# --- 2022: EDDVR3 codes 1-3, special code 9 ---
edu_2022_valid <- subset(edu_2022_raw, EDDVR3 >= 1 & EDDVR3 <= 3)

edu_2022_total <- sum(edu_2022_valid$X_COUNT_)

edu_2022 <- data.frame(
  survey_year = 2022,
  variable    = "level_education",
  code        = edu_2022_valid$EDDVR3,
  label       = c("< high school", "high school/some post-sec", "post-sec grad"), # labels are unconfirmed until I have 2022 dictionary
  count       = edu_2022_valid$X_COUNT_,
  pct         = edu_2022_valid$X_COUNT_ / edu_2022_total * 100,
  pct_se      = edu_2022_valid$X_SE_ / edu_2022_total * 100,
  quality     = edu_2022_valid$X_QI_
)


edu_2022$pct_ci_low  <- edu_2022$pct - 1.96 * edu_2022$pct_se
edu_2022$pct_ci_high <- edu_2022$pct + 1.96 * edu_2022$pct_se
sum(edu_2022$pct)




# ===== 6. Household income, all years =====

# no longer doing income

# ===== 7. Marital status (2002 and 2012 only - not in the 2022 request) =====

Marit_2002_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA1435559_Frequency_Marit.csv", header = TRUE, stringsAsFactors = FALSE)
Marit_2012_raw <- read.csv("C:/Projects/Mental-Health_Analysis_2026/RTRA_data/Raw/MAD_RTRA_prd_1220239_32892_FromStatCan_DeStatCan20261120125529/RTRA9502154_Frequency_Marit.csv", header = TRUE, stringsAsFactors = FALSE)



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
  code        = recode(SB_2002_valid$SPVB_1, "1 = 1; 2 = 0"),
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
                     sex_2002, sex_2012, sex_2022,
                     edu_2002, edu_2012, edu_2022,
                     Marit_2002, Marit_2012,
                     Phys_2002,
                     SB_2002)
table(RTRA_oneway$variable, RTRA_oneway$survey_year)

# Mental health by age group, all years
RTRA_mental_health_by_age <- rbind(SRMH_Age_2002, SRMH_Age_2012, SRMH_Age_2022)
RTRA_mental_health_by_age


write.csv(RTRA_mental_health, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health.csv", row.names = FALSE)
saveRDS(RTRA_mental_health, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health.rds")

write.csv(RTRA_oneway, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_oneway.csv", row.names = FALSE)
saveRDS(RTRA_oneway, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_oneway.rds")

write.csv(RTRA_mental_health_by_age, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health_by_age.csv", row.names = FALSE)
saveRDS(RTRA_mental_health_by_age, "C:/Projects/Mental-Health_Analysis_2026/Final-Project-Oscar-Schuckel-Bailey/data/clean/RTRA_mental_health_by_age.rds")
