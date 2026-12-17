
USE [LmsTrainingLab];
GO

-- Task 5.16
-- Find the 5 largest invoices including ties

SELECT TOP (5) WITH TIES
    Id AS [Invoice ID],
    InvoiceNumber AS [Invoice Number],
    TotalAmount AS [Invoice Amount],
    CurrencyCode AS [Currency],
    PaidAmount AS [Paid Amount]
FROM finance.Invoices
ORDER BY TotalAmount DESC;
GO
