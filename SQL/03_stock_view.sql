-- Persist the calculation as a view so every report uses the same rules.
CREATE VIEW stock_position AS
WITH june_sales AS (
    SELECT store, model, SUM(units) AS units_sold
    FROM sales
    WHERE sale_date >= '2026-06-01' AND sale_date < '2026-07-01'
    GROUP BY store, model
),
balances AS (
    SELECT i.store, i.model, i.opening_stock, i.received_units,
           COALESCE(s.units_sold, 0) AS units_sold,
           i.opening_stock + i.received_units - COALESCE(s.units_sold, 0) AS remaining_stock,
           i.reorder_level, i.target_stock
    FROM inventory AS i
    LEFT JOIN june_sales AS s ON i.store = s.store AND i.model = s.model
)
SELECT balances.*,
       CASE WHEN remaining_stock < 0 THEN 'Check data'
            WHEN remaining_stock = 0 THEN 'Out of stock'
            WHEN remaining_stock <= reorder_level THEN 'Reorder'
            ELSE 'Healthy' END AS status,
       CASE WHEN remaining_stock BETWEEN 0 AND reorder_level
            THEN target_stock - remaining_stock ELSE 0 END AS suggested_units
FROM balances;
