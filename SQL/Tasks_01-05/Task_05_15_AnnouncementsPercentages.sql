
USE [LmsTrainingLab];
GO

-- Task 5.15
-- Find announcements mentioning percentages

SELECT
    Id AS [Announcement ID],
    Title AS [Announcement Title],
    Body AS [Announcement Body],
    PublishedAtUtc AS [Published Date]
FROM communication.Announcements
WHERE
    Title LIKE '%[%]%'
    OR Body LIKE '%[%]%'
ORDER BY PublishedAtUtc DESC;
GO
