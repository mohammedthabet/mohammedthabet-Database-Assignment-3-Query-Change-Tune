
USE [LmsTrainingLab];
GO

-- Task 5.14
-- Format lesson estimated duration

SELECT
    Id AS [Lesson ID],
    Title AS [Lesson Title],
    EstimatedMinutes AS [Estimated Minutes],
    CASE
        WHEN EstimatedMinutes IS NULL THEN 'Not set'

        WHEN EstimatedMinutes >= 60
             AND EstimatedMinutes % 60 = 0
        THEN
            CONCAT(EstimatedMinutes / 60, ' h')

        WHEN EstimatedMinutes >= 60
        THEN
            CONCAT(
                EstimatedMinutes / 60,
                ' h ',
                EstimatedMinutes % 60,
                ' min'
            )

        ELSE
            CONCAT(EstimatedMinutes, ' min')
    END AS [Lesson Duration]
FROM content.Lessons
ORDER BY SortOrder ASC, Id ASC;
GO
