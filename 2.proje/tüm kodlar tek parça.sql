/* =====================================================
   VERI TEMIZLEME VE ETL SURECLERI TASARIMI
   TEK PARCA FINAL SQL DOSYASI
   ===================================================== */

/* 1. VERITABANI OLUSTUR */
IF DB_ID('ETL_Project_DB') IS NULL
BEGIN
    CREATE DATABASE ETL_Project_DB;
END
GO

USE ETL_Project_DB;
GO

/* 2. TABLOLARI SIL (varsa yeniden kurmak icin) */
IF OBJECT_ID('Clean_Customer_Data', 'U') IS NOT NULL
    DROP TABLE Clean_Customer_Data;

IF OBJECT_ID('Raw_Customer_Data', 'U') IS NOT NULL
    DROP TABLE Raw_Customer_Data;
GO

/* 3. HAM TABLO OLUSTUR */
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

/* 4. KIRLI VERI EKLE */
INSERT INTO Raw_Customer_Data
(FullName, Email, Phone, City, BirthDate, Salary, RegistrationDate)
VALUES
('Ali Veli', 'ali@gmail.com', '05551234567', 'Ankara', '1999-05-10', '15000', '2024-01-05'),

('Ayse Kaya', NULL, '05559876543', 'istanbul', '12/06/2000', '18000', '2024/02/10'),

('mehmet demir', 'mehmetgmail.com', '5551112233', 'ANKARA', '2001.07.15', 'abc', '15-03-2024'),

('Fatma Çelik', 'fatma@hotmail.com', NULL, 'Izmir', '1998-09-20', '22000', '2024-04-01'),

('Ali Veli', 'ali@gmail.com', '05551234567', 'ankara', '1999-05-10', '15000', '2024-01-05');
GO

/* 5. VERI TEMIZLEME */

/* Eksik email */
UPDATE Raw_Customer_Data
SET Email = 'unknown@gmail.com'
WHERE Email IS NULL;

/* Eksik telefon */
UPDATE Raw_Customer_Data
SET Phone = '0000000000'
WHERE Phone IS NULL;

/* Sehir standardizasyonu */
UPDATE Raw_Customer_Data
SET City = UPPER(City);

/* Hatali maas */
UPDATE Raw_Customer_Data
SET Salary = '0'
WHERE ISNUMERIC(Salary) = 0;
GO

/* 6. DUPLICATE SILME */
WITH CTE AS
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY FullName, Email, Phone
               ORDER BY CustomerID
           ) AS RowNum
    FROM Raw_Customer_Data
)
DELETE FROM CTE
WHERE RowNum > 1;
GO

/* 7. TEMIZ TABLO OLUSTUR */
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

/* 8. ETL LOAD */
INSERT INTO Clean_Customer_Data
(CustomerID, FullName, Email, Phone, City, BirthDate, Salary, RegistrationDate)
SELECT
    CustomerID,
    UPPER(FullName),
    Email,
    Phone,
    City,
    BirthDate,
    CAST(Salary AS DECIMAL(10,2)),
    RegistrationDate
FROM Raw_Customer_Data;
GO

/* 9. VERI KALITESI RAPORLARI */

/* Toplam kayit */
SELECT COUNT(*) AS Total_Record_Count
FROM Clean_Customer_Data;

/* Bos email */
SELECT COUNT(*) AS Null_Email_Count
FROM Clean_Customer_Data
WHERE Email IS NULL;

/* Bos telefon */
SELECT COUNT(*) AS Null_Phone_Count
FROM Clean_Customer_Data
WHERE Phone IS NULL;

/* Maas = 0 olanlar */
SELECT COUNT(*) AS Zero_Salary_Count
FROM Clean_Customer_Data
WHERE Salary = 0;

/* Sehir dagilimi */
SELECT City, COUNT(*) AS City_Record_Count
FROM Clean_Customer_Data
GROUP BY City;

/* Final temiz tablo */
SELECT *
FROM Clean_Customer_Data;
GO

/* 10. RAW TABLO DA GOSTER */
SELECT *
FROM Raw_Customer_Data;
GO