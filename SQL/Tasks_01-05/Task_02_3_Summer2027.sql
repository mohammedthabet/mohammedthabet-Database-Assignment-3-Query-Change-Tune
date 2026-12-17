
USE [LmsTrainingLab];
GO

-- Task 2.3
-- Create Summer 2027 Academic Term

IF NOT EXISTS
(
    SELECT 1
    FROM delivery.AcademicTerms
    WHERE AcademicYear = 2027
      AND TermCode = 'SUMMER'
)
BEGIN
    INSERT INTO delivery.AcademicTerms
    (
        AcademicYear,
        TermCode,
        Name,
        StartDate,
        EndDate,
        RegistrationStartDate,
        RegistrationEndDate
    )
    OUTPUT
        inserted.Id,
        inserted.AcademicYear,
        inserted.TermCode,
        inserted.Name,
        inserted.StartDate,
        inserted.EndDate,
        inserted.RegistrationStartDate,
        inserted.RegistrationEndDate,
        inserted.Status
    VALUES
    (
        2027,
        'SUMMER',
        N'Summer 2027',
        '2027-06-15',
        '2027-08-31',
        '2027-05-01',
        '2027-06-10'
    );
END
ELSE
BEGIN
    SELECT *
    FROM delivery.AcademicTerms
    WHERE AcademicYear = 2027
      AND TermCode = 'SUMMER';
END;
GO
