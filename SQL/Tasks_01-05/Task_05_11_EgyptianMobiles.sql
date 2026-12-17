
USE [LmsTrainingLab];
GO

-- Task 5.11
-- Egyptian mobile numbers only

SELECT
    Id AS [User ID],
    FirstName AS [First Name],
    LastName AS [Last Name],
    PhoneNumber AS [Egyptian Mobile]
FROM [identity].[Users]
WHERE
    PhoneNumber LIKE N'+2010%'
    OR PhoneNumber LIKE N'+2011%'
    OR PhoneNumber LIKE N'+2012%'
    OR PhoneNumber LIKE N'+2015%'
ORDER BY Id;
GO
