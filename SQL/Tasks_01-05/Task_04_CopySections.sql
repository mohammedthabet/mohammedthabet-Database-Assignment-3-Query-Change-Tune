
USE [LmsTrainingLab];
GO

-- Task 4
-- Copy all Fall 2027 sections into Summer 2027

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @ExpectedCount INT;
    DECLARE @InsertedCount INT;

    -- Count source sections
    SELECT @ExpectedCount = COUNT(*)
    FROM delivery.Sections
    WHERE TermId = 12;

    -- Prevent duplicate execution
    IF EXISTS
    (
        SELECT 1
        FROM delivery.Sections
        WHERE TermId = 13
    )
    BEGIN
        THROW 50001,
        'Summer 2027 already contains sections. Copy cancelled.',
        1;
    END;

    -- Copy all sections
    INSERT INTO delivery.Sections
    (
        CourseId,
        TermId,
        SectionCode,
        Capacity,
        Location,
        DeliveryMode,
        Status
    )
    SELECT
        CourseId,
        13,
        SectionCode,
        Capacity,
        Location,
        DeliveryMode,
        Status
    FROM delivery.Sections
    WHERE TermId = 12;

    SET @InsertedCount = @@ROWCOUNT;

    -- Validate inserted count
    IF @InsertedCount <> @ExpectedCount
    BEGIN
        THROW 50002,
        'Inserted count does not match source count.',
        1;
    END;

    COMMIT TRANSACTION;

    -- Display results
    SELECT
        @ExpectedCount AS SourceSections,
        @InsertedCount AS InsertedSections,
        (
            SELECT COUNT(*)
            FROM delivery.Sections
            WHERE TermId = 13
        ) AS Summer2027Sections,
        'SUCCESS' AS Result;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO
