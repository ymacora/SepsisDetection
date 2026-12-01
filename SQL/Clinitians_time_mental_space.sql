WITH all_tasks AS (
    SELECT caregiver_id, subject_id, charttime AS task_time, 'chart' AS task_type
    FROM icu_chart_events
    WHERE caregiver_id IS NOT NULL
 
    
    UNION ALL
    
    SELECT caregiver_id, subject_id, storetime  AS task_time, 'input' AS task_type
    FROM icu_input_events
    WHERE caregiver_id IS NOT NULL
    
    UNION ALL
    
    SELECT caregiver_id, subject_id, storetime AS task_time, 'output' AS task_type
    FROM icu_output_events
    WHERE caregiver_id IS NOT NULL
    
    UNION ALL
    
    SELECT caregiver_id, subject_id, charttime AS task_time, 'output' AS task_type
    FROM icu_datetime_events
    WHERE caregiver_id IS NOT NULL
)
SELECT 
    caregiver_id,
    subject_id,
    DATE(task_time) AS shifted_day,
    COUNT(*) AS total_tasks,
    COUNT(DISTINCT task_time) AS distinct_task_sessions
FROM all_tasks
WHERE  length( caregiver_id ) >0 
GROUP BY caregiver_id, subject_id, DATE(task_time)
ORDER BY caregiver_id, shifted_day;