
USE [LmsTrainingLab];
GO

CREATE INDEX IX_Users_Email
ON [identity].[Users] (Email)
INCLUDE (FirstName, LastName);

CREATE INDEX IX_Users_LastName
ON [identity].[Users] (LastName)
INCLUDE (FirstName, Email);

CREATE INDEX IX_Users_CreatedAtUtc
ON [identity].[Users] (CreatedAtUtc)
INCLUDE (Email);

CREATE INDEX IX_Payments_PaidAtUtc
ON [finance].[Payments] (PaidAtUtc)
INCLUDE (InvoiceId, Amount);

CREATE INDEX IX_Invoices_Number
ON [finance].[Invoices] (InvoiceNumber);
GO
