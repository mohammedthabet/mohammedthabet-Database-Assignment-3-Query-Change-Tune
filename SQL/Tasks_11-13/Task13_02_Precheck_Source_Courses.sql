USE [LmsTrainingLab];
GO

-- 1. Check course distribution
SELECT
    IsActive,
    COUNT(*) AS TotalCourses
FROM [academic].[Courses]
GROUP BY IsActive;
GO

-- 2. Inspect sample courses
SELECT TOP (10)
    Id,
    DepartmentId,
    Code,
    Title,
    CreditHours,
    IsActive
FROM [academic].[Courses]
ORDER BY Id;
GO

-- 3. Check duplicate course codes
SELECT
    Code,
    COUNT(*) AS DuplicateCount
FROM [academic].[Courses]
GROUP BY Code
HAVING COUNT(*) > 1;
GO