
USE [LmsTrainingLab];
GO

-- Task 2.2
-- Create Introduction to Data Analysis Course

INSERT INTO academic.Courses
(
    DepartmentId,
    Code,
    Title,
    CreditHours,
    PassingScore
)
OUTPUT
    inserted.Id,
    inserted.DepartmentId,
    inserted.Code,
    inserted.Title,
    inserted.CreditHours,
    inserted.PassingScore
SELECT
    d.Id,
    'DSAI-101',
    N'Introduction to Data Analysis',
    3,
    60
FROM academic.Departments AS d
WHERE d.Code = 'DSAI'
AND NOT EXISTS
(
    SELECT 1
    FROM academic.Courses AS c
    WHERE c.Code = 'DSAI-101'
);
GO
