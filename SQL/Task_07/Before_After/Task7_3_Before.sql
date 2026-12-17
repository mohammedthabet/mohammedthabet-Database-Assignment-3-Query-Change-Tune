
USE [LmsTrainingLab];
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.3 BEFORE OPTIMIZATION

SELECT
    Id,
    FirstName,
    LastName
FROM [LmsTrainingLab].[identity].[Users]
WHERE LEFT(LastName, 3) = N'Abd';

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
