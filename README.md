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
- Provide database roles and a limited-access database user script.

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

- Ubuntu Linux.
- MySQL Server 8.0 or later.
- MySQL command-line client.
- Git.
- A user account with permission to run MySQL commands using `sudo`.

## Installation and Database Setup

### 1. Install the required software

```bash
sudo apt update
sudo apt install mysql-server git -y
sudo systemctl enable --now mysql
```

### 2. Clone the repository

```bash
git clone https://github.com/arockia-dassm-bit/database-project.git
cd database-project
```

### 3. Run the setup script

```bash
chmod +x scripts/setup.sh scripts/reset.sh
./scripts/setup.sh
```

The setup script creates the database, creates the tables, applies constraints, inserts the original and additional seed data, creates views, and creates indexes.

**Important:** Run the setup script on a fresh database. It is not designed to be run repeatedly on an existing populated database.

## SQL Query Portfolio

The file `sql/05_queries.sql` demonstrates:

- SELECT statements
- Filtering with WHERE
- Sorting with ORDER BY
- Multi-table JOIN operations
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- NULL value queries
- Business-related questions

To execute the query portfolio:

```bash
sudo mysql clinic_appointment < sql/05_queries.sql
```

## Views and Indexes

- `sql/06_views.sql` creates database views.
- `sql/07_indexes.sql` creates indexes to support query performance.

These scripts are included in the main setup process.

## Security

The file `sql/08_security.sql` contains database roles, permissions, and a limited-access database user.

Change the example password in this file before executing it. The security script is separate from the main setup process.

## Resetting the Database

The script `scripts/reset.sh` deletes the existing `clinic_appointment` database and rebuilds it.

**Warning:** Running this script permanently deletes the current database before rebuilding it. Use it only when you intentionally want to reset the database.

## Documentation

Additional documentation is available in the `docs/` folder, including:

- Project proposal
- Requirements
- Business rules
- Data dictionary
- Normalization
- Integrity rules
- Security
- Performance
- Backup and restore
- Conceptual and logical ERD diagrams
