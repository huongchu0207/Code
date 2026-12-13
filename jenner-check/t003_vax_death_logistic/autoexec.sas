/* cap input rows for the captured run */
options obs=100;

/* stand-in for keep2, the matched case-control table built earlier in the original script */
data keep2;
	do i = 1 to 80;
		first_or_full = mod(i, 2);
		sex2 = mod(floor(i / 2), 2);
		cc_resident = mod(floor(i / 3), 2);
		tier = 1 + mod(i, 3);
		race_mod = 1 + mod(floor(i / 5), 4);
		age = 55 + mod(i * 7, 35);
		die = (mod(i * 5 + floor(i / 4), 7) < 2 + (first_or_full = 0));
		output;
	end;
	drop i;
run;
