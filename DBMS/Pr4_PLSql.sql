-- 1. Create and use database
CREATE DATABASE library;
USE library;

-- 2. Create Borrower and Fine tables
CREATE TABLE Borrower (
    Roll_no INT PRIMARY KEY,
    Name VARCHAR(50),
    Date_of_Issue DATE,
    Name_of_Book VARCHAR(50),
    Status CHAR(1)
);

CREATE TABLE Fine (
    Roll_no INT,
    Date DATE,
    Amt INT
);

-- 3. Insert sample data with proper dates (YYYY-MM-DD)
INSERT INTO Borrower VALUES
(1, 'Amit', '2026-11-20', 'DBMS', 'I'),
(2, 'Sneha', '2026-11-01', 'Java', 'I'),
(3, 'Rahul', '2026-12-01', 'Python', 'I');

-- 4. Create Procedure (PL/SQL block in MySQL)
DELIMITER //

CREATE PROCEDURE return_book(IN r_no INT, IN b_name VARCHAR(50))
BEGIN
    DECLARE d_issue DATE;
    DECLARE days INT;
    DECLARE fine INT DEFAULT 0;

    -- Exception Handler if Roll_no or Book is not found
    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
        SELECT 'Record not found' AS Message;
    END;

    -- Get the issue date of the book
    SELECT Date_of_Issue INTO d_issue
    FROM Borrower
    WHERE Roll_no = r_no AND Name_of_Book = b_name AND Status = 'I';

    -- Find total days from issue date to today
    SET days = DATEDIFF(CURDATE(), d_issue);

    -- Calculate fine
    IF days >= 15 AND days <= 30 THEN
        SET fine = days * 5;
    ELSEIF days > 30 THEN
        SET fine = (30 * 5) + ((days - 30) * 50);
    END IF;

    -- Update status from 'I' to 'R'
    UPDATE Borrower
    SET Status = 'R'
    WHERE Roll_no = r_no AND Name_of_Book = b_name;

    -- Insert into Fine table only if fine is greater than 0
    IF fine > 0 THEN
        INSERT INTO Fine VALUES (r_no, CURDATE(), fine);
    END IF;

    SELECT 'Book Returned' AS Message, days AS Total_Days, fine AS Fine_Amount;
END //

DELIMITER ;

-- 5. Call the procedure to test
CALL return_book(1, 'DBMS');
CALL return_book(2, 'Java');
CALL return_book(3, 'Python');
CALL return_book(99, 'DBMS');

-- 6. Display both tables
SELECT * FROM Borrower;
SELECT * FROM Fine;