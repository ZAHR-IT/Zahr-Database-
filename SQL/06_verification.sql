-- Run after the table, sample data and view scripts.
USE zahr_management;

SHOW TABLES;
DESCRIBE user_settings;
DESCRIBE user_stream_sources;

-- Expected counts: 5, 3, 3, 3, 4, 6, 6.
SELECT 'users' AS table_name, COUNT(*) AS row_count FROM users
UNION ALL SELECT 'stream_sources', COUNT(*) FROM stream_sources
UNION ALL SELECT 'subtitle_sources', COUNT(*) FROM subtitle_sources
UNION ALL SELECT 'fonts', COUNT(*) FROM fonts
UNION ALL SELECT 'user_settings', COUNT(*) FROM user_settings
UNION ALL SELECT 'user_stream_sources', COUNT(*) FROM user_stream_sources
UNION ALL SELECT 'user_subtitle_sources', COUNT(*) FROM user_subtitle_sources;

-- Database snapshots.
SELECT * FROM users ORDER BY user_id;
SELECT * FROM stream_sources ORDER BY stream_id;
SELECT * FROM subtitle_sources ORDER BY subtitle_id;
SELECT * FROM fonts ORDER BY font_id;
SELECT * FROM user_settings ORDER BY user_id;
SELECT * FROM user_stream_sources ORDER BY user_id, priority;
SELECT * FROM user_subtitle_sources ORDER BY user_id, priority;

-- Negative tests: execute individually, not as part of a full script.
-- Each statement should fail. Keep them commented out until testing.
-- INSERT INTO users VALUES (101, 'Duplicate', 'duplicate@example.com', '2026-09-16');
-- INSERT INTO users VALUES (106, 'Duplicate Email', 'ahmed@example.com', '2026-09-16');
-- INSERT INTO users VALUES (106, NULL, 'missing@example.com', '2026-09-16');
-- INSERT INTO user_stream_sources VALUES (999, 1, 1);
-- INSERT INTO user_stream_sources VALUES (101, 1, 3);
-- INSERT INTO user_stream_sources VALUES (101, 3, 1);
-- INSERT INTO user_stream_sources VALUES (105, 1, 0);
-- INSERT INTO user_settings VALUES (105, 1, 'fr', 24);
-- INSERT INTO user_settings VALUES (105, 1, 'ar', 0);
