CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO

        INSERT INTO Patients
        (Full_Name, Phone, Age, Address)
        VALUES
        (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;

CALL SeedPatients();

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';

SET profiling = 1;

SELECT *
FROM Patients
WHERE Phone = '0900001000';

SHOW PROFILES;

CREATE INDEX idx_phone
ON Patients(Phone);

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';

SET profiling = 1;

SELECT *
FROM Patients
WHERE Phone = '0900001000';

SHOW PROFILES;

DROP INDEX idx_phone
ON Patients;

DELIMITER //

CREATE PROCEDURE Insert1000Patients_NoIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients
        (Full_Name, Phone, Age, Address)
        VALUES
        (
            CONCAT('New Patient ', i),
            CONCAT('091', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;

CREATE INDEX idx_phone
ON Patients(Phone);

DELIMITER //

CREATE PROCEDURE Insert1000Patients_WithIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients
        (Full_Name, Phone, Age, Address)
        VALUES
        (
            CONCAT('Indexed Patient ', i),
            CONCAT('092', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;