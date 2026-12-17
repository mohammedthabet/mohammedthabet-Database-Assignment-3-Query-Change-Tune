
USE [LmsTrainingLab];
GO

-- Task 5.13
-- Extract invoice running number as BIGINT

SELECT
    Id AS [Invoice ID],
    InvoiceNumber AS [Invoice Number],
    TRY_CONVERT(
        BIGINT,
        RIGHT(
            InvoiceNumber,
            CHARINDEX('-', REVERSE(InvoiceNumber)) - 1
        )
    ) AS [Running Number]
FROM finance.Invoices
ORDER BY
    CASE
        WHEN TRY_CONVERT(
            BIGINT,
            RIGHT(
                InvoiceNumber,
                CHARINDEX('-', REVERSE(InvoiceNumber)) - 1
            )
        ) IS NULL THEN 1
        ELSE 0
    END,
    TRY_CONVERT(
        BIGINT,
        RIGHT(
            InvoiceNumber,
            CHARINDEX('-', REVERSE(InvoiceNumber)) - 1
        )
    ) ASC;
GO
