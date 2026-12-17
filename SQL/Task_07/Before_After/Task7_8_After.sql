USE [LmsTrainingLab];
GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- Task 7.8 AFTER: SARGable half-open range; same date and result set
DECLARE @StartDate datetime2(7) = '2026-10-31T00:00:00';
DECLARE @EndDate   datetime2(7) = DATEADD(DAY, 1, @StartDate);

SELECT Id, InvoiceId, Amount, PaidAtUtc
FROM [finance].[Payments]
WHERE PaidAtUtc >= @StartDate
  AND PaidAtUtc <  @EndDate;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
