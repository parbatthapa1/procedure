create database contact_book;
use contact_book;
CREATE TABLE Contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50)
);

DELIMITER //

CREATE PROCEDURE add_contact(
    IN p_name VARCHAR(100),
    IN p_phone VARCHAR(20),
    IN p_email VARCHAR(100),
    IN p_city VARCHAR(50)
)
BEGIN
    IF p_name IS NULL OR TRIM(p_name) = '' OR p_phone IS NULL OR TRIM(p_phone) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Name and Phone number cannot be empty!';
    ELSE
        INSERT INTO Contacts (name, phone, email, city)
        VALUES (p_name, p_phone, p_email, p_city);
        SELECT LAST_INSERT_ID() AS new_contact_id, 'Contact saved successfully!' AS status_message;
    END IF;
END //

DELIMITER ;


CALL add_contact('Ram Sharma', '9851012345', 'ram@email.com', 'Kathmandu');

DELIMITER //

CREATE PROCEDURE search_contact(
    IN p_partial_name VARCHAR(100)
)
BEGIN
    SELECT * FROM Contacts 
    WHERE name LIKE CONCAT('%', p_partial_name, '%');
END //

DELIMITER ;


CALL search_contact('ram');

DELIMITER //

CREATE PROCEDURE update_phone(
    IN p_contact_id INT,
    IN p_new_phone VARCHAR(20)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Contacts WHERE contact_id = p_contact_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Contact ID does not exist!';
    ELSE
        UPDATE Contacts 
        SET phone = p_new_phone 
        WHERE contact_id = p_contact_id;
        
        SELECT 'Phone number updated successfully!' AS status_message;
    END IF;
END //

DELIMITER ;

CALL update_phone(1, '9800000111');

DELIMITER //

CREATE PROCEDURE delete_contact(
    IN p_contact_id INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Contacts WHERE contact_id = p_contact_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Contact ID does not exist!';
    ELSE
        DELETE FROM Contacts 
        WHERE contact_id = p_contact_id;
        
        SELECT 'Contact deleted successfully!' AS status_message;
    END IF;
END //

DELIMITER ;


CALL delete_contact(1);

