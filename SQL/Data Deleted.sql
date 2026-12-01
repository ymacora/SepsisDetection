SELECT `omr`.`subject_id`,
    `omr`.`chartdate`,
    `omr`.`seq_num`,
    `omr`.`result_name`,
    `omr`.`result_value`
FROM `mimic_4`.`omr`;
SELECT * FROM mimic_4.omr
 where result_name like 'BMI%';
 -- 10012853	2175-04-05	1	BMI (kg/m2)	4649.4
 
 Select * from mimic_4.omr
 where result_name like 'BMI%'and subject_id=10012853 and result_value= 4649.4and seq_num=1;
 
 SET SQL_SAFE_UPDATES = 0;
 Delete  from mimic_4.omr
 where result_name like 'BMI%'and subject_id=10012853 and result_value= 4649.4and seq_num=1;
 
 SET SQL_SAFE_UPDATES = 1;