Project Structure

The initial migration from CSV to MySQL name mapping is documented on the CAP-Inventory-Project-BusinessRef.xlsx
Some of the migration was automated, sone tables need to be imported manually. Text fields were adjusted accordingly as dates.

1.Run Migration Files Project\Data\SQL\ICU-Import  migrates some of the tables automatically given their size is too big for manual migration.
  Manual import is needed for other tables refer to inventory list at CAP-Inventory-Project-BusinessRef.xlsx

2.Schema Setup Schema_Relationships.sql

3. Invalid Data is removed by Running Data Deleted.sql and Data Deleted2.sql

4. Import Functions 

antibiotic_poisoning_function.sql - retrieves information for intoxication by antibiotics given a subject_id and admission
antibiotics_sedatives_function.sql - retrieves information for intoxication by antibiotics and sedatives given a subject_id and admission
cardiac_function_function.sql - retrieves information about circulatory and heart function by a given patient stay
diagnosed_sepsis_function.sql - retrieves information regarding sepsis diagnosis by a given patient stay
hepatic_function_function.sql - retrieves information of hepatic function evaluation on chart events that are sepsis indicators to a given patient stay
renal_function_function.sql - retrieves information of kidney function evaluation on chart events that are sepsis indicators to a given patient stay
respiratoty_function_function.sql - retrieves information of respiratory chart events that are sepsis indicators to a given patient stay
sedatives_poisoning_function.sql - retrieves information given a patient admission about poisoning reported induced by sedatives
time_onvetilator_function.sql - retrieves information for a given patient stay and the time of ventilator assistance


Prerequisites Access to a running instance containing schema (MySQL).

