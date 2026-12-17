USE [LmsTrainingLab];
GO

-- 1. Check AuditLogs foreign keys
SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fkc.referenced_object_id) AS ReferencedTable,
    COL_NAME(fkc.referenced_object_id,
            fkc.referenced_column_id) AS ReferencedColumn
FROM sys.foreign_key_columns fkc
JOIN sys.foreign_keys fk
    ON fk.object_id = fkc.constraint_object_id
WHERE fkc.parent_object_id = OBJECT_ID(N'[operations].[AuditLogs]');
GO

-- 2. Check the previously identified user
SELECT Id, FirstName, LastName
FROM [identity].[Users]
WHERE Id = 4;
GO

-- 3. Check DSAI courses and current passing marks
SELECT
    c.Id,
    c.Code,
    c.Title,
    c.DepartmentId,
    c.PassingScore
FROM [academic].[Courses] c
WHERE c.DepartmentId = 18;
GO