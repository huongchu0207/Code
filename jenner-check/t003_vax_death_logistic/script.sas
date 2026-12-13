
proc logistic DATA=keep2;
/*where race_mod ne 4;*/
CLASS first_or_full (ref = '0' ) sex2 (ref = '0' ) tier (ref = '3') CC_resident (ref = '0' ) race_mod (ref='1')/ PARAM=REF;
model die(event='1') = first_or_full sex2 age tier CC_resident race_mod;
/*exact first_or_full sex2 age tier CC_resident race_mod /estimate = both;*/
RUN;
