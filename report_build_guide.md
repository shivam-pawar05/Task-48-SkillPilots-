# Power BI report build guide

## 1. Import the CSV
1. Open Power BI Desktop.
2. Select **Get data → Text/CSV**.
3. Choose `audit_logs_last_month.csv` (or `data/sample_audit_logs.csv` for a demo).
4. Select **Transform Data** and verify the data types:
   - `EVENT_TIMESTAMP`: Date/Time
   - `RETURN_CODE`: Whole number
   - Remaining columns: Text
5. Select **Close & Apply**.

## 2. Recommended report visuals
Create a report page named **Audit Compliance Overview**.

- **Card:** Total audit events (use the `Total Audit Events` measure).
- **Clustered column chart:** `ACTION_NAME` on Axis; `Total Audit Events` in Values.
- **Bar chart:** `DBUSERNAME` on Axis; `Total Audit Events` in Values.
- **Line chart:** `EVENT_TIMESTAMP` (date hierarchy or continuous date/time) on X-axis;
  `Total Audit Events` in Values.
- **Table:** `EVENT_TIMESTAMP`, `DBUSERNAME`, `ACTION_NAME`, `OBJECT_SCHEMA`,
  `OBJECT_NAME`, `RETURN_CODE`, `UNIFIED_AUDIT_POLICIES`.
- **Slicers:** `DBUSERNAME`, `ACTION_NAME`, `EVENT_TIMESTAMP`, and `RETURN_CODE`.

## 3. Compliance-focused checks
- Add a filter for non-zero `RETURN_CODE` to review unsuccessful operations.
- Review unusual event volumes by user, action, or time period.
- Validate the report against the source database and your organization's audit policy.
- Do not treat the illustrative sample rows as actual security findings.

## 4. Publish
1. Save the `.pbix` file.
2. Sign in to Power BI Service using your organization's approved account.
3. Select **Publish** and choose the approved workspace.
4. Verify workspace/report permissions with the compliance team.
5. If using a scheduled refresh, configure an approved gateway and credentials in Power BI Service.
6. Share the report only with authorized recipients.
