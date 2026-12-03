#!/bin/bash

# Clinic Appointment Database Reset Script
set -e

echo "WARNING: This will permanently delete the clinic_appointment database."
read -p "Are you sure you want to continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Reset cancelled."
    exit 0
fi

sudo mysql -e "DROP DATABASE IF EXISTS clinic_appointment;"

echo "Database deleted."
echo "Rebuilding database..."

./scripts/setup.sh
