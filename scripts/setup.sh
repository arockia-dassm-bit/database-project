#!/bin/bash

# Clinic Appointment Database Setup Script

set -e

echo "Starting Clinic Appointment Database setup..."

sudo mysql < sql/01_create_database.sql
sudo mysql < sql/02_create_tables.sql
sudo mysql < sql/03_constraints.sql
sudo mysql < sql/04_insert_data.sql
sudo mysql < sql/04_seed_data.sql
sudo mysql < sql/06_views.sql
sudo mysql < sql/07_indexes.sql

echo "Database setup completed successfully!"
