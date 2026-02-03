-- ================================
-- 4) INDEXES
-- ================================
USE ecommerce_db;
CREATE INDEX idx_orders_user ON orders(user_id, order_date);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_products_category ON products(category_id);


SELECT * FROM products;

-- 2. Sort: List users by signup date
SELECT user_id, name, created_at FROM users ORDER BY created_at DESC;

-- 3. Filtering: Orders above 500
SELECT * FROM orders WHERE total_amount > 500;

-- 4. Join: Orders with user names
SELECT o.order_id,u.name,o.total_amount
FROM orders o
JOIN users u ON o.user_id=u.user_id;

-- 5. Aggregate: Total sales revenue
SELECT SUM(total_amount) AS total_revenue FROM orders;

-- 6. Count: Number of orders per user
SELECT u.name,COUNT(o.order_id) AS total_orders
FROM users u
LEFT JOIN orders o ON u.user_id=o.user_id
GROUP BY u.name;

-- 7. Top 5 products by units sold
SELECT p.name,SUM(oi.qty) AS total_units
FROM order_items oi
JOIN products p ON oi.product_id=p.product_id
GROUP BY p.name
ORDER BY total_units DESC
LIMIT 5;

-- 8. Monthly revenue trend
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY month
ORDER BY month;

-- 9. Most active customers by spend
SELECT u.name,SUM(o.total_amount) AS spend
FROM users u
JOIN orders o ON u.user_id=o.user_id
GROUP BY u.name
ORDER BY spend DESC
LIMIT 3;

-- 10. Average order value
SELECT AVG(total_amount) AS avg_order_value FROM orders;

-- 11. Category-wise revenue
SELECT c.name,SUM(oi.qty*oi.unit_price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id=p.product_id
JOIN categories c ON p.category_id=c.category_id
GROUP BY c.name;

-- 12. Inventory low stock
SELECT p.name,i.on_hand_qty
FROM inventory i
JOIN products p ON i.product_id=p.product_id
WHERE i.on_hand_qty < i.reorder_level;

-- 13. Returns analysis
SELECT p.name,COUNT(r.return_id) AS return_count,SUM(r.refunded_amount) AS total_refund
FROM returns r
JOIN products p ON r.product_id=p.product_id
GROUP BY p.name;

-- 14. On-time deliveries
SELECT carrier, COUNT(*) AS total, SUM(CASE WHEN status='delivered' THEN 1 ELSE 0 END) AS delivered
FROM shipments
GROUP BY carrier;

-- 15. Payment method mix
SELECT method, COUNT(*) AS cnt, SUM(amount) AS total
FROM payments
WHERE status='success'
GROUP BY method;

-- 16. Top categories by sales
SELECT c.name,SUM(oi.qty) AS units
FROM order_items oi
JOIN products p ON oi.product_id=p.product_id
JOIN categories c ON c.category_id=p.category_id
GROUP BY c.name
ORDER BY units DESC;

-- 17. Churn: users with no orders in last 90 days
SELECT u.user_id,u.name
FROM users u
LEFT JOIN orders o ON u.user_id=o.user_id AND o.order_date > NOW()-INTERVAL 90 DAY
WHERE o.order_id IS NULL;

-- 18. Customer lifetime spend
SELECT u.name,SUM(o.total_amount) AS lifetime_value
FROM users u
JOIN orders o ON u.user_id=o.user_id
GROUP BY u.name;

-- 19. Average delivery time
SELECT AVG(DATEDIFF(delivered_at,shipped_at)) AS avg_days
FROM shipments
WHERE delivered_at IS NOT NULL;

-- 20. Revenue by city 
-- ================================
CREATE OR REPLACE VIEW monthly_revenue AS
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY month;

select * from orders

