/* cap input rows for the captured run */
options obs=100;

/* stand-ins for the two xlsx files that proc import reads in the original script */
data sf_treatment;
	length firstname lastname $ 20 datebirth $ 10;
	input idl_person_id firstname $ lastname $ datebirth $ resultdate_updated :yymmdd10.;
	format resultdate_updated yymmdd10.;
	datalines;
101 Maria Lopez 1950-02-11 2021-05-01
101 Maria Lopez 1950-02-11 2021-06-12
102 John Smith 1948-07-30 2021-05-20
103 Ana Souza 1962-10-03 2021-06-02
103 Ana Souza 1962-10-03 2021-06-25
104 Li Wei 1971-01-15 2021-07-01
;
run;

data DeathsDemo;
	input idl_person_id date_of_death :yymmdd10. case;
	format date_of_death yymmdd10.;
	datalines;
102 2021-06-30 1
104 2021-07-10 1
900 2021-06-01 0
;
run;
