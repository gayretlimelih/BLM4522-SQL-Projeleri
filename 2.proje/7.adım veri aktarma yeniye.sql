USE ETL_Project_DB;
GO

INSERT INTO Clean_Customer_Data
(CustomerID, FullName, Email, Phone, City, BirthDate, Salary, RegistrationDate)
SELECT
    CustomerID,
    UPPER(FullName) AS FullName,
    Email,
    Phone,
    City,
    BirthDate,
    CAST(Salary AS DECIMAL(10,2)) AS Salary,
    RegistrationDate
FROM Raw_Customer_Data;
GO