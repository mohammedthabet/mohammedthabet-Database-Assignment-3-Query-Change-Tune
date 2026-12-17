
USE [LmsTrainingLab];
GO

-- Task 3.1
-- Create independent invoice number sequence

IF NOT EXISTS
(
    SELECT 1
    FROM sys.sequences
    WHERE name = 'InvoiceNumberSequence'
      AND schema_id = SCHEMA_ID('finance')
)
BEGIN
    EXEC
    (
        'CREATE SEQUENCE finance.InvoiceNumberSequence
         AS BIGINT
         START WITH 1
         INCREMENT BY 1
         NO CYCLE
         CACHE 50;'
    );
END;
GO

-- Verify sequence creation without consuming a number
SELECT
    SCHEMA_NAME(schema_id) AS SchemaName,
    name AS SequenceName,
    start_value,
    increment,
    current_value,
    is_cycling
FROM sys.sequences
WHERE name = 'InvoiceNumberSequence'
  AND schema_id = SCHEMA_ID('finance');
GO
