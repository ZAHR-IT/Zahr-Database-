-- Queries based on the ITEC 211 lab exercises.
USE zahr_management;

-- 1. Display all users.
SELECT * FROM users ORDER BY user_id;

-- 2. Display Arabic subtitle preferences.
SELECT user_id, language, subtitle_size
FROM user_settings WHERE language = 'ar' ORDER BY user_id;

-- 3. Find users registered during a specified period.
SELECT user_id, user_name, registration_date
FROM users
WHERE registration_date BETWEEN '2026-09-06' AND '2026-09-12'
ORDER BY registration_date;

-- 4. Find user names beginning with A.
SELECT user_id, user_name FROM users
WHERE user_name LIKE 'A%' ORDER BY user_id;

-- 5. Display distinct preferred languages.
SELECT DISTINCT language FROM user_settings ORDER BY language;

-- 6. Count registered users.
SELECT COUNT(*) AS total_users FROM users;

-- 7. Calculate subtitle size statistics.
SELECT MIN(subtitle_size) AS min_size,
       MAX(subtitle_size) AS max_size,
       AVG(subtitle_size) AS average_size
FROM user_settings;

-- 8. Count settings records by language.
SELECT language, COUNT(*) AS total_users
FROM user_settings GROUP BY language ORDER BY language;

-- 9. Find users with more than one selected streaming source.
SELECT user_id, COUNT(*) AS source_count
FROM user_stream_sources GROUP BY user_id
HAVING COUNT(*) > 1 ORDER BY user_id;

-- 10. Display users and their selected streaming sources.
SELECT u.user_name, s.source_name, us.priority
FROM users u
INNER JOIN user_stream_sources us ON u.user_id = us.user_id
INNER JOIN stream_sources s ON us.stream_id = s.stream_id
ORDER BY u.user_id, us.priority;

-- 11. Display all users, including those with no settings.
SELECT u.user_name, f.font_name, p.language, p.subtitle_size
FROM users u
LEFT JOIN user_settings p ON u.user_id = p.user_id
LEFT JOIN fonts f ON p.font_id = f.font_id
ORDER BY u.user_id;

-- 12. Find users without subtitle settings using a subquery.
SELECT user_id, user_name FROM users
WHERE user_id NOT IN (SELECT user_id FROM user_settings)
ORDER BY user_id;

-- 13. List both categories of sources.
SELECT source_name, 'Stream' AS source_type FROM stream_sources
UNION
SELECT source_name, 'Subtitle' AS source_type FROM subtitle_sources
ORDER BY source_type, source_name;
