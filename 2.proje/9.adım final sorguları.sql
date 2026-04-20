USE ETL_Project_DB;
GO

-- Raw tabloyu göster
SELECT * 
FROM Raw_Customer_Data;

-- Clean tabloyu göster
SELECT * 
FROM Clean_Customer_Data;

-- Raw ve Clean kayýt sayýlarýný karþýlaþtýr
SELECT 'Raw Table' AS TableName, COUNT(*) AS RecordCount
FROM Raw_Customer_Data
UNION ALL
SELECT 'Clean Table' AS TableName, COUNT(*) AS RecordCount
FROM Clean_Customer_Data;

-- Maaþý 0 olan kayýtlarý göster
SELECT *
FROM Clean_Customer_Data
WHERE Salary = 0;

-- Büyük harfe dönüþtürülen isimleri kontrol et
SELECT CustomerID, FullName
FROM Clean_Customer_Data;

-- Þehir standardizasyonunu kontrol et
SELECT DISTINCT City
FROM Clean_Customer_Data;
GO