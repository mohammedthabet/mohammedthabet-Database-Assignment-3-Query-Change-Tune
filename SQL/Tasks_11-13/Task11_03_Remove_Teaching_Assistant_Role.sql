
-- Task 11.3: Remove Teaching Assistant Role

USE [LmsTrainingLab];
GO

SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Step 1: Verify that no users are assigned to this role
    IF EXISTS (
        SELECT 1
        FROM [identity].[UserRoles]
        WHERE RoleId = 6
    )
        THROW 50001, 'Role still has user assignments.', 1;

    -- Step 2: Delete the cancelled role
    DELETE FROM [identity].[Roles]
    WHERE Id = 6
      AND Code = 'TEACHING_ASSISTANT'
      AND IsSystem = 0
      AND IsDeleted = 0;

    DECLARE @DeletedRows INT = @@ROWCOUNT;

    -- Step 3: Ensure exactly one role was deleted
    IF @DeletedRows <> 1
        THROW 50002, 'Expected exactly one role to be deleted.', 1;

    COMMIT TRANSACTION;

    SELECT @DeletedRows AS DeletedRoles;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- Step 4: Verify that the role no longer exists
SELECT *
FROM [identity].[Roles]
WHERE Id = 6;
GO
