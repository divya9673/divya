-- 1. Create and select database
CREATE DATABASE library2;
USE library2;

-- 2. Create Library and Library_Audit tables
CREATE TABLE Library (
    book_id INT PRIMARY KEY,
    book_name VARCHAR(50),
    price INT
);

CREATE TABLE Library_Audit (
    book_id INT,
    book_name VARCHAR(50),
    price INT,
    action VARCHAR(20)
);

-- 3. Insert sample data
INSERT INTO Library VALUES
(1, 'DBMS', 500),
(2, 'Java', 450),
(3, 'Python', 600);

-- 4. Create BEFORE UPDATE Trigger
DELIMITER //

CREATE TRIGGER before_update_lib
BEFORE UPDATE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit VALUES (OLD.book_id, OLD.book_name, OLD.price, 'UPDATED');
END //

DELIMITER ;

-- 5. Create AFTER DELETE Trigger
DELIMITER //

CREATE TRIGGER after_delete_lib
AFTER DELETE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit VALUES (OLD.book_id, OLD.book_name, OLD.price, 'DELETED');
END //

DELIMITER ;

-- 6. Test the Triggers (Update and Delete using Primary Key)
UPDATE Library SET price = 550 WHERE book_id = 1;
DELETE FROM Library WHERE book_id = 2;

-- 7. Check both tables
SELECT * FROM Library;
SELECT * FROM Library_Audit;