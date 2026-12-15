# SQL Object Backup Rules

Follow these rules every time a SQL object in this project is changed
(stored procedure, table, view, index, function, trigger, etc.).
Do not create a backup when nothing is being changed.

## 1. Folder mapping

Each object type has its own folder. The backup is stored in the same folder as the object.

| Object type      | Folder                  |
|------------------|-------------------------|
| Table            | `Tables/`               |
| Stored procedure | `Store Procedures/`     |
| View             | `Views/`                |
| Index            | `Indexes/`              |
| Function         | `Functions/`            |
| Trigger          | `Triggers/`             |

If the folder for an object type does not exist yet, create it.

## 2. Backup naming

Before changing an object, copy its current file as a backup:

```
<ObjectName>_<DDMMYYYY>.sql
```

- `<ObjectName>` is the object name exactly as in the live file (for example `GetStudentDetails`).
- `<DDMMYYYY>` is today's date, with no separators (for example `15122026` for 15 December 2026).

Examples:

- `Store Procedures/GetStudentDetails_15122026.sql`
- `Tables/Students_15122026.sql`

## 3. Steps to follow when changing an object

1. Identify the object type and its folder from section 1.
2. Read the current file for the object. This is the version to back up.
3. Copy it unchanged to the same folder with the name from section 2.
   - If a backup with that name already exists on the same day, do not overwrite it.
     Add a suffix instead, for example `GetStudentDetails_15122026_2.sql`.
4. Apply the requested change to the original file (not to the backup).
5. Tell the user the backup path and the changed file path.

## 4. Rules

- Backups are full copies of the object's script before the change. Do not edit backups.
- Do not delete or rename existing backups.
- Only create backups for objects that are actually changed in the request.
- Keep the original object file name unchanged.
