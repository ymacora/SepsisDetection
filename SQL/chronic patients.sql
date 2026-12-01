## how many patients that have sepsis have a cronic desease ----
## ho many ICU patients have cronic deseases.
## 55 patients  out of 100 
SELECT   a.subject_id ,
-- a.hadm_id,
 count(a.subject_id) as Cronic_diagnosis 
-- dd.long_title
 FROM admissions as a 
 JOIN icu_stays AS icu
 ON icu.subject_id = a.subject_id
    AND icu.hadm_id = a.hadm_id
JOIN  diagnoses_icd as  d 
 ON a.subject_id=d.subject_id and a.hadm_id=d.hadm_id
 JOIN d_icd_diagnoses as dd 
 ON d.icd_code= dd.icd_code and d.icd_version=dd.icd_version
 Where -- dd.long_title like '%sepsi%' ; -- '%epsi%' 34
  dd.long_title like '%chronic%' and dd.long_title not like  'Other chronic pain'
  group by    a.subject_id ;
  -- what chronic deseases we may be missing 
  
  SELECT   a.subject_id ,
 a.hadm_id,
-- count(a.subject_id) as Cronic_diagnosis ,
 dd.long_title
 FROM admissions as a 
 JOIN icu_stays AS icu
 ON icu.subject_id = a.subject_id
    AND icu.hadm_id = a.hadm_id
JOIN  diagnoses_icd as  d 
 ON a.subject_id=d.subject_id and a.hadm_id=d.hadm_id
 JOIN d_icd_diagnoses as dd 
 ON d.icd_code= dd.icd_code and d.icd_version=dd.icd_version
 Where -- dd.long_title like '%sepsi%' ; -- '%epsi%' 34
  dd.long_title like '%chronic%' and dd.long_title not like  'Other chronic pain'
 ;

 -- cohort percent of cronic desease
SELECT
    icu.subject_id,
    icu.hadm_id,
    icu.stay_id,
    icu.first_careunit,
    icu.los, -- Length of stay
    (case when  length(a.deathtime)>0 then 1 else 0 end  ) as mortality, -- mortality
    COALESCE(r.days_between_discharge_and_readmission, 0) AS days_to_readmission,
    a.deathtime,

    diagnosed_sepsis(icu.subject_id,icu.hadm_id) as sepsis,
   cev.value,
   cev.valueuom,
   cev.charttime,
   i.itemid,
   i.label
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
LEFT JOIN readmissions_30 AS r
    ON icu.subject_id = r.subject_id
    AND icu.hadm_id = r.current_hadm_id
    AND icu.stay_id=r.stay_id 
 WHERE param_type='Numeric' and i.itemid in (223835,223830,220224,220235,225698)