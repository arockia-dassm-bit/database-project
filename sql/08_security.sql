
-- 08_security.sql
-- Role-based security for clinic_appointment

USE clinic_appointment;

-- Create two roles with different permissions
CREATE ROLE IF NOT EXISTS 'reporting_role';
CREATE ROLE IF NOT EXISTS 'clinic_staff_role';

-- Reporting role: read-only access to the views
GRANT SELECT
ON clinic_appointment.appointment_schedule
TO 'reporting_role';

GRANT SELECT
ON clinic_appointment.doctor_appointment_summary
TO 'reporting_role';

-- Clinic staff: view, insert, and update appointments
GRANT SELECT, INSERT, UPDATE
ON clinic_appointment.APPOINTMENT
TO 'clinic_staff_role';

-- Additional database roles
CREATE ROLE IF NOT EXISTS 'reporting_role';
CREATE ROLE IF NOT EXISTS 'clinic_staff_role';
GRANT SELECT ON clinic_appointment.appointment_schedule TO 'reporting_role';
GRANT SELECT ON clinic_appointment.doctor_appointment_summary TO 'reporting_role';
GRANT SELECT, INSERT, UPDATE ON clinic_appointment.APPOINTMENT TO 'clinic_staff_role';
