
USE [LmsTrainingLab];
GO
-- Task 8: After Optimization
-- Execute the query after updating statistics

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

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
