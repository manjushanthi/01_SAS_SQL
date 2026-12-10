/* cap input rows for the captured run */
options obs=100;

/* sample rows standing in for the D2O old-rules final table */
data work.S0801_D2o_IMT_OLDRULES_FINAL;
  length INT10 $30 INT17 $20;
  infile datalines dsd;
  input INT10 $ INT17 $ C0240FIN;
datalines;
Swaps,EUR,1250000.5
Swaps,GBP,830000.25
Swaps,USD,410000
Swaps,USD,95000
Futures,EUR,95000.75
Futures,GBP,41000
Futures,USD,120000
Options,GBP,56000.1
Options,USD,78000.9
Forwards,GBP,215000.35
Forwards,USD,640000
;
run;
