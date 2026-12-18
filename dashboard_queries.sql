-- RetailPulse Live Sales: dashboard datasets
-- In the dashboard Data tab: Create from SQL, paste the query, click Run, rename the dataset.

-- Dataset: kpis
SELECT
SUM(orders) AS total_orders,
ROUND(SUM(revenue), 2) AS total_revenue,
ROUND(SUM(revenue) / SUM(orders), 2) AS avg_order_value
FROM workspace.retail_pulse.gold_sales_by_city;

-- Dataset: quality
SELECT valid_orders, rejected_orders, rejection_rate_pct
FROM workspace.retail_pulse.gold_data_quality;

-- Dataset: revenue_per_minute
SELECT minute_ist, orders, revenue
FROM workspace.retail_pulse.gold_sales_per_minute
ORDER BY minute_ist;

-- Dataset: by_category
SELECT category, orders, units, revenue
FROM workspace.retail_pulse.gold_sales_by_category
ORDER BY revenue DESC;

-- Dataset: top_products
SELECT product_name, category, units, revenue
FROM workspace.retail_pulse.gold_top_products
ORDER BY revenue DESC
LIMIT 10;

-- Dataset: by_city
SELECT city, orders, revenue, avg_order_value
FROM workspace.retail_pulse.gold_sales_by_city
ORDER BY revenue DESC;

-- Dataset: by_segment
SELECT segment, orders, revenue
FROM workspace.retail_pulse.gold_sales_by_segment;

-- Dataset: latest_rejections
SELECT order_id, city, customer_id, quantity, unit_price, _quarantined_at
FROM workspace.retail_pulse.silver_orders_quarantine
ORDER BY _quarantined_at DESC
LIMIT 10;

-- Dataset: latest_checks
SELECT checked_at, check_name, passed, detail
FROM workspace.retail_pulse.dq_check_results
ORDER BY checked_at DESC
LIMIT 8;
