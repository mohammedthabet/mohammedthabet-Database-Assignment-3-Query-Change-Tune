
USE [LmsTrainingLab];
GO

-- Task 5.22
-- Get the latest 10 payments

SELECT TOP (10)
    Id AS [Payment ID],
    InvoiceId AS [Invoice ID],
    Amount AS [Payment Amount],
    CurrencyCode AS [Currency],
    PaidAtUtc AS [Payment Date UTC],
    PaymentMethodId AS [Payment Method],
    Status
FROM finance.Payments
ORDER BY
    PaidAtUtc DESC,
    Id DESC;
GO
