USE ETL_Project_DB;
GO

-- Eksik email doldur
UPDATE Raw_Customer_Data
SET Email = 'unknown@gmail.com'
WHERE Email IS NULL;

-- Eksik telefon doldur
UPDATE Raw_Customer_Data
SET Phone = '0000000000'
WHERE Phone IS NULL;

-- Þehir isimlerini düzenle
UPDATE Raw_Customer_Data
SET City = UPPER(City);

-- Geçersiz maaþ düzelt
UPDATE Raw_Customer_Data
SET Salary = '0'
WHERE ISNUMERIC(Salary) = 0;
GO
