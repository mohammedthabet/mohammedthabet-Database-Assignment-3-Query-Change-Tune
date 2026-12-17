
USE [LmsTrainingLab];
GO

-- Task 5.8
-- Find all payments received during October 2026

SELECT
    Id AS [Payment ID],
    InvoiceId AS [Invoice ID],
    Amount,
    CurrencyCode AS [Currency],
    PaidAtUtc AS [Payment Date UTC],
    PaymentMethodId AS [Payment Method],
    Status
FROM finance.Payments
WHERE PaidAtUtc >= '2026-10-01'
  AND PaidAtUtc < '2026-11-01'
ORDER BY PaidAtUtc ASC;
GO
