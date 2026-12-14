# Rebuild the inventory dashboard

## 1. Create the monthly stock position in SQL

Create a fresh SQLite database. Run the scripts in SQL in numeric order. The schema creates a single June inventory snapshot and a sales table with dated batches. The sample script adds 21 store–model positions and 42 dated sales batches, including two outside June. The view sums only June sales before joining on both store and model. The final query filters the view to positions that need replenishment and sorts them by closing stock.

For the included reporting period, SQL uses the date range from 1 June inclusive through 1 July exclusive. A LEFT JOIN keeps every stocked model. COALESCE converts missing sales to zero. Remaining stock equals opening stock plus deliveries minus sales. CASE labels zero balances Out of stock, positive balances at or below the reorder level Reorder, negative balances Check data and all other balances Healthy. The suggested quantity equals target stock minus remaining stock for valid positions at or below their threshold. A store and model together represent one inventory position.

## 2. Load the result into Power BI

Use the supplied Data/Stock_Position.csv or generate it from the included SQLite database with Refresh_Stock_CSV.py. Open a blank report in Power BI Desktop and choose **Home → Get data → Text/CSV → Transform Data**. Rename the query **Stock**. Set Store, Model and Status to Text. Set the seven quantity fields to Whole Number. Select **Close & Apply**. The CSV contains all stock positions so healthy and zero-sale models remain available in the report.

## 3. Add the measures

Select the Stock table and use **New measure** for each definition below. Use whole-number formatting.

    Phones on hand = SUM ( Stock[Remaining stock] )

    Positions to reorder =
        COALESCE ( COUNTROWS ( FILTER ( Stock, Stock[Suggested units] > 0 ) ), 0 )

    Suggested order = SUM ( Stock[Suggested units] )

    Stockouts =
        COALESCE (
            CALCULATE ( COUNTROWS ( Stock ), KEEPFILTERS ( Stock[Status] = "Out of stock" ) ),
            0
        )

    June units sold = SUM ( Stock[Units sold] )

SUM adds quantities within the current filter context. COUNTROWS counts store–model positions instead of units. KEEPFILTERS combines the stockout condition with any existing status selection, so filtering to Healthy produces zero stockouts. COALESCE displays zero when a count is blank.

## 4. Assemble the page

| Visual | Fields and setup |
|---|---|
| Title and subtitle | Mobile inventory and reorder. June 2026 close, four Gurugram stores, simulated data. |
| Three slicers | Add Store, Model and Status as separate slicers. Change each to Dropdown. |
| Four cards | Positions to reorder, Suggested order, Stockouts, Phones on hand. Use one measure per card. |
| Reorder bar chart | Store on the category axis and Suggested order as the value. Sort by the measure descending. |
| Sales bar chart | Model on the category axis and June units sold as the value. Sort by the measure descending. |
| Detail table | Store, Model, Opening stock, Received units, Units sold, Remaining stock, Reorder level, Target stock, Status, Suggested units. Set numeric detail fields to Don't summarize. Sort Remaining stock ascending. |

Use **Format → Edit interactions** if you change the visual interactions. Select each slicer and verify that it filters every card, chart and the table. Save the finished report.

## 5. Practise the interview questions

**Why join on both store and model?** The same phone can be sold in multiple stores. Using both fields applies the sales to the correct inventory position.

**How is the suggested order different from June sales?** June sales describe past demand. The suggested order uses the current balance and the target stock when the balance is at or below its reorder level.

**What would I add for a live business report?** A new snapshot per reporting period, a calendar, stock transfers and returns, supplier lead times and incoming purchase orders. The sample uses a fixed June snapshot and policy targets.
