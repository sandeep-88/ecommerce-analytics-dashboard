# E-Commerce Analytics Dashboard

A full-stack analytics project built using PostgreSQL, FastAPI, SQL Window Functions, and Power BI.

## 🚀 Features

- PostgreSQL relational database design
- FastAPI backend APIs
- Advanced SQL analytics
- Power BI dashboard visualization
- Revenue analytics
- Customer analytics
- Product analytics
- Pagination and filtering APIs
- Search APIs

---

## 🛠️ Technologies Used

- PostgreSQL
- FastAPI
- Python
- SQL
- Power BI
- Uvicorn
- psycopg2

---

## 📊 SQL Concepts Used

- INNER JOIN
- GROUP BY
- ORDER BY
- DENSE_RANK()
- ROW_NUMBER()
- PARTITION BY
- Aggregate Functions
- Views
- Pagination
- Filtering
- Search Queries

---

## 📁 Project Structure

```text
ecommerce_analytics_api/
├── fastapi_backend/      → FastAPI backend APIs
├── sql/                  → PostgreSQL scripts and analytics queries
├── powerbi_dashboard/    → Dashboard screenshots
├── requirements.txt      → Python dependencies
└── README.md             → Project documentation
```

---

## 🔥 API Endpoints

| Endpoint | Description |
|---|---|
| `/users` | Get all users |
| `/top-customers` | Top customers by spending |
| `/best-products` | Best selling products |
| `/monthly-revenue` | Revenue analytics |
| `/customer-orders/{id}` | Customer order details |
| `/products-by-category` | Filter products by category |
| `/orders-paginated` | Pagination API |
| `/search-products` | Search products dynamically |

---

## 📈 Power BI Dashboard

The dashboard includes:

- Revenue KPI
- Customer KPI
- Product KPI
- Monthly Revenue Trend
- Top Customers
- Best Selling Products
- Revenue By Category

---

## ⚡ How To Run

### 1. Install dependencies

```bash
pip install -r requirements.txt
```

### 2. Run FastAPI server

```bash
uvicorn main:app --reload
```

### 3. Open API docs

```text
http://127.0.0.1:8000/docs
```

---

## 📌 Future Improvements

- JWT Authentication
- Docker Deployment
- Cloud Database Hosting
- Live Dashboard Refresh
- React Frontend
