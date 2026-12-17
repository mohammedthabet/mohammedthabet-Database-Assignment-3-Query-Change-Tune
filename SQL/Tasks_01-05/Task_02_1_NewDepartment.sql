
USE [LmsTrainingLab];
GO

-- Task 2.1
-- Create Data Science & Artificial Intelligence Department

INSERT INTO academic.Departments
(
    Code,
    Name
)
OUTPUT
    inserted.Id,
    inserted.Code,
    inserted.Name,
    inserted.IsActive
VALUES
(
    'DSAI',
    N'Data Science & Artificial Intelligence'
);
GO
