data work.cchs02;
  Set RTRAdata.HS (keep = WTSB_M SCRB_082 GENB_10 PACBDFM SPVB_1 DHHB_SEX DHHB_AGE INCBDHH EDUBDR04 DHHB_MS ID);

run;

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_SRMH,
  ClassVarList = SCRB_082,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_SBLC,
  ClassVarList = GENB_10,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_Phys,
  ClassVarList = PACBDFM,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_SB,
  ClassVarList = SPVB_1,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_Age,
  ClassVarList = DHHB_AGE,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_Sex,
  ClassVarList = DHHB_SEX,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_Income,
  ClassVarList = INCBDHH,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_Edu,
  ClassVarList = EDUBDR04,
  UserWeight = WTSB_M);

%RTRAFreq(
  InputDataset = work.cchs02,
  OutputName = Frequency_Marit,
  ClassVarList = DHHB_MS,
  UserWeight = WTSB_M);

/**
 * The following section contains a compressed version of data used to generate this SAS program for troubleshooting purposes
 * Debug:eNrtmW1v4jgQx79KlFd3EtVRKGzbdyW0hSu0vUJ3V7daITcxjXWOnfqBLar47jd2Ajhhm5VoqzsJ3iUT2zP++zeTxH7xJaY4VDgaaTHDc//0xX8UXKf+qR8ghiKCmBfwJNGMqLnXw4iq2Mvaer8FQW/0u1/zFVEUmx5w7zXq9cap1xuBnZEIrCeNxsknuJO5B2NoH4PhByaPsfJPv/lfxqPOZOh/r/khpyYewtkkQsoMasbzDuyw/qK2ivczEgQ9UCyh/8sqghFKUkrYo5eNDf0SJBUW+b2JCSWmYe5xGWO71Woe+evR/VMlNF7UnJExnR6kWISYzHDkJZgpRL3YCrIedhTcdSb148Z64ObRp/YvBmYSe3zqPWDK2aMJXnGP8hCGD5fKrz1cnl93Jof1goNGpYMhZyqmc28q8JPGLJyDKmk8l8R4QKD1zCwtBZ2MbxMD6KViWPjDlpcQphWIvPJ/exZ0uheOcs12s1U9wZQIojQ4myGqsTTuKZobZyRJuVCIKU9wij3CPEqm2JHz9jNM1lmlo+anX4j5vO7d7fU6k9H5V1er9mFl/7NHXOp/dnnu9m9V+x9zSwXXEsecRjAjWEIM0vPEQ5R6kmsgyJGzfw1y9noFEKtD7AHIWCqP4hmmhhsc6RCZjAFhBZYpZxHA+cdR1sLxdd6973Tv6keuno1q6oeQZWZGUiGlZUma4aig7E8ohIROqQampSkskNBIYnVwpdvJn0/GorXtXXpQ87OkNetpa0YXnoOVa5Vq5Yx0nQUThrGsG+8hTJ0YJUxRsMUkMXlqeqwufWg3I5I8mPlNEZV4AVUFC8FF3usHEgzgXI4RExoJzMzdwkQWCn5wIuLxTdeZQcHsxD809kLotqVz4d+N784uIDWhFRLWq99n0LibzRHMN7aznWzNDyBRJRS/AZHm2b3E4ktW2yBYNU+NINNsuHyt8rvlkl4sy4AVDBKQgS7XTlOYJXEDeO91MnoXH6xCmozuhiYXQneShfr+rlUYFIN3HIVS6DgrGjNgrEemSPa6gRZMJ1ggxYVtwjSlMCfMOJTLklXGSOCbqWN5mDs3er1+zkvp/UFeofuXPPj7+HID3dy8R3d7dDuDoBrdj3jP7yLC3VSM2WwD4dy8R3hrhG/hq7AK4f/kS3IXCe9fzejhYIPw3Lwn/A1FurJEf/Sfyi6yfIii/u1og+XcvGd5a5azf9VXYd7qV3YXAb1ST0FLbACam/eAbl9s7WZMxQfxFns1uwho/Pz1OUk3AM3Ne0C3BrRvd+eqGP2o/bxdxDii98cX/Q2Mc/Me460xPo90FcMfv2G8k79oJ5Ki5uYvWmbe07w1zfbIoXIX4s1nEjsDqz0vtaepNyIyq/TtZwtYOroobQeXttZK+xClX7nSh3PpM6VU7p18+b4EyR4UOSg559HRKhteo+tNIqIZItScKA8I+8fmYIBoqKk5hYac42yGhXHej8Z8gB4whesBSSyrAY+wTT6e2hqaobZKxkJq5LRmp+FRZisnodMBIhsu68VSieS1kpLhVUzdnNMNoYrp9T/Lisyy/WK+shDLWpyvwVLHsvxZs8Vi8S8OCCEz
 */