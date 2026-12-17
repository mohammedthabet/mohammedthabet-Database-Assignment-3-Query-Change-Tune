USE [LmsTrainingLab];
GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.8 BEFORE: function applied to indexed datetime column
SELECT Id, InvoiceId, Amount, PaidAtUtc
FROM [finance].[Payments]
WHERE CONVERT(date, PaidAtUtc) = CONVERT(date, '2026-10-31');

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
