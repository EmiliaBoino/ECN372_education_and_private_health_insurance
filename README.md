# ECN372_education_and_private_health_insurance
A paper examining the causal effects of education in whether someone has private health insurance using instrumental variable technique
This study examines the causal effects of education on whether or not someone is enrolled in a private health insurance plan. An instrumental variables approach is taken, using compulsory schooling laws as an instrument for education. Different regressions and their results are compared, including OLS, first-stage, reduced stage, and 2SLS regressions. Standard errors were clustered at the state level and fixed effected were birthplace and birth year. Results are broken down for males and females as a robustness check. 

First, download data from the American Community Survey from the IPUMS website. My study utilized variables including birthyr, race, hispan, bpld, educ, hcovpriv, state, year, and sex. Data was downloaded for 2008 to 2018. This data set was then merged with compulsory schooling law data using FIPS codes. These two data sets were provided in class.

To replicate the data, modify the file pathway to fit the organization structure of your computer, making sure to replace the names of the data sets to correspond to your own specified name. First run 1. Import ACS data in order to clean the data and then run 2. ACS regressions in order to run the various regressions. 
