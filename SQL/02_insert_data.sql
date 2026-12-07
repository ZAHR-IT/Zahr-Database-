-- Fictional sample records for the academic database.
-- Run after 01_create_tables.sql, once.

USE zahr_management;

INSERT INTO users (user_id, user_name, email, registration_date) VALUES
(101, 'Ahmed', 'ahmed@example.com', '2026-09-06'),
(102, 'Sara', 'sara@example.com', '2026-09-07'),
(103, 'Omar', 'omar@example.com', '2026-09-09'),
(104, 'Noura', 'noura@example.com', '2026-09-12'),
(105, 'Ali', 'ali@example.com', '2026-09-15');

INSERT INTO stream_sources (stream_id, source_name) VALUES
(1, 'Stream Source A'),
(2, 'Stream Source B'),
(3, 'Stream Source C');

INSERT INTO subtitle_sources (subtitle_id, source_name) VALUES
(1, 'Subtitle Source A'),
(2, 'Subtitle Source B'),
(3, 'Subtitle Source C');

INSERT INTO fonts (font_id, font_name) VALUES
(1, 'Tajawal'),
(2, 'Cairo'),
(3, 'Noto Sans Arabic');

INSERT INTO user_settings (user_id, font_id, language, subtitle_size) VALUES
(101, 1, 'ar', 24),
(102, 2, 'en', 20),
(103, 1, 'ar', 28),
(104, 3, 'ar', 24);

INSERT INTO user_stream_sources (user_id, stream_id, priority) VALUES
(101, 1, 1),
(101, 2, 2),
(102, 1, 1),
(103, 2, 1),
(104, 3, 1),
(104, 1, 2);

INSERT INTO user_subtitle_sources (user_id, subtitle_id, priority) VALUES
(101, 1, 1),
(101, 2, 2),
(102, 2, 1),
(103, 1, 1),
(104, 3, 1),
(104, 1, 2);
