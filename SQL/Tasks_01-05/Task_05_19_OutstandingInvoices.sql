
USE [LmsTrainingLab];
GO

-- Task 5.19
-- Outstanding invoices report

SELECT
    Id AS [Invoice ID],
    InvoiceNumber AS [Invoice Number],
    TotalAmount AS [Total Amount],
    PaidAmount AS [Paid Amount],

    TotalAmount - PaidAmount AS [Outstanding Amount],

    CASE
        WHEN PaidAmount = 0 THEN 'Not Paid'
        WHEN PaidAmount < TotalAmount THEN 'Partially Paid'
    END AS [Payment State],

    CASE
        WHEN DueAtUtc < SYSUTCDATETIME() THEN 'Overdue'
        ELSE 'Not Overdue'
    END AS [Due Status],

    CAST(
        PaidAmount * 100.0 / NULLIF(TotalAmount, 0)
        AS DECIMAL(5,1)
    ) AS [Percentage Paid]

FROM finance.Invoices
WHERE PaidAmount < TotalAmount
ORDER BY
    TotalAmount - PaidAmount DESC;
GO
