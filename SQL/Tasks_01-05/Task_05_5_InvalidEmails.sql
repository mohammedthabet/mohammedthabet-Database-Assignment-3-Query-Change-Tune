
USE [LmsTrainingLab];
GO

-- Task 5.5
-- Find clearly invalid email addresses

SELECT
    Id AS [User ID],
    FirstName AS [First Name],
    LastName AS [Last Name],
    Email AS [Invalid Email]
FROM [identity].[Users]
WHERE
    CHARINDEX('@', Email) = 0
    OR CHARINDEX('@', Email) = 1
    OR CHARINDEX('.', Email, CHARINDEX('@', Email) + 1) = 0;
GO
