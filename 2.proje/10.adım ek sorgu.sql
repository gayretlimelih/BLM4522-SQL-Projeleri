USE ETL_Project_DB;
GO

SELECT 
    (SELECT COUNT(*) FROM Raw_Customer_Data) AS Raw_Record_Count,
    (SELECT COUNT(*) FROM Clean_Customer_Data) AS Clean_Record_Count,
    (SELECT COUNT(*) FROM Clean_Customer_Data WHERE Salary = 0) AS Corrected_Salary_Count,
    (SELECT COUNT(*) FROM Clean_Customer_Data WHERE Email = 'unknown@gmail.com') AS Filled_Email_Count,
    (SELECT COUNT(*) FROM Clean_Customer_Data WHERE Phone = '0000000000') AS Filled_Phone_Count;
GO