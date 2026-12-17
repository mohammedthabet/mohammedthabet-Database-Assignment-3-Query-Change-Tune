
USE [LmsTrainingLab];
GO

-- Task 5.21
-- Keyset Pagination: Get the next 50 audit logs

DECLARE @LastSeenId BIGINT = 50000;

SELECT TOP (50)
    Id AS [Audit ID],
    OccurredAtUtc AS [Occurred At UTC],
    ActorUserId AS [Actor User ID],
    ActionCode AS [Action],
    EntitySchema AS [Entity Schema],
    EntityName AS [Entity Name],
    EntityKey AS [Entity Key],
    CorrelationId
FROM operations.AuditLogs
WHERE Id > @LastSeenId
ORDER BY Id ASC;
GO
