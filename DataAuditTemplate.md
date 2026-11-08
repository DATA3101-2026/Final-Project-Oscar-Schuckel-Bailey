# How have Mental Health Scores for Youth in Canada changed over Time? Project Overview and Data Source Audit
Oscar Schuckel-Bailey
2026-11-08

- [1: Project Overview](#1-project-overview)
- [2: Data Sources](#2-data-sources)
  - [2.1 Summary of sources](#21-summary-of-sources)
  - [2.2.1: PUMF files (2002, 2012,
    2022)](#221-pumf-files-2002-2012-2022)
  - [2.2.2 RTRA files (2002, 2012,
    2022)](#222-rtra-files-2002-2012-2022)
  - [2.3: Investigated and rejected
    sources](#23-investigated-and-rejected-sources)
  - [2.4: What I could not find](#24-what-i-could-not-find)
- [3: Licensing and permissions](#3-licensing-and-permissions)
  - [3.1: Licence by source](#31-licence-by-source)
  - [3.3: Downstream permissions](#33-downstream-permissions)
- [4: Consent and identifiability](#4-consent-and-identifiability)
- [5: Exclusions and harms](#5-exclusions-and-harms)
  - [5.1: Excluded data from the
    audit](#51-excluded-data-from-the-audit)
  - [5.2: Who could be harmed](#52-who-could-be-harmed)
  - [5.3: Unreleased working data](#53-unreleased-working-data)
- [6: Data Stewardship](#6-data-stewardship)
- [7: Use of AI](#7-use-of-ai)
- [8: Session information](#8-session-information)

# 1: Project Overview

This project is a trend analysis of self-rated mental health scores
among Canadian youth, compared with older age groups, across three
national mental health surveys (2002, 2012, 2022), while also analyzing
the relationship between mental health and protective factors (community
belonging, physical activity, spiritual beliefs). Data is from two
Statistics Canada official sources, Public Use Microdata files (PUMF)
and Real Time-Remote Access (RTRA), which does not contain microdata.
Statistics Canada modifies and anonymizes data available to the public
through PUMF files; with the results from RTRA data (which accesses the
private, unmodified datasets), we will evaluate results from PUMF data,
and determine if RTRA data falls within the 95% confidence intervals
calculated through PUMF datasets. However, RTRA has major drawbacks;
this service only grants access to a limited number of datasets, which
crucially does not include the same datasets available for 2012 and 2022
through StatCan’s PUMF. Instead, values obtained 2012 and 2022 will be
compared to alternate surveys that were collected in the same year, on a
variable by variable basis.

------------------------------------------------------------------------

# 2: Data Sources

All data is produced by Statistics Canada, and is being used through the
Statistics Canada Open License. Data is sourced through Statistics
Canada Rich Data Services Public Use Microdata Files and through the
Real Time Remote Access data portal. As a student researcher of Mount
Allison University, this falls under the Data Liberation Initiative
(DLI). Dr. Elizabeth Stregger (Data and Digital Services Librarian) has
helped in accessing data on my behalf.

## 2.1 Summary of sources

| Source | Producer | Format | Coverage | Using |
|:---|:---|:---|:---|:---|
| CCHS 1.2 Mental Health and Well-being, 2002 | Statistics Canada | CSV (PUMF) | 10 provinces, 2002 | Yes |
| CCHS Mental Health, 2012 | Statistics Canada | CSV (PUMF) | 10 provinces, 2012 | Yes |
| Mental Health and Access to Care Survey (MHACS), 2022 | Statistics Canada | CSV (PUMF) | 10 provinces, 2022 | yes |
| CCHS 2002: HS (via RTRA) | Statistics Canada | Frequency Tables (SAS) | 10 provinces, 2002 | yes, benchmark only |
| CCHS 2012: HS (via RTRA) | Statistics Canada | Frequency Tables (SAS) | 10 provinces, 2012 | yes, benchmark only |
| CCHS 2022 Provincial File: CCHS2022PV (via RTRA) | Statistics Canada | Frequency Tables (SAS) | 10 provinces, 2022 | yes, benchmark only |
| CCHS 2000-2001, Cycle 1.1 | Statistics Canada | CSV (PUMF) | 10 provinces, 2000-2001 | no |
| CCHS 2012 Annual Component | Statistics Canada | CSV (PUMF) | 10 provinces, 2012 | no |
| CCHS 2022 Annual Component | Statistics Canada | CSV (PUMF) | 10 provinces, 2022 | no |

## 2.2.1: PUMF files (2002, 2012, 2022)

**Producer and authority.** Statistics Canada, collected under the
Statistics Act (participation voluntary)

**Original Dataset Purpose.** Overview on national mental health status.
Aims to inform policy decisions. Not made for youth trends specifically
or comparison across years

**Collection method.** Voluntary participation in surveys. In surveys
completed in 2002 and 2012 data was collected in person, in 2022 it was
completed over the phone.

**Coverage and resolution.** household population aged 15+ in the 10
provinces. Excludes the territories, reserves, institutions and
full-time CAF members

**Licence.** Statistics Canada Open License

**Access.** RDS explorer (rich-data-services.statcan.gc.ca), all PUMF
files accessed 2026-11-06

**Known problems.** Limited sample sizes when compared to the population
size. Changes year to year in variables collected, method of collection,
changes in wording for questions asked.

    Rows: 36,984
    Columns: 10
    $ WTSB_M   <dbl> 197.23, 329.72, 170.14, 461.66, 300.94, 230.80, 160.00, 321.2…
    $ SCRB_082 <dbl> 1, 3, 1, 2, 3, 2, 4, 3, 2, 2, 1, 1, 2, 3, 4, 3, 1, 3, 1, 4, 2…
    $ GENB_10  <dbl> 1, 3, 3, 2, 4, 1, 2, 2, 3, 2, 2, 2, 3, 4, 4, 2, 2, 3, 3, 2, 1…
    $ PACBDFM  <dbl> 0, 1, 3, 4, 0, 8, 34, 12, 1, 14, 47, 31, 22, 2, 0, 23, 48, 78…
    $ SPVB_1   <dbl> 1, 2, 1, 1, 2, 1, 2, 2, 2, 2, 1, 1, 1, 2, 1, 2, 1, 1, 1, 1, 1…
    $ DHHBGAGE <dbl> 12, 5, 11, 2, 2, 8, 14, 14, 8, 6, 8, 8, 11, 2, 10, 7, 5, 5, 1…
    $ DHHB_SEX <dbl> 2, 2, 1, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 1…
    $ INCBGHH  <dbl> 2, 5, 4, 5, 5, 4, 3, 4, 3, 6, 99, 5, 2, 2, 99, 6, 3, 3, 99, 3…
    $ EDUBDR04 <dbl> 1, 4, 4, 4, 1, 2, 1, 1, 1, 4, 4, 4, 4, 2, 4, 4, 2, 4, 2, 4, 1…
    $ DHHBGMS  <dbl> 4, 2, 3, 4, 4, 1, 3, 3, 3, 1, 4, 3, 3, 4, 3, 3, 4, 1, 4, 4, 1…

    Rows: 25,113
    Columns: 10
    $ WTS_M   <dbl> 409.66, 421.86, 678.36, 662.54, 839.14, 1435.52, 466.40, 41.17…
    $ SCR_082 <dbl> 2, 2, 5, 2, 3, 2, 3, 1, 2, 2, 1, 3, 1, 3, 2, 3, 2, 1, 1, 4, 1,…
    $ GEN_10  <dbl> 2, 3, 2, 2, 3, 2, 2, 1, 3, 1, 1, 4, 3, 3, 2, 2, 1, 2, 3, 2, 4,…
    $ PHSFPPA <dbl> 1, 1, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1,…
    $ SPT_01  <dbl> 3, 3, 2, 1, 2, 2, 2, 2, 4, 3, 2, 4, 4, 4, 2, 2, 3, 3, 4, 2, 2,…
    $ DHHGAGE <dbl> 7, 9, 7, 14, 13, 13, 14, 8, 3, 2, 10, 5, 2, 11, 4, 4, 8, 10, 6…
    $ DHH_SEX <dbl> 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 1, 2, 1, 1, 2, 2, 2, 2, 1, 2, 2,…
    $ INCGHH  <dbl> 5, 3, 4, 2, 5, 3, 2, 4, 5, 2, 1, 3, 2, 3, 5, 3, 5, 1, 5, 4, 4,…
    $ EDUDR04 <dbl> 4, 4, 4, 4, 4, 4, 1, 4, 4, 4, 2, 2, 2, 4, 4, 9, 2, 4, 1, 3, 2,…
    $ DHHGMS  <dbl> 5, 4, 2, 3, 3, 5, 1, 4, 2, 5, 1, 5, 5, 4, 2, 4, 1, 4, 2, 5, 5,…

    Rows: 9,861
    Columns: 10
    $ WTS_M   <dbl> 4372.02, 2711.23, 2475.62, 2970.67, 2226.74, 5946.41, 3424.63,…
    $ GEN_08B <dbl> 2, 4, 3, 3, 2, 2, 3, 3, 2, 4, 1, 2, 1, 3, 2, 3, 2, 2, 1, 3, 3,…
    $ GEN_10  <dbl> 2, 2, 2, 7, 2, 1, 3, 2, 3, 3, 2, 2, 2, 3, 2, 2, 2, 4, 3, 2, 4,…
    $ PHSFPPA <dbl> 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 2, 9, 1, 1, 2, 2,…
    $ SPI_01  <dbl> 2, 4, 3, 2, 3, 4, 3, 2, 1, 1, 8, 1, 1, 1, 1, 1, 3, 1, 4, 1, 8,…
    $ DHHGAGE <dbl> 7, 2, 6, 2, 2, 3, 3, 1, 6, 6, 4, 1, 6, 8, 8, 7, 8, 8, 6, 5, 8,…
    $ GENDER  <dbl> 1, 2, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 1, 2, 2, 1, 2, 1,…
    $ INCDVHH <dbl> 15, 13, 14, 14, 10, 13, 1, 13, 15, 10, 15, 7, 11, 9, 15, 14, 6…
    $ EDU_05  <dbl> 3, 6, 6, 6, 2, 7, 6, 2, 7, 5, 6, 1, 6, 5, 6, 4, 2, 2, 7, 6, 99…
    $ DHHGMS  <dbl> 1, 3, 1, 3, 3, 3, 1, 3, 1, 4, 3, 3, 1, 4, 1, 1, 5, 1, 1, 4, 5,…

Output shows the 10 variables present in each data set. Lists the number
of rows: 36984, 25113, 9861, respectively.

## 2.2.2 RTRA files (2002, 2012, 2022)

**Producer and authority.** Statistics Canada, collected under the
Statistics Act (participation voluntary)

**Original Dataset Purpose.** Overview on national mental health status.
Aims to inform policy decisions. Not made for youth trends specifically
or comparison across years. In this analysis the purpose of these
datasets is to validate results from 2002 and benchmark results from
2012 and 2022.

**Collection method.** Voluntary participation in surveys. Receive
weighted tables from SAS scripts ran on the full files.

**Coverage and resolution.** household population aged 15+ in the 10
provinces, 2012 and 2022 Annual files cover ages 12+, and include the
territories.

**Licence.** Statistics Canada Open License

**Access.** Real Time Remote Access application, RTRA data has not been
received yet. This will be updated once received.

**Known problems.** Limited sample sizes when compared to the population
size. Tables only, rounded summarization counts, use is limited to
reason submitted when applying for this data.

## 2.3: Investigated and rejected sources

Several data sets were rejected: CCHS 2000-2001, Cycle 1.1, CCHS 2012
Annual Component, CCHS 2022 Annual Component. These were rejected
because they did not contain variables of interest. The final three data
sets were selected as they all contain the selected set of variables
that stays relatively stable in terms of scoring method and wording of
questions across survey years.

## 2.4: What I could not find

I could not find the exact RDS PUMF data sets through RTRA. This changed
the design of the study where instead of evaluating the variation
between the publicly accessible PUMF files and RTRA files (for the exact
same underlying data set). Instead, I will be evaluating the variation
between publicly accessible PUMF data and RTRA data for the same years
and the same variables, however these variables will not be collected
from the same underlying data set.

------------------------------------------------------------------------

# 3: Licensing and permissions

## 3.1: Licence by source

| Source | Licence | Attribution_required | Attribution_given |
|:---|:---|:---|:---|
| CCHS 1.2 Mental Health PUMF, 2002 | Statistics Canada Open License | Yes | Yes, see below |
| CCHS Mental Health PUMF, 2012 | Statistics Canada Open License | Yes | Yes, see below |
| MHACS PUMF, 2022 | Statistics Canada Open License | Yes | Yes, see below |
| RTRA output (CCHS 2002, CCHS 2012, CCHS 2022 Annual) | Statistics Canada Open License, limited to the purpose in my application | Yes | Yes, see below |

**Attribution statements.** Adapted from Statistics Canada, Canadian
Community Health Survey, 2002: Cycle 1.2, Mental Health and Well-being,
PUMF, 2002. This does not constitute an endorsement by Statistics Canada
of this product.

Adapted from Statistics Canada, Canadian Community Health Survey, 2012:
Mental Health, PUMF, 2012. This does not constitute an endorsement by
Statistics Canada of this product.

Adapted from Statistics Canada, Mental Health and Access to Care Survey
(MHACS), PUMF, 2022. This does not constitute an endorsement by
Statistics Canada of this product.

Adapted from Statistics Canada, CCHS 2002: HS, full file, accessed
through Real Time Remote Access (RTRA), 2002. This does not constitute
an endorsement by Statistics Canada of this product.

Adapted from Statistics Canada, CCHS 2012: HS, full file, accessed
through Real Time Remote Access (RTRA), 2012. This does not constitute
an endorsement by Statistics Canada of this product.

Adapted from Statistics Canada, CCHS 2022 Provincial File: CCHS2022PV,
full file, accessed through Real Time Remote Access (RTRA), 2022. This
does not constitute an endorsement by Statistics Canada of this product.

## 3.3: Downstream permissions

All data stays under the StatCan Open License. Anyone can reuse them, as
long as they keep the “Adapted from” attribution and don’t imply StatCan
endorses them. Code is under the MIT license, so anyone can reuse it
freely with credit. RTRA data can only be used for the purpose in my
RTRA application. Reusing RTRA tables can’t extend that permission so
individuals wanting to reuse that data must apply for their own RTRA
access and rerun the tables. Data is open under StatCan’s license and
code is open under MIT.

------------------------------------------------------------------------

# 4: Consent and identifiability

**Consent.** Consent was obtained during the Statistics Canada survey, I
did not collect the data. Participation was voluntary.

**Identifiability.** All Public Use Microdata Files used have already
been anonymized. Variables that could be used to identify individuals
were grouped and geographic details were removed. RTRA accessed data
only contains frequencies, no microdata on individuals.

**How sensitive data will be used.** Data will be analyzed in terms of
correlations between variables and trend analysis. All variables have
several thousand respondents, and only the average results of RTRA data
will be used so there is no risk of identifying specific individuals.

------------------------------------------------------------------------

# 5: Exclusions and harms

## 5.1: Excluded data from the audit

The data being used is only a limited set (10) of variables from each
survey. Data from the rest of the datasets will be excluded. The set of
variables is very small, and protective factor variables that have been
chosen may not have the most significant correlations in the dataset.
This design choice was made because the survey questions between
2002-2012-2022 varied greatly, variables that remained stable in terms
of rating method and wording of questions across all three surveys were
prioritized.

## 5.2: Who could be harmed

Mental health is a topic with real world consequences and the trends
observed with this data are sourced from modified and aggregated
samples. Correlations derived from this analysis could mistakenly be
taken as accurate for the population as a whole.

## 5.3: Unreleased working data

Raw PUMF data sets have not been uploaded to GitHub. Though they are
available to the public and according to licensing that is allowed, the
size of datasets is too big for upload. Instead, raw PUMF datasets have
been filtered to only contain the variables of interest. RTRA ouputs
will be included in the github raw data once they are received.

------------------------------------------------------------------------

# 6: Data Stewardship

**Where it lives.** Filtered PUMF data will remain on github. Unfiltered
PUMF data will remain on my local machine until it is transferred to
hard drives located on my Home Server. RTRA data will be saved to both
GitHub and my Home Server.

**Who maintains it.** Maintained by Oscar Schuckel-Bailey.

**Formats and dependencies.** Exact library packages may have become
outdated or redundant. Functions used may change if new R versions are
released.

**Lifespan.** This project will be meaningfully usable until 2032 when
new mental health surveys are conducted by StatCa, at which point the
data will be outdated as a current overview.

------------------------------------------------------------------------

# 7: Use of AI

AI tools have been used in the development of this project.

The extent of their use is described in detail within [AI
log](log/AI-log.md)

**AI log:** `AI-LOG.md` — maintained from 2026-11-08 and committed
alongside each stage of work.

AI was used in the planning and research stages of this project. The
primary use of AI was in creating formatted Excel documents to visualize
and narrow down the variables present within each study. AI was used to
create a short python script to scrape content from PUMF files, and to
analyze variables and identify ones recurring across all three surveys.
AI was not used in writing any R code. The primary model used was
Anthropic’s Opus 5.5. AI was also used to critique project design and
identify limitations associated with specific data sets and surveys.
Experimental design was brainstormed with the help of AI, however it was
primarily designed by me through content learned in PSYC-3001: Advanced
design analysis as well as through input of multiple advisors.

------------------------------------------------------------------------

# 8: Session information

    R version 4.6.1 (2026-06-24 ucrt)
    Platform: x86_64-w64-mingw32/x64
    Running under: Windows 11 x64 (build 26300)

    Matrix products: default
      LAPACK version 3.12.1

    locale:
    [1] LC_COLLATE=English_Europe.utf8  LC_CTYPE=English_Europe.utf8   
    [3] LC_MONETARY=English_Europe.utf8 LC_NUMERIC=C                   
    [5] LC_TIME=English_Europe.utf8    

    time zone: America/Halifax
    tzcode source: internal

    attached base packages:
    [1] stats     graphics  grDevices utils     datasets  methods   base     

    other attached packages:
     [1] readxl_1.5.0    psych_2.6.9     quest_0.2.1     car_3.1-5      
     [5] carData_3.0-6   lubridate_1.9.5 forcats_1.0.1   stringr_1.6.0  
     [9] dplyr_1.2.1     purrr_1.2.2     readr_2.2.0     tidyr_1.3.2    
    [13] tibble_3.3.1    ggplot2_4.0.3   tidyverse_2.0.0

    loaded via a namespace (and not attached):
     [1] generics_0.1.4     stringi_1.8.9      lattice_0.22-9     hms_1.1.4         
     [5] digest_0.6.39      magrittr_2.0.5     evaluate_1.0.5     grid_4.6.1        
     [9] timechange_0.4.0   RColorBrewer_1.1-3 fastmap_1.2.0      cellranger_1.1.0  
    [13] jsonlite_2.0.0     Formula_1.2-6      scales_1.4.0       abind_1.4-8       
    [17] mnormt_2.1.2       cli_3.6.6          crayon_1.5.3       rlang_1.3.0       
    [21] bit64_4.8.6        withr_3.0.3        yaml_2.3.12        otel_0.2.0        
    [25] tools_4.6.1        parallel_4.6.1     tzdb_0.5.0         vctrs_0.7.3       
    [29] R6_2.6.1           lifecycle_1.0.5    bit_4.6.0          vroom_1.7.1       
    [33] pkgconfig_2.0.3    pillar_1.11.1      gtable_0.3.6       glue_1.8.1        
    [37] xfun_0.60          tidyselect_1.2.1   rstudioapi_0.19.0  knitr_1.52        
    [41] farver_2.1.2       htmltools_0.5.9    nlme_3.1-169       rmarkdown_2.32    
    [45] compiler_4.6.1     S7_0.2.2          
