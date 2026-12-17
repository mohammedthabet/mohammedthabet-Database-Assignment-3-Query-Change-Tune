
USE [LmsTrainingLab];
GO

-- Task 5.20
-- Display page 3 with 20 users per page

SELECT
    Id AS [User ID],
    FirstName AS [First Name],
    LastName AS [Last Name],
    Email,
    CreatedAtUtc AS [Created Date]
FROM [identity].[Users]
ORDER BY
    CreatedAtUtc DESC,
    Id DESC
OFFSET 40 ROWS
FETCH NEXT 20 ROWS ONLY;
GO
