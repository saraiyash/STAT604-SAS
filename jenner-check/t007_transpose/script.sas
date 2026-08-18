/* Copied unmodified from 20-Transpose.sas (PROC TRANSPOSE, ID/VAR statements) */

proc print data=sashelp.class;
run;

data class;
	set sashelp.class;
	label sex='Gender';
run;

proc transpose data=class out=class_t;
	id Name;
	var Height Weight;
run;

proc print data=class_t;
run;
