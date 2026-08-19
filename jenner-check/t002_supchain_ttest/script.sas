************************************************;
*Author: Maxwell Parsons                       ;
*Program Purpose: ST 307 Final Project - Open-ended Tasks;
*Adapted for Jenner: the LIBNAME + FILENAME/PROC IMPORT of the
 full Supply_Chain_Shipment_Pricing_Dataset.csv is replaced with an
 inline DATALINES sample carrying just the two columns the analysis
 uses (country, unit price), renamed exactly as in the original script.
 The two PROC TTEST calls below are otherwise unmodified.
************************************************;

*Part 3;
*Renamed 'unit price' variable to 'unitprice';
data supchain;
	set supchain_raw;
	rename 'unit price'n = unitprice;
run;

*Comparison of means for unit price based for Vietnam;
PROC TTEST data= supchain alpha=0.1 plots=all;
	where country = 'Vietnam';
	VAR unitprice;
run;

*Comparison of means for unit price based for Zambia;
PROC TTEST data= supchain alpha=0.1 plots=all;
	where country = 'Zambia';
	VAR unitprice;
run;
