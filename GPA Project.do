import excel "/Users/wang_c3/Downloads/GPA DATA_STATA",firstrow clear
replace SAT=SAT*44.5 if SAT<37
***** Section I: My Model ******
*** Model 1 ***
sum COLLGPA SAT HSGPA
reg COLLGPA SAT HSGPA
*** Model 2 ***
gen lnSAT=ln(SAT)
sum HRSTD HELP
reg COLLGPA lnSAT HSGPA HRSTD HELP
*** Model 3 ***
gen lnHRSTD=ln(HRSTD)
gen lnHREXTRA=ln(HREXTRA)
reg COLLGPA lnSAT HSGPA lnHRSTD HELP lnHREXTRA FRIEND GREEK
*** Model 4 ***
gen Female=0
replace Female=1 if GENDER=="F"
gen NW=0
replace NW=1 if ETHNIC=="NW"
gen FemNW=Female*NW
tabulate FemNW
reg COLLGPA lnSAT HSGPA HELP GREEK Female NW FemNW
*** Model 5 ***
sum SLEEP
replace SLEEP=SLEEP*7 if SLEEP<10
gen sleep2=SLEEP^2
reg COLLGPA lnSAT HSGPA HELP GREEK Female NW SLEEP sleep2 Disability JUDICIAL
*** Model 6 ***
tabulate DRINK
gen Drink=0
replace Drink=1 if DRINK>14
gen GrekDrink=Drink*GREEK
tabulate GrekDrink
reg COLLGPA lnSAT HSGPA HELP Female NW Disability JUDICIAL Drink GREEK GrekDrink
vif
*** Model 7 ***
reg COLLGPA lnSAT HSGPA HELP Female NW Disability JUDICIAL Drink GREEK
vif
ssc install outreg2
outreg2 using "gpa.doc", append

***** Section II: Dr. Juraqulova's Model ******
gen lnHSGPA=ln(HSGPA)
gen HRSTD2=HRSTD^2
gen FemSAT=SAT*Female
gen ECON=0
replace ECON=1 if MAJOR1=="ECON" | MAJOR2=="ECON"
tabulate ECON
reg COLLGPA SAT lnHSGPA HRSTD HRSTD2 DECISION Female FemSAT ECON
outreg2 using "gpa.doc", append
