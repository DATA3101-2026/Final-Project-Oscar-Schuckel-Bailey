# How have Mental Health Scores for Youth in Canada changed over Time? 
*A Validated Trend Analysis of Three National Mental Health Surveys, 2002 to 2022*


This project is a trend analysis built was built aa final project for DATA-3101(Data Aquisition and Organization) and PSYC-3991(Psychology of Agency), using concepts learned from PSYC-3001(Advanced Design Analysis).
The aim is to evaluate how self-reported mental health scores have changed over time for youth in Canada while evaluating its relation to other variables such as sense of community belonging, exercise, spiritual belief, and other protective factors.
Additionally, the project seeks to evaluate the variance between Publicly available microdata and gated RTRA averages.

### Primary Question: 
How has self-rated mental health among Canadian youth changed from 2002 to 2022 compared with older adults, and how is it associated with protective factors such as community belonging, physical activity and spiritual beliefs?  

## Research questions
**Primary:**
How has self-rated mental health among Canadian youth changed from 2002 to 2022 compared with older adults, and how is it associated with protective factors such as community belonging, physical activity and spiritual beliefs?
**Secondary:**
Does the data obtained through StatCan Public Use Microdata Files (PUMF) match the full survey files, accessed through StatCan Real Time Remote Access (RTRA), closely enough to support those findings? 


## What datasets were used?

Data sets used were sourced in two distinct ways.
1. Statistics Canada Public Use Microdata Files (PUMF)
  These can be accessed through the official Statcan RDS explorer: https://rich-data-services.statcan.gc.ca/rds/en/explorer
  The PUMF datasets contain microdata and scores for individuals, however they have been anonymized, and modified from their source values.
  These files will be the primary datasets analyzed

3. Statistics Canada Real Time Remote Access (RTRA)
  RTRA data pulls from official unmodified datasets, and to access them you must submit an application as well as SAS scripts.
  A limitation of RTRA is that it is not possible to obtain microdata, or any meaningful correlations between values.
  These files will be used to check the accuracy of the modified, public PUMF files.

The three PUMF datasets that will be used in this analysis are the following:
1. Canadian Community Health Survey, 2002: Cycle 1.2, Mental Health and Well-being
2. Canadian Community Health Survey, 2012: Mental Health
3. Mental Health and Access to Care Survey, 2022

The three RTRA datasets that will be used in this analysis are the following:
1. CCHS 2002: HS
2. CCHS 2012: HS
3. CCHS 2022 Provincial File: CCHS2022PV

**Further information on Data Sources is located at the bottom**


### How to run this project



## Folder layout
```
Scripts/            R cleaning scripts (+ the SAS scripts submitted to RTRA)
data/raw/           PUMF files filtered to the study variables (no other changes)
data/raw/RTRA/      RTRA output tables exactly as received from StatCan
data/raw/full/      empty as full PUMF files are not on GitHub (too large)
data/clean/         cleaned outputs (.csv for sharing, .rds keeps R factor types)
images/             figures
log/                AI use log
DATA_DICTIONARY.md  every variable in the cleaned data
```

## Data dictionary
See [DATA_DICTIONARY.md](DATA_DICTIONARY.md).

## Graphs
This will contain explanations of the output once I have it

## Ethics Statement
Part of this project was learning how to use AI tools in a regulated manner.
AI use log details specific use cases.

## Data Sources

**Statistics Canada Public Use Microdata Files (PUMF).** Accessed through the StatCan RDS explorer: https://rich-data-services.statcan.gc.ca/rds/en/explorer. The PUMFs contain individual-level responses, but they are anonymized and some values are modified from the source. These are the primary datasets analyzed.

**Statistics Canada Real Time Remote Access (RTRA).** RTRA runs SAS scripts against the full, unmodified survey files. Access requires an application, and it returns weighted tables only: no microdata, and no correlations between variables. Here it is used to check how accurate the public PUMF files are.


**How the sources connect / what didn't match:**


StatCan's continuum of data access: https://www.statcan.gc.ca/en/microdata
All data are used under the Statistics Canada Open Licence. Code is MIT-licensed (see LICENSE).

