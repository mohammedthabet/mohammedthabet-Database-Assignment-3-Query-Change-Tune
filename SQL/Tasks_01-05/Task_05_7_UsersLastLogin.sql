
USE [LmsTrainingLab];
GO

-- Task 5.7
-- Order users by last login
-- Never logged in users appear at the end

SELECT
    Id AS [User ID],
    FirstName AS [First Name],
    LastName AS [Last Name],
    Email,
    LastLoginAtUtc AS [Last Login]
FROM [identity].[Users]
ORDER BY
    CASE
        WHEN LastLoginAtUtc IS NULL THEN 1
        ELSE 0
    END ASC,
    LastLoginAtUtc DESC;
GO
