
USE LmsTrainingLab;
GO

BEGIN TRANSACTION;

UPDATE delivery.Enrollments
SET FinalGrade =
    CASE
        WHEN FinalScore >= 90 THEN 'A'
        WHEN FinalScore >= 80 THEN 'B'
        WHEN FinalScore >= 70 THEN 'C'
        WHEN FinalScore >= 60 THEN 'D'
        ELSE 'F'
    END
WHERE EnrollmentStatusId = 4
  AND FinalScore IS NOT NULL
  AND
  (
      FinalGrade IS NULL
      OR FinalGrade <>
          CASE
              WHEN FinalScore >= 90 THEN 'A'
              WHEN FinalScore >= 80 THEN 'B'
              WHEN FinalScore >= 70 THEN 'C'
              WHEN FinalScore >= 60 THEN 'D'
              ELSE 'F'
          END
  );

SELECT @@ROWCOUNT AS UpdatedRows;

COMMIT TRANSACTION;
GO

SELECT
    FinalGrade,
    COUNT(*) AS TotalRows,
    MIN(FinalScore) AS MinScore,
    MAX(FinalScore) AS MaxScore
FROM delivery.Enrollments
WHERE EnrollmentStatusId = 4
  AND FinalScore IS NOT NULL
GROUP BY FinalGrade
ORDER BY FinalGrade;
GO