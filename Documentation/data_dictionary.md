# Data Dictionary

The following fields are proposed for the academic ZAHR database. The database uses MySQL 8.0.16 or later so that CHECK constraints are enforced. All fields below are mandatory.

| Table | Field | MySQL type | Key / constraint | Description and reason |
|---|---|---|---|---|
| users | user_id | INT | PK, NOT NULL | Identifies a user. INT uses 4 bytes and supports sufficient numeric IDs. |
| users | user_name | VARCHAR(100) | NOT NULL | Stores a display name of up to 100 characters; variable length avoids fixed-width padding. |
| users | email | VARCHAR(254) | UNIQUE, NOT NULL | Stores an email address of up to 254 characters. UNIQUE prevents duplicate accounts. |
| users | registration_date | DATE | NOT NULL | Stores the registration day without a time component; DATE uses 3 bytes. |
| stream_sources | stream_id | INT | PK, NOT NULL | Unique numeric identifier for a streaming source (4 bytes). |
| stream_sources | source_name | VARCHAR(100) | UNIQUE, NOT NULL | Identifies each streaming source by a descriptive name, up to 100 characters. |
| subtitle_sources | subtitle_id | INT | PK, NOT NULL | Unique numeric identifier for a subtitle source (4 bytes). |
| subtitle_sources | source_name | VARCHAR(100) | UNIQUE, NOT NULL | Stores a subtitle source name, up to 100 characters. |
| fonts | font_id | INT | PK, NOT NULL | Unique numeric identifier for a font (4 bytes). |
| fonts | font_name | VARCHAR(100) | UNIQUE, NOT NULL | Stores a font family name, up to 100 characters. |
| user_settings | user_id | INT | PK, FK, NOT NULL | Links settings to one user, with at most one record per user; matches users.user_id. |
| user_settings | font_id | INT | FK, NOT NULL | References a selected font; matches fonts.font_id. |
| user_settings | language | CHAR(2) | CHECK, NOT NULL | Stores a two-character preferred subtitle language code (ar or en in this model). |
| user_settings | subtitle_size | INT | CHECK, NOT NULL | Stores a positive numeric subtitle size in academic display units (4 bytes). |
| user_stream_sources | user_id | INT | Composite PK, FK, NOT NULL | References the user selecting a stream source; matches users.user_id. |
| user_stream_sources | stream_id | INT | Composite PK, FK, NOT NULL | References the selected streaming source; matches stream_sources.stream_id. |
| user_stream_sources | priority | INT | CHECK, UNIQUE with user_id, NOT NULL | Stores a positive ordering number; each user has distinct streaming priorities. |
| user_subtitle_sources | user_id | INT | Composite PK, FK, NOT NULL | References the user selecting a subtitle source; matches users.user_id. |
| user_subtitle_sources | subtitle_id | INT | Composite PK, FK, NOT NULL | References the selected subtitle source; matches subtitle_sources.subtitle_id. |
| user_subtitle_sources | priority | INT | CHECK, UNIQUE with user_id, NOT NULL | Stores a positive ordering number; each user has distinct subtitle priorities. |

## Integrity constraints

- Domain integrity: NOT NULL and CHECK constraints reject missing or invalid values. Language is restricted to Arabic and English for the academic example.
- Entity integrity: every relation has a primary key. The two junction relations use composite keys to prevent duplicate selections.
- Referential integrity: all foreign keys refer to matching existing parent records.
- Unique constraints: email, source names, font names and per-user priority values are unique within their respective relations.

VARCHAR lengths are maximum character counts, not fixed byte sizes. The database uses utf8mb4. The proposed limits, language choices and ordering rules are design decisions for this independent academic model, not claims about the production database.
