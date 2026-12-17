
USE [LmsTrainingLab];
GO

-- Task 8: Final Optimization - Create Covering Index

CREATE NONCLUSTERED INDEX IX_Task8_GroupKey_Payload
ON dbo.Task8_SpillLab
(
    GroupKey,
    Payload DESC
)
INCLUDE (SortKey);
GO
