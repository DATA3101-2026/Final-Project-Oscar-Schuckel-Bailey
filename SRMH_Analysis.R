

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





