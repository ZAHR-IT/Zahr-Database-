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

## Running the SQL

Use MySQL Server 8.0.16 or later and MySQL Workbench. Connect to a local or separate academic server and run the scripts in the order listed above, once on an unused schema. Select `zahr_management` and refresh the Schemas panel.

## Implementation status

The initial design, table definitions and fictional sample records are available. SQL queries, views, actual MySQL execution and the final report are pending.

This repository is separate from the live service and must not contain real user records, passwords, API keys or production configuration.
