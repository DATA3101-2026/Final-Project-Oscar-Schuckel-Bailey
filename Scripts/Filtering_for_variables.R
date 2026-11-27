library(car)


# This is an R script to pull variables of interest and create raw data files that are not too big. 
# This file cannot be reproduced by others without downloading the PUMF And RTRA files themselves. It was built so others could run the cleaning scripts with only the filted data on github.


source("Scripts/study_variables.R")

#R script to pull variables of interest, and create raw data files that are not too big



# file.choose() was the first working way that I managed to import the csv files. Regular Import dataset did not work

# ----CCHS 2002----
CCHS_2002_raw <- read.csv("data/raw/full/Canadian Community Health Survey, 2002 Cycle 12, Mental Health and Well-being.csv", header = TRUE, stringsAsFactors = FALSE)

CCHS_2002_selected <- subset(CCHS_2002_raw, select = c(WTSB_M,SCRB_082,GENB_10,PACBDFM,SPVB_1,DHHBGAGE,DHHB_SEX,INCBGHH,EDUBDR04,DHHBGMS))

# ----CCHS 2012----
CCHS_2012_raw <- read.csv("data/raw/full/Canadian Community Health Survey, 2012 Mental Health.csv", header = TRUE, stringsAsFactors = FALSE)

CCHS_2012_selected <- subset(CCHS_2012_raw, select = c(WTS_M,SCR_082,GEN_10,PHSFPPA,SPT_01,DHHGAGE,DHH_SEX,INCGHH,EDUDR04,DHHGMS))

# ----MHACS 2022----
MHACS_2022_raw <- read.csv("data/raw/full/Mental Health and Access to Care Survey, 2022 [Canada].csv", header = TRUE, stringsAsFactors = FALSE)

MHACS_2022_selected <- subset(MHACS_2022_raw, select = c(WTS_M,GEN_08B,GEN_10,PHSFPPA,SPI_01,DHHGAGE,GENDER,INCDVHH,EDU_05,DHHGMS))




#Export these datasets to the local version of the github repo
write.csv(CCHS_2002_selected, "data/raw/CCHS_2002_filtered.csv", row.names = FALSE)

write.csv(CCHS_2012_selected, "data/raw/CCHS_2012_filtered.csv", row.names = FALSE)

write.csv(MHACS_2022_selected, "data/raw/MHACS_2022_filtered.csv", row.names = FALSE)


