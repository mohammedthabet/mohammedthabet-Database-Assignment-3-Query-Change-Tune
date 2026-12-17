
USE [LmsTrainingLab];
GO

-- Task 5.9
-- Payments between midnight and 5 AM Cairo time

SELECT
    Id AS [Payment ID],
    InvoiceId AS [Invoice ID],
    Amount,
    CurrencyCode AS [Currency],
    (PaidAtUtc AT TIME ZONE 'UTC')
        AT TIME ZONE 'Egypt Standard Time' AS [Cairo Payment Time]
FROM finance.Payments
WHERE
    CONVERT(
        TIME,
        (PaidAtUtc AT TIME ZONE 'UTC')
            AT TIME ZONE 'Egypt Standard Time'
    ) >= '00:00:00'
    AND
    CONVERT(
        TIME,
        (PaidAtUtc AT TIME ZONE 'UTC')
            AT TIME ZONE 'Egypt Standard Time'
    ) < '05:00:00'
ORDER BY PaidAtUtc;
GO
