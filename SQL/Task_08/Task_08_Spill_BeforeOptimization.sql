
USE [LmsTrainingLab];
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 8: Before Optimization
SELECT
    GroupKey,
    SortKey,
    Payload
FROM dbo.Task8_SpillLab
WHERE GroupKey = 1
ORDER BY Payload DESC;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
