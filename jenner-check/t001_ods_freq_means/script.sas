/* Adapted from 04-ODS demo.sas: ODS destinations swapped for portability,
   PROC FREQ / PROC MEANS / PROC PRINT logic kept exactly as authored. */

proc freq data=sashelp.class;
   tables sex;
run;

proc means data=sashelp.class;
   var age;
run;

proc print data=sashelp.vstyle;
run;

title "Create a Table of Contents";
options nodate; /* Turns off printing of date at top of page */

proc freq data=sashelp.cars;
   tables origin*type;
run;

proc print data=sashelp.cars;
run;
