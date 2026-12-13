/* cap input rows for the captured run */
options obs=100;

/* stand-in for the xlsx that proc import reads in the original script */
data vaccine_overall_file;
	length recip_ethnicity $ 6 recip_race_1 $ 6 recip_official_city_town $ 20;
	input dose_num recip_dob :yymmdd10. admin_date :yymmdd10. recip_address_zip recip_ethnicity $ recip_race_1 $ recip_official_city_town & $20.;
	format recip_dob admin_date yymmdd10.;
	datalines;
1 1940-03-02 2021-01-05 02860 2186-5 2106-3  PAWTUCKET
2 1940-03-02 2021-01-27 02860 2186-5 2106-3  PAWTUCKET
1 1985-07-19 2021-01-12 02904 2135-2 2106-3  PROVIDENCE
1 1950-11-30 2021-01-19 02905 2186-5 2054-5  PROVIDENCE
2 1950-11-30 2021-02-09 02905 2186-5 2054-5  PROVIDENCE
1 1991-05-05 2021-01-26 02863 2186-5 2028-9  CENTRAL FALLS
1 1948-09-09 2021-02-02 02863 2135-2 2106-3  CENTRAL FALLS
2 1948-09-09 2021-02-23 02863 2135-2 2106-3  CENTRAL FALLS
1 1972-01-21 2021-02-03 02907 2186-5 UNK  PROVIDENCE
1 1999-12-12 2021-02-10 02908 2186-5 2131-1  PROVIDENCE
1 1938-06-30 2021-01-04 02909 2186-5 2106-3  PROVIDENCE
2 1938-06-30 2021-01-26 02909 2186-5 2106-3  PROVIDENCE
;
run;
