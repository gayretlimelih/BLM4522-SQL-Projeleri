USE master;
GO

-- 0. Recovery model FULL olsun ki LOG BACKUP çalýþsýn
ALTER DATABASE MelihBackupLab SET RECOVERY FULL;
GO

-- 1. Önce temiz bir full backup al
BACKUP DATABASE MelihBackupLab
TO DISK = 'C:\Backup\MelihBackupLab_full.bak'
WITH INIT, FORMAT, NAME = 'MelihBackupLab Full Backup';
GO

-- 2. Ýlk veri durumu
USE MelihBackupLab;
GO

SELECT * FROM Sunucular;
SELECT * FROM BakimKayitlari;
GO

-- 3. Veritabanýnda deðiþiklik yap (differential backup farký oluþsun)
INSERT INTO Sunucular (SunucuAdi, IPAdresi, Durum)
VALUES ('TEST-SERVER-01', '10.10.10.10', 'Aktif');
GO

INSERT INTO BakimKayitlari (SunucuID, BakimTarihi, Aciklama)
VALUES ((SELECT MAX(SunucuID) FROM Sunucular), '2026-04-16', 'Differential backup oncesi test kaydi');
GO

-- 4. Differential backup al
BACKUP DATABASE MelihBackupLab
TO DISK = 'C:\Backup\MelihBackupLab_diff.bak'
WITH DIFFERENTIAL, INIT, NAME = 'MelihBackupLab Differential Backup';
GO

-- 5. Bir deðiþiklik daha yap (log backup farký oluþsun)
UPDATE Sunucular
SET Durum = 'Bakimda'
WHERE SunucuAdi = 'TEST-SERVER-01';
GO

-- 6. Log backup al
BACKUP LOG MelihBackupLab
TO DISK = 'C:\Backup\MelihBackupLab_log.trn'
WITH INIT, NAME = 'MelihBackupLab Log Backup';
GO

-- 7. Son durumu göster
SELECT * FROM Sunucular;
SELECT * FROM BakimKayitlari;
GO

-- 8. Felaket senaryosu oluþtur
DELETE FROM BakimKayitlari
WHERE Aciklama = 'Differential backup oncesi test kaydi';
GO

DELETE FROM Sunucular
WHERE SunucuAdi = 'TEST-SERVER-01';
GO

-- 9. Silinmiþ hali göster
SELECT * FROM Sunucular;
SELECT * FROM BakimKayitlari;
GO

USE master;
GO

-- 10. Restore iþlemi: FULL + DIFFERENTIAL + LOG
ALTER DATABASE MelihBackupLab
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

RESTORE DATABASE MelihBackupLab
FROM DISK = 'C:\Backup\MelihBackupLab_full.bak'
WITH NORECOVERY, REPLACE;
GO

RESTORE DATABASE MelihBackupLab
FROM DISK = 'C:\Backup\MelihBackupLab_diff.bak'
WITH NORECOVERY;
GO

RESTORE LOG MelihBackupLab
FROM DISK = 'C:\Backup\MelihBackupLab_log.trn'
WITH RECOVERY;
GO

ALTER DATABASE MelihBackupLab
SET MULTI_USER;
GO

-- 11. Geri gelmiþ hali göster
USE MelihBackupLab;
GO

SELECT * FROM Sunucular;
SELECT * FROM BakimKayitlari;
GO