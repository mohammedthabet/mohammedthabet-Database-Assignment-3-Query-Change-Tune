USE [LmsTrainingLab];
GO

-- Check source courses
SELECT
    COUNT(*) AS TotalCourses,
    SUM(CASE WHEN IsActive = 1 THEN 1 ELSE 0 END) AS ActiveCourses,
    SUM(CASE WHEN IsActive = 0 THEN 1 ELSE 0 END) AS InactiveCourses
FROM [academic].[Courses];
GO

-- Check website catalog
SELECT
    COUNT(*) AS ExistingCatalogCourses
FROM [website].[CourseCatalog];
GO

-- Check column lengths
SELECT
    MAX(LEN(Code)) AS MaxCodeLength,
    MAX(LEN(Title)) AS MaxTitleLength,
    MAX(CreditHours) AS MaxCreditHours
FROM [academic].[Courses];
GO