
USE [LmsTrainingLab];
GO

SELECT
    DB_NAME() AS CurrentDatabase,
    COUNT(*) AS TotalUsers,

    SUM(CASE
        WHEN UNICODE(LEFT(Email, 1)) = 32
        THEN 1 ELSE 0
    END) AS LeadingSpaces,

    SUM(CASE
        WHEN DATALENGTH(Email) > LEN(Email) * 2
        THEN 1 ELSE 0
    END) AS TrailingSpaces,

    SUM(CASE
        WHEN Email LIKE N' %'
        THEN 1 ELSE 0
    END) AS LeadingSpacePattern,

    SUM(CASE
        WHEN Email LIKE N'% '
        THEN 1 ELSE 0
    END) AS TrailingSpacePattern

FROM [identity].[Users];
GO
