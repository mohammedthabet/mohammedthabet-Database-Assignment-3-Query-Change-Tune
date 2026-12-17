
USE [LmsTrainingLab];
GO

-- Task 3.3
-- Test sequence behavior after transaction rollback

DECLARE @ReservedNumber BIGINT;
DECLARE @NextNumber BIGINT;

BEGIN TRANSACTION;

SET @ReservedNumber =
    NEXT VALUE FOR finance.InvoiceNumberSequence;

ROLLBACK TRANSACTION;

SET @NextNumber =
    NEXT VALUE FOR finance.InvoiceNumberSequence;

SELECT
    @ReservedNumber AS NumberConsumedInsideTransaction,
    @NextNumber AS NextNumberAfterRollback,
    @NextNumber - @ReservedNumber AS Difference;
GO
