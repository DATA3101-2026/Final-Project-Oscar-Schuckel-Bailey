data work.cchs22;
  Set RTRAdata.CCHS2022PV (keep = WTS_M GEN_05 GEN_20 AWCAGE DHH_SEX INCDVHH EDDVR3 ID);

  if AWCAGE >= 15
    and AWCAGE < 996;

run;

%RTRAFreq(
  InputDataset = work.cchs22,
  OutputName = Frequency_SPMH,
  ClassVarList = GEN_05,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs22,
  OutputName = Frequency_SBLC,
  ClassVarList = GEN_20,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs22,
  OutputName = Frequency_Age,
  ClassVarList = AWCAGE,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs22,
  OutputName = Frequency_Sex,
  ClassVarList = DHH_SEX,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs22,
  OutputName = Frequency_Income,
  ClassVarList = INCDVHH,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs22,
  OutputName = Frequency_Edu,
  ClassVarList = EDDVR3,
  UserWeight = WTS_M);

/**
 * The following section contains a compressed version of data used to generate this SAS program for troubleshooting purposes
 * Debug:eNrtWFtPIzcU/isjP+1KQSKhocAbOwGSLiQpYWG3K4TMjEmseuxZXwIRyn/vsT2TeCYlVUO2qgRvM8fH5/r58+UZKcJIokk6MnJKZujoGY2lMDk6QjHmOKWYR7HIMsOpnkVdgpmeRF43+hDH3dFH1ECaakbsDPiPWrutVjSUYkp5QjGLTikjR5EdsiPDa9DnNAXt5n6z1d6HX1W4Rs324WFrFySPhI4nGh19RzdXo7sLdNtAiWA2UCr4XYq19eYc7Th/aN5YJHKNJcX3jCiY/rwI7cZZVKB/gZUm0kaBMzfiPCyCghCaB2hpDh1paci8sTQ1JDIhdErSKCNcQ4YTV5WlxbOT/t1uOzS5126vNTkiXJFIPET3hAk+pnwcaRExkYD1pKx+1YGrU+BgfczHY7KcfnwTH5+dVKb/0vqH+J4irKN7KsM8O93u3ejka9XQ3lpDV8IVTBhFJoKlEWBEZAS6ghmLlDBQWdujD52PSze9fty57narLVofbxeaTZSOGJkSZutKUpNgCx4wLonKBU+hd41oz6us+DzpdK4v9yqZ7f266hJwmTMD/VJ24QAusSJ657PZz377YSXGuOm1gQbKPAahsA76HRgHqTA6Nzqw1PfBJMlEtWzCCYRNbRYW225NZBaCdsbiE4HelCp6bwvxgJkic1gcREohi1mPWHJAWGljQlkqCbeLjdGM6p3HAf2G++h2buNMpNg5lJOrQSfIpyIOsrmw8koiTjP4QJdXl8enktgiYOliQD0Oyh2fMYgHbrJLvYFihpWCFX1OlR37ooj0K9lSgp7ltjwP3lzRueKvRIL1ZQhPZq58GTQeqtQPVCFLGgaw7a7Z6lcHFiHdjYYXFtZJmGRIWttiGqgVcDmbKRq4qQo9cHLrkGvq2RM0uMmIxFpIp8INY5AN4SKjvCZVEyzJ4CGQ3M+CH7Ps3JJyt4/nBWZ/Vzt/HJytYLYQv2N2c8x+Oo/XYfbnbGVvEMFNnPaGoxUEF+J3BG+MYH8WehHAmxyV3iA8P+sfcVuuwLMQv8Nzc4IlT+v59TVH8TcI1MnT16csXwFqIX4H6sZA7bm72zqs/szb3htEcsq+HJz2VpBciN+RvDGST1KzDsb/4WvC24F05a1h2eyKOGj1uZVXulyJ6hkxMaZwxwBVzFNQpKpPxtgV14XTQA9UKn2Nmakc7ETuKwcyd/DzPQGzIFAQLyN+SqPyB/5DxWmhMi2sN+0lnDxBB2FO+SBpi2TXsmGa5oUh5YVbCZ/pbYV/eLj/r+Lf0lNUDtDkeuge1FbX/dy98bqQBzK1oPj+d9RQe5mqXfprN6jaibV2LgjI9baEonvoC3gneC9PF9T5EhW9ai3hKabM9uGc8j8dYceYJYbZx3AgaMGnRFrnvfRKnGO4fcN3uWpikRLH1CJ3DOUJZ8HcFR4tOMs/yqdeVmfsYAJEdlFuLmUlspf2H08yVZ4v2GqlUFU2/p9xo5ds3swXGlFu3EUPyjrWy+/V5mV/g8qzouEBl6b17fEVUfsoS1QVUZY+61F6tfl8/hcpVtSv
 */