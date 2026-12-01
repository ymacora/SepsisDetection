SELECT distinct( a.subject_id),  dd.long_title  as sepsis 
 FROM admissions as a 
JOIN  diagnoses_icd as  d 
 ON a.subject_id=d.subject_id and a.hadm_id=d.hadm_id
 JOIN d_icd_diagnoses as dd 
 ON d.icd_code= dd.icd_code and d.icd_version=dd.icd_version
 Where -- dd.long_title like '%sepsi%' ; -- '%epsi%' 34
 ( ( d.icd_code in ('99592', '99591','99802','78552','677181','449','42292','41512')  and  d.icd_version=9)
 OR 
 ( d.icd_code in ( 'R6520','R6521','A419','A4189','A4151','A4102', 'A408', 'T8112XD', 'T8112XA','T8112','O8681','O883','O8831','O88311','O88312','O88313','O88319','O8832','O8833','I2601','I2690','I76') and  d.icd_version=10))
# and   a.subject_id=id_in and a.hadm_id=adm_in 

 ; -- 39 out of the 140 patients 27%
 
  
 -- 8 of ouf 39 sepsis cases become to an advance stage of sepsis shock - Sepsis Stage 2 - 20% percent of patients
 SELECT distinct( a.subject_id),  dd.long_title  as sepsis 
 FROM admissions as a 
JOIN  diagnoses_icd as  d 
 ON a.subject_id=d.subject_id and a.hadm_id=d.hadm_id
 JOIN d_icd_diagnoses as dd 
 ON d.icd_code= dd.icd_code and d.icd_version=dd.icd_version
 Where -- dd.long_title like '%sepsi%' ; -- '%epsi%' 34
 ( ( d.icd_code in ('99592', '99591','99802','78552','677181','449','42292','41512')  and  d.icd_version=9)
 OR 
 ( d.icd_code in ( 'R6520','R6521','A419','A4189','A4151','A4102', 'A408', 'T8112XD', 'T8112XA','T8112','O8681','O883','O8831','O88311','O88312','O88313','O88319','O8832','O8833','I2601','I2690','I76') and  d.icd_version=10))
# and   a.subject_id=id_in and a.hadm_id=adm_in 
 and  dd.long_title  like '%severe%' and dd.long_title not like '%shock%' 
 ; -- 39 out of the 140 patients
 
 -- 13 of ouf 39 sepsis cases become to an advance stage of sepsis shock - Sepsis Stage 3 - 33%
 SELECT distinct( a.subject_id),  dd.long_title  as sepsis 
 FROM admissions as a 
JOIN  diagnoses_icd as  d 
 ON a.subject_id=d.subject_id and a.hadm_id=d.hadm_id
 JOIN d_icd_diagnoses as dd 
 ON d.icd_code= dd.icd_code and d.icd_version=dd.icd_version
 Where -- dd.long_title like '%sepsi%' ; -- '%epsi%' 34
 ( ( d.icd_code in ('99592', '99591','99802','78552','677181','449','42292','41512')  and  d.icd_version=9)
 OR 
 ( d.icd_code in ( 'R6520','R6521','A419','A4189','A4151','A4102', 'A408', 'T8112XD', 'T8112XA','T8112','O8681','O883','O8831','O88311','O88312','O88313','O88319','O8832','O8833','I2601','I2690','I76') and  d.icd_version=10))
# and   a.subject_id=id_in and a.hadm_id=adm_in 
 and  dd.long_title  like '%shock%'
 ; -- 39 out of the 140 patients
 
 
 
 
   -- how many patients get sepsis int or out of hospital  there is no data this only points to 2 patients
 Select *    
 FROM icu_stays AS icu
JOIN  icu_chart_events as cev
	ON icu.subject_id=cev.subject_id
    AND icu.hadm_id=cev.hadm_id
    AND icu.stay_id=cev.stay_id
JOIN icu_d_items as i 
	ON cev.itemid = i.itemid
JOIN admissions AS a
    ON icu.subject_id = a.subject_id
    AND icu.hadm_id = a.hadm_id
    where value like '%sepsis%'  or value like '%sept%' and ( i.itemid not in (228947)) -- only 2 patients have sepsis

-- category  Routine Vital Signs


/*
1. Infection (The Trigger)

• What happens: An initial bacterial, viral, fungal, or parasitic infection starts in a specific area (such as the lungs with pneumonia, the urinary tract, skin, or abdomen).
• Key signs: Localized symptoms like pain, redness, cough, or burning urination, sometimes accompanied by an early fever.

2. Sepsis (Life-Threatening Organ Dysfunction)

• What happens: The immune system overreacts to the infection, triggering a widespread, dysregulated inflammatory response that damages healthy tissues and organs.
• Clinical definition: Documented or suspected infection plus an acute increase of 2 points or more in the SOFA (Sequential Organ Failure Assessment) score, signaling vital organ dysfunction.
• Bedside screening (qSOFA): Outside the ICU, doctors use quick warning signs including a respiratory rate of 22/min or higher, altered mental status, or a systolic blood pressure of 100 mmHg or lower.
• Common warning signs (SEPSIS acronym):
	• Shivering, fever, or very cold temperature
	• Extreme pain or general discomfort
	• Pale, clammy, or discolored skin
	• Sleepiness, confusion, or hard to rouse
	• Impending feeling of doom or rapid heart rate
	• Shortness of breath

3. Septic Shock (The Most Severe Form) 
• What happens: A dangerous drop in blood pressure and severe cellular and metabolic abnormalities occur, drastically reducing blood flow and oxygen to major organs.
• Clinical definition: Sepsis that requires vasopressor medications to maintain a mean arterial pressure (MAP) of 65 mmHg or higher, paired with a blood lactate level greater than 2 mmol/L despite receiving adequate intravenous fluids.
• Prognosis: Septic shock is a critical medical emergency with a high mortality rate (often 40% to 50% or higher), requiring immediate intensive care*/


-- how long sepsis has been developing 
SELECT distinct( a.subject_id),  
if(dd.icd_code in ('R6520','99592') ,'2.Severe Sepsis',if (dd.icd_code in ('R6521','78552'),'3.Septic Shock' , '1.Sepsis' ) )as Sepsis_Stage,
dd.long_title  as sepsis ,icu.los
 FROM admissions as a 
 JOIN icu_stays AS icu
 ON a.subject_id=icu.subject_id
    AND a.hadm_id=icu.hadm_id
JOIN  diagnoses_icd as  d 
 ON a.subject_id=d.subject_id and a.hadm_id=d.hadm_id
 JOIN d_icd_diagnoses as dd 
 ON d.icd_code= dd.icd_code and d.icd_version=dd.icd_version
 Where -- dd.long_title like '%sepsi%' ; -- '%epsi%' 34
 ( ( d.icd_code in ('99592', '99591','99802','78552','677181','449','42292','41512')  and  d.icd_version=9)
 OR 
 ( d.icd_code in ( 'R6520','R6521','A419','A4189','A4151','A4102', 'A408', 'T8112XD', 'T8112XA','T8112','O8681','O883','O8831','O88311','O88312','O88313','O88319','O8832','O8833','I2601','I2690','I76') and  d.icd_version=10))
# and   a.subject_id=id_in and a.hadm_id=adm_in 
