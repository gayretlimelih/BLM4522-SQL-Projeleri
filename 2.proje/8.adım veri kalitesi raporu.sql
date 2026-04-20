USE ETL_Project_DB;
GO

SELECT 
    COUNT(*) AS Total_Record_Count
FROM Clean_Customer_Data;

SELECT 
    COUNT(*) AS Null_Email_Count
FROM Clean_Customer_Data
WHERE Email IS NULL;

SELECT 
    COUNT(*) AS Null_Phone_Count
FROM Clean_Customer_Data
WHERE Phone IS NULL;

SELECT 
    COUNT(*) AS Zero_Salary_Count
FROM Clean_Customer_Data
WHERE Salary = 0;

SELECT 
    City,
    COUNT(*) AS City_Record_Count
FROM Clean_Customer_Data
GROUP BY City;

SELECT *
FROM Clean_Customer_Data;
GO