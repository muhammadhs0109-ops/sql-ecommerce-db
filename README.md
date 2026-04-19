# 🛒 E-Commerce Database

A fully normalized relational database for an online store, complete with customers, products, orders, payments, and inventory tracking.

## Schema Overview

```
customers ──< addresses
customers ──< orders ──< order_items >── products >── categories
orders ──── payments                    products ──── inventory
```

## Tables

| Table | Description |
|---|---|
| `customers` | Registered users |
| `addresses` | Shipping addresses per customer |
| `categories` | Hierarchical product categories |
| `products` | Product catalog |
| `inventory` | Stock levels with reorder alerts |
| `orders` | Order header with status tracking |
| `order_items` | Line items per order |
| `payments` | Payment records per order |

## Files

- `schema.sql` — Create all tables
- `seed.sql` — Insert sample data
- `queries.sql` — Analytical queries

## How to Run

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed.sql
mysql -u root -p < queries.sql
```

## Sample Queries Included

1. Total revenue per month
2. Top 5 best-selling products
3. Customer lifetime value
4. Low stock alerts
5. Revenue by category
6. Average delivery time
7. Monthly new customers
8. Customers who never ordered

## Tech

- **SQL Flavor**: MySQL 8+
- **Concepts**: Normalization, foreign keys, JOINs, aggregations, DATE functions
