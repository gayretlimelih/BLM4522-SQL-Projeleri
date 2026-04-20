USE ETL_Project_DB;
GO

WITH CTE AS
(
    SELECT *,
    ROW_NUMBER() OVER (
        PARTITION BY FullName, Email, Phone
        ORDER BY CustomerID
    ) AS RowNum
    FROM Raw_Customer_Data
)

DELETE FROM CTE
WHERE RowNum > 1;
GO