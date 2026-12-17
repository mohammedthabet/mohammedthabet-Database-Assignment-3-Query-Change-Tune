USE [LmsTrainingLab];
GO

-- Find course and audit-related tables
SELECT
    s.name AS SchemaName,
    t.name AS TableName
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE t.name LIKE '%Course%'
   OR t.name LIKE '%Audit%'
   OR t.name LIKE '%History%'
ORDER BY s.name, t.name;
GO

-- Inspect Courses columns
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'academic'
  AND TABLE_NAME = 'Courses'
ORDER BY ORDINAL_POSITION;
GO

-- Inspect existing AuditLogs columns
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'operations'
  AND TABLE_NAME = 'AuditLogs'
ORDER BY ORDINAL_POSITION;
GO