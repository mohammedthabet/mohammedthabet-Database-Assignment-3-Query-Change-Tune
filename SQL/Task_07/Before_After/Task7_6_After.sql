
USE [LmsTrainingLab];
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.6 AFTER OPTIMIZATION

DECLARE @Email NVARCHAR(320) =
    N'it.admin@northbridge.edu';

SELECT
    Id,
    FirstName,
    LastName
FROM [identity].[Users]
WHERE Email = @Email;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
