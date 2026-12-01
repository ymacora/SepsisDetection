Project Structure

The initial migration from CSV to MySQL name mapping is documented on the CAP-Inventory-Project-BusinessRef.xlsx
Some of the migration was automated, sone tables need to be imported manually. Text fields were adjusted accordingly as dates.

1.Run Migration Files Project\Data\SQL\ICU-Import  migrates some of the tables automatically given their size is too big for manual migration.
  Manual import is needed for other tables refer to inventory list at CAP-Inventory-Project-BusinessRef.xlsx

2.Schema Setup Schema_Relationships.sql
              - Derived_tables.SQL creates addition auxiliary tables and views. 

3. Invalid Data is removed by Running Data Deleted.sql and Data Deleted2.sql

4. Import Functions on the \SQL folder 


        - DataCollectionClinitiansTime.sql: Retrieves information for time invested in safety, orders and chart events tasks every day by clinician in hours
	- icu_caregiver.sql:  selects all care givers from ICU Units
	- bias_query.sql: adds demographic data and unit for training data for bias evaluation
	- Clinitians_time_mental_space.sql: describes the number of total tasks from chart events, input, output and daytime events per day and clinitian
        - task-per-clinitians.sql: lists counts  of tasks from procedures, labs, chart events, input, output and daytime events per day and clinitian at the category level
        - ALL chronic patients.sql: data set representation of chronic disease by organ groups
        - chronic diagnosis function.sql: Retrieves chronic condition by patient and admission
        - chronic patients: Retrieves chronic condition percentage with demographics and mortality, LOS
        - Cost_Sepsis: reports billing cost for specific conditions
        - Sepsis diagnose timing: reports sepsis diagnosis tasks stating time from admission
        - sepsis suspicion: Selects microbiology events linked so sepsis
        - Sepsys_diagnosys: selects sepsis cases by sepsis stage

 

Prerequisites Access to a running instance containing schema (MySQL). to rerun analytics and initial queries and functions.
 	

1. To retrieve data via queries please refer to the SQL migration
2. To retrieve the cohort data set got to \DATA folder    consolidated_final.csv
3. All Models can be retrieved located at the \Models Folder
4. All code is available at \code
	- Functions-Model.ipynb contains all the functions and library dependencies 
        - Functions-Final.ipynb contains all the functions and library dependencies for  Open-Questions.ipynb
	- Open-Questions.ipynb is an analysis code to graph additional facts that needed documentation regarding sepsis and clinicians

	- Sepsis-Goal4-Model.ipynb uses the cohort data and goes over model selection and evaluation
	- Sepsis-Goal4-ModelBias.ipynb review of model selection with MinMax and  evaluation Review, Includes selected model and bias analysis.
	- Sepsis-Goal4-ReModel.ipyn Model selection validating feature impact on the model. Features were remodel to confirm model behavior and dependencies.
	- Sepsis-Goal4-ExtendedModel.ipynb   Initial review probe of model selection 







