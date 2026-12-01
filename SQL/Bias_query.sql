
SELECT a.subject_id ,
a.hadm_id,
a.language,
a.race,
a.insurance,
a.marital_status,
p.gender,
TIMESTAMPDIFF(YEAR,STR_TO_DATE(a.admittime,'%Y-%m-%d %H:%i:%s'), STR_TO_DATE(CONCAT(p.anchor_year, '-01-01 00:00:00'), '%Y-%m-%d %H:%i:%s')) + p.anchor_age AS age ,
s.first_careunit
 FROM admissions as a 
 JOIN  patients as p
 ON a.subject_id = p.subject_id
 JOIN icu_stays as s
 ON   a.subject_id=s.subject_id and a.hadm_id=s.hadm_id
 