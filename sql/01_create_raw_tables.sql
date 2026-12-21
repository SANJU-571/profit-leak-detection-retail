SELECT * FROM raw_stores;

SELECT COUNT(*) FROM raw_stores;
SELECT DISTINCT Provience
FROM raw_stores
ORDER BY provience;
SELECT 'stores' AS table_name, COUNT(*) FROM raw_stores
UNION ALL SELECT 'products',    COUNT(*) FROM raw_products
UNION ALL SELECT 'customers',   COUNT(*) FROM raw_customers
UNION ALL SELECT 'calendar',    COUNT(*) FROM raw_calendar
UNION ALL SELECT 'promotions',  COUNT(*) FROM raw_promotions
UNION ALL SELECT 'orders',      COUNT(*) FROM raw_orders
UNION ALL SELECT 'order_items', COUNT(*) FROM raw_order_items
UNION ALL SELECT 'returns',     COUNT(*) FROM raw_returns;
