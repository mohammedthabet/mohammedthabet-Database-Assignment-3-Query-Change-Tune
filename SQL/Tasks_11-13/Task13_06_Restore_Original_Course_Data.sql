
USE [LmsTrainingLab];
GO

BEGIN TRANSACTION;

-- Restore original title of CS101
UPDATE [academic].[Courses]
SET Title = N'Programming Fundamentals'
WHERE Id = 1;

-- Restore original active status of CS102
UPDATE [academic].[Courses]
SET IsActive = 1
WHERE Id = 2;

COMMIT TRANSACTION;
GO

-- Verify original source data
SELECT
    Id,
    Code,
    Title,
    CreditHours,
    IsActive
FROM [academic].[Courses]
WHERE Id IN (1, 2);
GO
