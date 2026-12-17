
USE [LmsTrainingLab];
GO

-- Task 3.2
-- Create a new invoice using the sequence

DECLARE @NowUtc DATETIME2 = SYSUTCDATETIME();
DECLARE @SequenceNumber BIGINT;
DECLARE @InvoiceNumber VARCHAR(30);

IF NOT EXISTS
(
    SELECT 1
    FROM finance.Invoices
    WHERE StudentId = 1
      AND TermId = 13
      AND InvoiceNumber LIKE 'LAB-INV-2026-%'
)
BEGIN
    SET @SequenceNumber =
        NEXT VALUE FOR finance.InvoiceNumberSequence;

    SET @InvoiceNumber =
        'LAB-INV-2026-' +
        RIGHT(
            '000000' + CAST(@SequenceNumber AS VARCHAR(20)),
            6
        );

    INSERT INTO finance.Invoices
    (
        InvoiceNumber,
        StudentId,
        TermId,
        CurrencyCode,
        IssuedAtUtc,
        DueAtUtc,
        TotalAmount,
        PaidAmount
    )
    OUTPUT
        inserted.Id,
        inserted.InvoiceNumber,
        inserted.StudentId,
        inserted.TermId,
        inserted.CurrencyCode,
        inserted.IssuedAtUtc,
        inserted.DueAtUtc,
        inserted.TotalAmount,
        inserted.PaidAmount,
        inserted.Status
    VALUES
    (
        @InvoiceNumber,
        1,
        13,
        'EGP',
        @NowUtc,
        DATEADD(DAY, 30, @NowUtc),
        4500,
        0
    );
END
ELSE
BEGIN
    PRINT 'Invoice already exists. No duplicate inserted.';
END;
GO
