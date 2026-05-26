CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(100),
    age INT,
    phone BIGINT
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price NUMERIC(10,2)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT,
    order_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES users(id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,

    order_id INT,
    product_id INT,

    quantity INT,

    item_price NUMERIC(10,2),
    total_price NUMERIC(10,2),

    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);