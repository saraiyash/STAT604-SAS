/* Copied unmodified from 19-loops.sas (iterative/WHILE/UNTIL DO loops).
   The file's first DATA step reads sashelp.shoes, a sample table this
   engine doesn't ship; dropped that step and kept the three loop demos
   that are the lesson's actual point, byte-for-byte as authored. */

data YearlySavings;
   Amount=200;
   do Month=1 to 12;
      Savings+Amount;
	   Savings+(Savings*0.02/12);
	  output;
   end;
   format Savings 12.2;
run;

/* Demo of While loop */
data YearlySavingW;
   Amount=200;
   month=0;
   do while (savings < 1000);
   	  month + 1;
      Savings+Amount;
	   Savings+(Savings*0.02/12);
	  output;
   end;
   format Savings 12.2;
run;

/* Demo of Until loop */
data YearlySavingU;
   Amount=200;
   month=0;
   do until (savings >= 1000);
   	  month + 1;
      Savings+Amount;
	   Savings+(Savings*0.02/12);
	  output;
   end;
   format Savings 12.2;
run;

proc print data=YearlySavings;
run;

proc print data=YearlySavingW;
run;

proc print data=YearlySavingU;
run;
