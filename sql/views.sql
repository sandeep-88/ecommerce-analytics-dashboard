// Top customers view
CREATE VIEW top_customers_view AS
SELECT 
    u.name,
    SUM(oi.total_price) AS total_spent,
    DENSE_RANK() OVER (
        ORDER BY SUM(oi.total_price) DESC
    ) AS spending_rank
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY u.name;


// Monthly revenue view
CREATE VIEW monthly_revenue_view AS
SELECT
    DATE_TRUNC('month', o.order_date) AS month,
    SUM(oi.total_price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;


// Best products view
CREATE VIEW best_products_view AS
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.total_price) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(oi.quantity) DESC
    ) AS product_rank
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name, p.category;


// Category revenue view
CREATE VIEW category_revenue_view AS
SELECT
    p.category,
    SUM(oi.total_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category;