# Assignment 1 — Answer Outline

Topic: ZAHR Management Database System

This outline is for student review and discussion. The final submission must use the current assignment cover page and MS Word format. Record the actual contribution of each student in the group. Do not publish student IDs or other personal details in this public repository.

## Q1 — Schema diagram and justification (3 marks)

Review the ER diagram in database_design.md. The model contains seven relations: users, stream_sources, subtitle_sources, fonts, user_settings, user_stream_sources and user_subtitle_sources.

Explain the optional one-to-one relationship between users and user_settings, the one-to-many relationship between fonts and user_settings, and the two many-to-many relationships resolved by junction tables. Explain why separating the source and font catalogues from user selections avoids repeated names.

## Q2 — Required fields and justification (3 marks)

Use the field descriptions in data_dictionary.md. Explain how the user ID identifies an account, how source and font IDs identify catalogue entries, and how the foreign keys connect the user to the corresponding selections. Explain why the composite primary keys prevent the same selection from appearing twice.

## Q3 — Data types and sizes (2 marks)

Use the MySQL types, size explanations and integrity constraints in data_dictionary.md. Distinguish fixed-length CHAR from variable-length VARCHAR and explain why DATE is used for registration dates. Review the meaning of the INT and DATE storage sizes and the character limits before preparing the final answer.

## Q4 — Snapshot (2 marks)

Run the SQL scripts and capture actual Workbench results for the database tables. Include the EER diagram and readable result grids. The sample data and expected row counts are provided in SQL/02_insert_data.sql and testing.md. Automated MySQL 8.0 execution passed ([test run](https://github.com/ZAHR-IT/Zahr-Database-/actions/runs/47922579698)); Workbench screenshots are pending.

## Remaining student work

- Review and explain the design in your own words.
- Run the scripts locally in Workbench and compare results with the successful automated run.
- Confirm the current submission instructions with the instructor.
- Complete the official cover page, actual contribution details and screenshots locally.
