
USE [LmsTrainingLab];
GO

-- Task 8: Build a small spill test

DROP TABLE IF EXISTS dbo.Task8_SpillLab;
GO

CREATE TABLE dbo.Task8_SpillLab
(
    ID INT IDENTITY(1,1) PRIMARY KEY,
    GroupKey INT NOT NULL,
    SortKey INT NOT NULL,
    Payload VARCHAR(800) NOT NULL
);
GO

-- Insert initial 100 rows
INSERT INTO dbo.Task8_SpillLab
    (GroupKey, SortKey, Payload)
SELECT TOP (100)
    0,
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
    REPLICATE('S', 800)
FROM sys.all_objects;
GO

-- Create statistics before adding more rows
CREATE STATISTICS ST_Task8_GroupKey
ON dbo.Task8_SpillLab (GroupKey)
WITH FULLSCAN, NORECOMPUTE;
GO

-- Insert 10,000 additional rows
INSERT INTO dbo.Task8_SpillLab
    (GroupKey, SortKey, Payload)
SELECT
    1,
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
    REPLICATE('X', 800)
FROM
(
    SELECT TOP (10000)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS RN
    FROM sys.all_objects A
    CROSS JOIN sys.all_objects B
) AS N;
GO

-- Verify actual rows
SELECT
    GroupKey,
    COUNT(*) AS ActualRows
FROM dbo.Task8_SpillLab
GROUP BY GroupKey;

-- Verify statistics
SELECT
    s.name,
    p.last_updated,
    p.rows,
    p.rows_sampled,
    p.modification_counter
FROM sys.stats AS s
CROSS APPLY sys.dm_db_stats_properties
(
    s.object_id,
    s.stats_id
) AS p
WHERE s.object_id = OBJECT_ID('dbo.Task8_SpillLab')
AND s.name = 'ST_Task8_GroupKey';
GO
