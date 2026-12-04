USE [TreinamentoDBA];
GO

--Check if constraints are able and trusted

SELECT
    name,
    is_disabled,
    is_not_trusted
FROM sys.check_constraints
WHERE parent_object_id = OBJECT_ID('dbo.Employee');

SELECT
    name,
    is_disabled,
    is_not_trusted
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('dbo.Employee');
