CREATE FUNCTION `diagnosed_chronic` (id_in INT,adm_in INT)
RETURNS INTEGER
DETERMINISTIC
BEGIN
 DECLARE visit_chronic int DEFAULT 0; 
 
 SELECT   a.subject_id ,
-- a.hadm_id,
 count(a.subject_id) as Cronic_diagnosis  INTO visit_chronic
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
   and   a.subject_id=id_in and a.hadm_id=adm_in 
  group by    a.subject_id ;
RETURN visit_sepsis;
END