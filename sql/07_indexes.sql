
-- 07_indexes.sql
-- Indexes to improve appointment search performance

USE clinic_appointment;

-- Index 1: Search appointments by date
CREATE INDEX idx_appointment_date
ON APPOINTMENT (Appointment_Date);

-- Index 2: Search appointments for a doctor on a specific date
CREATE INDEX idx_appointment_doctor_date
ON APPOINTMENT (Doctor_ID, Appointment_Date);

-- Index 3: Filter appointments by status and date
CREATE INDEX idx_appointment_status_date
ON APPOINTMENT (Status, Appointment_Date);



-- Examine how MySQL searches appointments by date
EXPLAIN
SELECT *
FROM APPOINTMENT
WHERE Appointment_Date = '2026-11-20';

-- Examine how MySQL searches appointments by doctor and date
EXPLAIN
SELECT *
FROM APPOINTMENT
WHERE Doctor_ID = 4
AND Appointment_Date = '2026-11-20';
