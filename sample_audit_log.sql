-- Example to show audit log output after some changes
-- Insert a new user
INSERT INTO users (username, email) VALUES ('john_doe', 'john@example.com');

-- Update the user's email
UPDATE users SET email = 'doe.john@example.com' WHERE username = 'john_doe';

-- Delete the user
DELETE FROM users WHERE username = 'john_doe';

-- View the audit log
SELECT 
    id, table_name, operation, changed_by, change_time, old_data, new_data
FROM 
    audit_log
ORDER BY id ASC;