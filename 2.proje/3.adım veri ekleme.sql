USE ETL_Project_DB;
GO

INSERT INTO Raw_Customer_Data
(FullName, Email, Phone, City, BirthDate, Salary, RegistrationDate)
VALUES
('Ali Veli', 'ali@gmail.com', '05551234567', 'Ankara', '1999-05-10', '15000', '2024-01-05'),

('Ayse Kaya', NULL, '05559876543', 'istanbul', '12/06/2000', '18000', '2024/02/10'),

('mehmet demir', 'mehmetgmail.com', '5551112233', 'ANKARA', '2001.07.15', 'abc', '15-03-2024'),

('Fatma Çelik', 'fatma@hotmail.com', NULL, 'Izmir', '1998-09-20', '22000', '2024-04-01'),

('Ali Veli', 'ali@gmail.com', '05551234567', 'ankara', '1999-05-10', '15000', '2024-01-05');
GO