USE [TreinamentoDBA];
GO

--We are going to delete these constraint ready made above.

-- PRIMARY KEY
ALTER TABLE dbo.Employee
DROP CONSTRAINT PK_Employee;

-- FOREIGN KEY
ALTER TABLE dbo.Employee
DROP CONSTRAINT FK_Employee_Department;

-- UNIQUE
ALTER TABLE dbo.Employee
DROP CONSTRAINT UQ_Employee_Email;

-- CHECK
ALTER TABLE dbo.Employee
DROP CONSTRAINT CK_Employee_Age;

-- DEFAULT
ALTER TABLE dbo.Employee
DROP CONSTRAINT DF_Employee_RegistrationDate;

--Allow NULL

--How ours constraint were deleted, we need to create it again.
--Let`s do it using alter table and add constraint below.

--Primary key.
ALTER TABLE dbo.Employee
ADD CONSTRAINT PK_Employee
PRIMARY KEY (Id);

--Foreign key
ALTER TABLE dbo.Employee
ADD CONSTRAINT FK_Employee_Department
FOREIGN KEY (DepartmentId) 
REFERENCES dbo.Department(Id);

--UNIQUE
ALTER TABLE dbo.Employee
ADD CONSTRAINT UQ_Employee_Email
UNIQUE (Email);

--Check
ALTER TABLE dbo.Employee
ADD CONSTRAINT CK_Employee_Age
CHECK (Age >= 18);

--Default
ALTER TABLE dbo.Employee
ADD CONSTRAINT DF_Employee_RegistrationDate
DEFAULT SYSDATETIME() FOR RegistrationDate;

--NOT NULL
ALTER TABLE dbo.Employee
ALTER COLUMN Name_Employee VARCHAR(100) NOT NULL;
