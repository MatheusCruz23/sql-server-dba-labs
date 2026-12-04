/* Optional cleanup reference — safe by default; no objects are dropped. */
USE [TreinamentoDBA];
GO
SELECT name FROM sys.tables WHERE name IN (N'Employee', N'Department');
GO
-- Only in a disposable database, after reviewing dependencies:
-- DROP TABLE dbo.Employee;
-- DROP TABLE dbo.Department;
