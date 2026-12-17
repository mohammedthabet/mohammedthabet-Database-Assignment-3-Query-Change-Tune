# Database Assignment 3 — Submission Notes

## Contents
- `SQL/Tasks_01-05`: Task 1–5 query scripts. Task 5 scripts are separate, one-table queries as required.
- `SQL/Task_06`: collection-screen query and expected-plan notes.
- `SQL/Task_07/Before_After`: paired slow/optimized queries and index setup. The 7.1 filenames are normalized according to their actual contents. Task 7.7 After uses the same parameter value as Before and separates NULL/non-NULL execution branches. Task 7.8 is provided as a comparable date-filter example (`CONVERT(date, PaidAtUtc)` versus a half-open datetime range).
- `SQL/Task_08` and `SQL/Task_09`: spill experiment, optimization scripts, and DISTINCT examples.
- `SQL/Tasks_11-13`: DML, audit/archive, and website synchronization scripts.
- `Written_Answers/Task 10.pdf`: written response to the CTO question.
- `Evidence/Raw_Screenshots`: screenshots uploaded during the assignment work. Filenames are retained; sort/select the relevant screenshots for Tasks 6–9 before final upload if the instructor expects a small curated set.

## Task 10 — Numbers vs GUIDs
Use `INT` or `BIGINT` for most applications backed by one central database: numeric keys are compact (4 and 8 bytes), readable, and generally efficient as sequential index keys. Choose `BIGINT` when the expected key space may exceed the `INT` range.

Use `UNIQUEIDENTIFIER` when records must be created independently by multiple services, applications, or offline clients and later merged without relying on one central ID allocator. GUIDs are 16 bytes, increasing storage and index size. Random `NEWID()` values can cause page splits and fragmentation in clustered indexes; `NEWSEQUENTIALID()` can reduce this effect, with the usual SQL Server generation constraints. GUIDs are identifiers, not secrets or authorization tokens.

## Evidence / verification notes
- Task 11.1 was executed before Task 12.1; Task 12.1 then changed the DSAI passing mark and wrote the audit record. Do not rerun Task 11.1 after Task 12.1 because it would overwrite the later state.
- Task 11.3 (role removal), Task 11.4 (staging load and truncate), and Task 11.5 (practice-table cleanup) were executed. Destructive scripts should not be rerun against the already-modified database unless intentionally resetting the lab.
- Task 12.1: the DSAI course passing score changed from 65 to 70 and the audit row was verified. Task 12.2: 4,440 expired announcements were archived and zero qualifying expired rows remained.
- Task 13: first sync inserted 201; second sync updated 2 (rename + hide); third sync made zero changes; after restoring source data, final sync updated 2 and left 201 visible / 0 hidden.

## Before submitting
1. Confirm the repository branch and PR title from the Simulation Academy website; the assignment says these are checked automatically.
2. Include screenshots for Tasks 6–9, specifically actual execution plans, IO/time statistics, the Task 8 spill warning and its corrected plan, and Task 9 DISTINCT plans. The screenshot folder is a raw collection, not a curated evidence index.
3. Review Task 7.7 and 7.8 execution plans and `STATISTICS IO/TIME` on the target LMS database; do not claim a measured speedup unless the screenshots/statistics show it.
4. Task 13.04 is a single `MERGE` statement with `OUTPUT` capture. Its test-preparation and restore scripts are separate supporting scripts, not part of the nightly single-statement sync itself.
5. The original assignment requires SQL files, screenshots for Tasks 6–9, and this `NOTES.md`.
