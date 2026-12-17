
USE [LmsTrainingLab];
GO

-- Create Website Schema
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'website'
)
BEGIN
    EXEC('CREATE SCHEMA website');
END;
GO

-- Create Website Course Catalog
IF OBJECT_ID(
    N'[website].[CourseCatalog]', N'U'
) IS NULL
BEGIN
    CREATE TABLE [website].[CourseCatalog]
    (
        CourseId INT NOT NULL PRIMARY KEY,
        Code VARCHAR(50) NOT NULL,
        Title NVARCHAR(200) NOT NULL,
        CreditHours DECIMAL(5,2) NOT NULL,
        IsVisible BIT NOT NULL,
        SyncedAtUtc DATETIME2(7) NOT NULL
    );
END;
GO

-- Verify table structure
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'website'
  AND TABLE_NAME = 'CourseCatalog'
ORDER BY ORDINAL_POSITION;
GO
