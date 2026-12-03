
-- ============================================
-- File: 06_views.sql
-- Project: Clinic Appointment Database
-- Purpose: Create database views
-- ============================================

USE clinic_appointment;

-- View 1: Display appointment details
-- with patient and doctor names.

CREATE OR REPLACE VIEW appointment_schedule AS
SELECT
    a.Appointment_ID,
    a.Appointment_Date,
    a.Appointment_Time,
    a.Status,
    a.Reason,
    p.First_Name AS Patient_First_Name,
    p.Last_Name AS Patient_Last_Name,
    d.First_Name AS Doctor_First_Name,
    d.Last_Name AS Doctor_Last_Name
FROM APPOINTMENT a
JOIN PATIENT p
    ON a.Patient_ID = p.Patient_ID
JOIN DOCTOR d
    ON a.Doctor_ID = d.Doctor_ID;

-- View 2: Count appointments for each doctor.

CREATE OR REPLACE VIEW doctor_appointment_summary AS
SELECT
    d.Doctor_ID,
    d.First_Name,
    d.Last_Name,
    d.Specialty,
    COUNT(a.Appointment_ID) AS Total_Appointments
FROM DOCTOR d
LEFT JOIN APPOINTMENT a
    ON d.Doctor_ID = a.Doctor_ID
GROUP BY
    d.Doctor_ID,
    d.First_Name,
    d.Last_Name,
    d.Specialty;
