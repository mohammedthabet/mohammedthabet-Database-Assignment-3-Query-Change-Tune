
USE [LmsTrainingLab];
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.1 - BEFORE OPTIMIZATION

SELECT
    Id,
    Email
FROM [LmsTrainingLab].[identity].[Users]
WHERE YEAR(CreatedAtUtc) = 2026
  AND MONTH(CreatedAtUtc) = 3;
