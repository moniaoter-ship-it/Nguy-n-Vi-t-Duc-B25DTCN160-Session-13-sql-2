DROP TRIGGER IF EXISTS RikkeiClinicDB;
CREATE DATABASE IF NOT EXISTS RikkeiClinicDB;
USE RikkeiClinicDB;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    status VARCHAR(20)
);

INSERT INTO Appointments VALUES
(104,'Nguyen Van An','Pending'),
(105,'Tran Thi Binh','Completed');

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF NEW.status = 'Completed' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong duoc phep thao tac';

    END IF;

END //

DELIMITER ;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF OLD.status = 'Completed' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong duoc sua lich da completed';

    END IF;

END //

DELIMITER ;

UPDATE Appointments
SET status = 'Pending'
WHERE appointment_id = 105;

SELECT * FROM Appointments;