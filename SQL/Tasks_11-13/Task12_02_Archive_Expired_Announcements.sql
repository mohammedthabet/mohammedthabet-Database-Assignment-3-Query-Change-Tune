
USE [LmsTrainingLab];
GO

-- Task 12.2: Archive Expired Announcements

-- Step 1: Create Archive Table
IF OBJECT_ID(
    N'[communication].[AnnouncementsArchive]', N'U'
) IS NULL
BEGIN
    CREATE TABLE [communication].[AnnouncementsArchive]
    (
        ArchiveId BIGINT IDENTITY(1,1) PRIMARY KEY,
        AnnouncementId BIGINT NOT NULL,
        SectionId BIGINT NULL,
        Title NVARCHAR(200) NOT NULL,
        Body NVARCHAR(MAX) NOT NULL,
        PublishedAtUtc DATETIME2(0) NULL,
        ExpiresAtUtc DATETIME2(0) NULL,
        CreatedByUserId BIGINT NOT NULL,
        CreatedAtUtc DATETIME2(0) NOT NULL,
        UpdatedAtUtc DATETIME2(0) NOT NULL,
        Status TINYINT NOT NULL,
        ArchivedAtUtc DATETIME2(0) NOT NULL
    );
END;
GO

-- Step 2: Archive and Delete in One Statement

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @ArchivedRows INT;

    DELETE FROM [communication].[Announcements]
    OUTPUT
        deleted.Id,
        deleted.SectionId,
        deleted.Title,
        deleted.Body,
        deleted.PublishedAtUtc,
        deleted.ExpiresAtUtc,
        deleted.CreatedByUserId,
        deleted.CreatedAtUtc,
        deleted.UpdatedAtUtc,
        deleted.Status,
        SYSUTCDATETIME()
    INTO [communication].[AnnouncementsArchive]
    (
        AnnouncementId,
        SectionId,
        Title,
        Body,
        PublishedAtUtc,
        ExpiresAtUtc,
        CreatedByUserId,
        CreatedAtUtc,
        UpdatedAtUtc,
        Status,
        ArchivedAtUtc
    )
    WHERE ExpiresAtUtc < DATEADD(
        MONTH, -6, SYSUTCDATETIME()
    );

    SET @ArchivedRows = @@ROWCOUNT;

    COMMIT TRANSACTION;

    SELECT @ArchivedRows AS ArchivedAnnouncements;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- Step 3: Verify Archive
SELECT
    COUNT(*) AS TotalArchivedAnnouncements
FROM [communication].[AnnouncementsArchive];
GO

-- Step 4: Verify No Eligible Announcements Remain
SELECT
    COUNT(*) AS RemainingExpiredAnnouncements
FROM [communication].[Announcements]
WHERE ExpiresAtUtc < DATEADD(
    MONTH, -6, SYSUTCDATETIME()
);
GO
