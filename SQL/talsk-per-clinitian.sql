WITH daily_tasks AS (
   
    -- 3. Bedside Procedures (ICU)
    SELECT 
        pe.caregiver_id, pe.subject_id,

        pe.starttime AS event_time,
         di.category   AS task_type
    FROM icu_procedure_events pe
    JOIN icu_d_items di ON pe.itemid = di.itemid
    -- WHERE pe.hadm_id = 20000001

    UNION ALL

    -- 4. ICU Charting / Nursing Assessments (grouped by d_items category)
    SELECT 
        ce.caregiver_id, ce.subject_id,
        
        ce.charttime AS event_time,
         di.category   AS task_type
    FROM icu_chart_events ce
    JOIN icu_d_items di ON ce.itemid = di.itemid
    -- WHERE ce.hadm_id = 20000001

    UNION ALL

SELECT inv.caregiver_id, inv.subject_id, storetime  as event_time, di.category   AS task_type
    FROM icu_input_events as inv
     JOIN icu_d_items di ON inv.itemid = di.itemid
    WHERE caregiver_id IS NOT NULL
    
   
    
    UNION ALL
    
    SELECT dev.caregiver_id, dev.subject_id, dev.charttime as event_time, di.category   AS task_type
    FROM icu_datetime_events as dev
     JOIN icu_d_items di ON dev.itemid = di.itemid
    WHERE caregiver_id IS NOT NULL
)
SELECT 
    caregiver_id, subject_id,task_type,
    -- COUNT(*) AS task_count
     DATE(event_time) AS shifted_day,
    COUNT(*) AS total_tasks,
    COUNT(DISTINCT event_time) AS distinct_task_sessions
FROM daily_tasks
-- Filter to a specific 24-hour window (e.g., first 24 hours of admission)
-- WHERE event_time BETWEEN TIMESTAMP '2150-01-01 00:00:00' AND TIMESTAMP '2150-01-01 23:59:59'
-- GROUP BY task_category
-- ORDER BY task_count DESC;
GROUP BY caregiver_id, subject_id, task_type, DATE(event_time)
ORDER BY caregiver_id, shifted_day;