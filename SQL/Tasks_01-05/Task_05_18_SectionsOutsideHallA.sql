
USE [LmsTrainingLab];
GO

-- Task 5.18
-- Find all sections outside Hall A,
-- including sections without a location

SELECT
    Id AS [Section ID],
    CourseId AS [Course ID],
    TermId AS [Term ID],
    SectionCode AS [Section Code],
    Capacity,
    Location,
    DeliveryMode AS [Delivery Mode],
    Status
FROM delivery.Sections
WHERE
    Location <> N'Hall A'
    OR Location IS NULL
ORDER BY Id;
GO
