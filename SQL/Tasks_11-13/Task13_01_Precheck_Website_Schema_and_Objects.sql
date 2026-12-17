USE [LmsTrainingLab];
GO

-- Check Website schema
SELECT
    name AS SchemaName
FROM sys.schemas
WHERE name = 'website';
GO

-- Search all tables and views
SELECT
    s.name AS SchemaName,
    o.name AS ObjectName,
    o.type_desc AS ObjectType
FROM sys.objects o
JOIN sys.schemas s
    ON o.schema_id = s.schema_id
WHERE o.type IN ('U', 'V')
ORDER BY s.name, o.name;
GO