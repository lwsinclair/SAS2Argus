/*==========================================================================
 Bundle: t003_variable_meta_sql
 Source: SASmac/Variable_Decimals.sas  (sdcTools/SAS2Argus)
 --------------------------------------------------------------------------
 PROC SQL is the workhorse of SAS2Argus. This bundle exercises the
 numeric-variable selection query taken from %Variable_Decimals verbatim:
 it scans the _Variable_Meta table and collects, into a single
 space-separated macro variable, the names of the numeric variables that
 are not internal meta columns -- the set of RESPONSE/WEIGHT-eligible
 variables whose decimal precision the macro then measures.

   select distinct VarName into :_Vars separated by ' '
     from _Variable_Meta
    where VarType='N' and VarName not in ('VARLEN', ...);

 We supply a small _Variable_Meta table and run the query, then echo the
 resulting variable list. A follow-on PROC SQL prints the selected rows so
 the run produces a listing.
 --------------------------------------------------------------------------*/

/*--- small _Variable_Meta table (mock) ------------------------------------*/
data _Variable_Meta;
   length VarName $32 VarType $1 VarFmt $32 VarLabel $40;
   input VarName $ VarType $ VarFmt $ VarLabel $;
   datalines;
REGION C $8. Region
SECTOR C $8. Sector
TURNOVER N BEST12. Turnover
WEIGHT N BEST12. SampleWeight
EMPLOYEES N 4. Headcount
VARLEN N 8. InternalMeta
;
run;

/*--- numeric-variable selection query (verbatim from Variable_Decimals) ---*/
proc sql NoPrint;
   select distinct VarName
   into :_Vars separated by ' '
   from _Variable_Meta
   where VarType='N' and VarName not in('VARLEN','VARNAME','VARTYPE','VARFMT','VARFMTD','VARLABEL');
quit;

%put NOTE: Variable_Decimals would examine these numeric variables: &_Vars;

/*--- show the selected rows as a listing -----------------------------------*/
proc sql;
   title "Variable_Decimals SQL: numeric variables eligible for decimal scan";
   select VarName, VarType, VarFmt, VarLabel
   from _Variable_Meta
   where VarType='N' and VarName not in('VARLEN','VARNAME','VARTYPE','VARFMT','VARFMTD','VARLABEL')
   order by VarName;
quit;
