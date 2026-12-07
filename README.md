# ZAHR Management Database System

**Course:** ITEC 211 — Database Concepts and Design

**University:** Jazan University

## Overview

An academic relational database project based on the general functionality of ZAHR Management. The project focuses on user profiles, source selection and subtitle preferences using MySQL and MySQL Workbench.

## Project files

- [Database design](Documentation/database_design.md) — proposed relations, business rules and ER diagram.

- [Data dictionary](Documentation/data_dictionary.md) — field definitions, data types and constraints.
- [Create tables](SQL/01_create_tables.sql) — MySQL schema.
- [Insert sample data](SQL/02_insert_data.sql) — fictional records.

- [Queries](SQL/03_queries.sql) — thirteen retrieval and reporting queries.
- [Views](SQL/04_views.sql) — three views.
- [DML examples](SQL/05_dml_examples.sql) — insert, update and delete practice.
- [Verification](SQL/06_verification.sql) — row counts, snapshots and constraint checks.
- [Testing plan](Documentation/testing.md) — expected results and Workbench evidence.
- [Assignment outline](Documentation/assignment_outline.md) — mapping to the four assignment questions.

## Running the SQL

Use MySQL Server 8.0.16 or later and MySQL Workbench. Connect to a local or separate academic server and run SQL scripts 01 through 06 in numerical order, once on an unused schema. Select `zahr_management` and refresh the Schemas panel.

## Implementation status

The initial design, table definitions and fictional sample records are available. Query, view, DML and verification scripts are also available. Automated execution on MySQL 8.0 passed: [integration test results](https://github.com/ZAHR-IT/Zahr-Database-/actions/runs/47922579698). Student review, Workbench screenshots and the final report remain pending.

This repository is separate from the live service and must not contain real user records, passwords, API keys or production configuration.
