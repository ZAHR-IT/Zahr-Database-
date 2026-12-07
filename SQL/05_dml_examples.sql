-- DML practice on the academic database only.
-- The transaction is rolled back to preserve the original sample data.
USE zahr_management;
START TRANSACTION;

INSERT INTO users (user_id, user_name, email, registration_date)
VALUES (106, 'Demo User', 'demo@example.com', '2026-09-16');

UPDATE users SET user_name = 'Updated Demo' WHERE user_id = 106;
SELECT * FROM users WHERE user_id = 106;

DELETE FROM users WHERE user_id = 106;
SELECT COUNT(*) AS remaining_demo_rows FROM users WHERE user_id = 106;

ROLLBACK;
