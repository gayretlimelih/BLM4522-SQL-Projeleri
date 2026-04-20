USE ETL_Project_DB;
GO

CREATE TABLE Raw_Customer_Data (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100),
    Email NVARCHAR(100),
    Phone NVARCHAR(30),
    City NVARCHAR(50),
    BirthDate NVARCHAR(30),
    Salary NVARCHAR(30),
    RegistrationDate NVARCHAR(30)
);
GO