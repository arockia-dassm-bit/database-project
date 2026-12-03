-- ============================================
-- File: 07_indexes.sql
-- Project: Clinic Appointment Database
-- Purpose: Improve appointment query performance
-- ============================================

USE clinic_appointment;

-- Index 1: Helps search appointments by date.
CREATE INDEX idx_appointment_date
ON APPOINTMENT (Appointment_Date);

-- Index 2: Helps find a doctor's appointments by date.
CREATE INDEX idx_appointment_doctor_date
ON APPOINTMENT (Doctor_ID, Appointment_Date);

-- Index 3: Helps filter appointments by status and date.
CREATE INDEX idx_appointment_status_date
ON APPOINTMENT (Status, Appointment_Date);
