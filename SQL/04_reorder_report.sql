SELECT store, model, remaining_stock, reorder_level,
       target_stock, status, suggested_units
FROM stock_position
WHERE status IN ('Reorder', 'Out of stock')
ORDER BY remaining_stock, suggested_units DESC, store, model;
