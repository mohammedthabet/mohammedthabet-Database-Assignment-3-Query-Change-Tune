
USE [LmsTrainingLab];
GO

-- Task 5.24
-- Overdue invoices summary

SELECT TOP (12)
    CONVERT(CHAR(7), DueAtUtc, 126) AS [Due Month],

    CurrencyCode AS [Currency],

    CASE
        WHEN PaidAmount = 0 THEN 'Not Paid'
        ELSE 'Partially Paid'
    END AS [Payment State],

    COUNT(*) AS [Invoice Count],

    SUM(TotalAmount - PaidAmount) AS [Total Outstanding]

FROM finance.Invoices

WHERE
    DueAtUtc < SYSUTCDATETIME()
    AND PaidAmount < TotalAmount

GROUP BY
    CONVERT(CHAR(7), DueAtUtc, 126),
    CurrencyCode,
    CASE
        WHEN PaidAmount = 0 THEN 'Not Paid'
        ELSE 'Partially Paid'
    END

ORDER BY
    [Due Month] DESC,
    [Currency] ASC,
    [Payment State] ASC;
GO
