-- MySQL Stored Procedures for Express CRUD Application
-- Database: crud_express
-- Table: users (id, name, email, phone_no)

DELIMITER //

-- Get all users
DROP PROCEDURE IF EXISTS sp_get_all_users//
CREATE PROCEDURE sp_get_all_users()
BEGIN
    SELECT * FROM users;
END//

-- Get user by ID
DROP PROCEDURE IF EXISTS sp_get_user_by_id//
CREATE PROCEDURE sp_get_user_by_id(IN p_user_id INT)
BEGIN
    SELECT * FROM users WHERE id = p_user_id;
END//

-- Create a new user
DROP PROCEDURE IF EXISTS sp_create_user//
CREATE PROCEDURE sp_create_user(
    IN p_name VARCHAR(255),
    IN p_email VARCHAR(255),
    IN p_phone_no VARCHAR(50)
)
BEGIN
    INSERT INTO users (name, email, phone_no) VALUES (p_name, p_email, p_phone_no);
    SELECT LAST_INSERT_ID() AS id;
END//

-- Update an existing user
DROP PROCEDURE IF EXISTS sp_update_user//
CREATE PROCEDURE sp_update_user(
    IN p_user_id INT,
    IN p_name VARCHAR(255),
    IN p_email VARCHAR(255),
    IN p_phone_no VARCHAR(50)
)
BEGIN
    UPDATE users 
    SET name = p_name, email = p_email, phone_no = p_phone_no 
    WHERE id = p_user_id;
    SELECT ROW_COUNT() AS affected_rows;
END//

-- Delete a user by ID
DROP PROCEDURE IF EXISTS sp_delete_user//
CREATE PROCEDURE sp_delete_user(IN p_user_id INT)
BEGIN
    DELETE FROM users WHERE id = p_user_id;
    SELECT ROW_COUNT() AS affected_rows;
END//

DELIMITER ;
