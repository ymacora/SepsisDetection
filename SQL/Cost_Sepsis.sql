-- sql
-- • Charges vs. Actual Cost: The total_charg column reflects the billed hospital charges, which do not perfectly align with the actual operational costs or insurance payouts.
-- data doesn't exists
    WITH RankedCharges AS (
    SELECT 
        adm.total_charg,
        ROW_NUMBER() OVER (ORDER BY adm.total_charg) AS row_num,
        COUNT(*) OVER () AS total_rows
    FROM 
        admissions adm
    JOIN 
        diagnoses_icd dia ON adm.hadm_id = dia.hadm_id
    WHERE 
        dia.code IN ('99591', '99592', '78552') 
        OR dia.code LIKE '038%'
)
SELECT 
    ROUND(AVG(total_charg), 2) AS median_spent_per_admission
FROM 
    RankedCharges
WHERE 
    row_num IN (FLOOR((total_rows + 1) / 2), CEIL((total_rows + 1) / 2));
    
  