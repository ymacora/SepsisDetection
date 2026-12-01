-- How long do we take to start looking for sepsis
-- admision
Select 
   a.subject_id,
  a.hadm_id,
  s.stay_id as stay_id,
--  s.first_careunit,
   a.admittime,
 -- a.dischtime,
  le.charttime,
 TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) AS hours_difference,

(case when le.itemid=50902  and le.valuenum <= 250 AND (le.valuenum > 0) then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as chloride,
 (case when le.itemid=51006  and le.valuenum <= 300  then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as bun,
 (case when le.itemid=50868  and le.valuenum <= 45  then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as aniongap,
 (case when le.itemid=50911   then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime)end ) as  chem_ck_mb,
(case when le.itemid=50931   and le.valuenum <= 1000 then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as glucose,
  (case when le.itemid=50983   and le.valuenum <= 250 then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end )  as sodium,
  (case when le.itemid=51275  then le.valuenum end )  as  ptt,
   case when  diagnosed_sepsis(a.subject_id,a.hadm_id)>0 then 1 else 0 end as has_sepsis
 
  from admissions as a
  JOIN labevents as le
   ON  a.subject_id= le.subject_id
   AND  a.hadm_id=le.hadm_id
  JOIN icu_stays as s
     ON  a.subject_id= s.subject_id
   AND  a.hadm_id=s.hadm_id
   WHERE 
    (le.valuenum IS NOT NULL)   
    order by le.charttime asc
    limit 20
    ;
   -- and  s.subject_id= 10002428 and s.stay_id = 38875437
  --  group by subject_id, hadm_id, date(charttime)
  
  -- Stay
  Select 
   a.subject_id,
  a.hadm_id,
  s.stay_id as stay_id,
--  s.first_careunit,
   a.admittime,
s.intime,
  le.charttime ,
TIMESTAMPDIFF(HOUR, a.admittime, s.intime) AS admision_stay,
 TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) AS stay_lab,

(case when le.itemid=50902  and le.valuenum <= 250 AND (le.valuenum > 0) then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as chloride,
 (case when le.itemid=51006  and le.valuenum <= 300  then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as bun,
 (case when le.itemid=50868  and le.valuenum <= 45  then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as aniongap,
 (case when le.itemid=50911   then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime)end ) as  chem_ck_mb,
(case when le.itemid=50931   and le.valuenum <= 1000 then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end ) as glucose,
  (case when le.itemid=50983   and le.valuenum <= 250 then TIMESTAMPDIFF(HOUR, a.admittime, le.charttime) end )  as sodium,
  (case when le.itemid=51275  then le.valuenum end )  as  ptt,
   case when  diagnosed_sepsis(a.subject_id,a.hadm_id)>0 then 1 else 0 end as has_sepsis
  from admissions as a
  JOIN labevents as le
   ON  a.subject_id= le.subject_id
   AND  a.hadm_id=le.hadm_id
  JOIN icu_stays as s
     ON  a.subject_id= s.subject_id
   AND  a.hadm_id=s.hadm_id
    WHERE 
    (le.valuenum IS NOT NULL)   
    order by le.charttime asc
   -- group by subject_id, hadm_id
   ;
   -- and  s.subject_id= 10002428 and s.stay_id = 38875437
  --  group by subject_id, hadm_id, date(charttime)