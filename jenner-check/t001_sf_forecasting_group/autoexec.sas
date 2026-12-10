/* cap input rows for the captured run */
options obs=100;

/* sample inputs standing in for the forecasting engine extract and the CIC lookup */
libname test '.';

data test.X_CIC_CATEGORY;
  length X_CIC_CATEGORY_CD $2 X_CIC_CATEGORY_NM $30 X_CIC_CD_LAST_2_CHAR $2 X_CIC_SUB_CATEGORY_NM $30;
  infile datalines dsd;
  input X_CIC_CATEGORY_CD $ X_CIC_CATEGORY_NM $ X_CIC_CD_LAST_2_CHAR $ X_CIC_SUB_CATEGORY_NM $;
datalines;
1,Government bonds,11,Government bonds
1,Government bonds,12,Supranational bonds
2,Corporate bonds,21,Listed corporate
2,Corporate bonds,22,Unlisted corporate
7,Cash,71,Current accounts
;
run;

data work.SF_FORECAST_ENGINE;
  length CIC_3_4_DIGIT $2 CIC $4 DATA_SOURCE $45 X_SECURITISED_CREDIT_TYPE $10
         INFRASTRUCTURE_INV_CD_TYPE $10 CUSIP $15 FIN_INV_CLS $30 I_T_CLS_GRP $12 PORTF_NAME $30;
  infile datalines dsd;
  input CIC_3_4_DIGIT $ CIC $ DATA_SOURCE $ NON_ZERO_RATED_COV NON_ZERO_RATED_NOT_COV
        CIC_11_15_NON_EU_CUR_MTCH ZERO_RATED INVESTMENT_PROP OWNER_OCC_PROP CASH OTHER INFRA_CORP
        X_SECURITISED_CREDIT_TYPE $ INFRASTRUCTURE_INV_CD_TYPE $ CUSIP $ FIN_INV_CLS $ I_T_CLS_GRP $
        MKT_VALUE_DIV_1000 PORTF_NAME $;
datalines;
11,GB11,01 - Blackrock - Without Lookthrough,1,0,0,0,0,0,0,0,-1,,,C001,Bonds,Include,1200.5,Main Fund
11,GB11,03 - Lookthrough,1,0,0,0,0,0,0,0,-1,,,C002,Bonds,Include,300.25,Main Fund
12,GB12,02 - Non Blackrock - Without Lookthrough,0,1,0,0,0,0,0,0,-1,,,C003,Bonds,Include,450,Main Fund
21,GB21,01 - Blackrock - Without Lookthrough,0,0,1,0,0,0,0,0,-1,,,C004,Bonds,Include,80.75,Main Fund
21,GB21,01 - Blackrock - Without Lookthrough,0,0,0,1,0,0,0,0,-1,,,C005,Bonds,Include,95,Main Fund
22,GB56,01 - Blackrock - Without Lookthrough,0,0,0,0,0,0,0,0,0,TYPE 1,,C006_PART1,ABS,Include,60,Main Fund
22,GB56,01 - Blackrock - Without Lookthrough,0,0,0,0,0,0,0,0,0,TYPE 2,,C007,ABS,Include,40,Main Fund
71,GB71,01 - Blackrock - Without Lookthrough,0,0,0,0,0,0,1,0,0,,,C008,Cash,Include,500,Main Fund
71,GB71,03 - Lookthrough,0,0,0,0,0,0,1,0,0,,,C009,Cash,Include,125,Main Fund
11,GB11,02 - Non Blackrock - Without Lookthrough,0,0,0,0,0,0,0,1,0,,TYPE 1,C010,Infra,Include,70,Main Fund
12,GB12,02 - Non Blackrock - Without Lookthrough,0,0,0,0,1,0,0,0,0,,,C011,Property,Include,900,Main Fund
12,GB12,02 - Non Blackrock - Without Lookthrough,0,0,0,0,0,1,0,0,0,,,C012,Property,Include,35,Main Fund
11,GB11,01 - Blackrock - Without Lookthrough,1,0,0,0,0,0,0,0,-1,,,C013,Bonds,Include,10,DLG Legal Services Limited
;
run;
