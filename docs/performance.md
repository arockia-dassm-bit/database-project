# Database Performance

## Views

Two views were created to simplify queries in the clinic appointment database.

### appointment_schedule

This view combines the APPOINTMENT, PATIENT, and DOCTOR tables. It displays appointment information along with patient and doctor names.

### doctor_appointment_summary

This view shows the total number of appointments for each doctor. It uses COUNT(), LEFT JOIN, and GROUP BY.

## Indexes

The following indexes were created to improve frequently used appointment searches.

| Index | Purpose |
|---|---|
| idx_appointment_date | Helps search appointments by date. |
| idx_appointment_doctor_date | Helps search appointments by doctor and date. |
| idx_appointment_status_date | Helps filter appointments by status and date. |

## Query Analysis

The EXPLAIN statement can be used to examine how MySQL executes queries and whether indexes are considered.

Example:

```sql
EXPLAIN
SELECT *
FROM APPOINTMENT
WHERE Appointment_Date = '2026-11-20';
```

EXPLAIN provides information about the query execution plan, including possible indexes and the index MySQL may choose.

## Conclusion

Views simplify access to frequently used information, and indexes can improve search performance. Indexes were selected based on appointment search patterns. Query performance can be examined using EXPLAIN.