
USE [LmsTrainingLab];
GO

-- Task 5.1
-- Course Catalog

SELECT
    Code AS [Course Code],
    Title AS [Course Title],
    CreditHours AS [Credit Hours]
FROM academic.Courses
ORDER BY
    CreditHours DESC,
    Title ASC;
GO
