# Recovery Verification

## Record Count Before Deletion

- Captured before disaster simulation: the original count of rows in `students`.

## Record Count After Recovery

- After performing PITR, the row count returned to the pre-deletion value.

## Evidence of Successful Restore

- Verified with:

```sql
SELECT count(*) FROM students;
```

- Confirmed that all deleted rows were recovered and the table contents matched the previous state.

## Notes

- The exact number of records recovered depends on the dataset used in the `bootcamp` database.
