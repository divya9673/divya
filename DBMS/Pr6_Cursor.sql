-- 1. Create and select database
DROP DATABASE IF EXISTS college;
CREATE DATABASE college;
USE college;

-- 2. Create Old and New RollCall tables
CREATE TABLE O_RollCall (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE N_RollCall (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50)
);

-- 3. Insert initial sample data
INSERT INTO O_RollCall VALUES
(1, 'Amit'),
(2, 'Sneha');

INSERT INTO N_RollCall VALUES
(2, 'Sneha'),   -- Already in O_RollCall (will be skipped)
(3, 'Rahul'),   -- New (will be added)
(4, 'Priya');   -- New (will be added)

-- 4. Create Procedure using a Cursor
DELIMITER //

CREATE PROCEDURE merge_data()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE r INT;
    DECLARE n VARCHAR(50);
    DECLARE cnt INT;

    -- Declare Cursor for N_RollCall
    DECLARE c1 CURSOR FOR SELECT roll_no, name FROM N_RollCall;

    -- Handler to stop loop when all rows are read
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN c1;

    read_loop: LOOP
        FETCH c1 INTO r, n;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Check if roll_no already exists in O_RollCall
        SELECT COUNT(*) INTO cnt FROM O_RollCall WHERE roll_no = r;

        IF cnt = 0 THEN
            INSERT INTO O_RollCall VALUES (r, n);
        END IF;
    END LOOP;

    CLOSE c1;
END //

DELIMITER ;

-- ==========================================
-- TESTING PHASE 1: Check tables BEFORE merging
-- ==========================================
SELECT * FROM O_RollCall;
SELECT * FROM N_RollCall;

-- ==========================================
-- TESTING PHASE 2: First Merge (Adds 3 and 4, skips 2)
-- ==========================================
CALL merge_data();
SELECT * FROM O_RollCall;

-- ==========================================
-- TESTING PHASE 3: Add 1 existing + 1 new student, then Merge again
-- ==========================================
INSERT INTO N_RollCall VALUES
(1, 'Amit'),    -- Already in O_RollCall (will be skipped)
(5, 'Karan');   -- New (will be added)

CALL merge_data();
SELECT * FROM O_RollCall;