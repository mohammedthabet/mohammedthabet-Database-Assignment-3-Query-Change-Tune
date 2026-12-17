USE [LmsTrainingLab];
GO
-- Task 11.5: safely remove only the practice table created for Task 8.
SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;
    IF OBJECT_ID(N'dbo.Task8_SpillLab', N'U') IS NOT NULL
        DROP TABLE [dbo].[Task8_SpillLab];
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO

-- Final verification
SELECT OBJECT_ID(N'dbo.Task8_SpillLab', N'U') AS RemainingTask8Table;
SELECT OBJECT_ID(N'finance.PaymentStaging', N'U') AS PaymentStagingTableId;
IF OBJECT_ID(N'finance.PaymentStaging', N'U') IS NOT NULL
    SELECT COUNT(*) AS RemainingStagingPayments FROM [finance].[PaymentStaging];
GO
