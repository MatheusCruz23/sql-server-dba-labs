USE [TreinamentoDBA];
GO

-- Deliberate WITH CHECK errors are expected; do not run as one batch.
--If you need to change a constraint value, you have to drop the constraint and add constraint then.
--For exemple, we are goint to change the age, 18 to 21.
--We also added another row with other age, we have now to create the constraint with another command.
--Command check is going to check if there is any registry under 21, if yes, a error is going to return 
INSERT INTO Employee (Name_Employee,Email,Age,Payment,DepartmentId)
VALUES ('Matheus Teste', 'matheusteste@teste.com',19,2000,1)

ALTER TABLE dbo.Employee
DROP CONSTRAINT CK_Employee_Age;
GO

--here we will try to create this constraint with check and a error will return for us
ALTER TABLE dbo.Employee
ADD CONSTRAINT CK_Employee_Age
CHECK (Age >= 21);
GO

ALTER TABLE dbo.Employee
WITH NOCHECK
ADD CONSTRAINT CK_Employee_Age
CHECK (Age >= 21);
GO

--Here we go to use nocheck, chech and check check coinstraint
--NOCHECK (Disable Constraint)
ALTER TABLE dbo.Employee
NOCHECK CONSTRAINT CK_Employee_Age;

--CHECK (Ability constraint and do not check previous data)
ALTER TABLE dbo.Employee
CHECK CONSTRAINT CK_Employee_Age;

--WITH CHECK CHECK 
--Ability Constraint and check previous data
ALTER TABLE dbo.Employee
WITH CHECK CHECK CONSTRAINT CK_Employee_Age;
