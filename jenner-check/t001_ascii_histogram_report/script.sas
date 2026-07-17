/* Adapted from utl-enhanced-ascii-graphics-side-by-side-hstograms-with-counts-using-sas-functions-in-formats.sas
   Mechanical changes from upstream, logic and output otherwise unchanged:
   1) the %stop_submission; guard macro (a repo-authoring convention that
      intentionally halts submission of the documentation block above the
      runnable code) is not invoked here, so the DATA step, PROC FORMAT, and
      PROC REPORT run;
   2) the PROC REPORT statement is spelled COLUMN instead of upstream's COLS,
      and DEFINE's FORMAT= is spelled out instead of upstream's F= (both are
      documented SAS aliases for the same statement/option) for engine
      compatibility. */

data have;
 retain age;
 call streaminit(4321);
 length females males $10;
 do age=10 to 15;
  females=repeat("F",rand(
   "integer",1,10));
  males=repeat("M",rand(
   "integer",1,10));
  output;
 end;
run;quit;

proc format ;
 value $ryt
 other=[right()]
;
 value $lms
 other=[length()]
;
run;quit;

proc report data=have
 nowd split='_' headskip;
column
 age
 females=lfs
 ("-GENDERS-" females con males)
 males=lms;
define age/display width=4;
define females /display format=$ryt10.
  spacing=0;
define con/computed  "" format=1.
  spacing=0;
define males /display spacing=0 ;
define lfs/display format=$lms.
  "COUNT_FEMALE" width=7;
define lms/display format=$lms.
"COUNT_MALE";
compute con;
    con = .;
endcomp;
run;quit;
