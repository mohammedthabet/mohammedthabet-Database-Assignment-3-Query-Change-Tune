
USE [LmsTrainingLab];
GO

/* ==========================================
   TASK 8: BUILD A SMALL SPILL TEST
   ========================================== */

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

-- Create outdated statistics
CREATE STATISTICS ST_Task8_GroupKey
ON dbo.Task8_SpillLab (GroupKey)
WITH FULLSCAN, NORECOMPUTE;
GO

-- Insert additional 10,000 rows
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

-- Verify dataset
SELECT GroupKey, COUNT(*) AS ActualRows
FROM dbo.Task8_SpillLab
GROUP BY GroupKey;
GO


/* ==========================================
   TASK 8: BEFORE OPTIMIZATION
   ========================================== */

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT
    GroupKey,
    SortKey,
    Payload
FROM dbo.Task8_SpillLab
WHERE GroupKey = 1
ORDER BY Payload DESC;
GO


/* ==========================================
   TASK 8: VERIFY UPDATED STATISTICS
   ========================================== */

UPDATE STATISTICS dbo.Task8_SpillLab
ST_Task8_GroupKey
WITH FULLSCAN;
GO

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


/* ==========================================
   TASK 8: AFTER OPTIMIZATION
   ========================================== */

SELECT
    GroupKey,
    SortKey,
    Payload
FROM dbo.Task8_SpillLab
WHERE GroupKey = 1
ORDER BY Payload DESC;
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
