
USE [LmsTrainingLab];
GO

-- Task 1.1, 1.2, 1.3

DROP TABLE IF EXISTS #OverdueInvoices;

DECLARE @NowUtc DATETIME2 = SYSUTCDATETIME();

SELECT
    i.Id AS InvoiceId,
    i.InvoiceNumber,

    (
        SELECT sp.StudentNumber
        FROM [identity].[StudentProfiles] AS sp
        WHERE sp.Id = i.StudentId
    ) AS StudentNumber,

    (
        SELECT CONCAT(u.FirstName, N' ', u.LastName)
        FROM [identity].[Users] AS u
        WHERE u.Id = (
            SELECT sp.UserId
            FROM [identity].[StudentProfiles] AS sp
            WHERE sp.Id = i.StudentId
        )
    ) AS StudentName,

    i.TotalAmount,
    i.PaidAmount,
    i.TotalAmount - i.PaidAmount AS RemainingAmount,

    DATEDIFF(DAY, i.DueAtUtc, @NowUtc) AS DaysLate,

    CASE
        WHEN i.DueAtUtc < DATEADD(MONTH, -2, @NowUtc)
             OR i.TotalAmount - i.PaidAmount > 10000
            THEN 'Urgent'

        WHEN i.DueAtUtc < DATEADD(MONTH, -1, @NowUtc)
            THEN 'Medium'

        ELSE 'Low'
    END AS Priority

INTO #OverdueInvoices

FROM [finance].[Invoices] AS i

WHERE
    i.DueAtUtc < @NowUtc
    AND i.PaidAmount < i.TotalAmount;

SELECT *
FROM #OverdueInvoices
ORDER BY
    CASE Priority
        WHEN 'Urgent' THEN 1
        WHEN 'Medium' THEN 2
        WHEN 'Low' THEN 3
    END,
    RemainingAmount DESC;
GO
