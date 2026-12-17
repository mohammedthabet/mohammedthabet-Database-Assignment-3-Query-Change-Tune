
USE [LmsTrainingLab];
GO

-- Task 5.4
-- Find emails that are not stored in lowercase

SELECT
    Id AS [User ID],
    FirstName AS [First Name],
    LastName AS [Last Name],
    Email AS [Original Email],
    LOWER(Email) AS [Corrected Email]
FROM [identity].[Users]
WHERE
    Email COLLATE Latin1_General_100_BIN2
    <>
    LOWER(Email) COLLATE Latin1_General_100_BIN2;
GO
