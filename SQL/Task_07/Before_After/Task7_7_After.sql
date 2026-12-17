USE [LmsTrainingLab];
GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.7 AFTER OPTIMIZATION
-- Same test value as Before; separate branches avoid the optional-parameter OR.
DECLARE @LastName NVARCHAR(100) = N'Hassani';

IF @LastName IS NULL
BEGIN
    SELECT Id, FirstName, Email
    FROM [identity].[Users];
END
ELSE
BEGIN
    SELECT Id, FirstName, Email
    FROM [identity].[Users]
    WHERE LastName = @LastName;
END;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
