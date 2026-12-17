
USE [LmsTrainingLab];
GO

-- Task 5.23
-- Top 10 longest unique published lesson titles

SELECT TOP (10)
    UPPER(TRIM(Title)) AS [Lesson Title],

    LEN(TRIM(Title)) AS [Title Length],

    MAX(EstimatedMinutes) AS [Estimated Minutes],

    CASE
        WHEN MAX(EstimatedMinutes) IS NULL
            THEN 'Not set'

        WHEN MAX(EstimatedMinutes) <= 15
            THEN 'Quick'

        WHEN MAX(EstimatedMinutes) <= 45
            THEN 'Standard'

        ELSE 'Long'
    END AS [Lesson Duration]

FROM content.Lessons
WHERE IsPublished = 1
  AND LEN(TRIM(Title)) > 40

GROUP BY
    UPPER(TRIM(Title)),
    LEN(TRIM(Title))

ORDER BY
    [Title Length] DESC,
    [Lesson Title] ASC;
GO
