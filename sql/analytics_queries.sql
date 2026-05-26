// Multi-table order details
SELECT 
    u.name,
    u.city,
    o.order_id,
    o.order_date,
    p.product_name,
    p.category,
    oi.quantity,
    oi.item_price,
    oi.total_price
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;


// Top customers by spending
SELECT 
    u.name,
    SUM(oi.total_price) AS total_spent
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY u.name
ORDER BY total_spent DESC;


// DENSE_RANK customers by spending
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


// Best selling products
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.total_price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name, p.category
ORDER BY total_quantity_sold DESC;


//ROW_NUMBER: each user’s orders numbered
SELECT 
    u.name,
    o.order_id,
    o.order_date,
    oi.total_price,
    ROW_NUMBER() OVER (
        PARTITION BY u.id
        ORDER BY o.order_date
    ) AS order_number_for_user
FROM users u
JOIN orders o ON u.id = o.user_id
JOIN order_items oi ON o.order_id = oi.order_id;