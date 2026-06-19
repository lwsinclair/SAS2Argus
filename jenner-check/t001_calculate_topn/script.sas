/*==========================================================================
 Bundle: t001_calculate_topn
 Source: SASmac/Calculate_TopN.sas  (sdcTools/SAS2Argus)
 --------------------------------------------------------------------------
 The %Calculate_TopN macro is shipped verbatim from the repository. It
 aggregates a response variable by domain (class) and, for each domain,
 captures the largest TopN individual contributors via PROC MEANS IDGROUP.
 This is the dominance-rule preparation step used before tau-ARGUS
 disclosure control.

 To exercise it in isolation we supply a small enterprise turnover sample
 (region x turnover) and ask for the 2 largest contributors per region.
 --------------------------------------------------------------------------*/

/*--- macro shipped verbatim from SASmac/Calculate_TopN.sas ----------------*/
%macro Calculate_TopN(indata=, outdata=, classvar=, var=, topn=)
   /Des="Calculates TopN contributors by domain (class)";

   %if &outdata.=%str() %then %let outdata=&indata._Agg;

   /*-----------------------------------------------------------------------
    Aggregate and determine TopN contributors to each domain (class).
    Note: NWAY removed since TauArgus expect the table to be summarizeable
    -----------------------------------------------------------------------*/
   proc means data=&indata. Missing CompleteTypes /* NWay */  NoPrint;
      class &classvar.;
      var &var.;
      output out=&outdata.
             sum=&var.
             idgroup(max(&var.)
                     out[&topn.]
                    (&var.)=&var._TopN)/NoInherit;
   run;
%mend;

/*--- small enterprise-turnover sample (mock) ------------------------------*/
data work.turnover;
   input region $ enterprise $ turnover;
   datalines;
North E01 1200
North E02  850
North E03  430
North E04  120
South E05 2100
South E06 1750
South E07  300
South E08  280
South E09   90
West  E10  640
West  E11  610
West  E12  580
;
run;

/*--- call the repository macro: 2 largest contributors per region ---------*/
%Calculate_TopN(indata=work.turnover,
                outdata=work.turnover_agg,
                classvar=region,
                var=turnover,
                topn=2)

proc print data=work.turnover_agg noobs;
   title "Calculate_TopN: turnover sum and top-2 contributors by region";
run;
