# Clinic Appointment Database

## Project Overview

This project is a MySQL database system designed to manage clinic information and patient appointments.

It stores information about patients, doctors, departments, appointments, medical records, prescriptions, medications, and bills.

## Main Features

- Manage patient and doctor information.
- Schedule and track appointments.
- Store medical records and prescriptions.
- Track medications and billing.
- Maintain data integrity using primary keys, foreign keys, and unique constraints.
- Use views to organize appointment information.
- Use indexes to improve query performance.
- Provide a limited-access database user script.

## Database Tables

1. PATIENT
2. DOCTOR
3. DEPARTMENT
4. APPOINTMENT
5. MEDICAL_RECORD
6. PRESCRIPTION
7. MEDICATION
8. BILL

## Project Structure

- `docs/` - Project documentation and ERD diagrams.
- `sql/` - SQL scripts for database creation, data, queries, views, indexes, and security.
- `scripts/` - Database setup and reset scripts.
- `clinic_appointment_backup.sql` - Database backup.

## Requirements

- MySQL Server 8.0 or later.
- MySQL command-line client.

## Database Setup

Run the following commands from the project folder:

```bash
chmod +x scripts/setup.sh scripts/reset.sh
./scripts/setup.sh
```
Run the setup script on a fresh database. Do not run it repeatedly on an existing populated database.

## SQL Query Portfolio

The file `sql/05_queries.sql` demonstrates SELECT statements, filtering, sorting, joins, aggregate functions, GROUP BY, HAVING, subqueries, NULL values, and business questions.

## Security

The file `sql/08_security.sql` creates a database user with limited permissions. Change its example password before running the script.

## Documentation

Additional documentation is available in the `docs/` folder, including the proposal, requirements, business rules, ERDs, logical schema, data dictionary, normalization, and integrity rules.
