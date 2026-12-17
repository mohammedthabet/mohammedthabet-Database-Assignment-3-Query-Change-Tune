
USE [LmsTrainingLab];
GO

-- Task 2.4
-- Create a general announcement for all students

IF NOT EXISTS
(
    SELECT 1
    FROM communication.Announcements
    WHERE SectionId IS NULL
      AND Title = N'Summer 2027 Registration'
)
BEGIN
    INSERT INTO communication.Announcements
    (
        SectionId,
        Title,
        Body,
        PublishedAtUtc,
        ExpiresAtUtc,
        CreatedByUserId,
        Status
    )
    OUTPUT
        inserted.Id,
        inserted.SectionId,
        inserted.Title,
        inserted.Body,
        inserted.PublishedAtUtc,
        inserted.CreatedByUserId,
        inserted.Status
    VALUES
    (
        NULL,
        N'Summer 2027 Registration',
        N'Registration for Summer 2027 opens on May 1, 2027. All students are invited to register.',
        SYSUTCDATETIME(),
        NULL,
        4,
        2
    );
END
ELSE
BEGIN
    SELECT *
    FROM communication.Announcements
    WHERE SectionId IS NULL
      AND Title = N'Summer 2027 Registration';
END;
GO
