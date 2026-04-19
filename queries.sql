-- ============================================================
-- E-COMMERCE ANALYTICAL QUERIES
-- ============================================================
USE ecommerce;

-- ── 1. Total revenue per month ───────────────────────────────
SELECT
    DATE_FORMAT(paid_at, '%Y-%m')  AS month,
    COUNT(*)                        AS total_orders,
    SUM(amount)                     AS revenue
FROM payments
WHERE status = 'completed'
GROUP BY month
ORDER BY month;

-- ── 2. Top 5 best-selling products ──────────────────────────
SELECT
    p.name,
    SUM(oi.quantity)                AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders   o ON o.order_id   = oi.order_id
WHERE o.status != 'cancelled'
GROUP BY p.product_id, p.name
ORDER BY units_sold DESC
LIMIT 5;

-- ── 3. Customer lifetime value ───────────────────────────────
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id)              AS total_orders,
    SUM(pay.amount)                         AS lifetime_value
FROM customers c
JOIN orders   o   ON o.customer_id = c.customer_id
JOIN payments pay ON pay.order_id  = o.order_id
WHERE pay.status = 'completed'
GROUP BY c.customer_id, customer_name
ORDER BY lifetime_value DESC;

-- ── 4. Low stock alert ───────────────────────────────────────
SELECT
    p.name,
    i.quantity,
    i.reorder_level,
    (i.reorder_level - i.quantity) AS units_needed
FROM inventory i
JOIN products p ON p.product_id = i.product_id
WHERE i.quantity <= i.reorder_level
ORDER BY units_needed DESC;

-- ── 5. Revenue by category ───────────────────────────────────
SELECT
    cat.name                            AS category,
    COUNT(DISTINCT o.order_id)          AS orders,
    SUM(oi.quantity * oi.unit_price)    AS revenue
FROM order_items oi
JOIN products  p   ON p.product_id   = oi.product_id
JOIN categories cat ON cat.category_id = p.category_id
JOIN orders     o   ON o.order_id     = oi.order_id
WHERE o.status != 'cancelled'
GROUP BY cat.category_id, cat.name
ORDER BY revenue DESC;

-- ── 6. Average delivery time (days) ─────────────────────────
SELECT
    ROUND(AVG(DATEDIFF(delivered_at, ordered_at)), 1) AS avg_delivery_days
FROM orders
WHERE status = 'delivered'
  AND delivered_at IS NOT NULL;

-- ── 7. Monthly new customers ─────────────────────────────────
SELECT
    DATE_FORMAT(created_at, '%Y-%m') AS month,
    COUNT(*)                          AS new_customers
FROM customers
GROUP BY month
ORDER BY month;

-- ── 8. Customers who never placed an order ───────────────────
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;
