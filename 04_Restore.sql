USE master;
GO

ALTER DATABASE MelihBackupLab
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

RESTORE DATABASE MelihBackupLab
FROM DISK = 'C:\Backup\MelihBackupLab.bak'
WITH REPLACE;
GO

ALTER DATABASE MelihBackupLab
SET MULTI_USER;
GO

USE MelihBackupLab;
GO

SELECT * FROM Sunucular;
GO