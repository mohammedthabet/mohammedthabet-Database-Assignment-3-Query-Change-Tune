
USE [LmsTrainingLab];
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.7 BEFORE OPTIMIZATION

DECLARE @LastName NVARCHAR(100) = N'Hassani';

SELECT
    Id,
    FirstName,
    Email
FROM [identity].[Users]
WHERE (@LastName IS NULL
       OR LastName = @LastName);

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
