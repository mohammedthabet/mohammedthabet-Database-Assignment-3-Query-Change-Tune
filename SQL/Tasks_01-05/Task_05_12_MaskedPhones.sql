
USE [LmsTrainingLab];
GO

-- Task 5.12
-- Mask phone numbers, show first 3 and last 2 characters

SELECT
    Id AS [User ID],
    FirstName AS [First Name],
    LastName AS [Last Name],
    PhoneNumber AS [Original Phone],
    CASE
        WHEN PhoneNumber IS NULL THEN NULL
        WHEN LEN(PhoneNumber) <= 5 THEN
            REPLICATE('*', LEN(PhoneNumber))
        ELSE
            LEFT(PhoneNumber, 3)
            + REPLICATE('*', LEN(PhoneNumber) - 5)
            + RIGHT(PhoneNumber, 2)
    END AS [Masked Phone]
FROM [identity].[Users]
ORDER BY Id;
GO
