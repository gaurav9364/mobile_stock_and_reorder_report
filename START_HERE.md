# Mobile inventory and reorder dashboard

SQL and Power BI portfolio project for a mobile retail analyst interview. The report uses simulated data from four Gurugram stores, with stock positions as of 30 June 2026.

## Open the Power BI report

1. Use current **Power BI Desktop on Windows**. Extract the whole ZIP into a local folder such as C:\PowerBI\MobileInventory.
2. Open **MobileInventory.pbip** from the extracted folder. Its Report and SemanticModel folders must sit next to it. If Desktop prompts for support for project files or enhanced report format, use **File → Options and settings → Options → Preview features** to enable the corresponding settings if available, then restart Desktop.
3. Choose **Home → Refresh**. The project includes 21 plain Power Query sample rows. Leave the CsvPath parameter blank for this run.
4. Clear Store, Model and Stock status. The four cards should read **10 positions to reorder**, **115 phones suggested**, **1 stockout** and **146 phones on hand**.
5. For a single-file copy, choose **File → Save as** and select the **Power BI Desktop file (.pbix)** format. Close it, reopen it and check the cards before the interview.

Microsoft’s instructions for the project format are available in the [Power BI Desktop project documentation](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview).

## Live demonstration

| Action | What to show |
|---|---|
| Clear all filters | Four stores and 21 store–model positions. 392 phones sold in June. |
| Select Sector 14 | Three positions need replenishment, with 41 phones suggested in total. Pro 5G has zero on hand and needs 15. |
| Select Mini 5G with Store cleared | Palam Vihar sold zero Mini 5G phones. It has 3 on hand and should order 9 to reach its target of 12. |
| Filter Stock status to Out of stock | The report narrows to the one stocked combination with zero remaining. |
| Click a store bar | The report highlights or filters related visuals. Click away to clear the selection. |

**How I’d explain it:** “This report helps a mobile retail team decide what to reorder. I aggregated June sales by store and phone model in SQL, then left-joined the totals to inventory so phones with zero sales stayed visible. Power BI shows stockouts, the reorder quantity and the detailed calculation. In the sample, ten store–model combinations needed 115 phones.”

## Connect Power BI to an updated SQL export

1. Open **Transform data → Edit parameters** and set **CsvPath** to the full path of Data\Stock_Position.csv. Use the path without quotes. Apply changes and refresh. The CSV has the same column names as the embedded sample, so the visuals and measures continue to use the Stock table.
2. On a copy of this project, update inventory or sales in **Data\Mobile_Stock.db** with your SQLite editor. Save the changes. From PowerShell in the project folder run **py Refresh_Stock_CSV.py**. The exporter uses Python 3 and the built-in sqlite3 and csv modules.
3. Click **Home → Refresh** in Power BI. Clearing CsvPath returns the report to the original sample.
4. For a safe practice scenario, add one received unit for Sector 14’s Lite 5G. Its closing stock rises from 3 to 4 and its suggested order falls from 13 to 12. The unfiltered cards should show 147 on hand and 114 suggested. Restore the original inventory figure, export and refresh again.

If a refresh fails, open **Transform data**, select **Stock** and inspect the final Applied Step. For a workbook without the packaged report, use **Get data → Text/CSV** with Data/Stock_Position.csv. Rename the query Stock and use the field assignments in BUILD_GUIDE.md to rebuild the report.

## Included files

| File or folder | Purpose |
|---|---|
| MobileInventory.pbip | Open the editable report in Power BI Desktop. |
| MobileInventory.Report | Report page, visuals and their field assignments. |
| MobileInventory.SemanticModel | Power Query source, column types and DAX measures. |
| Data | SQLite database, full stock snapshot and saved reorder-only output. |
| SQL | Table creation, sample inserts, stock calculation and final purchasing list. |
| Refresh_Stock_CSV.py | Re-export the SQL stock calculation for Power BI. |
| BUILD_GUIDE.md | Rebuild steps, formulas and interview answers. |
