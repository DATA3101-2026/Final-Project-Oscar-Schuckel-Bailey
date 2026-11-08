data work.cchs12;
  Set RTRAdata.HS (keep = WTS_M GEN_02B GEN_10 DHH_AGE DHH_SEX INCDHH EDU_4A DHH_MS ID);

  if DHH_AGE >= 15
    and DHH_AGE < 120;

run;

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_SPMH,
  ClassVarList = GEN_02B,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_SBLC,
  ClassVarList = GEN_10,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_Age,
  ClassVarList = DHH_AGE,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_Sex,
  ClassVarList = DHH_SEX,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_Income,
  ClassVarList = INCDHH,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_Edu,
  ClassVarList = EDU_4A,
  UserWeight = WTS_M);

%RTRAFreq(
  InputDataset = work.cchs12,
  OutputName = Frequency_MS,
  ClassVarList = DHH_MS,
  UserWeight = WTS_M);

/**
 * The following section contains a compressed version of data used to generate this SAS program for troubleshooting purposes
 * Debug:eNrtWW1z2jgQ/isefWpnYArk8votBRq48JKGpO21k2GELUBzskQlmYTJ8N9vJdsgm8adEjJzM/DNWq1Wz+4+u5blZ6QII74mwSCSc7JAF89oIkU0QxeojjkOKOZeXYRhxKleeC2CmZ56sa73rl5vDd6jEtJUM2JWwNirVaq1C681ADmnAUjPa0eVUxipZAcQ1I6qIHgkdDLV6OIH+no3GHbRQwn5ghk4VPBhgLWxacx5ZWsVLUsruF+wpHjEiILlzysAX61FBfohVppIgwGHdsbukEKqHh2dHqG1NXShZUSWpbWlAWHj8oxIn9A5CbyQcI2ZN7X+r61eNXvDSu3j2m71pHr6G7tcEU+MvRFhgk8on3haeEz4YN1P45zdoFpx7deqhfYvJ9a6JGomeACo17Yardbw8qrpGDs+P/sN2KciY4PmNxdZpVZo7E7YCIpIkalggUc5+Eu8sRShhxnzlIgg2iZ37xrv1xu1e3XYy83cSXGEW0ABorQXkIkk5INPpKZj6gObPgR0xkSIPTHSmHJYvNql2bgf/nXp7lIr9qYL/DP+KI11pIqi1B1kgvQL2gHvZywCLihTfsB7rIguX0cn4d8/jSSK7OrcRAklHIc82cpqwDxIRaRnkXYs9WIsvj9VVeOUDyipKTFTO7bmQkNvs2L1iEBvThUdGWfHmCmyhOIjUgqZrHrEkgN7UxtTygJJuClmRkOqy499+g/uoYelwelLUT6X07t+w/EnI3a86Rp5xhGr6Tyg27vby0+SmCBgaTGgNgflRuwxiPt2sXW9hOoMKwUdo0OVmbtXRMadwrQcvZiZ8Ixjc0niklGabbNXRLi/sOELIc8QpZ6jCl5SF8Cus2ain51YQRoObrqmPnzXSbcp7rSVQcDgtcAWijp7ZYUxe+yGXNO4RYMGj0IisRbSqvCIMXCJcBFSnpOqKZakP3Yko4UziNbpW/f13ZN6RdzPqvz97GqDuIn4QNztifuxUy8m7hu8K/eQwFUctG8GGwROxAcCb01gOGwV8ff1Z7E9JOu1/lk/lhtkTcQHsm7fbclTcbN97Vl/D8k6ffr2FM42yJqID2Tdmqxt+3FYxNc3/ZzcQyoH7P7sU3uDyon4QOWtqdwMoiIev+F1xV6xOHPrsM5vRuxkt2PkmcRmUD0jJiaQBQaqmJvIU9UjE2yDa+GU0JhKpb9gFmUPdGIWhw6E9ngYJwXsgkABYEbiNaXMCAC4ivNEZZ6Yrx7DgDxBCmFNevdpomTqN2IamBIbUrFwN/iZ3hn+WuWPHNjRtdQMyMn1jb1c2yz2Ve87afSvb3sbvS8RH3rf1r3P3n2+2Pp2fIe6L73O/gWxhdaXgUnXj19lMne3mruxyn3/576wcmfY3DnAKY2HlDP25tphjfMbKVgR/yUivSpMeI4pM82kQ/m/ttzqmPkRM3+PoLwEn8MbFZ7awZ3o4BFh8Jw2/7oIiK0zAd1nDlOWS6u6y1RBwsb4J1YQy/L15iwAZN20NaSRCF/qHjF/slWaEHEjUNli+p/RPpZsn8wXEpG23SQHaRzz4Y/Vlml+ncizJOHOkSDIN7dXoI5RpqxKUKZ75lHGasvl8j+dyucg
 */