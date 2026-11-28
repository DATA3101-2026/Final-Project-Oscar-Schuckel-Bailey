# Data Dictionary

This file explains the cleaned data in `data/clean/`. There are two kinds of files. The PUMF files hold one row per survey respondent. The RTRA files are summary tables from Statistics Canada's full survey files. I use the RTRA tables to check how accurate the public PUMF files are.

Every file is saved as a `.csv` and an `.rds`. The `.rds` version keeps age, sex, education and marital status as factors when it's loaded into R.

---

## 1. PUMF clean files

| File | Survey | Respondents |
|---|---|---|
| `CCHS_2002_clean` | Canadian Community Health Survey 2002, Cycle 1.2: Mental Health and Well-being | 36,984 |
| `CCHS_2012_clean` | Canadian Community Health Survey 2012: Mental Health | 25,113 |
| `MHACS_2022_clean` | Mental Health and Access to Care Survey 2022 | 9,861 |

The three files have the same 10 columns, and I coded every variable the same way in each year, so they can be stacked into one dataset with `rbind()`. Each survey used its own codes for "don't know", "refused" and "not stated" (7/8/9, 99 or 999). I recoded all of them to `NA`.

| Variable | Description | Source variable (2002 / 2012 / 2022) | Type | Values | Missing % (2002 / 2012 / 2022) | How it was recoded |
|---|---|---|---|---|---|---|
| `survey_year` | Year of the survey | added | number | 2002, 2012, 2022 | 0 / 0 / 0 | Added so the years can be told apart after stacking |
| `master_weight` | Survey weight | WTSB_M / WTS_M / WTS_M | number | how many Canadians each respondent represents | 0 / 0 / 0 | Not changed |
| `mental_health` | Self-rated mental health | SCRB_082 / SCR_082 / GEN_08B | number, 1–5 | 1 = poor, 2 = fair, 3 = good, 4 = very good, 5 = excellent | 0.1 / 0.1 / 0.4 | Reversed so that a higher score means better mental health |
| `belonging_community` | Sense of belonging to the local community | GENB_10 / GEN_10 / GEN_10 | number, 1–4 | 1 = very weak, 2 = somewhat weak, 3 = somewhat strong, 4 = very strong | 0.3 / 0.7 / 3.3 | Reversed so that a higher score means stronger belonging |
| `physical_activity` | Physically active | PACBDFM / PHSFPPA / PHSFPPA | 0/1 | 0 = no, 1 = yes | 0.0 / 0.1 / 1.1 | 2002: 0–3 activity sessions a month = 0, 4 or more = 1. 2012 and 2022 were already yes/no |
| `spiritual_belief_importance` | Spiritual or religious beliefs are important | SPVB_1 / SPT_01 / SPI_01 | 0/1 | 0 = no, 1 = yes | 0.9 / 0.5 / 2.5 | 2002 was already yes/no. In 2012 and 2022, "very" or "somewhat" important = 1, and "not very" or "not at all" = 0 |
| `age` | Age group | DHHBGAGE / DHHGAGE / DHHGAGE | factor | "15-19", "20-24", "25-29", "30-34", "35-44", "45-54", "55-64", "65+" | 0 / 0 / 0 | 2002 and 2012 had 14 age groups, which I combined to match the 8 groups in 2022 |
| `sex` | Sex (2002, 2012) or gender (2022) | DHHB_SEX / DHH_SEX / GENDER | factor | 1 = male, 2 = female (2022: men+, women+) | 0 / 0 / 0.2 | Not changed |
| `level_education` | Highest level of education | EDUBDR04 / EDUDR04 / EDU_05 | factor | 1 = less than high school, 2 = high school or some post-secondary, 3 = post-secondary graduate | 0.6 / 0.4 / 2.4 | Combined into 3 levels, because 2022 has no "some post-secondary" category |
| `marital_status` | Marital status | DHHBGMS / DHHGMS / DHHGMS | factor | 1 = married, 2 = common-law, 3 = widowed, separated or divorced, 4 = single | 0.1 / 0.3 / 0.6 | 2012 and 2022 have 5 codes in different orders. I mapped both onto the 4 groups used in 2002 |

---

## 2. RTRA clean files

RTRA (Real Time Remote Access) runs my SAS scripts on Statistics Canada's full survey files and sends back weighted tables only, not individual answers. The raw tables are in `data/raw/RTRA/`. `RTRA_cleaning.R` recodes them to the same codes as the PUMF variables above, so the two sources can be compared side by side.

| File | What it holds |
|---|---|
| `RTRA_oneway` | The % of people in each category, for each study variable and year (52 rows) |
| `RTRA_mental_health` | Only the mental health rows from `RTRA_oneway` (15 rows) |
| `RTRA_mental_health_by_age` | The % rating their mental health fair or poor, by age group and year (24 rows) |

| Column | Meaning |
|---|---|
| `survey_year` | 2002, 2012 or 2022 |
| `variable` | Which study variable the row is about (same names as the PUMF columns) |
| `code`, `label` | The category, using the PUMF codes |
| `count` | Weighted number of people (rounded by Statistics Canada) |
| `pct` | % of valid answers in that category |
| `pct_se` | Standard error of `pct` |
| `quality` | Statistics Canada's quality grade (a = best) |
| `pct_ci_low`, `pct_ci_high` | 95% confidence interval: `pct` ± 1.96 × `pct_se` |
| `age_group`, `pct_fair_poor` | (by-age table only) the 8 PUMF age groups, and (fair + poor) ÷ valid answers in that group |

When I had to add RTRA categories together to match the PUMF coding, the standard error couldn't be worked out from the table. Those rows have `NA` for `pct_se`, `quality` and the CI. The by-age table has no standard errors at all.

---

## 3. Variables missing between RTRA and PUMF

The PUMF files have every variable in every year. The RTRA tables don't:

| Variable | 2002 RTRA | 2012 RTRA | 2022 RTRA |
|---|---|---|---|
| Mental health | yes | yes | yes |
| Belonging | yes | yes | yes |
| Physical activity | yes | **no** | **no** |
| Spiritual importance | yes | **no** | **no** |
| Sex | yes | yes | yes (sex, not gender) |
| Education | yes | only post-secondary graduates | yes |
| Marital status | yes | yes | **no** |

I also requested RTRA tables for age (single years) and household income. They're kept in `data/raw/RTRA/` but aren't cleaned. Age is used through the mental health by age table instead, and I dropped income from the study.

---

## 4. Challenges when comparing

- **Only 2002 is a true check.** The 2002 RTRA file is the same survey as the 2002 PUMF. For 2012 and 2022, RTRA didn't have the mental health surveys, so I used the closest available files: the 2012 Annual CCHS and the 2022 CCHS Provincial file. These are different samples, so some gap between RTRA and PUMF is expected in those years.
- **Physical activity changed questions.** 2002 asks how many times a month someone did a leisure activity, while 2012 and 2022 ask about any moderate or vigorous activity in the past 7 days. The 0/1 variable is as close as I could make them, but it isn't identical.
- **Spiritual importance changed format.** It's a yes/no question in 2002 and a 4-point scale in 2012 and 2022.
- **Sex vs gender.** The 2022 PUMF only has gender, while every other file measures sex.
- **2012 RTRA education** only reports post-secondary graduates (about 58%), so I can only compare it as post-secondary graduate vs not.
- **2022 RTRA education labels** (EDDVR3) still need to be confirmed against the CCHS 2022 data dictionary (see GitHub issue).
- **Age groups.** To match 2022, the 2002 and 2012 age groups were combined, so finer age detail is lost.
