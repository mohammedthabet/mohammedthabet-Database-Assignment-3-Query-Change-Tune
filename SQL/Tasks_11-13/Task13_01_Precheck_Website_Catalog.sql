USE [LmsTrainingLab];
GO

SELECT
    s.name AS SchemaName,
    t.name AS TableName
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE t.name LIKE '%Catalog%'
   OR t.name LIKE '%Website%'
   OR t.name LIKE '%Course%'
ORDER BY s.name, t.name;
GO