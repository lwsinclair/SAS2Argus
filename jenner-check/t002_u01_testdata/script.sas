/*==========================================================================
 Bundle: t002_u01_testdata
 Source: SASpgm/U01 MaxAntalDecimaler.sas  (sdcTools/SAS2Argus)
 --------------------------------------------------------------------------
 This bundle runs the test-data preparation from the repository's
 "U01 MaxAntalDecimaler.sas" program verbatim: the two DATALINES tables
 (a plain row/column/value/weight table and a holding-structured table
 with formatted value/weight columns) and the PROC SORT by holding,
 row and column. The original program then hands these tables to
 %sas2argus / %open_editor (the tau-ARGUS bridge); those external steps
 are omitted so the data-prep runs standalone.

 We add PROC MEANS over the holding table to summarise the prepared data
 so the run produces visible output.
 --------------------------------------------------------------------------*/

/*==========================================================================
 Testdata (verbatim from U01 MaxAntalDecimaler.sas)
 --------------------------------------------------------------------------*/
data indata;
    input row $ column $ value w;
    cards;
    100 10 34.2 1.254
    100 10 63.6 1.6

    100 20 14.9 1
    100 20 3.7 1

    100 30 77.1 1.2
    100 30 2.3 8.65

    200 10 45.6 1.4
    200 10 39.1 2.5

    200 20 98.7 1.9
    200 20 88.7 1.7


    200 30 86.3 1
    200 30 25.9 3.59
    200 30 21.1 5.24

    300 10 55.9 1.89
    300 10 39.1 2.34

    300 20 33.7 1.5
    300 20 77.7 1.8

    300 30 86.3 1
    300 30 9.5 3.98
    300 30 2.8 5.81
run;

/*--------------------------------------------------------------------
 Test holding  <HOLDING>  (verbatim)
--------------------------------------------------------------------*/
data indata_hold;
    format value 12.2 w 12.1;
    input row $ column $ value w hold;
   cards;
    100 10 34.2 1.2   100
    100 10 52.1 1.2   100
    100 10 63.6 1.6   200

    100 20 14.9 1.2     100
    100 20 3.1  1.2     100
    100 20 3.7  1.6     200

    100 30 77.1 1.2   100
    100 30 2.3 1.6    200

    200 10 900 1.2    100
    200 10 200 1.6    200
    200 10 100 1.6    200

    200 20 98.7 1.2   100
    200 20 88.7 1.6   200

    200 30 86.3 1.2     100
    200 30 25.9 1.6     200
    200 30 159 1.6      200
run;

proc sort data=indata_hold; by hold row column; run;

/*--------------------------------------------------------------------
 Summarise the prepared holding table.
--------------------------------------------------------------------*/
proc means data=indata_hold sum n maxdec=2;
   class hold row;
   var value w;
   title "U01 test data: holding table summarised after PROC SORT";
run;
