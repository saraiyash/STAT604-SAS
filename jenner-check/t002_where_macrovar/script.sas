/* Copied unmodified from 10-Where.sas (WHERE filtering + macro variables) */

proc print data=sashelp.cars;
	where Type="SUV" and MSRP <= 30000;
run;

%let CarType=Wagon;

data &CarType;
	set sashelp.cars;
	where Type="&CarType";
run;

Title 'Analysis of &CarType Data';
proc print data=&CarType;
	var Type Make Model MSRP;
run;

proc means data=&CarType;
	var MSRP MPG_Highway;
run;

%let price = 25000;

data cheapcars;
	set sashelp.cars;
	where msrp < &price;
run;
