/* sample rows standing in for winequalitywhite.xls (same column names) */
data final;
	input quality fixedacidity volatileacidity citricacid residualsugar chlorides freesulfurdioxide totalsulfurdioxide density pH sulphates alcohol;
	datalines;
5 7.1 0.25 0.13 3.7 0.050 12 82 0.99283 2.94 0.35 10.1
5 7.5 0.48 0.39 16.7 0.044 59 199 0.99771 3.42 0.44 10.6
6 5.7 0.33 0.42 3.1 0.042 37 136 0.99329 2.94 0.40 9.2
6 6.8 0.22 0.50 9.0 0.062 22 121 0.99329 3.22 0.74 11.9
5 6.7 0.40 0.18 6.3 0.049 12 96 0.99220 3.36 0.59 12.1
5 7.3 0.28 0.52 6.8 0.077 34 161 0.99155 2.94 0.65 12.9
5 6.5 0.37 0.11 19.9 0.048 18 82 0.99796 2.94 0.68 11.7
5 5.3 0.28 0.37 5.6 0.073 51 225 0.99418 3.07 0.51 9.1
5 5.7 0.19 0.22 17.8 0.049 39 154 0.99846 2.90 0.51 10.3
5 7.1 0.35 0.44 11.7 0.023 55 232 0.99615 3.42 0.70 10.3
6 5.2 0.13 0.20 8.5 0.030 27 104 0.99469 2.90 0.38 10.5
5 7.5 0.16 0.23 7.8 0.041 28 112 0.99591 3.41 0.80 9.0
6 6.4 0.21 0.51 10.1 0.030 11 111 0.99487 3.22 0.37 10.8
5 8.5 0.38 0.23 1.3 0.042 18 121 0.99039 3.22 0.69 11.2
3 8.4 0.42 0.51 5.1 0.064 21 115 0.99362 3.11 0.31 10.1
5 8.8 0.28 0.57 6.2 0.079 58 215 0.99517 3.03 0.41 8.6
4 8.4 0.29 0.43 4.7 0.068 14 102 0.99355 3.45 0.69 9.5
6 6.3 0.42 0.59 10.0 0.044 30 167 0.99362 3.33 0.39 12.3
4 5.6 0.43 0.59 3.7 0.059 28 135 0.99406 2.98 0.31 9.1
6 6.7 0.45 0.51 13.3 0.033 23 105 0.99333 3.04 0.59 13.4
6 6.4 0.28 0.39 8.8 0.074 31 168 0.99552 3.20 0.57 9.8
5 5.0 0.42 0.19 1.2 0.048 46 192 0.99084 3.10 0.56 11.1
6 6.0 0.21 0.49 15.9 0.050 38 180 0.99690 3.45 0.52 11.3
5 6.8 0.31 0.34 10.5 0.076 45 207 0.99399 3.47 0.43 11.6
5 5.5 0.28 0.14 18.9 0.034 14 101 0.99795 3.37 0.75 11.3
4 8.5 0.49 0.21 14.5 0.077 30 139 0.99792 3.49 0.72 9.3
5 5.8 0.23 0.46 9.1 0.021 38 160 0.99558 2.91 0.47 9.3
6 8.2 0.49 0.15 10.6 0.036 12 103 0.99483 3.06 0.36 11.6
4 5.6 0.47 0.39 18.3 0.062 14 67 0.99833 3.31 0.51 10.6
3 5.3 0.44 0.13 18.8 0.072 33 138 0.99981 3.23 0.76 8.9
5 5.4 0.16 0.13 3.3 0.032 26 115 0.99281 3.36 0.44 9.8
6 6.0 0.11 0.47 4.2 0.053 19 107 0.99226 3.46 0.35 11.0
6 6.6 0.30 0.44 9.1 0.079 27 151 0.99242 3.32 0.62 12.6
5 5.3 0.40 0.23 7.5 0.030 14 113 0.99412 3.42 0.64 10.5
6 5.6 0.28 0.23 5.5 0.078 59 229 0.99370 3.05 0.78 9.9
5 6.9 0.30 0.20 7.6 0.050 10 67 0.99471 2.95 0.50 10.0
5 7.3 0.31 0.48 1.2 0.059 46 210 0.99311 3.13 0.46 8.7
5 5.2 0.43 0.55 3.7 0.058 47 209 0.98984 2.98 0.56 13.4
4 7.3 0.46 0.44 16.8 0.062 21 86 0.99744 2.98 0.48 11.0
4 7.5 0.37 0.34 16.8 0.020 50 215 0.99885 3.20 0.57 9.0
;
run;
proc corr data=final;
var quality fixedacidity volatileacidity citricacid residualsugar chlorides freesulfurdioxide totalsulfurdioxide density pH sulphates alcohol ;
run;
proc reg data=final;
model quality=fixedacidity volatileacidity citricacid residualsugar chlorides freesulfurdioxide totalsulfurdioxide density pH sulphates alcohol  / vif tol collin;
run;
/* 0<ridge<1 - Ridge Trace*/
proc reg data=final outvif plots(only)=ridge(unpack VIFaxis=log)
outest=pfinal ridge=0 to 1 by 0.1;
model quality=fixedacidity volatileacidity citricacid residualsugar chlorides freesulfurdioxide totalsulfurdioxide density pH sulphates alcohol ;
plot / ridgeplot nomodel nostat;
run;
proc print data=pfinal;
run;
/* Ridge : k=0.1*/
proc reg data=final outvif plots(only)=ridge(unpack VIFaxis=log)
outest=pfinal ridge=0.1;
model quality=fixedacidity volatileacidity citricacid residualsugar chlorides freesulfurdioxide totalsulfurdioxide density pH sulphates alcohol ;
plot / ridgeplot nomodel nostat;
run;
proc print data=pfinal;
run;
/* Ridge : Outseb*/
proc reg data=final outvif plots(only)=ridge(unpack VIFaxis=log)
outest=pfinal outseb ridge=0.1;
model quality=fixedacidity volatileacidity citricacid residualsugar chlorides freesulfurdioxide totalsulfurdioxide density pH sulphates alcohol ;
plot / ridgeplot nomodel nostat;
run;
proc print data=pfinal;
run;
