
USE [LmsTrainingLab];
GO

-- Task 2.5
-- Create Teaching Assistant Role

IF NOT EXISTS
(
    SELECT 1
    FROM [identity].[Roles]
    WHERE Code = 'TEACHING_ASSISTANT'
)
BEGIN
    INSERT INTO [identity].[Roles]
    (
        Code,
        Name,
        Description
    )
    OUTPUT
        inserted.Id,
        inserted.Code,
        inserted.Name,
        inserted.Description,
        inserted.IsSystem,
        inserted.IsDeleted
    VALUES
    (
        'TEACHING_ASSISTANT',
        N'Teaching Assistant',
        N'Role for teaching assistants.'
    );
END
ELSE
BEGIN
    SELECT *
    FROM [identity].[Roles]
    WHERE Code = 'TEACHING_ASSISTANT';
END;
GO
