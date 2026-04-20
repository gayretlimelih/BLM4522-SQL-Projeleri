USE ETL_Project_DB;
GO

CREATE TABLE Clean_Customer_Data (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(100),
    Email NVARCHAR(100),
    Phone NVARCHAR(30),
    City NVARCHAR(50),
    BirthDate NVARCHAR(30),
    Salary DECIMAL(10,2),
    RegistrationDate NVARCHAR(30)
);
GO