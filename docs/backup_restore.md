# Database Backup and Recovery

## Backup

The clinic_appointment database can be backed up using the MySQL mysqldump utility.

Command:

```bash
mysqldump -u root -p clinic_appointment > clinic_appointment_backup.sql
```

This creates a SQL backup file containing the database structure and data. MySQL prompts for the password securely.

## Restore

The backup can be restored using the MySQL command-line client.

If the database does not exist, create it first:

```sql
CREATE DATABASE clinic_appointment;
```

Then restore the backup using:

```bash
mysql -u root -p clinic_appointment < clinic_appointment_backup.sql
```

## Backup Safety

- Store backups in a secure location.
- Do not commit backup files to a public GitHub repository.
- Protect backups that contain patient information.
- Test restores to verify that backups are usable.

## Conclusion

mysqldump creates a backup of the database, and the MySQL client can restore it from the backup file. This helps protect against accidental data loss.
