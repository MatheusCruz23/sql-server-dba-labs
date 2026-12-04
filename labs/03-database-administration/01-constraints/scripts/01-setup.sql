USE [TreinamentoDBA];
GO

-- Safe setup: never automatically DROP existing lab tables.
IF OBJECT_ID(N'dbo.Employee', N'U') IS NOT NULL
    THROW 51001, 'Employee already exists; use a fresh lab database.', 1;
IF OBJECT_ID(N'dbo.Department', N'U') IS NOT NULL
    THROW 51002, 'Department already exists; use a fresh lab database.', 1;
GO

--Create constraint and create table togther
CREATE TABLE dbo.Department
(
    Id INT IDENTITY(1,1)
    CONSTRAINT PK_Department PRIMARY KEY,
    Name_Department VARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Employee
(
    Id INT IDENTITY(1,1)
        CONSTRAINT PK_Employee PRIMARY KEY,

    Name_Employee VARCHAR(100) NOT NULL,

    Email VARCHAR(150)
        CONSTRAINT UQ_Employee_Email UNIQUE,

    Age INT
        CONSTRAINT CK_Employee_Age
        CHECK (Age >= 18),

    Payment DECIMAL(10,2)
        CONSTRAINT CK_Employee_Payment
        CHECK (Payment > 0),

    RegistrationDate DATETIME2
        CONSTRAINT DF_Employee_RegistrationDate
        DEFAULT SYSDATETIME(),

    DepartmentId INT
        CONSTRAINT FK_Employee_Department
        FOREIGN KEY REFERENCES dbo.Department(Id)
);

--list all tables in Treiname_EmployeentoDBA
SELECT * FROM sys.tables

--Trying to insert data into Department and Employee
INSERT INTO dbo.Department (Name_Department)
VALUES ('IT');

INSERT INTO dbo.Employee
    (Name_Employee, Email, Age, Payment, DepartmentId)
VALUES
    ('Matheus', 'matheus@teste.com', 25, 3500, 1);

--Consulting these datas
SELECT * FROM Department
SELECT * FROM Employee
