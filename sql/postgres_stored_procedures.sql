-- PostgreSQL Stored Procedures/Functions for Express CRUD Application
-- Database: crud_express
-- Table: users (id, name, email, phone_no)

-- Get all users
DROP FUNCTION IF EXISTS sp_get_all_users();
CREATE OR REPLACE FUNCTION sp_get_all_users()
RETURNS TABLE(id INT, name VARCHAR(255), email VARCHAR(255), phone_no VARCHAR(50))
AS $$
BEGIN
    RETURN QUERY SELECT u.id, u.name, u.email, u.phone_no FROM users u;
END;
$$ LANGUAGE plpgsql;

-- Get user by ID
DROP FUNCTION IF EXISTS sp_get_user_by_id(INT);
CREATE OR REPLACE FUNCTION sp_get_user_by_id(p_user_id INT)
RETURNS TABLE(id INT, name VARCHAR(255), email VARCHAR(255), phone_no VARCHAR(50))
AS $$
BEGIN
    RETURN QUERY SELECT u.id, u.name, u.email, u.phone_no FROM users u WHERE u.id = p_user_id;
END;
$$ LANGUAGE plpgsql;

-- Create a new user
DROP FUNCTION IF EXISTS sp_create_user(VARCHAR, VARCHAR, VARCHAR);
CREATE OR REPLACE FUNCTION sp_create_user(
    p_name VARCHAR(255),
    p_email VARCHAR(255),
    p_phone_no VARCHAR(50)
)
RETURNS INT
AS $$
DECLARE
    new_id INT;
BEGIN
    INSERT INTO users (name, email, phone_no) VALUES (p_name, p_email, p_phone_no)
    RETURNING users.id INTO new_id;
    RETURN new_id;
END;
$$ LANGUAGE plpgsql;

-- Update an existing user
DROP FUNCTION IF EXISTS sp_update_user(INT, VARCHAR, VARCHAR, VARCHAR);
CREATE OR REPLACE FUNCTION sp_update_user(
    p_user_id INT,
    p_name VARCHAR(255),
    p_email VARCHAR(255),
    p_phone_no VARCHAR(50)
)
RETURNS INT
AS $$
DECLARE
    rows_affected INT;
BEGIN
    UPDATE users 
    SET name = p_name, email = p_email, phone_no = p_phone_no 
    WHERE id = p_user_id;
    GET DIAGNOSTICS rows_affected = ROW_COUNT;
    RETURN rows_affected;
END;
$$ LANGUAGE plpgsql;

-- Delete a user by ID
DROP FUNCTION IF EXISTS sp_delete_user(INT);
CREATE OR REPLACE FUNCTION sp_delete_user(p_user_id INT)
RETURNS INT
AS $$
DECLARE
    rows_affected INT;
BEGIN
    DELETE FROM users WHERE id = p_user_id;
    GET DIAGNOSTICS rows_affected = ROW_COUNT;
    RETURN rows_affected;
END;
$$ LANGUAGE plpgsql;
