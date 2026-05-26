INSERT INTO users(name, email, city, age, phone)
VALUES
('Rahul', 'rahul@gmail.com', 'Mumbai', 23, 4637237645),
('Sandeep', 'sandeep@gmail.com', 'Nagpur', 25, 8826261612),
('Ankit', 'ankit@gmail.com', 'Pune', 23, 3456987652),
('Aryan', 'aryan@gmail.com', 'Delhi', 26, 5627723276);

INSERT INTO products(product_name, category, price)
VALUES
('Laptop', 'Electronics', 75000),
('Headphones', 'Electronics', 3000),
('Office Chair', 'Furniture', 12000),
('T-Shirt', 'Fashion', 1500);

INSERT INTO orders (user_id, order_date)
VALUES
(1, '2026-05-20'),
(2, '2026-05-20'),
(3, '2026-05-21'),
(1, '2026-05-22'),
(4, '2026-05-22');

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    item_price,
    total_price
)
VALUES
(1, 1, 1, 70000, 70000),

(1, 3, 2, 3000, 6000),

(2, 2, 1, 30000, 30000),

(3, 4, 1, 8000, 8000),

(4, 1, 1, 70000, 70000),

(4, 7, 3, 1000, 3000),

(5, 5, 1, 12000, 12000);