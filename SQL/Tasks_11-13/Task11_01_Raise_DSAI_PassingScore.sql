USE LmsTrainingLab;
GO

BEGIN TRANSACTION;

UPDATE academic.Courses
SET PassingScore = 65
OUTPUT
    deleted.Id,
    deleted.Code,
    deleted.PassingScore AS OldPassingScore,
    inserted.PassingScore AS NewPassingScore
WHERE DepartmentId = 18;

-- Verify the updated data
SELECT
    Id,
    Code,
    Title,
    PassingScore
FROM academic.Courses
WHERE DepartmentId = 18;

COMMIT TRANSACTION;
GO