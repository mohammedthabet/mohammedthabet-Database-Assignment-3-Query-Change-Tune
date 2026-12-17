
USE [LmsTrainingLab];
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Set the user performing the change
    EXEC sys.sp_set_session_context
        @key = N'ActorUserId',
        @value = 4;

    -- Create a temporary audit trigger
    EXEC(N'
    CREATE TRIGGER [academic].[TR_Task12_AuditPassingScore]
    ON [academic].[Courses]
    AFTER UPDATE
    AS
    BEGIN
        SET NOCOUNT ON;

        IF UPDATE(PassingScore)
        BEGIN
            INSERT INTO [operations].[AuditLogs]
            (
                OccurredAtUtc,
                ActorUserId,
                ActionCode,
                EntitySchema,
                EntityName,
                EntityKey,
                CorrelationId,
                OldValuesJson,
                NewValuesJson,
                ClientIpAddress
            )
            SELECT
                SYSUTCDATETIME(),
                TRY_CONVERT(BIGINT, SESSION_CONTEXT(N''ActorUserId'')),
                ''PASS_MARK_CHANGED'',
                N''academic'',
                N''Courses'',
                CONVERT(NVARCHAR(50), i.Id),
                NULL,
                CONCAT(
                    N''{"PassingScore":'',
                    CONVERT(VARCHAR(30), d.PassingScore),
                    N''}''
                ),
                CONCAT(
                    N''{"PassingScore":'',
                    CONVERT(VARCHAR(30), i.PassingScore),
                    N''}''
                ),
                NULL
            FROM inserted i
            INNER JOIN deleted d
                ON i.Id = d.Id
            WHERE i.PassingScore <> d.PassingScore;
        END
    END;
    ');

    -- Update DSAI courses from 65 to 70
    UPDATE [academic].[Courses]
    SET PassingScore = 70.00
    WHERE DepartmentId = 18
      AND PassingScore = 65.00;

    DECLARE @UpdatedRows INT = @@ROWCOUNT;

    IF @UpdatedRows = 0
        THROW 50010, 'No eligible courses were updated.', 1;

    -- Remove the temporary trigger
    DROP TRIGGER [academic].[TR_Task12_AuditPassingScore];

    -- Clear session context
    EXEC sys.sp_set_session_context
        @key = N'ActorUserId',
        @value = NULL;

    COMMIT TRANSACTION;

    SELECT @UpdatedRows AS UpdatedCourses;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    EXEC sys.sp_set_session_context
        @key = N'ActorUserId',
        @value = NULL;

    THROW;

END CATCH;
GO

-- Verify course update
SELECT
    Id,
    Code,
    Title,
    PassingScore
FROM [academic].[Courses]
WHERE DepartmentId = 18;
GO

-- Verify audit history
SELECT TOP (5)
    Id,
    OccurredAtUtc,
    ActorUserId,
    ActionCode,
    EntityKey,
    OldValuesJson,
    NewValuesJson
FROM [operations].[AuditLogs]
WHERE EntitySchema = N'academic'
  AND EntityName = N'Courses'
  AND EntityKey = N'203'
  AND ActionCode = 'PASS_MARK_CHANGED'
ORDER BY Id DESC;
GO
