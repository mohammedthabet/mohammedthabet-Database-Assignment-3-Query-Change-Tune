
USE [LmsTrainingLab];
GO

-- Task 13: Prepare synchronization test

BEGIN TRANSACTION;

-- Rename Course 1
UPDATE [academic].[Courses]
SET Title = N'Programming Fundamentals - Updated'
WHERE Id = 1;

-- Deactivate Course 2
UPDATE [academic].[Courses]
SET IsActive = 0
WHERE Id = 2;

COMMIT TRANSACTION;
GO

-- Verify test changes
SELECT
    Id,
    Code,
    Title,
    CreditHours,
    IsActive
FROM [academic].[Courses]
WHERE Id IN (1, 2);
GO
