# Database Design

## Scope

This academic model represents a media add-on management system inspired by ZAHR Management. It covers user profiles, streaming and subtitle source selection, and subtitle appearance settings. It is independent of the production database. All future sample records must be fictional.

## Proposed relations

- USERS (user_id PK, user_name, email, registration_date)
- STREAM_SOURCES (stream_id PK, source_name)
- SUBTITLE_SOURCES (subtitle_id PK, source_name)
- FONTS (font_id PK, font_name)
- USER_SETTINGS (user_id PK/FK, font_id FK, language, subtitle_size)
- USER_STREAM_SOURCES (user_id PK/FK, stream_id PK/FK, priority)
- USER_SUBTITLE_SOURCES (user_id PK/FK, subtitle_id PK/FK, priority)

## Business rules

1. Each user is identified by a unique user ID and has a unique email address.
2. A user can select zero or many stream sources; a stream source can be selected by zero or many users.
3. A user can select zero or many subtitle sources; a subtitle source can be selected by zero or many users.
4. Each selected source is recorded once per user. The two junction tables use composite primary keys.
5. A user may have one settings record. Each settings record belongs to exactly one user.
6. Each settings record references one font; a font may be referenced by many settings records.
7. Subtitle size and source priority must be positive integers.
8. Each user has distinct priority values within each source category.
9. The academic model supports two preferred subtitle language codes: ar and en.
10. Source names and font names are unique within their respective catalogues.

## Proposed ER diagram

```mermaid
erDiagram
    USERS ||--o{ USER_STREAM_SOURCES : selects
    STREAM_SOURCES ||--o{ USER_STREAM_SOURCES : selected_in
    USERS ||--o{ USER_SUBTITLE_SOURCES : selects
    SUBTITLE_SOURCES ||--o{ USER_SUBTITLE_SOURCES : selected_in
    USERS ||--o| USER_SETTINGS : has
    FONTS ||--o{ USER_SETTINGS : used_in
```

## Review and testing

- Verify the cardinalities and explain the composite keys.
- Select appropriate MySQL data types and justify the size of every field.
- Prepare fictional sample records and check referential integrity.
- Create the tables in MySQL Workbench and capture actual execution results.
- Record each student's actual contribution in the assignment document.

## Course alignment

- Unit 1: Database users and database functionality.
- Unit 2: Data models and database schemas.
- Unit 3: Entities, attributes, relationships and cardinality.
- Unit 4: Relations, domain constraints, entity integrity and referential integrity.
- Lab manual: DDL, DML, SQL functions, joins and views.

Status: MySQL table definitions and fictional sample data are available; automated MySQL 8.0 integration testing passed. Workbench evidence and student review remain pending.
