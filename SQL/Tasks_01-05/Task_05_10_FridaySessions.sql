
USE [LmsTrainingLab];
GO

-- Task 5.10
-- Find all attendance sessions held on Friday

SET LANGUAGE English;

SELECT
    Id AS [Session ID],
    SectionId AS [Section ID],
    SessionDate AS [Session Date],
    StartsAtUtc AS [Start Time UTC],
    EndsAtUtc AS [End Time UTC],
    Topic
FROM attendance.AttendanceSessions
WHERE DATENAME(WEEKDAY, SessionDate) = 'Friday'
ORDER BY SessionDate ASC, StartsAtUtc ASC;
GO
