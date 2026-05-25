use mydb
go 

CREATE TABLE Patients 
( 
PatientID INT PRIMARY KEY, 
FirstName VARCHAR(50), 
LastName VARCHAR(50), 
Age INT, 
Department VARCHAR(50), 
AdmissionDate DATE, 
DischargeDate DATE, 
Disease VARCHAR(100), 
Doctor VARCHAR(50),
MobileOperator VARCHAR(50) 
);

INSERT INTO [Patients]
VALUES
(1, 'Ivan', 'Petrenko', 35, 'Cardiology', '2026-04-01', '2026-05-01', 'Hypertension', 'Dr. Kovalenko', 'Kyivstar'),

(2, 'Anna', 'Romanenko', 22, 'Surgery', '2026-05-10', '2026-06-10', 'Appendicitis', 'Dr. Bondar', 'Vodafone'),

(3, 'Oleg', 'Pavlenko', 48, 'Neurology', '2026-03-15', '2026-04-15', 'Migraine', 'Dr. Shevchenko', 'Lifecell'),

(4, 'Maria', 'Rudenko', 29, 'Cardiology', '2026-04-20', '2026-05-05', 'Arrhythmia', 'Dr. Kovalenko', 'Kyivstar'),

(5, 'Petro', 'Riabchuk', 60, 'Therapy', '2025-11-10', '2025-12-20', 'Pneumonia', 'Dr. Melnyk', 'Vodafone'),

(6, 'Olena', 'Sydorenko', 41, 'Surgery', '2025-10-05', '2025-10-25', 'Fracture', 'Dr. Bondar', 'Kyivstar'),

(7, 'Dmytro', 'Tkachenko', 18, 'Neurology', '2025-12-01', '2026-01-10', 'Migraine', 'Dr. Shevchenko', 'Lifecell'),

(8, 'Sofia', 'Rybak', 16, 'Therapy', '2026-05-01', '2026-06-01', 'Bronchitis', 'Dr. Melnyk', 'Vodafone'),

(9, 'Andrii', 'Polishchuk', 54, 'Cardiology', '2025-08-15', '2025-09-01', 'Hypertension', 'Dr. Kovalenko', 'Kyivstar'),

(10, 'Kateryna', 'Moroz', 31, 'Surgery', '2026-02-10', '2026-03-01', 'Appendicitis', 'Dr. Bondar', 'Lifecell');
GO

SELECT * FROM Patients

SELECT * FROM Patients WHERE Department = 'Therapy'

SELECT DISTINCT Department FROM Patients

SELECT * FROM Patients WHERE DATEDIFF(MONTH, AdmissionDate, GETDATE()) >= 1 
ORDER BY AdmissionDate


SELECT * FROM Patients WHERE MONTH(DischargeDate) = MONTH(DATEADD(MONTH, -1, GETDATE()))
AND YEAR(DischargeDate) = YEAR(DATEADD(MONTH, -1, GETDATE()))

SELECT * FROM Patients WHERE Department = 'Surgery' AND YEAR(AdmissionDate) = YEAR(GETDATE()) - 1 AND MONTH(AdmissionDate) BETWEEN 10 AND 12

SELECT TOP 1 FirstName, LastName, Age FROM Patients ORDER BY Age 

SELECT * FROM Patients WHERE Department IN ('Cardiology', 'Surgery', 'Neurology');

SELECT * FROM Patients WHERE LastName LIKE 'P%'; 

SELECT * FROM Patients WHERE Doctor = 'Dr. Bondar' AND Disease = 'Appendicitis';

SELECT * FROM [Patients] WHERE [MobileOperator] = 'Lifecell';

UPDATE Patients SET Department = 'Surgery' WHERE Department = 'NewSurgery'

DELETE FROM Patients WHERE DATEDIFF(MONTH, DischargeDate, GETDATE()) >= 6;

DROP TABLE Patients