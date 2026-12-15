
clear all
set more off

global path "/Users/emiliaboino/Desktop/ECN372/IPUMS/"

use "${path}/Clean Data/csl_sample20.dta", clear

log using PRIVINS.log, replace text

*tab drop

*Restrict sample size
keep if inrange(age, 26, 64) 
drop if educ_years == .

**Generate summary statistics:
summarize privins educ_years csl_16 csl_g17 female race_black race_other ethn_hisp birthyr

*share of private health insurance coverage by education level (a rudimentary look at the raw relationship)
tabstat privins, by(educ_years) stat(mean n)

*What percentage of people had CSL set at 16 versus above 16 by birthyr
tabstat csl_16 csl_g17, by(birthyr) stat(mean)

************************************************************

***Run OLS regression
global controls "female race_black race_other ethn_hisp "
regress privins educ_years  ${controls} i.bpld i.birthyr, vce(cluster bpld)

************************************************************

**Run 2SLS regression

*First Stage
reg educ_years csl_16 csl_g17 ${controls} i.bpld i.birthyr, vce(cluster bpld)
test csl_16 csl_g17
predict educ_years_hat, xb

*Second Stage
reg privins educ_years_hat ${controls} i.bpld i.birthyr, vce(cluster bpld)

*2SLS regression with STATA command
ivregress 2sls privins (educ_years = csl_16 csl_g17) i.bpld i.birthyr ${controls} , first vce(cluster bpld)
estat firststage

*Reduced form regression
reg privins csl_16 csl_g17 ${controls} i.bpld i.birthyr, vce(cluster bpld)

************************************************************

**Robustness check: male versus female

*Male first stage
reg educ_years csl_16 csl_g17 ${controls} i.bpld i.birthyr if female == 0, vce(cluster bpld)
test csl_16 csl_g17
*Male 2SLS
ivregress 2sls privins (educ_years = csl_16 csl_g17) i.bpld i.birthyr ${controls} if female == 0, first vce(cluster bpld) 
estat firststage

*Female first stage
reg educ_years csl_16 csl_g17 i.bpld i.birthyr ${controls} if female == 1, vce(cluster bpld)
test csl_16 csl_g17
*Female 2SLS
ivregress 2sls privins (educ_years = csl_16 csl_g17) i.bpld i.birthyr ${controls} if female == 1, first vce(cluster bpld)
estat firststage


log close

