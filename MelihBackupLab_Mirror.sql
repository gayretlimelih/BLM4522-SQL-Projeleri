USE master;
GO

-- varsa sil
IF DB_ID('MelihBackupLab_Mirror') IS NOT NULL
BEGIN
    ALTER DATABASE MelihBackupLab_Mirror 
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE MelihBackupLab_Mirror;
END
GO

-- DOÐRU PATH ile restore
RESTORE DATABASE MelihBackupLab_Mirror
FROM DISK = 'C:\Backup\MelihBackupLab.bak'
WITH 
MOVE 'MelihBackupLab' 
TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\MelihBackupLab_Mirror.mdf',

MOVE 'MelihBackupLab_log' 
TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\MelihBackupLab_Mirror_log.ldf',

REPLACE;
GO

-- kontrol
SELECT name 
FROM sys.databases
WHERE name LIKE 'MelihBackupLab%';
GO