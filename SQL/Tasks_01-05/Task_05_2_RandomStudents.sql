
USE [LmsTrainingLab];
GO

-- Task 5.2
-- Select 5 random students for satisfaction survey

SELECT TOP (5)
    Id AS [Student ID],
    StudentNumber AS [Student Number],
    UserId AS [User ID]
FROM [identity].[StudentProfiles]
ORDER BY NEWID();
GO
