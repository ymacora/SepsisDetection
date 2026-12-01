WITH chronic_cohort AS (
    SELECT 
        d.subject_id, 
        d.hadm_id, 
        d.seq_num, 
        d.icd_code,
        CASE 
            -- Cardiovascular / Circulatory
            WHEN d.icd_code LIKE '393%' OR d.icd_code LIKE '394%' OR d.icd_code LIKE '395%' OR d.icd_code LIKE '396%' OR d.icd_code LIKE '397%' OR d.icd_code LIKE '398%' THEN 'Chronic Rheumatic Heart Disease'
            WHEN d.icd_code LIKE '401%' OR d.icd_code LIKE '402%' OR d.icd_code LIKE '403%' OR d.icd_code LIKE '404%' OR d.icd_code LIKE '405%' THEN 'Hypertension'
            WHEN d.icd_code LIKE '412%' OR d.icd_code LIKE '414%' THEN 'Chronic Ischemic Heart Disease'
            WHEN d.icd_code LIKE '428%' THEN 'Heart Failure (CHF)'
            WHEN d.icd_code LIKE '440%' OR d.icd_code LIKE '443%' OR d.icd_code LIKE '445%' THEN 'Peripheral Vascular Disease'
            WHEN d.icd_code LIKE '433%' OR d.icd_code LIKE '437%' OR d.icd_code LIKE '438%' THEN 'Chronic Cerebrovascular Disease'
            
            -- Endocrine & Metabolic
            WHEN d.icd_code LIKE '250%' THEN 'Diabetes Mellitus'
            WHEN d.icd_code LIKE '240%' OR d.icd_code LIKE '241%' OR d.icd_code LIKE '242%' OR d.icd_code LIKE '244%' THEN 'Thyroid Disorders'
            WHEN d.icd_code LIKE '272%' THEN 'Disorders of Lipoid Metabolism (Hyperlipidemia)'
            
            -- Respiratory
            WHEN d.icd_code LIKE '491%' OR d.icd_code LIKE '492%' OR d.icd_code LIKE '493%' OR d.icd_code LIKE '494%' OR d.icd_code LIKE '496%' THEN 'Chronic Obstructive Pulmonary Disease (COPD) & Asthma'
            
            -- Renal & Genitourinary
            WHEN d.icd_code LIKE '585%' OR d.icd_code LIKE '586%' THEN 'Chronic Kidney Disease (CKD) & ESRD'
            
            -- Gastrointestinal / Hepatic
            WHEN d.icd_code LIKE '555%' OR d.icd_code LIKE '556%' THEN 'Inflammatory Bowel Disease (IBD)'
            WHEN d.icd_code LIKE '571%' THEN 'Chronic Liver Disease & Cirrhosis'
            
            -- Neurological & Mental Health
            WHEN d.icd_code LIKE '290%' OR d.icd_code LIKE '294%' OR d.icd_code LIKE '331%' THEN 'Dementia & Alzheimer''s'
            WHEN d.icd_code LIKE '340%' THEN 'Multiple Sclerosis'
            WHEN d.icd_code LIKE '332%' THEN 'Parkinson''s Disease'
            WHEN d.icd_code LIKE '345%' THEN 'Epilepsy & Recurrent Seizures'
            WHEN d.icd_code LIKE '311%' OR d.icd_code LIKE '296%' THEN 'Chronic Depressive / Mood Disorders'
            
            -- Musculoskeletal / Autoimmune
            WHEN d.icd_code LIKE '714%' THEN 'Rheumatoid Arthritis'
            WHEN d.icd_code LIKE '715%' THEN 'Osteoarthritis'
            WHEN d.icd_code LIKE '710%' THEN 'Systemic Lupus Erythematosus & Connective Tissue Disorders'
            
            -- Oncology (Malignancies)
            WHEN d.icd_code BETWEEN '140' AND '209' OR d.icd_code LIKE '230%' OR d.icd_code LIKE '234%' THEN 'Malignant Neoplasms (Cancer)'
            
            -- Hematological / Immunological
            WHEN d.icd_code LIKE '282%' OR d.icd_code LIKE '283%' OR d.icd_code LIKE '284%' THEN 'Chronic Anemias'
            WHEN d.icd_code LIKE '042%' OR d.icd_code LIKE 'V08%' THEN 'HIV / AIDS'
            WHEN d.icd_code LIKE '279%' THEN 'Immunodeficiency Disorders'
            
            ELSE NULL 
        END AS chronic_condition_group
    FROM 
        -- If you are using real legacy MIMIC II: change table name to `icd9`
        -- If you are using MIMIC-III (recommended): leave as `diagnoses_icd`
        diagnoses_icd d
)
SELECT 
    subject_id,
    hadm_id,
    seq_num,
    icd_code,
    chronic_condition_group,
	 case when diagnosed_sepsis (subject_id, hadm_id) > 0 then 1 else 0 end as has_sepsis
FROM 
    chronic_cohort
WHERE 
    chronic_condition_group IS NOT NULL
ORDER BY 
    subject_id, 
    hadm_id, 
    seq_num;