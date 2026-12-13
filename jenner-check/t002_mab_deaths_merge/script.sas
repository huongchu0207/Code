

****************************************************************/
/***     STEP 1: IMPORT MASTER FILE - CREATE LINKING KEYS     ***/
/****************************************************************/;

/* proc import of the xlsx is replaced by the stand-in dataset in autoexec.sas */

data sf_treatment1;
set sf_treatment;
length full_nameA $ 80 id_A_tm $ 80;
   
    first_idl=UPCASE(firstname);
    last_idl=UPCASE(lastname);
    name1_idl=UPCASE(scan(first_idl,1," "));
* combine first and last;
    full_name=CATS(first_idl,last_idl);
    full_nameA=CATS(name1_idl,last_idl);
* remove non alpha characters;
    full_name=COMPRESS(full_name,'ak');
    full_nameA=COMPRESS(full_nameA,'ak');
* identifier #1: full_name_IDl + DOB;   
    id_A_tm=CATX('_', full_nameA, datebirth);
run; 		

proc sort data=sf_treatment1;
by idl_person_id resultdate_updated;
run;

*Keep the last pos lab for the merge with deaths;
data part1;
set sf_treatment1;
by idl_person_id;
if last.idl_person_id then output;
run;

data part1;
set part1;
last_pos = 1;
run;

*Merge back with deaths later;
data part2;
set sf_treatment1;
by idl_person_id;
if last.idl_person_id then delete;
last_pos = 0;
run;

proc print data = part1(obs=2);
var id_A_tm;
run;
****************************************************************/
/***                   STEP 2: DEATHS MERGED                 ***/
/****************************************************************/;

*1. Import daily death spreadsheet;
/* proc import of the xlsx is replaced by the stand-in dataset in autoexec.sas */

data DeathsDemo;
set DeathsDemo;
keep idl_person_id date_of_death case;
run;

proc sort data=part1; by idl_person_id; run;

proc sort data=DeathsDemo; 
by idl_person_id; run;

data want;
merge part1(in=inA) DeathsDemo(in=inB);
	by idl_person_id;
       if inA;
	length data_source $ 20;
  if inA = 1 and inB = 0 then data_source = "sf-tx only";
  else if inA = 1 and inB = 1 then data_source = "both";
  else if inA = 0 and inB = 1 then data_source = "death only";
run;

data death_all;
	set want;
	run;

proc freq data=want;
table data_source;
run;

proc print data=want;
where data_source = "death only";
run;
