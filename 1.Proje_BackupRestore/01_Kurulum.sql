CREATE DATABASE MelihBackupLab;
GO

USE MelihBackupLab;
GO

CREATE TABLE Sunucular (
    SunucuID INT PRIMARY KEY IDENTITY(1,1),
    SunucuAdi NVARCHAR(100),
    IPAdresi NVARCHAR(50),
    Durum NVARCHAR(50)
);
GO

CREATE TABLE BakimKayitlari (
    KayitID INT PRIMARY KEY IDENTITY(1,1),
    SunucuID INT,
    BakimTarihi DATE,
    Aciklama NVARCHAR(255),
    FOREIGN KEY (SunucuID) REFERENCES Sunucular(SunucuID)
);
GO

INSERT INTO Sunucular (SunucuAdi, IPAdresi, Durum)
VALUES
('DB-SERVER-01', '192.168.1.10', 'Aktif'),
('APP-SERVER-01', '192.168.1.20', 'Aktif'),
('BACKUP-SERVER-01', '192.168.1.30', 'Pasif');
GO

INSERT INTO BakimKayitlari (SunucuID, BakimTarihi, Aciklama)
VALUES
(1, '2026-04-10', 'Disk kontrolu yapildi'),
(2, '2026-04-11', 'Servis restart edildi'),
(3, '2026-04-12', 'Yedekleme test edildi');
GO