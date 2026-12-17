USE [LmsTrainingLab];
GO

SELECT
    c.name AS ColumnName,
    TYPE_NAME(c.user_type_id) AS DataType,
    c.max_length AS MaxLength,
    c.precision,
    c.scale,
    c.is_nullable AS IsNullable,
    c.is_identity AS IsIdentity
FROM sys.columns c
WHERE c.object_id =
    OBJECT_ID(N'[communication].[Announcements]')
ORDER BY c.column_id;
GO