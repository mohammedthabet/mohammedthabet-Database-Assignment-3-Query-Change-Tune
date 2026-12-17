
USE [LmsTrainingLab];
GO

-- Task 5.6
-- List distinct email providers alphabetically

SELECT DISTINCT
    SUBSTRING(
        Email,
        CHARINDEX('@', Email) + 1,
        LEN(Email)
    ) AS [Email Provider]
FROM [identity].[Users]
ORDER BY [Email Provider] ASC;
GO
