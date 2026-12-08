# Oracle Audit Compliance Report (Power BI)

## Project objective
Build a compliance report that extracts Oracle Unified Audit records for the past month,
imports the CSV into Power BI, visualizes event types, users, and timestamps, and publishes
the report for the compliance team.

> The included CSV is illustrative sample data only. Replace it with an export from your
> authorized Oracle environment before using the report for real compliance work.

## Project contents
- `sql/export_audit_logs.sql` — SQL*Plus script to export the previous month's audit records.
- `data/sample_audit_logs.csv` — sample data for building and testing visuals.
- `powerbi/report_build_guide.md` — Power BI import, visual, and publishing steps.
- `powerbi/measures.dax` — optional DAX measures.

## Run the SQL export
1. Use an account authorized to read `UNIFIED_AUDIT_TRAIL` (or ask your Oracle DBA to run it).
2. Open SQL*Plus and connect to the correct database/service.
3. Run `@sql/export_audit_logs.sql`.
4. The script writes `audit_logs_last_month.csv` in the SQL*Plus working directory.
5. Import that exported file into Power BI Desktop.

The query uses the previous one-month rolling window relative to execution time.
Confirm your organization's retention, access, and reporting requirements with your DBA.

## Important
- Do not put database passwords in this project or share credentials.
- Audit data can contain sensitive operational information. Store and publish it only
  in approved locations and restrict report access to authorized users.
- The sample file is not evidence of activity in your database.
