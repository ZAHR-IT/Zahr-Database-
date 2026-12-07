-- Views based on Lab 6.
USE zahr_management;

-- Horizontal view: Arabic subtitle settings only.
CREATE OR REPLACE VIEW arabic_settings AS
SELECT user_id, font_id, language, subtitle_size
FROM user_settings WHERE language = 'ar';

-- Vertical view: selected profile columns only.
CREATE OR REPLACE VIEW user_directory AS
SELECT user_id, user_name FROM users;

-- Combined view: selected sources and their order.
CREATE OR REPLACE VIEW selected_subtitle_sources AS
SELECT u.user_id, u.user_name, s.source_name, us.priority
FROM users u
INNER JOIN user_subtitle_sources us ON u.user_id = us.user_id
INNER JOIN subtitle_sources s ON us.subtitle_id = s.subtitle_id;

SELECT * FROM arabic_settings ORDER BY user_id;
SELECT * FROM user_directory ORDER BY user_id;
SELECT * FROM selected_subtitle_sources ORDER BY user_id, priority;
