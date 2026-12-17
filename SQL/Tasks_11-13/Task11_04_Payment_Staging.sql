
USE [LmsTrainingLab];
GO

-- Task 11.4: Create Payment Staging Table

IF OBJECT_ID(N'[finance].[PaymentStaging]', N'U') IS NULL
BEGIN
    CREATE TABLE [finance].[PaymentStaging]
    (
        StagingId BIGINT IDENTITY(1,1) PRIMARY KEY,
        InvoiceId BIGINT NOT NULL,
        PaymentMethodId TINYINT NOT NULL,
        Amount DECIMAL(12,2) NOT NULL,
        CurrencyCode CHAR(3) NOT NULL,
        ExternalReference NVARCHAR(200) NULL,
        PaidAtUtc DATETIME2 NULL,
        CreatedByUserId BIGINT NOT NULL,
        CreatedAtUtc DATETIME2 NOT NULL,
        Kind TINYINT NOT NULL,
        Status TINYINT NOT NULL
    );
END;
GO

-- Task 11.4: Load Three Payments

INSERT INTO [finance].[PaymentStaging]
(
    InvoiceId,
    PaymentMethodId,
    Amount,
    CurrencyCode,
    ExternalReference,
    PaidAtUtc,
    CreatedByUserId,
    CreatedAtUtc,
    Kind,
    Status
)
VALUES
(
    146797, 1, 140.00, 'EGP',
    N'STG-PAY-001', SYSUTCDATETIME(),
    4, SYSUTCDATETIME(), 2, 2
),
(
    146798, 1, 157.00, 'EGP',
    N'STG-PAY-002', SYSUTCDATETIME(),
    4, SYSUTCDATETIME(), 2, 2
),
(
    146741, 1, 172.00, 'EGP',
    N'STG-PAY-003', SYSUTCDATETIME(),
    4, SYSUTCDATETIME(), 2, 2
);
GO

-- Verify loaded payments before emptying

SELECT *
FROM [finance].[PaymentStaging];

SELECT COUNT(*) AS PaymentsBeforeTruncate
FROM [finance].[PaymentStaging];
GO

-- Task 11.4: Empty Staging Table

TRUNCATE TABLE [finance].[PaymentStaging];
GO

-- Verify staging table is empty

SELECT COUNT(*) AS PaymentsAfterTruncate
FROM [finance].[PaymentStaging];
GO
