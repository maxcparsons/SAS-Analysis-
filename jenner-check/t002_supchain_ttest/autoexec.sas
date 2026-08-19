options obs=100; /* cap input rows for the captured run */

/* Synthetic sample carrying only the two columns the script's PROC TTEST
   calls use (country, 'unit price'n) -- fabricated values roughly in the
   same range as the public data.gov supply-chain-shipment-pricing dataset
   the original script cites (Vietnam sub-cent-to-low-cent unit prices,
   Zambia higher and more variable), not the real dataset rows. Column name
   keeps the embedded space + SAS name-literal 'n suffix from the source
   script so the rename statement in script.sas runs unmodified. */
data supchain_raw;
	length country $12;
	input country $ 'unit price'n;
	datalines;
Vietnam 0.03
Vietnam 0.07
Vietnam 0.05
Vietnam 0.11
Vietnam 0.01
Vietnam 0.04
Vietnam 0.09
Vietnam 0.02
Vietnam 0.06
Vietnam 0.08
Zambia 0.36
Zambia 0.34
Zambia 0.34
Zambia 0.72
Zambia 0.41
Zambia 0.29
Zambia 0.55
Zambia 0.31
Zambia 0.47
Zambia 0.38
;
run;
