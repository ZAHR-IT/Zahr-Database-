# Workbench Testing Plan

Status: MySQL 8.0 automated integration run passed. The table below lists expected results; the workflow verified script execution, row counts, selected aggregate/subquery results and all nine negative constraint cases. Workbench screenshots remain pending.

| Test | Expected result |
|---|---|
| Create tables | Seven base tables in zahr_management |
| Insert sample data | 30 total records |
| Count users | 5 |
| Arabic settings | 3 records (101, 103, 104) |
| Subtitle size statistics | Min 20, max 28, average 24 |
| Group by language | ar: 3; en: 1 |
| Multiple streaming sources | Users 101 and 104, two each |
| Streaming source join | 6 records |
| Left join of users and settings | 5 records, user 105 has NULL settings |
| Users without settings | User 105 (Ali) |
| UNION of source categories | 6 records |
| Arabic settings view | 3 records |
| User directory view | 5 records |
| Selected subtitle sources view | 6 records |
| DML exercise | Updated Demo displayed; zero remaining demo records |
| Negative constraint tests | Each commented test fails when run separately |

## Workbench evidence

1. Connect to the academic MySQL instance, never the production database.
2. Open and execute scripts 01 through 06 in order on an unused schema.
3. Refresh Schemas and capture the seven tables and three views.
4. Use Database > Reverse Engineer to generate the EER model from the schema.
5. Capture the result grids for the seven database snapshots and representative queries.
6. Execute the commented negative tests separately and record the actual errors.
7. Compare observed results with the expected results above. Record any differences and corrections.

Do not present expected output as an executed result. Keep screenshots free of connection credentials and personal information.

## Preliminary relational test

A local SQLite adaptation of the academic model passed 23 positive checks and 9 negative constraint checks. MySQL-specific database creation, storage engine declarations and view creation syntax were adapted for this test. This is evidence for the relational logic only; it does not establish MySQL compatibility or replace Workbench screenshots. A GitHub Actions workflow using MySQL 8.0 is provided in `.github/workflows/database-tests.yml`. The MySQL 8.0 run subsequently completed successfully: [run 47922579698](https://github.com/ZAHR-IT/Zahr-Database-/actions/runs/47922579698). All six scripts executed, seven base tables and three views were verified, all expected row counts matched, aggregate and subquery assertions passed, and nine invalid inserts were rejected with the expected MySQL error classes.
