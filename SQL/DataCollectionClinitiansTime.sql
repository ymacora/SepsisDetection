-- clinitians time savign 
WITH safety_events AS (
    SELECT 
        subject_id,
        hadm_id,
        stay_id,
        charttime,
        itemid,
        -- Maps your specific safety itemids to text labels
        CASE 
            WHEN itemid IN (224086, 224087, 224088) THEN 'Restraint Check'
            WHEN itemid IN (227942, 227943) THEN 'Side Rail Safety Check'
            ELSE NULL 
        END AS safety_measure_type
    FROM 
icu_chart_events
    WHERE 
        itemid IN (224086, 224087, 224088, 227942, 227943)
),
ordered_checks AS (
    SELECT 
        subject_id,
        hadm_id,
        stay_id,
        charttime,
        safety_measure_type,
        -- MySQL 8.0+ window function to get the timestamp of the prior safety event
        LAG(charttime) OVER (PARTITION BY stay_id, safety_measure_type ORDER BY charttime) AS previous_check_time
    FROM 
        safety_events
)
SELECT 
    subject_id,
    hadm_id,
    stay_id,
    safety_measure_type,
    previous_check_time,
    charttime AS current_check_time,
    -- MySQL function calculating the gap in minutes between consecutive safety tasks
    TIMESTAMPDIFF(MINUTE, previous_check_time, charttime) AS minutes_between_safety_measures
FROM 
    ordered_checks
WHERE 
    previous_check_time IS NOT NULL
ORDER BY 
    stay_id, 
    charttime;
    
    
        SELECT 
        subject_id,
        hadm_id,
        stay_id,
        charttime,
        itemid as sepsis_biomarker
        
    FROM 
icu_chart_events
    WHERE 
        itemid IN (223761,223762, 220235,223835, 223830, 220224, 225668, 225698, 220235, 223835, 220587, 220644, 228096, 223901, 223900, 220739, 50902, 51006, 50868, 50911,50931, 50983,51275);
        
     --- end of the road   
     WITH safety_items  AS (
   SELECT 
        subject_id,
        hadm_id,
        stay_id,
        charttime,
        itemid as sepsis_biomarker
        
    FROM 
icu_chart_events
    WHERE 
        itemid IN (223761,223762, 220235,223835, 223830, 220224, 225668, 225698, 220235, 223835, 220587, 220644, 228096, 223901, 223900, 220739, 50902, 51006, 50868, 50911,50931, 50983,51275)
        
),
daily_safety_events AS (
    -- Step 2: Grab the charting timestamps for those specific safety items
    SELECT 
        c.stay_id, -- Use stay_id if you are using MIMIC-IV
        -- Extract just the date portion from the DATETIME charttime column
        DATE(c.charttime) AS safety_day,
        c.itemid,
        -- Assume an average clinical overhead of 5 minutes per logged check
        5 AS estimated_minutes_per_check 
    FROM icu_chart_events c
    INNER JOIN safety_items s ON c.stay_id = s.stay_id
)
SELECT 
    safety_day AS calendar_date,
    COUNT(*) AS total_records_logged,
    ROUND(SUM(estimated_minutes_per_check) /( 60.0 *(15468)), 2) AS total_hours_invested_by_staff
FROM daily_safety_events
GROUP BY safety_day
ORDER BY safety_day DESC;


