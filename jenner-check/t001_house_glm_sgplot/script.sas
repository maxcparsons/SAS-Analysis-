************************************************;
*Author: Maxwell Parsons                       ;
*Program Purpose: ST 307 Final Project          ;
*Adapted for Jenner: LIBNAME + URL-based PROC IMPORT
 replaced with an inline DATALINES sample of the same
 mcparson_house.csv schema (13 columns) so the bundle is
 self-contained. Everything downstream is unmodified.
************************************************;

*Part 3;
*Use a DATA step to copy the data set into a temporary data set
called myHouse and remove any observations where the Functional variable
takes the value Other or the FullBath variable takes on a value less than
or equal to 1...;
DATA myHouse;
	set house;
	where (Functional ~= 'Other') and (FullBath <= 1);
*Create new variable SalePrice1...;
	SalePrice1 = SalePrice/100000;
*and Remove LotArea and PavedDrive variables;
	drop LotArea PavedDrive;
run;

*Part 4;
*With your temporary data set, use a PROC step to create a scatter plot using
SalePrice on the y-axis and TotalBsmtSF on the x-axis. Color the points by
the MSZoning variable;
PROC SGPLOT DATA= myHouse;
	scatter x=TotalBsmtSF y=SalePrice / group=MSZoning;
run;

*Part 5;
*With your temporary data set, fit a multiple linear regression
model using SalePrice as the response variable and TotalBsmtSF and MoSold
as predictors;
PROC GLM DATA= myHouse plots = all;
	model SalePrice = TotalBsmtSF MoSold/clparm;
run;
