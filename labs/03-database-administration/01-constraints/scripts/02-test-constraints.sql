USE [TreinamentoDBA];
GO

-- Deliberate errors are expected. Execute one test at a time in SSMS.
--Testing PK
-- Enable manual insertion into the IDENTITY column
SET IDENTITY_INSERT dbo.Department ON;
GO

--Insert the same value
INSERT INTO dbo.Department (Id, Name_Department)
VALUES (1, 'HR');

-- Disable manual insertion
SET IDENTITY_INSERT dbo.Department OFF;
GO

--TESTING FK
INSERT INTO dbo.Employee
    (Name_Employee, Email, Age, Payment, DepartmentId)
VALUES
    ('Matheus Cruz', 'matheuscruz@teste.com', 25, 3500, 99);

--Testing unique
INSERT INTO dbo.Employee
    (Name_Employee, Email, Age, Payment, DepartmentId)
VALUES
    ('Matheus Cruz', 'matheus@teste.com', 25, 3500, 1);

--Testing Check age 
INSERT INTO dbo.Employee
    (Name_Employee, Email, Age, Payment, DepartmentId)
VALUES
    ('Matheus Cruz', 'matheuscruz@teste.com', 16, 3500, 1);

--Testing Default  
INSERT INTO dbo.Employee
    (Name_Employee, Email, Age, Payment, DepartmentId)
VALUES
    ('Matheus Cruz', 'matheuscruz@teste.com', 35, 3500, 1);

--Show default value
SELECT * FROM dbo.Employee

--Testing not null
INSERT INTO dbo.Employee
    (Email, Age, Payment, DepartmentId)
VALUES
    ('notnull@teste.com', 35, 3500, 1);
