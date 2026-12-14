Subject: Division 5 class names are shortened in the Style table: fix needed in the SSIS package query

Hi Sarah,

I found a data quality problem in the Style table (database WSS_APTOS on AZUSW1APSQL03). It needs a change in the SSIS package query by the developer who owns it. Details are below.

1. The problem

In Division 5 (Candy), the Class column in dbo.Style holds shortened names. The first letters are missing:

Full class name (correct)	Value in Style.Class (wrong)
CHOCOLATE	COLATE
FRUITY	RUITY
ENERGY	NERGY
The full name is stored correctly in the source system and in the ClassLabelOrigin column of the same table. Only the Class column is affected. I've confirmed all three examples in the data. [Add: "This affects X classes and Y style rows in Division 5."]

2. How the data gets there

Every day at 05:00, a SQL Agent job on AZUSW1APSQL03 runs the SSIS package ItemMasterImport_Daily0500.
The package empties dbo.Style and reloads it in full.
The data comes from the me_wsl_01 database on dbsvr1-ws-mtl,30001 through a query named Pull Style.
That query builds Class by keeping only the last few characters of the class label. The number of characters depends on the class code, the sub-department and the division.
3. Root cause

The package was written by Chaw (WSS\chtwe) and created in January 2022. Division 5 was not considered when the Pull Style query was written, so it has no rule of its own. Division 5 labels fall under the general rules meant for other divisions. For example, a class code ending in 03 outside Division 4 keeps the last 6 characters of the label. CHOCOLATE has 9 characters, so it becomes COLATE. The same rules turn FRUITY into RUITY and ENERGY into NERGY.

The source data, the server and the daily load are all working as designed. The query's rules don't cover Division 5.

4. Impact

Any report, dashboard or process that reads Class from dbo.Style shows or groups Division 5 classes under the wrong names.
The ItemMaster table is loaded by the same package using the full label, so Style and ItemMaster disagree for Division 5.
No data is lost. The correct values exist in the source and in ClassLabelOrigin.
5. Change required in the Pull Style query

In the Insert Style data flow of ItemMasterImport_Daily0500, open the Pull Style source and add this line as the first when of the Class expression:

sql

Case when Division=5 then ClassLabel          -- NEW: Division 5 keeps the full label
     when Division=4 and Right(Class,2)=02 then Right(ClassLabel,6)
     when Division<>4 and Right(Class,2)=02 then Right(ClassLabel,5)
     ... all existing rules unchanged ...
     else ClassLabel
End as Class,
It must be the first rule, because SQL evaluates the rules in order and the existing rules would otherwise match Division 5 first. Divisions 1 to 4 are not affected. The SubDept and ClassLabelUpdate columns already return the full label for Division 5, so they need no change. No column names, order or data types change, so the destination mapping stays the same.

I tested the new rule against the data and it returns the full names for Division 5.

6. Points for the developer

Confirm that the deployed package (SSISDB, file system or MSDB, as the Agent job uses) is the one being edited.
The package empties Style before reloading it, so deploy outside the 05:00 run and keep a copy of the current package for rollback.
After the first run, check that no Division 5 row has Class different from ClassLabelOrigin, and that row counts match the previous day.
