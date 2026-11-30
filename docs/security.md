# Database Security

## Overview

The clinic appointment database uses roles to control database access. Different roles have different permissions based on their responsibilities.

## Reporting Role

The reporting role has SELECT privileges on the appointment_schedule and doctor_appointment_summary views. This allows reporting users to read information without modifying database records.

## Clinic Staff Role

The clinic staff role has SELECT, INSERT, and UPDATE privileges on the APPOINTMENT table. These permissions allow staff to view, add, and update appointment records.

## Principle of Least Privilege

The database follows the principle of least privilege. Each role receives only the permissions needed for its responsibilities.

## Credential Security

Passwords are not included in SQL files or committed to GitHub. Database credentials should be kept private.

## Conclusion

Role-based access control separates reporting responsibilities from appointment management and helps prevent unauthorized changes to database records.