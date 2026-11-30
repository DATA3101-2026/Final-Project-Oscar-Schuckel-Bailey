# How have Mental Health Scores for Youth in Canada changed over Time?

*A Validated Trend Analysis of Three National Mental Health Surveys, 2002 to 2022*

This project is a trend analysis built as a final project for DATA-3101 (Data Acquisition and Organization) and PSYC-3991 (Psychology of Agency), using concepts learned in PSYC-3001 (Advanced Design Analysis).
The aim is to evaluate how self-reported mental health scores have changed over time for youth in Canada, and how they relate to protective factors such as sense of community belonging, exercise and spiritual belief.
The project also evaluates how closely the publicly available microdata (PUMF) match the gated full-file estimates from RTRA.

## Research questions

**Primary:**
How has self-rated mental health among Canadian youth changed from 2002 to 2022 compared with older adults, and how is it associated with protective factors such as community belonging, physical activity and spiritual beliefs?



**H1** (youth trend): 

Test whether the gap in self-rated mental health between youth (15–24) and adults (25–64) grew from 2002 to 2022, mostly between 2012 and 2022, by measuring the gap in each year and comparing it across years.



**H2** (protective factors):

Test whether community belonging, physical activity and spiritual importance explain differences in mental health beyond age, sex, education and marital status in each year, and whether belonging matters most.



**H3** (belonging as a buffer for a decrease in SRMH):

Test whether the drop in youth mental health from 2012 to 2022 was smaller for youth with a stronger sense of community belonging.





**Secondary:**
Does the data obtained through StatCan's Public Use Microdata Files (PUMF) match the full 2002 survey file and independent full-file benchmarks for 2012 and 2022, all accessed through StatCan's Real Time Remote Access (RTRA), closely enough to support those findings?



**Validation:**

Test whether the 2002 PUMF reproduces the full 2002 file, which comes from the same survey, and compare 2012 and 2022 against similar but different full-file surveys, where some gaps are expected.





## What datasets were used?

The data were sourced in two ways.

1. **Statistics Canada Public Use Microdata Files (PUMF).** These can be accessed through the StatCan RDS explorer: https://rich-data-services.statcan.gc.ca/rds/en/explorer
The PUMF datasets contain individual responses, but they are anonymized and some values are modified from the source.
These are the primary datasets analyzed.
2. **Statistics Canada Real Time Remote Access (RTRA).** RTRA runs SAS scripts on the official, unmodified survey files. Access requires an application.
RTRA only returns weighted tables, so no microdata and no correlations between variables.
These tables are used to check the accuracy of the public PUMF files.

|Year|PUMF (main analysis)|RTRA (accuracy check)|
|-|-|-|
|2002|Canadian Community Health Survey 2002, Cycle 1.2: Mental Health and Well-being|CCHS 2002: HS (same survey)|
|2012|Canadian Community Health Survey 2012: Mental Health|CCHS 2012: HS (2012 Annual CCHS, a different survey)|
|2022|Mental Health and Access to Care Survey 2022|CCHS 2022 Provincial File: CCHS2022PV (a different survey)|

**Further information on data sources is at the bottom.**

## How to run this project

1. Clone the repo and open `Final-Project-Oscar-Schuckel-Bailey.Rproj` in RStudio. All paths are relative to this folder.
2. Install the packages:

```r
   install.packages(c("car", "psych", "correlation", "ppcor", "rstatix", "tidyverse", "cowplot"))

```

3. *(Optional)* Run `Scripts/Filtering\_for\_variables.R`. This step needs the full PUMF downloads from the RDS explorer (link above), placed in `data/raw/full/<survey folder>/`. They are too large for GitHub, so the filtered output is already in `data/raw/`, and you can skip this step.
4. Run `Scripts/PUMF\_cleaning.R`. It turns `data/raw/\*\_filtered.csv` into `CCHS\_2002\_clean`, `CCHS\_2012\_clean` and `MHACS\_2022\_clean` in `data/clean/`.
5. Run `Scripts/RTRA\_cleaning.R`. It turns the tables in `data/raw/RTRA/` into the `RTRA\_\*` files in `data/clean/`.
6. Run `SRMH\_Analysis.R`. It runs the descriptive statistics and hypothesis tests, saves the result tables (`Results/`), and saves the 6 graphs to `images/`.

**RTRA is a manual step and can't be re-run without RTRA access.** The SAS scripts in `Scripts/` (`CCHS2002\_…`, `CCHS2012\_…`, `CCHS2022PV\_…`) were submitted through StatCan RTRA (jobs RTRA1435559 = 2002, RTRA9502154 = 2012, RTRA2686305 = 2022). From each output download, only the `RTRA\*\_Frequency\_\*.csv` tables were copied, unchanged, into `data/raw/RTRA/`. Anyone else should start from `data/raw/RTRA/` at step 5.

## Folder layout

```
Results/            Result tables (.csv) made by SRMH\_Analysis.R
Scripts/            R cleaning scripts (+ the SAS scripts submitted to RTRA)
data/raw/           PUMF files filtered to the study variables (no other changes)
data/raw/RTRA/      RTRA output tables exactly as received from StatCan
data/raw/full/      full PUMF files: not on GitHub (too large), see step 3
data/clean/         cleaned outputs (.csv for sharing, .rds keeps R factor types)
images/             graphs made by SRMH\_Analysis.R
log/                AI use log
SRMH\_Analysis.R     descriptive statistics, hypothesis tests and graphs
DATA\_DICTIONARY.md  every variable in the cleaned data
```

## Data dictionary

See [DATA\_DICTIONARY.md](DATA_DICTIONARY.md).

## Graphs

All six graphs are made and saved by `SRMH\_Analysis.R`. Results and interpretation will be added in a later write-up.

* **G1** (`images/G1\_mental\_health\_by\_age.png`): mean self-rated mental health (1–5, weighted) for ages 15–24, 25–64 and 65+, in 2002, 2012 and 2022, with 95% CIs.
* **G2** (`images/G2\_protective\_factors.png`): the effect (b, with 95% CI) of belonging, physical activity and spiritual importance on mental health in each year, after controlling for age, sex, education and marital status.
* **G3** (`images/G3\_RTRA\_check.png`): self-rated mental health from the PUMF next to the RTRA full-file estimate for each year. This merges the two data sources.
* **G4** (`images/G4\_H3\_belonging\_change.png`): change in youth (15–24) self-rated mental health from 2012 to 2022 (weighted mean, 2022 minus 2012, with 95% CIs), for weak (1–2) and strong (3–4) community belonging shown seperately for young women and young men.
* **G4b** (`images/G4b\_H3\_belonging\_levels.png`): youth mean self-rated mental health (1–5, weighted) at each of the four levels of community belonging, 2012 next to 2022, with 95% CIs, for young women and young men.
* **G4c** (`images/G4c\_H3\_belonging\_distribution.png`): the weighted % of youth at each level of community belonging in 2012 and 2022, with 95% CIs. This shows whether belonging itself changed.

**Limits:**

* The three years come from different surveys and interview modes.
* The 2002 physical activity and spiritual questions differ from those in 2012 and 2022.
* 2022 measures gender rather than sex.
* The PUMF confidence intervals ignore the survey design, because the PUMFs have no bootstrap weights, so they are somewhat too narrow.
* In G3, only 2002 is a true like-for-like check.

## Ethics statement



**License**: All data is from Statistics Canada under their open license. Detailed licensing information is in DataAuditTemplate.md

**Privacy**: All participants are anonymized by statcan. Microdata sourced through PUMF are anonymized before publishing, and RTRA data does not provide microdata. No attempt to identify respondents was made.

**Purpose**: RTRA data access was granted for a single stated purpose, this final project.





## AI use

**AI was used** in the building of this project. The majority of code was manually written, final variable selection and all recoding logic were my own decisions.

All current code will undergo further systematic reviews by myself and faculty members that I have consulted in the building of this project.

Every use of AI in this project is recorded in [log/AI-log.md](log/AI-log.md).



An Independent AI reviewer was also dispatched using the Truth-First Agensi skill https://www.agensi.io/skills/truth-first 



## Known issues

The current code is still under development. Known issues and planned work are tracked in the issues tab.





## Data sources

**Statistics Canada Public Use Microdata Files (PUMF).** Accessed through the StatCan RDS explorer: https://rich-data-services.statcan.gc.ca/rds/en/explorer. The PUMFs contain individual-level responses, but they are anonymized and some values are modified from the source. These are the primary datasets analyzed.

**Statistics Canada Real Time Remote Access (RTRA).** RTRA runs SAS scripts against the full, unmodified survey files. Access requires an application, and it returns weighted tables only: no microdata, and no correlations between variables. Here it is used to check how accurate the public PUMF files are.

**How the sources connect / what didn't match:**

* **2002 is a true check.** RTRA and PUMF use the same survey.
* **2012 and 2022 are benchmarks only.** RTRA didn't have the mental health survey files, RTRA data came from the Annual CCHS (2012) and the CCHS Provincial file (2022). Multiple gaps have been identified in those years and are detailed in the DATA\_DICTIONARY.md file.
* **Missing RTRA tables.** There are no RTRA tables for physical activity or spiritual importance in 2012 and 2022, and none for marital status in 2022.
* **2012 education.** RTRA only reports post-secondary graduates, so that year is compared as post-secondary graduate vs not.
* **Sex vs gender.** 2022 RTRA reports sex, while the 2022 PUMF reports gender.
* **More detail.** See section 4 of [DATA\_DICTIONARY.md](DATA_DICTIONARY.md).

StatCan's continuum of data access: https://www.statcan.gc.ca/en/microdata

All data are used under the Statistics Canada Open Licence. Code is MIT-licensed (see LICENSE).

