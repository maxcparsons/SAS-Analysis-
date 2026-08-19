options obs=100; /* cap input rows for the captured run */

/* Synthetic sample matching the 13-column schema of mcparson_house.csv
   (SalePrice, LotArea, TotalBsmtSF, MoSold, BedroomAbvGr, FullBath,
   YearBuilt, PavedDrive, MSZoning, LandContour, BldgType, ExterQual,
   Functional) -- fabricated rows, not the real dataset, sized so the
   Functional ~= 'Other' and FullBath <= 1 filter in Part 3 keeps a
   realistic mix of rows for PROC GLM / PROC SGPLOT to work with. */
data house;
	infile datalines dsd dlm=',';
	input SalePrice LotArea TotalBsmtSF MoSold BedroomAbvGr FullBath
	      YearBuilt PavedDrive :$8. MSZoning :$8. LandContour :$8.
	      BldgType :$8. ExterQual :$8. Functional :$8.;
	datalines;
118000,8450,856,2,3,1,1961,Y,RL,Lvl,1Fam,TA,Typ
181500,9600,1262,5,3,2,1976,Y,RL,Lvl,1Fam,TA,Typ
223500,11250,920,9,3,2,2001,Y,RL,Lvl,1Fam,Gd,Typ
140000,9550,756,2,3,1,1915,Y,RL,Lvl,1Fam,TA,Typ
250000,14260,1145,12,4,2,2000,Y,RL,Lvl,1Fam,Gd,Typ
143000,14115,796,10,1,1,1993,Y,RM,Lvl,1Fam,TA,Typ
307000,10084,1686,8,3,2,2004,Y,RL,Lvl,1Fam,Gd,Typ
200000,10382,1107,11,3,2,1973,Y,RL,Lvl,1Fam,TA,Typ
129900,6120,952,4,2,1,1931,Y,RM,Bnk,1Fam,TA,Typ
118000,7420,991,1,2,1,1939,Y,RM,Lvl,1Fam,TA,Other
159000,11200,1040,2,3,1,1965,Y,RL,Lvl,1Fam,TA,Typ
225000,10000,1175,6,3,2,1998,Y,RL,HLS,1Fam,Gd,Typ
132000,8500,672,3,2,1,1948,Y,RM,Lvl,2fmCon,TA,Typ
137500,9200,747,7,3,1,1969,Other,RL,Lvl,1Fam,TA,Typ
175000,10500,1361,5,3,2,1977,Y,RL,Lvl,1Fam,TA,Typ
190000,7500,1040,9,3,2,2003,Y,RM,Lvl,Twnhs,Gd,Typ
110000,6000,630,1,2,1,1925,Y,RM,Lvl,1Fam,TA,Typ
275000,13500,1500,6,4,2,2006,Y,RL,Low,1Fam,Gd,Typ
121000,8000,864,2,2,1,1955,Y,RM,Lvl,Duplex,TA,Typ
205000,9800,1120,10,3,2,1995,Y,RL,Lvl,1Fam,TA,Typ
;
run;
