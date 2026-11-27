
** Used Stata version 18 
** Data Cleaning checks for GPC Individual HH Census Round 32
** Used Dataset: Individual Household Census 
** Last Update on 25 June 2026 
** By Makanga Ronald Kakumba


*No changes made to questionnaire*/

*_____________________________________________________________________________________
**Import downloaded server data


**Import R32 Individual Household Census and Household Census from GPC Main database 

odbc load, table("R32CENS") dsn("GPC") lowercase clear 

*odbc load, table("R29CENS") dsn("GPC") lowercase clear 

*-_______________________________________________________________________

*-----------------------------------------------------------------------------------
*Change working directory 

cd "D:\DM\Transfer\Data analysis\Medical Survey\Data"

*import excel 

*cd $path 

*save R32CENS,replace

*use R32CENS,clear 

replace edate=dofc(edate)
format %d edate 




sort vno hno 
list vno hno namec idno sex agec edate if (stc<5 & agec>15 & sex==2 & vno==8) | (stc<5 & agec>17 & sex==1 & vno==8)

***Macro define varaibles 
macro def village 	"(inrange(vno,1,25)|inlist(vno,51))"
macro def non_resident 	"inlist(stc,5,6,7,8,9)"
macro def resident 	"inrange(stc,1,4)"
macro def joiner 	"(dj~=.&mj~=.&yj~=.)"

***HOUSEHOLD Census Do file 
** 1. label variables- household identifier information*** 

lab var intp     "Interviewer name and code number"
lab var intpoth  "If other interviewer,specify name"
lab var idate    "Date of interview"
lab var cstime   "Time of starting interview"
lab var vno      "Village number"
lab var hno	     "Location number"
lab var ddint    "Date of interview- day"
lab var mmint    "Date of interview- month"
lab var yyint    "Date of interview- year"
lab var gpsno    "GPS number"
lab var compno   "Compound number"
lab var fno      "Family number"
lab var r32vh    "Village and house number" 


*** 2. label variables- personal identifier information***
lab var namec   "Name"
lab var idno    "Identification number"
lab var num     "Personal number"
lab var pno     "Unique identifier"
lab var sex     "Participant sex"
lab var edate   "Date of birth" 
lab var agec    "Age in completed years"
lab var rvname  "Revise personal details: name"
lab var ddob    "Revise personal details: dob- day"
lab var mdob    "Revise personal details: dob- month"
lab var ydob    "Revise personal details: dob- year"
lab var ager    "Revise personal details: age"
lab var sexr	"Revise personal details: sex"
lab var vnor	"Revise personal details: village number"
lab var hnor	"Revise personal details: location number"
lab var rem	    "Revise personal details: remarks"
lab var pself	"Is the participant answering for him/herself?"                                                       
lab var rname	"Name of respondent answering for the participant"
lab var ridno	"Id number of respondent answering for the participant"

**drop personal identifiers (namec,rvname,rname,dob,personal_no,pno,family_no,rid) 

***label variables- residency,marital and education 
lab var stc     "Census status"
lab var evm     "Has s(he) ever been married?"
lab var mn      "Is s(he) currently married?"
lab var mst     "Why is s(he) not currently married?"
lab var lev     "What is his/her level of education?"
lab var psch    "Is s(he) still in full-time education?"

*** label variables-relationship of participant within household 
lab var num1	"What relationship does the participant have in this household"
lab var rel1	"Select relationship to that person"
lab var rel	    "What relationship does s\he have in this household?"
lab var relo	"If other relationship, specify"
lab var relh	"What relationship does the participant have to the head of this household?"

*** label variables -residency
lab var rs	  "Does s/he usually live/reside here?"
lab var hr	  "Does s/he spend the night here?"
lab var abs	  "Why is s/he not here? / reason for absence"
lab var sv	  "When absent, where does s/he stay?:village number"
lab var sh	  "When absent, where does s/he stay?:house number" 
lab var lty	  "In the last year, how much time did (s)he spend in this household?"
lab var ltm	  "How many times did he/she spend a night outside this home?"
lab var svm1  "Where did he/she spend these nights?"
lab var svm2  "Where did he/she spend these nights?"
lab var svm3  "Where did he/she spend these nights?"


*** label variables- joiners 
lab var trb	    "What tribe is (s)he?"
lab var rlg     "What religion is s/he?"
lab var rlgoth	"If other religion, specify"
lab var dj	    "When did s/he join this household? ֠day" 
lab var mj	    "When did s/he join this household? ֠month"
lab var yj	    "When did s/he join this household? ֠year"
lab var vj	    "Where did s/he come from? ֠village number"
lab var hj	    "Location number if in study area"
lab var vno2    "Village number If s/he came from outside the study area and censused before"
lab var hno2    "Household number If s/he came from outside the study area and censused before"
lab var fno2    "Family number If s/he came from outside the study area and censused before"
lab var com1	"Comment"
lab var rj	    "Why did s/he come to stay here? (reason for joining)"

**label variables- births (children born since the R29 census**
lab var midno1	      "Mother id number"
lab var midno1_name	  "Mother name"

 

 **label variables- leavers 
lab var rl	  "Why did s/he go?" 
lab var dl1   "When did s(he) leave household: day?"
lab var ml1   "When did s(he) leave household: month?"
lab var yl1   "When did s(he) leave household: year?"
lab var vl1	  "Where did s/he go? -village number"
lab var hl1	  "Where did s/he go? -location (household) number"
lab var fl1	  "Where did s/he go? -family number"
lab var com3  "Comment"

**label variables- death 
lab var ld	  "Is s/he alive?"
lab var dd	  "Date died:֠day"
lab var md	  "Date died:month"
lab var yd	  "Date died:year"
lab var dh	  "Did s/he die in this house?"
lab var dl2	  "If no, when did s/he leave?:֠Day" 
lab var ml2	  "If no, when did s/he leave?:month"
lab var yl2	  "If no, when did s/he leave?Year"
lab var vl2	  "If no, where did s/he die?:village"
lab var hl2	  "If no, where did s/he die? :location number"
lab var fl2	  "If no, where did s/he die? :family number"



**label variables-female aged (13-54 years) 
lab var preg	"Did she become pregnant at all since the last visit"
lab var pregn	"Since the last visit, how many times has she become pregnant"
lab var avhw	"Was she approached by a village healthworker during pregnancy?" 
lab var msg	    "What message did the village health worker deliver?" 
lab var preyr1	"Outcome of pregnancy-1st Birth"
lab var preyr2	"Outcome of pregnancy-2nd Birth"
lab var preyr3	"Outcome of pregnancy-3rd Birth֠"
lab var ch		"Did she give birth in the last 12 months?"
lab var pld	    "If yes, where did she give birth from?" 
lab var cidno1	"Child 1 id number"
lab var nch1	"Child 1 name"
lab var cidno2	"Child 2 id number"
lab var nch2	"Child 2 name"
lab var dlive1	"If livebirth, when was s/he or they born: Child 1" 
lab var dlive2  "If livebirth, when was s/he or they born: Child 2"
lab var vacc	"Was the child vaccinated on the day of delivery?"
lab var vacwk	"After how many weeks after birth was the child vaccinated for the first time?"
lab var r32s1   "Create double digit R31 census status"
lab var pno1     "Recalculate pno"
lab var com2    "Comment"



*_______________________________________________________________________________________________________________________________________

** VALUE LABELS- DEFINE LABELS AND ASSIGN LABELS TO VARIABLES 

qui{
#delimit ;
** Census status; 
label define stc 
1 "Still resident here"
2 "Not Censused at the previous round"
3 "Joined after the R30 Census"
4 "House was mapped but not enumerated in R29"
5 "Left after the R29 census"
6 "Died"
7 "Joined and left"
8 "Joined and died"
9 "He never belonged to this household"
;
lab values stc stc 
;
**yesno dk labels;
label define dyesno 
1 "Yes"
2 "No"
3 "Don't know"
;
label values evm mn psch ld dh preg dyesno 
;
**Marriage Status; 
label define mst
1 "Never Married"
2 "Married"
3 "Widowed"
4 "Divorced/Separated"
;
label values mst mst 
;
**Education level;
label define lev
99 "Nil"
18 "Pre-primary"
1  "P1" 
2  "P2" 
3  "P3"
4  "P4"
5  "P5"
6  "P6"
7  "P7"
8  "J1"
9  "J2"
10 "J3"
11 "S1"
12 "S2"
13 "S3"
14 "S4"
15 "S5"
16 "S6"
17 "College/University"
19 "Vocational College" 
;
label values lev lev
;
**Relationship to household head; 
label define rel1
1 "Head of household"
2 "Spouse"
3 "Child"
4 "Parent"
5 "Brother/Sister"
6 "Other"
7 "No relationship"
8 "Grandchild"
9 "Don't know"
;
label values rel1 relh rel1
;
** Other relationship;
label define relo
1 "Nephew"
2 "Niece"
3 "Paternal aunt"
4 "Paternal uncle"
5 "Maternal aunt"
6 "Maternal uncle"
7 "Paternal cousin"
8 "Maternal cousin"
9 "Other"
;
label values relo relo
;
** yesno value labels;
label define yesno
1 "Yes"
2 "No"
;
label values rs hr pself avhw yesno
;
label define abs 
0 "No reason given"
1 "Trade"
2 "Other work"
3 "School"
4 "Stays at 2nd home"
5 "Visiting (or stays with) relatives"
6 "Visiting (stays) other people"
7 "Medical treatment"
8 "Other(specify)"
9 "Funeral rites"
;
label values abs abs 
;
** Village staying;
label define sv
1  "Kasuula A"
2  "Kasuula B"
3  "Kiwunga"
4  "Misenyi"
5  "Kigasa C"
6  "Kyamulibwa A"
7  "Kawunga"
8  "Kampuuki"
9  "Bulwadda"
10 "Kisagazi"
11 "Kalama"
12 "Kabulala A"
13 "Kabulala B"
14 "Kitemi"
15 "Lusozi"
16 "Bunoga"
17 "Kyamulibwa B"
18 "Nakaseeta"
19 "Naluunya"
20 "Busoga"
21 "Ssebijja"
22 "Buwemba"
23 "Butiti"
24 "Butawaata"
25 "Nakateete"
51 "Maguluka"
90 "Fishing community"	
91 "Within Kalungu/Masaka District (exclude Lukaya/Masaka)"
92 "Lukaya"				
93 "Masaka Town"		
94 "Kampala"			
95 "Other Urban/Capital (eg Jinja, Mbarara etc)"
96 "Other District"		
97 "Out Of The Country"	
98 "Kalungu Town"		
99 "Not Known" 
;
label values vno sv svm1 svm2 svm3 vj vl1 sv 
;
** 20. How much time spent in household;
label define timehh 
1  "1 Month"
2  "2 Months"
3  "3 Months" 
4  "4 Months"
5  "5 Months"
6  "6-12 Months"
13 "Often goes and returns"
14 "Only comes during holidays"
18 "Unknown"
19 "Less than one month"
20 "Rarely if ever"
99 "Normally a resident"
;
label values lty timehh
;
** How many times spent outside home;
label define ltm 
1 "None"
2 "Once"
3 "2-7 Days"
4 "8 Days and above"
;
label values ltm ltm
;
*** Tribe; 
label define trb 
1 "Muganda"		
2 "Mukiga"		
3 "Mutooro"			
4 "Musese"		
5 "Munyankole"			
6 "Musoga"		
7 "Mufumbira"	
8 "Munyawranda"		
9 "Mutanzania"	
10 "Murundi"	
11 "Nyanjiro(Tanzania)" 		
12 "Rwandese Ugandan"				
13 "Other"
14 "Mukonjo"	
15 "Muteso"		
16 "Mulango/Mucholi"				
17	"Musudani"
18 "Mugwere/Musamya"			
19 "WestNile(kakwa/lugbara)"
;
label values trb trb  
;
* Religious affiliation;
label define rlg
	1 "Roman Catholic"					
	2 "COU" 		
	3 "Baptist"				
	4 "Saved"
	5 "Protestant of another church"	
	6 "Muslim" 		
	7 "Other religion"		
	8 "No religion"		
	9 "Seventh Day Adventist (SDA)"		
	10 "African Religion"
	;	
label values rlg rlg
;
* Reason for joining a household;
label define rj
	0 "No reason given"						
	1 "New born"
	2 "Joining relatives/fostered"			
	3 "Marriage including rejoining husband/wife after separation/divorce"
	4 "Work"								
	5 "School"
	6 "Divorce"								
	7 "New settlement"
	8 "Other"								
	9 "Originally censused at wrong residence"
	10 "Other household (in case one gets another establishment)"
	11 "Hunger/famine"						
	12 "Joining with parents/relatives"
	13 "Some mention of death"				
	14 "To assist/give help"
	15 "Treatment"							
	16 "Refugee/asylum"
	;
label values rj rj
;
* Reason for leaving a household;
label define rl
	0 "No reason given"						
	2 "Joining relatives/fostered"			
	3 "Marriage including rejoining husband/wife after separation/divorce"
	4 "Work"								
	5 "School"
	6 "Divorce"								
	7 "New settlement"
	8 "Other"								
	9 "Originally censused at wrong residence"
	10 "Other household (in case one gets another establishment)"
	11 "Hunger/famine"						
	12 "Joining with parents/relatives"
	13 "Some mention of death"				
	14 "To assist/give help"
	15 "Treatment"							
	16 "Refugee/asylum"
	;
label values rl rl
;
label values preg yesno
;
* pregnancies in the last 12 months;	
label define  pregn 
	0 "none" 
	1 "once" 
	2 "twice"	
	3 "three times"	
	4 "4 times" 
	5 "5 times or more"	 
	6 "don't know"
	;
label values pregn pregn
;
* Message delivered by a health worker;	
label define msg 
	1 "none" 
	2 "attend antenatal clinic" 
	3 "deliver in health facility"
	;
label values msg msg
;
* Did she give birth in the last 12 months?;
label define ch 
	1 "yes" 
	2 "no" 	
	3 "don't know" 	
	4 "still pregnant"
	;
label values ch ch
;
* place of delivery;	
label define pld 
	1 "at home alone" 
	2 "at home assisted by TBA"  
	3 "at home assisted by untrained person" 
	4 "at health center/hospital"
	;
label values pld pld
;
label values vacc yesno 
;
#delimit cr 
}
la values preg dyesno
la define sex 1"Male" 2"Female"
la values sex sex 

***Transform dates in stata readable formats 
gen intdate = mdy(mmint, ddint, yyint) if (ddint~=.&mmint~=.&yyint~=.)
*gen dob=dofc(edate)
*format %d dob
format %td intdate

format %td edate 

**Recompute agec 
rename agec ageold
gen agec=floor((intdate-edate)/365.25),after(edate)
la var agec "Age of participant"


**Generate base date 
*gen basedate=td(30june2021)
**compute age based on current date 
*gen age_rev=floor((basedate-dob)/365.25)
*format %d basedate
*drop basedate age_rev

*******INTERVIEW DATE ******************************
*gen intdate = mdy(mmint, ddint, yyint) if (ddint~=.&mmint~=.&yyint~=.)
*format %d intdate 


*_________________________________________________________________________________________________________________________ 
**Data Cleaning Census R32

**Remember to change idate and cstime to stata readable formats 

***1. IDENTIFY DUPLICATE IDNO WITH SAME CENSUS STATUS
*drop if inlist(vno,51,60,61)
sort idno 
duplicates report idno stc
duplicates tag idno stc, gen(dup1)
list idno namec intdate intp vno hno sex stc if dup1==1,nolabel

***2. IDENTIFY DUPLICATES IDNOS APPEARING THRICE
duplicates report idno
duplicates tag idno, gen(dup2)
list idno namec intp vno hno sex stc if dup2==2,nolabel

***3. IDENTIFY DUPLICATE IDNO WITH STATUS LESS THAN 5 
duplicates tag idno if stc<5, gen(dup3)
list idno namec intp vno hno agec stc if dup3==1,nolabel


***4. IDENTIFY DUPLICATES IDNOS WITH STATUS GREATER THAN 5 
duplicates tag idno if stc>5, gen(dup4)
list idno namec intp vno hno sex stc if dup4==1,nolabel

***5. IDENTIFY DUPLICATES 
duplicates tag idno if (stc==1 | stc==5),gen(dup5)
list intp idno namec vno hno stc if dup5==1,nolabel

***6. IDENTIFY DUPLICATES (Confirm if these individuals are internal movers)
duplicates tag idno if (stc==3 | stc==7),gen(dup6)
list intp idno namec vno hno stc if dup6==1,nolabel


*CHECK: DEAD/LEAVERS RESPONDING TO MARITAL STATUS QUESTIONS
list intp namec vno hno idno stc evm mn mst if inlist(stc,5,6,7,8,9) & (evm~=.|mn~=.|mst~=.), nolabel

*CHECK: RESIDENTS (13 yrs and above) MISSING MARRIAGE RESPONSES
list intp namec vno hno idno stc agec evm if inrange(stc,1,4) & agec>12 & evm==., nolabel

*Qn.08. Has s(he) ever been married?
*CHECK: CONFIRM MARRIED RESPONSE FOR UNDER 13 YEARS (children).
list intp namec vno hno idno agec evm if agec<13 & evm~=2 & !inlist(evm,.,2), nolabel


*Qn.09. Is s(he) currently married?
*CONFIRM MINORS REPORTING CURRENTLY MARRIED
list intp namec vno hno idno stc agec mn if inrange(stc,1,4) & agec<13 & mn~=.,nolabel


*Qn.10. Why is s(he) not currently married?
*CHECK: QUESION NOT APPLICABLE TO MINORS (under 13 yrs)
*list intp namec vno hno idno stc agec mst if inrange(stc,1,4) & agec<13 & mst~=.,nolabel


*CHECK: CURRENTLY MARRIED NOT INDICATING AS MARRIED
list intp namec vno hno idno evm mn mst if mn==1 & mst~=2,nolabel

*CHECK: CURRENTLY MARRIED REPORTING WIDOWED/DIVORCED or NEVER MARRIED
list intp namec vno hno idno evm mn mst if inlist(evm,1,2) & mn==1 & mst~=2,nolabel


/* EDUCATION */

*CHECK: DEAD/LEAVERS RESPONDING TO EDUCATION QUESTIONS
list intp vno hno idno stc lev psch if ($non_resident & lev~=.) | ($non_resident & psch~=.), nolabel

*Qn.11. what is his/her level of education?
*CHECK: MISSING OR INVALID LEVEL OF EDUCATION
list intp vno hno idno lev stc if $resident & lev==., nolabel

*Qn.12. Is (s)he still in full time education?
**CHECK:CHILDREN AGED LESS THAN 3 YEARS WITH EDUCATION LEVEL OPTION SELECTED AS NOT NIL 
sort vno hno agec
list intp vno hno idno namec agec lev psch if $resident & agec<3 & lev!=99 

**CHECK:CHILDREN WITH INVALID EDUCATION LEVEL FOR THEIR AGE 
list intp vno hno idno namec agec lev psch if $resident & agec==3 &  !inlist(lev,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==4 &  !inlist(lev,1,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==5 &  !inlist(lev,1,2,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==6 &  !inlist(lev,1,2,3,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==7 &  !inlist(lev,1,2,3,4,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==8 &  !inlist(lev,1,2,3,4,5,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==9 &  !inlist(lev,1,2,3,4,5,6,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==10 & !inlist(lev,1,2,3,4,5,6,7,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==11 & !inlist(lev,1,2,3,4,5,6,7,11,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==12 & !inlist(lev,1,2,3,4,5,6,7,11,12,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==13 & !inlist(lev,1,2,3,4,5,6,7,11,12,13,18,99)
list intp vno hno idno namec agec lev psch if $resident & agec==14 & !inlist(lev,1,2,3,4,5,6,7,11,12,13,14,18,19,99)
list intp vno hno idno namec agec lev psch if $resident & agec==15 & !inlist(lev,1,2,3,4,5,6,7,11,12,13,14,15,18,19,99)
list intp vno hno idno namec agec lev psch if $resident & agec==16 & !inlist(lev,1,2,3,4,5,6,7,11,12,13,14,15,16,18,19,99)

*CHECK: INVALID RESPONSE TO `FULL-TIME EDUCATION`
list intp vno hno idno lev psch if $resident & !inlist(psch,1,2,3,.), noobs

list intp idno vno hno agec lev psch if $resident & (agec>25|lev==99) & psch!=.

*CHECK: INCOSISTENT LEVEL OF EDUCATION Vs. TIME ENGAGED IN EDUCATION
list intp vno hno idno namec agec lev psch if $resident & lev==99 & psch~=., noobs


/* RELATIONSHIPS WITHIN HOUSEHOLDS */

*CHECK: DEAD/LEAVERS WITH RESPONSES TO RELATIONSHIP QUESTIONS
list intp vno hno idno namec stc rel1 relh relo num1 if $non_resident & (rel1~=.|relh~=.|relo~=.|num1~=.),nolabel

*CHECK: RESIDENTS MISSING RELATIONSHIP
list intp vno hno idno namec stc stc rel1 relh relo num1 if $resident & rel1==.,nolabel


*consider all those respondents available (status: 1-4)
	
tostring r32vh, gen(_r32vh)
	tostring rel1, 	gen(_rel1)
	tostring vno, 	gen(_vno)
	tostring relh, 	gen(_relh)
	gen _relatings = trim(_r32vh) + trim(_vno) + trim(_rel1) + trim(_relh) if $resident
	duplicates tag _relatings, gen(_duplics)
	sort vno hno idno	
	
	
*Qn.13. What relationship `DID`/does the participant have in this household? 
*CHECK: MORE THAN ONE HOUSEHOLD HEAD IN A HOME
list intp idno  namec agec vno hno stc rel1 relh if rel1==1 & relh==1 & $resident & _duplics~=0,nolabel


*Qn.14. If “other relationship" (REL 6), specify
*Qn.15. What relationship does the participant have to the head of this household?
*CHECK: RELATION OTHER (RELO) SELECTED YET RELATIONSHIP(REL 1) IS NOT 6 
list intp vno hno idno namec rel1 relo if rel1~=6 & relo~=., nolabel

*Qn.13 *Qn.13. What relationship `DID`/does the participant have in this household? 
*CHECK: IF RELATIONSHIP IN HOUSEHOLD IS HOUSEHOLDHEAD AND PARTICIPANT IS LESS THAN 16 YEARS
 list intp idno namec vno hno agec sex rel1 if rel1==1 & agec<16 ,nolabel 

*Qn.14. What relationship does this participant have to the head of household 
*CHECK: IF RELATIONSHIP TO HOUSEHOLDHEAD IS HH HEAD AND PARTICIPANT IS LESS THAN 16 YEARS 
list intp idno namec vno hno agec sex relh if relh==1 & agec<16 ,nolabel

*Qn.13 *Qn.13. What relationship `DID`/does the participant have in this household? 
*CHECK: IF RELATIONSHIP IN HOUSEHOLD IS SPOUSE AND PARTICIPANT IS LESS THAN 16 YEARS
 list intp idno namec vno hno agec sex rel1 if rel1==2 & agec<16, nolabel

*Qn.14. What relationship does this participant have to the head of household 
*CHECK: IF RELATIONSHIP TO HOUSEHOLDHEAD IS SPOUSE AND PARTICIPANT IS LESS THAN 16 YEARS 
list intp idno namec vno hno agec sex relh if relh==2 & agec<16 ,nolabel

*Qn.13 *Qn.13. What relationship `DID`/does the participant have in this household? 
*CHECK: IF RELATIONSHIP IN HOUSEHOLD IS PARENT AND PARTICIPANT IS LESS THAN 16 YEARS
 list intp idno namec vno hno agec sex rel1 if rel1==4 & agec<16 ,nolabel

*Qn.14. What relationship does this participant have to the head of household 
*CHECK: IF RELATIONSHIP TO HOUSEHOLDHEAD IS PARENT AND PARTICIPANT IS LESS THAN 16 YEARS 
list intp idno namec vno hno agec sex relh if relh==4 & agec<16, nolabel

****CHECK IF relh or rel1 is grandchild and participant is above 60 years 
list intp idno namec vno hno agec sex relh if relh==8 & agec>60, nolabel 

list intp idno namec vno hno agec sex relh if relh==8 & agec>60, nolabel

 
 ***CHECK IF rel1 is household head and relh is not household head 
 list intp idno namec vno hno agec rel1 relh if rel1==1 & relh!=1,nolabel


 ***CHECK if relh is missing for stc<5 
 list intp idno namec vno hno agec rel1 relh if relh==. & stc<5,nolabel
 
 ****CHECK if rel1 is missing for stc<5 
 list intp idno namec vno hno agec rel1 relh if rel1==. & stc<5,nolabel



/*  RESIDENCE AND MOBILITY  (do not ask dead and leavers)*/	
list idno namec ltm svm1 svm2 svm3 if inlist(ltm,2,3,4) & (svm1==.&svm2==.)

*CHECK: DEAD/LEAVERS RESPONDING TO MOBILITY QUESTIONS
list intp vno hno idno stc rs abs sv hr lty ltm svm1 svm2 svm3 if $non_resident & ///
(rs~=.|abs~=.|sv~=.|hr~=.|lty~=.|ltm~=.|svm1~=.|svm2~=.|svm3~=.), noobs


*Qn.16. Does (s)he usually reside here?
*CHECK: RESIDENCE UNKNOWN FOR PARTICIPANTS STAYING
list intp vno hno idno stc rs if !inlist(rs,.,1,2) & $resident, noobs


*Qn.17. Does s(he) spend the night here?
*CHECK: RESPONDED `NO` TO SPENT A NIGHT, ALSO RESPONDED TO QN.18 AND QN.19
list intp vno hno idno namec stc rs hr abs sv if rs!=2 &hr!=2 &(abs~=.&sv~=.), nolabel


*Qn.18. Why is (s)he not here?
*CHECK: RESIDES HERE, DIDNOT SPEND A NIGHT HERE, MISSING REASONS FOR NOT BEING HERE
list intp vno hno idno stc rs hr abs if rs==1 & hr==2 & abs==. & $resident, noobs

*Qn.19. When absent, where does S/HE stay?
*CHECK: CHECK MISSING VILLAGES, WHEN PERSON DIDNOT SPEND A NIGHT HERE 
list intp vno hno idno stc rs hr abs if rs==1 & hr==2 & sv==. & $resident, noobs
list intp vno hno idno stc rs hr abs if rs==2 & hr==1 & sv==. & $resident, noobs
list intp vno hno idno stc rs hr abs if rs==2 & hr==2 & sv==. & $resident, noobs

*Qn.19. When absent, where does S/HE stay?
*CHECK: CHECK VILLAGES OFF THE GPC QUESTIONNAIRE#
list intp vno hno idno hr sv if hr==2 & !(inrange(sv,1,25)|sv==51|inrange(sv,90,99)), noobs

***Qn.20. In the last year, how much time did (s)he spend in this household? 
*CHECK: USUALLY RESIDE IN HOME AND SPENT LESS THAN 6 MONTHS HOME IN A YEAR 
list intp idno namec vno hno stc rs hr lty if inlist(stc,1,2,4)& rs==1 & hr==1 & inrange(lty,1,5)

*Qn.20. In the last year, how much time did (s)he spend in this household? (Give the number of months, since the last time we were here..…)
list intp vno hno idno hr lty if hr==2 & !(inlist(lty,99,1,2,3,4,5,6,13,14,18,19,20)), noobs

*CHECK: RESIDENTS MISSING "TIME SPENT OUTSIDE THIS RESIDENT" IN LAST 1 MONTH
list intp vno hno idno namec stc ltm if $resident & missing(ltm), noobs


*Qn.21. In the last 1 (one) month,how many times did he/she spend a night outside this home? 
*CHECK: NON RESPONSES FROM LTM (REQUIRED FOR THOSE WHO DID NOT SPEND A NIGHT HOME
list intp vno hno idno hr ltm if hr==2 & !inrange(ltm,1,4), noobs


*Qn.22. Where did he/she spend these nights?
*CHECK: INCOSISTENCES IN SVM* FOR ALL THOSE WHO SPENT ATLEAST A NIGHT OUTSIDE HOME
list intp vno hno if ///
(svm1==.&svm2==.&svm3~=.) | ///
(svm1==.&svm2~=.&svm3==.) | ///
(svm1==.&svm2~=.&svm3~=.) | ///
(svm1~=.&svm2==.&svm3~=.), noobs

*CHECK: INCONSISTENCE IN SVM FOR ALL THOSE WHO SPENT NONE OF THE NIGHTS 
list intp idno vno hno namec ltm svm1 svm2 svm3 if ltm==1&(svm1!=.),nolabel
																											
*Qn.23. What tribe is (s)he?
*CHECK: TRIBES NOT KNOWN IN GPC CODE LIST
list intp vno hno idno trb if trb~=. & !inrange(trb,1,19), noobs


*Qn.24. What religion is s/he?
*CHECK: INVALID CODE FOR `RELIGION OTHER`
list intp vno hno idno rlg rlgoth if (inrange(rel,1,6)|inlist(rlg,.,8,9,10)) & !missing(rlgoth), noobs


/* JOINERS */

***Transform dates in stata readable formats 
*gen intdate = mdy(mmint, ddint, yyint) if (ddint~=.&mmint~=.&yyint~=.)
*gen dob=dofc(edate)

gen joindt=mdy(mj,dj,yj)
*format dob %td
format  intdate joindt %d

gen dbirth1=dofc(dlive1)
gen dbirth2=dofc(dlive2) 

format dbirth1 dbirth2 %td

****CHECK: DLIVE 1 NOT THE SAME AS DOB FOR NEWBORNS 
list intp vno hno idno namec edate dlive1 if (edate>dbirth1) & edate!=. & dbirth1!=., noobs

*Qn.25. when did (s)he join this household?
*CHECK: BORN AFTER JOINING
*list intp vno hno idno edate rj mj dj yj if (dob>joindt) & joindt!=. & dob!=., noobs
*list intp vno hno idno namec dob joindt if (dob>joindt) & joindt!=. & dob!=., noobs

list intp vno hno idno namec edate joindt if (edate>joindt) & joindt!=. & edate!=., noobs


*CHECK: JOINED BEFORE INTERVIEW DATE
list intp vno hno idno ddint mmint yyint mj dj yj if (intdate<joindt) & joindt!=., nolabel


*Qn.26. where did she come from?
*CHECK: INVALID VILLAGES FOR JOINERS (NOT BORN IN THOSE HOUSEHOLDS)
list vj hno idno mj dj yj edate if !(inrange(vj,1,25)|inlist(vj,.,51) | inrange(vj,90,99)), nolabel

*Qn.27. If (s)he came from outside the study area, has (s)he ever been censused before?
*CHECK: EVER CENSUSED WITH MISSING COMMENTS
*list vno hno idno vno2 hno2 fno2 com1 if (vno2!=.|hno2!=.|fno2~=.)&missing(com1), noobs	

*Qn.29. Why did (s)he come to stay here?
*CHECK: JOINERS WITH NO REASON OR NEWBORNS WITH REASON OTHER THAN `NEW BORN`
list intp namec vno hno idno agec edate rj  if ($joiner & rj==0) | (edate==joindt & rj~=1), nolabel


/*  BIRTHS  */

*Qn.30. what is the mother's name?
*CHECK: NEW MOTHERS WITH MISSING IDENTIFIERS
list intp vno hno idno midno1 midno1_name if ((midno1==.&midno1_name!="")| (midno1!=. & midno1_name=="")), noobs

*CHECK: NEW MOTHERS DEAD, JOINED AND DIED, NEVER BELONGED HERE
list intp vno hno idno stc midno1 midno1_name if ((midno1==.&midno1_name!="") | (midno1!=. & midno1_name=="")) & inlist(stc,6,8,9), noobs


/* LEAVERS  */

 gen dtleft1 = mdy(ml1, dl1, yl1) if (dl1~=.&ml1~=.&yl1~=.)
format %d dtleft1


*CHECK: LEFT AFTER THE INTERVIEW DATE

list intp vno hno idno namec intdate dtleft1 if dtleft1>intdate  & !missing(dtleft1), noobs


*Qn.31. when did s(he) leave the household?
*CHECK: BLANK `DATES for LEAVING` AGAIST REASON FOR LEAVING
list intp vno hno idno dl1 ml1 yl1 rl if (missing(dtleft1) & rl~=.), noobs

*Qn.32. Why did s/he go?
*CHECK: REASON FOR LEAVING NOT IN-LIST FOR THOSE WHO INDICATE HAVING LEFT
list intp vno hno idno dl1 ml1 yl1 rl if ( !inrange(rl,2,16) & !inlist(rl,0,.) & !missing(dtleft1)), noobs

*Qn.33. Where did (s)he go?
*Qn.34. Comment

*Qn.35. Is s/he alive?
*CHECK: REPOTED ALIVE YET DEAD
list intp vno hno idno stc ld if inlist(ld,1,2) & stc==6, noobs
	
*CHECK: MISSING DATES OF LEAVING FOR THOSE WHO LEFT
list intp vno hno idno stc ld dl1 ml1 yl1 if inlist(ld,1,2) & dl1==.&ml1==.&yl1==., noobs
	
	
/* DEATHS  */


*qui {
	*log off
	*gen dtdied = mdy(md, dd, yd)	if (md~=.&dd~=.&yd~=.)
	*gen dtleft2 = mdy(ml2, dl2, yl2) if (ml2~=.&dl2~=.&yl2~=.)
	*sort vno hno idno
	*log on
*}


    gen dtdied = mdy(md, dd, yd)	if (md~=.&dd~=.&yd~=.)
	gen dtleft2 = mdy(ml2, dl2, yl2) if (ml2~=.&dl2~=.&yl2~=.)
	sort vno hno idno
	format %d dtdied dtleft2 
	
*CHECK RESPONDENT SAME AS REPORTED DEAD
list intp vno hno idno dd md yd if idno==ridno &  (dtdied~=. | inlist(stc,6,8)), noobs

*DIED AFTER INTERVIEW DATE
list intp vno hno idno dd md yd stc mmint ddint yyint if dtdied > intdate & dtdied~=., noobs

*Qn.36. When did s/he die?
*CHECK: MISSING DATE OF DEATH FOR CONFIRMED DEAD
list intp vno hno idno stc dd md yd ld if missing(dtdied) & inlist(stc,6,8), noobs

*Qn.37. Did s/he die in the house?
*CHECK: `DEAD IN HOUSE` MISSING `DATE OF DEATH`
list intp vno hno idno stc dh dd md yd if inrange(dh,1,3) & missing(dtdied) & inlist(stc,6,8), noobs

*Qn.38. If no, when did s/he leave?
*CHECK: LEFT AFTER DIED
list intp idno dl2 ml2 yl2 dd md yd  if (dtleft2 > dtdied) & (dtleft2 ~=. & dtdied ~=.), noobs

*Qn.39. If did not die from here, where did s/he die from?
*CHECK: INVALID VILLAGES FOR RESPONDING `NO` TO PLACE-OF-DEATH
list intp vno hno idno dh vl2 hl2 fl2 if dh==2 & !(inrange(vl2,1,25)|vl2==51|inrange(vl2,90,99) ), noobs


/*  FERTILITY AND CHILD BIRTH (FEMALES 13-54) */

*CHECK: MALES RESPONDING TO PREGNANCY QUESTION
list intp vno hno idno sex preg if sex==1 & preg!=., noobs

*gen _age = floor((intdate - dob)/365.25)

*Qn.40a. Did she become pregnant at all in the last 12 months? (13-54 years)
*CHECK: OFF RANGE AGES RESPONDING TO PREGNANCY PROMPT
*list intp vno idno sex idate edate agec preg if !inrange(agec,13,54) & preg~=. & (vno==51|inrange(vno,1,25)),noobs


list intp vno idno sex intdate edate agec preg if !inrange(agec,13,54) & preg~=. & (vno==51|inrange(vno,1,25)),noobs

tab vno if inrange(agec,13,54)

**CHECK: MALE GENDER RESPONDING TO PREGNANCY PROMPT 
list intp vno idno sex intdate edate agec preg if sex==1 & preg~=. & (vno==51|inrange(vno,1,25)),noobs


*Qn.40a_1. Since the last visit, how many times has she become pregnant?
*CHECK: RESPONSE TO `PREG` IS YES(1) WITH PRESPONSE TO `PREGN` AS NONE(0)
list intp vno hno idno sex preg pregn if preg~=. & pregn~=. & preg==1 & pregn==0, noobs	

*ADDED **CHECK RESPONSE TO 'PREG' IS NO("2") WITH RESPONSE TO 'PREGN' WITH A VALUE 
list intp vno hno idno sex preg pregn if preg==2 & pregn~=., noobs	

*Qn.40b. Was she approached by a village health worker during her pregnancy?
*Qn.40.c. What message did the village health worker deliver?
*CHECK: MESSAGE DELIVERED BY HEALTH WORKER YET `NOT APROACHED BY HEALTH WORKER DURINNG PREGNANCY`
list intp vno hno idno avhw msg if avhw==2 & inlist(msg,2,3), noobs

qui{
*
*Qn.41. What was the outcome of the pregnancy? 		** LEAVERS ASKED **
*CHECK: CONSISTENCY IN PREGNANCY OUTCOME ACROSS THE 3 POSSIBLE
list vno hno stc idno pregn preyr* if inrange(pregn,1,5) & ( ///
				(preyr1==. & preyr2==. & preyr3==.) | ///
				(preyr1==. & preyr2==. & preyr3~=.) | ///
				(preyr1==. & preyr2~=. & preyr3==.) | ///
				(preyr1==. & preyr2~=. & preyr3~=.) | ///
				(preyr1~=. & preyr2==. & preyr3~=.) ), noobs
*/
}


*Qn.42a. Did she give birth in the last 12 months?
*CHECK: REPORTED GAVE BIRTH (LAST 12 MONTHS) -YET- PREG STATUS (LAST 12 MONTHS) `NO` -OR- `DONT KNOW`
list intp vno hno idno stc ch preg if inlist(preg,2,3) & ch==1, noobs


*Qn.42b. If yes, where did she give birth from?
*CHECK: DID NOT GIVE BIRTH -YET- PLACE OF BIRTH INNIDCATED
list intp vno hno idno ch pld if ch==2&pld~=., noobs

*Qn.43. If yes, give names and complete individual census form for each child.
*CHECK: DID NOT GIVE BIRTH (LAST 12 MONTHS) -YET- BEAR CHILD IDENTIFICATION; NAMES OR IDNOs
list intp vno hno idno ch cidno1 nch1 cidno2 nch2 if ch==2 & (cidno1~=.|nch1~=""|cidno2~=.|nch2~=""), noobs

*Qn.44. If live birth, when was s/he/they born?
*CHECK: INVALID OR MISSING DATE OF BIRTH FOR REPORTED BIRTHS
list intp vno hno stc cidno1 nch1 cidno2 nch2 ch dlive1 if ch==1 & dlive1==. & (preyr1==4|preyr2==4|preyr3==4), nolabel


****Census Reports********************************
**Number of respondents censused: Remove all duplicates for people that are censused twice
**Consider the first residence as the true residence
keep if stc<5

bysort idno stc: egen flag=min(vno)
duplicates tag idno stc,gen(dup_)
list idno vno hno stc if dup_>0 & vno!=flag 
drop if dup_>0 & vno!=flag 

bysort idno stc vno: egen flag2=min(hno)
duplicates tag idno stc vno,gen(dup_vno)
list idno vno hno stc if dup_vno>0 & hno!=flag2
drop if dup_vno>0 & hno!=flag2 


*bysort idno: egen flag3=min(vno)
*drop if duplicatesup_id>0 & vno!=flag3 

duplicates drop idno,force 


save "R32CENS.dta",replace
 tag idno, gen(dup_id)
list idno vno hno stc if dup_id>0 & vno!=flag3 


****MEDLIST FOR VILLAGE 11***********************************

gen age_r = floor((intdate - edate)/365.25)


keep if age_r>=15 & inlist(vno,11)

*********incude Child mismatch 

Issues identified: Child indicated as still birth and registered as still pregnant: 
Still birth and woman gave birth 
Still birth and woman did not give birth 



****INCLUDE SECOND CHILD MISSING DATE OF BIRTH FOR REPORTED BIRTHS 
	
*CHECK: INVALID RESPONSE TO GAVE BIRTH IN THE LAST 12 MONTHS` Vs. `DATES OF BIRTH`
*list intp vno hno stc cidno1 nch1 cidno2 nch2 ch dlive1 if ch==2 & !missing(dlive1), noobs

*Qn.45. Was the child vaccinated on the day of delivery?
*CHECK: VACCINATION FOR NON-BIRTHS
*list intp vno hno cidno1 nch1 cidno2 nch2 ch vacc if ch~=1 & vacc~=. & rj~=1, noobs

*Qn.46. If no, after how many weeks after birth was the child vaccinated for the first time?
*CHECK: DURATION OF VACCINATION STATED FOR THOSE WHO REPORTED VACCINATION IMMEDIATELY AFTER DELIVERY
*list intp vno hno cidno1 nch1 cidno2 nch2 vacc vacwk if vacc==1&vacwk~=., noobs
