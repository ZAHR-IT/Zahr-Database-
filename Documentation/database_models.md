# Logical and Physical Models

The conceptual model consists of USERS, STREAM_SOURCES, SUBTITLE_SOURCES, USER_SETTINGS and FONTS. Source selection is a many-to-many relationship with a priority attribute. Mapping these relationships to relations creates two junction tables.

## Conceptual model (Chen notation)

```mermaid
flowchart TB
 U[USERS] ---|"0..N"| S{Selects stream}
 S ---|"0..N"| ST[STREAM_SOURCES]
 P([priority]) --- S
 U ---|"0..N"| T{Selects subtitle}
 T ---|"0..N"| SU[SUBTITLE_SOURCES]
 Q([priority]) --- T
 U ---|"1"| H{Has}
 H ---|"0..1"| SET[USER_SETTINGS]
 SET ---|"0..N"| F{Uses}
 F ---|"1"| FO[FONTS]
```

For the Has and Uses relationships the endpoint labels indicate the number of records at that endpoint per record on the opposite side. A user may have no settings; each settings record belongs to one user and uses one font. The conceptual diagram omits ordinary entity attributes for clarity; see the data dictionary.

## Logical model

```mermaid
erDiagram
 USERS ||--o{ USER_STREAM_SOURCES : selects
 STREAM_SOURCES ||--o{ USER_STREAM_SOURCES : selected_in
 USERS ||--o{ USER_SUBTITLE_SOURCES : selects
 SUBTITLE_SOURCES ||--o{ USER_SUBTITLE_SOURCES : selected_in
 USERS ||--o| USER_SETTINGS : has
 FONTS ||--o{ USER_SETTINGS : used_in
 USERS {
  int user_id PK
  string user_name
  string email UK
  date registration_date
 }
 STREAM_SOURCES {
  int stream_id PK
  string source_name UK
 }
 SUBTITLE_SOURCES {
  int subtitle_id PK
  string source_name UK
 }
 FONTS {
  int font_id PK
  string font_name UK
 }
 USER_SETTINGS {
  int user_id PK,FK
  int font_id FK
  string language
  int subtitle_size
 }
 USER_STREAM_SOURCES {
  int user_id PK,FK
  int stream_id PK,FK
  int priority
 }
 USER_SUBTITLE_SOURCES {
  int user_id PK,FK
  int subtitle_id PK,FK
  int priority
 }
```

## Physical model

The MySQL schema uses InnoDB and utf8mb4. The SQL file [01_create_tables.sql](../SQL/01_create_tables.sql) is the authoritative implementation. Every field is NOT NULL. The composite unique constraints on (user_id, priority) enforce a distinct priority for each source category. CHECK constraints enforce positive size and priority and the permitted language codes. No actual Workbench EER image is claimed; it will be exported after local execution.
