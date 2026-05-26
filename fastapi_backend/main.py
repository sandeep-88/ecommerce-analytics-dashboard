from fastapi import FastAPI
import psycopg2
from psycopg2.extras import RealDictCursor

app = FastAPI()

def get_connection():
    return psycopg2.connect(
        host="localhost",
        database="ecommerce_analytics_db",
        user="postgres",
        password="admin8805",
        cursor_factory=RealDictCursor
    )

@app.get("/")
def home():
    return {"message": "E-Commerce Analytics API Running"}

@app.get("/users")
def get_users():
    conn = get_connection()
    cur = conn.cursor()

    cur.execute("SELECT * FROM users;")
    users = cur.fetchall()

    cur.close()
    conn.close()

    return users

@app.get("/top-customers")
def top_customers():

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT 
            u.name,
            SUM(oi.total_price) AS total_spent,

            DENSE_RANK() OVER (
                ORDER BY SUM(oi.total_price) DESC
            ) AS spending_rank

        FROM users u

        INNER JOIN orders o
        ON u.id = o.user_id

        INNER JOIN order_items oi
        ON o.order_id = oi.order_id

        GROUP BY u.name;
    """

    cur.execute(query)

    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/best-products")
def best_products():

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT 
            p.product_name,
            p.category,
            SUM(oi.quantity) AS total_quantity_sold,
            SUM(oi.total_price) AS total_revenue,

            DENSE_RANK() OVER (
                ORDER BY SUM(oi.quantity) DESC
            ) AS product_rank

        FROM products p

        INNER JOIN order_items oi
        ON p.product_id = oi.product_id

        GROUP BY p.product_name, p.category;
    """

    cur.execute(query)
    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/monthly-revenue")
def monthly_revenue():

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT
            DATE_TRUNC('month', o.order_date) AS month,
            SUM(oi.total_price) AS total_revenue
        FROM orders o
        INNER JOIN order_items oi
        ON o.order_id = oi.order_id
        GROUP BY DATE_TRUNC('month', o.order_date)
        ORDER BY month;
    """

    cur.execute(query)
    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/customer-orders/{user_id}")
def customer_orders(user_id: int):

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT
            u.name,
            o.order_id,
            o.order_date,
            p.product_name,
            oi.quantity,
            oi.total_price

        FROM users u

        INNER JOIN orders o
        ON u.id = o.user_id

        INNER JOIN order_items oi
        ON o.order_id = oi.order_id

        INNER JOIN products p
        ON oi.product_id = p.product_id

        WHERE u.id = %s;
    """

    cur.execute(query, (user_id,))

    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/top-customers-limit")
def top_customers_limit(limit: int = 3):

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT 
            u.name,
            SUM(oi.total_price) AS total_spent,
            DENSE_RANK() OVER (
                ORDER BY SUM(oi.total_price) DESC
            ) AS spending_rank
        FROM users u
        INNER JOIN orders o
        ON u.id = o.user_id
        INNER JOIN order_items oi
        ON o.order_id = oi.order_id
        GROUP BY u.name
        ORDER BY total_spent DESC
        LIMIT %s;
    """

    cur.execute(query, (limit,))
    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/products-by-category")
def products_by_category(category: str):

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT
            p.product_name,
            p.category,
            SUM(oi.quantity) AS total_quantity_sold,
            SUM(oi.total_price) AS total_revenue
        FROM products p
        INNER JOIN order_items oi
        ON p.product_id = oi.product_id
        WHERE p.category = %s
        GROUP BY p.product_name, p.category
        ORDER BY total_revenue DESC;
    """

    cur.execute(query, (category,))
    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/orders-paginated")
def orders_paginated(limit: int = 5, offset: int = 0):

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT
            u.name,
            o.order_id,
            o.order_date,
            p.product_name,
            oi.quantity,
            oi.total_price
        FROM users u
        INNER JOIN orders o
        ON u.id = o.user_id
        INNER JOIN order_items oi
        ON o.order_id = oi.order_id
        INNER JOIN products p
        ON oi.product_id = p.product_id
        ORDER BY o.order_date DESC
        LIMIT %s OFFSET %s;
    """

    cur.execute(query, (limit, offset))
    result = cur.fetchall()

    cur.close()
    conn.close()

    return result

@app.get("/search-products")
def search_products(keyword: str):

    conn = get_connection()
    cur = conn.cursor()

    query = """
        SELECT
            product_id,
            product_name,
            category,
            price
        FROM products
        WHERE product_name ILIKE %s;
    """

    search_value = f"%{keyword}%"

    cur.execute(query, (search_value,))

    result = cur.fetchall()

    cur.close()
    conn.close()

    return result