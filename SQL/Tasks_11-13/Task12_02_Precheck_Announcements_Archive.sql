USE [LmsTrainingLab];
GO

-- Inspect Announcements table
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'communication'
  AND TABLE_NAME = 'Announcements'
ORDER BY ORDINAL_POSITION;
GO

-- Check existing archive tables
SELECT
    s.name AS SchemaName,
    t.name AS TableName
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE t.name LIKE '%Announcement%'
   OR t.name LIKE '%Archive%'
ORDER BY s.name, t.name;
GO