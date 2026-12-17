
USE [LmsTrainingLab];
GO

-- Task 8: Environment Check

SELECT
    @@VERSION AS SQLServerVersion;

SELECT
    name,
    compatibility_level,
    is_auto_create_stats_on,
    is_auto_update_stats_on
FROM sys.databases
WHERE name = 'LmsTrainingLab';

SELECT
    name,
    state_desc
FROM sys.databases
WHERE name = 'tempdb';

SELECT
    total_physical_memory_kb / 1024 AS TotalMemoryMB,
    available_physical_memory_kb / 1024 AS AvailableMemoryMB
FROM sys.dm_os_sys_memory;
GO
