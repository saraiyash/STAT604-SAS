/* Adapted from 11-IFThen.sas (IF-THEN/ELSE, LENGTH, multi-output DATA step).
   The original file's LENGTH statement sat outside any step, after a RUN;
   (invalid placement); moved it inside the DATA step it demos, everything
   else kept as authored. */

data cars2;
    set sashelp.cars;
    if MSRP<20000 then Cost_Group=1;
    else if MSRP<40000 then Cost_Group=2;
    else if MSRP<60000 then Cost_Group=3;
    else Cost_Group=4;
	keep Make Model Type MSRP Cost_Group;
run;

data cars2;
    set sashelp.cars;
    length CarType $ 6;
    if MSRP<60000 then CarType="Basic";
    else CarType="Luxury";
    keep Make Model MSRP CarType;

run;

data under40 over40;
    set sashelp.cars;
	keep Make Model MSRP Cost_Group;
    if MSRP<20000 then do;
       Cost_Group=1;
       output under40;
    end;
    else if MSRP<40000 then do;
       Cost_Group=2;
       output under40;
    end;
    else do;
       Cost_Group=3;
       output over40;
    end;
run;

proc print data=cars2;
run;

proc print data=under40;
run;

proc print data=over40;
run;
