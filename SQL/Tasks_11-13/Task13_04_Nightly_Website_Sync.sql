
USE [LmsTrainingLab];
GO

-- Task 13.4: Nightly Website Course Catalog Sync

DECLARE @SyncChanges TABLE
(
    SyncAction NVARCHAR(10),
    CourseId INT,
    OldCode VARCHAR(50),
    NewCode VARCHAR(50),
    OldTitle NVARCHAR(200),
    NewTitle NVARCHAR(200),
    OldCreditHours DECIMAL(5,2),
    NewCreditHours DECIMAL(5,2),
    OldVisibility BIT,
    NewVisibility BIT
);

-- Single MERGE statement for the complete synchronization

MERGE [website].[CourseCatalog] AS Target
USING
(
    SELECT
        Id,
        Code,
        Title,
        CreditHours,
        IsActive
    FROM [academic].[Courses]
) AS Source

ON Target.CourseId = Source.Id

-- Update only when source data or visibility changes
WHEN MATCHED AND
(
       Target.Code <> Source.Code
    OR Target.Title <> Source.Title
    OR Target.CreditHours <> Source.CreditHours
    OR Target.IsVisible <> Source.IsActive
)
THEN
    UPDATE SET
        Target.Code = Source.Code,
        Target.Title = Source.Title,
        Target.CreditHours = Source.CreditHours,
        Target.IsVisible = Source.IsActive,
        Target.SyncedAtUtc = SYSUTCDATETIME()

-- Insert only new active courses
WHEN NOT MATCHED BY TARGET
     AND Source.IsActive = 1
THEN
    INSERT
    (
        CourseId,
        Code,
        Title,
        CreditHours,
        IsVisible,
        SyncedAtUtc
    )
    VALUES
    (
        Source.Id,
        Source.Code,
        Source.Title,
        Source.CreditHours,
        1,
        SYSUTCDATETIME()
    )

OUTPUT
    $action,
    inserted.CourseId,
    deleted.Code,
    inserted.Code,
    deleted.Title,
    inserted.Title,
    deleted.CreditHours,
    inserted.CreditHours,
    deleted.IsVisible,
    inserted.IsVisible

INTO @SyncChanges;

-- Summary of changes in this run
SELECT
    SyncAction,
    COUNT(*) AS TotalChanges
FROM @SyncChanges
GROUP BY SyncAction
ORDER BY SyncAction;

-- Detailed change report
SELECT *
FROM @SyncChanges
ORDER BY CourseId;

-- Final catalog verification
SELECT
    COUNT(*) AS TotalCatalogCourses,
    SUM(CASE WHEN IsVisible = 1 THEN 1 ELSE 0 END)
        AS VisibleCourses,
    SUM(CASE WHEN IsVisible = 0 THEN 1 ELSE 0 END)
        AS HiddenCourses
FROM [website].[CourseCatalog];
GO
