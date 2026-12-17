
USE [LmsTrainingLab];
GO

-- Task 5.17
-- Find the top 10 percent of payments by amount

SELECT TOP (10) PERCENT
    Id AS [Payment ID],
    InvoiceId AS [Invoice ID],
    Amount AS [Payment Amount],
    CurrencyCode AS [Currency],
    PaidAtUtc AS [Payment Date]
FROM finance.Payments
ORDER BY Amount DESC;
GO
