-- ============================================================
-- E-COMMERCE DATABASE
-- Schema: customers, products, orders, payments, inventory
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- ────────────────────────────────────────────────────────────
-- CUSTOMERS
-- ────────────────────────────────────────────────────────────
CREATE TABLE customers (
    customer_id   INT           PRIMARY KEY AUTO_INCREMENT,
    first_name    VARCHAR(50)   NOT NULL,
    last_name     VARCHAR(50)   NOT NULL,
    email         VARCHAR(100)  NOT NULL UNIQUE,
    phone         VARCHAR(20),
    created_at    DATETIME      DEFAULT CURRENT_TIMESTAMP
);

-- ────────────────────────────────────────────────────────────
-- ADDRESSES
-- ────────────────────────────────────────────────────────────
CREATE TABLE addresses (
    address_id    INT           PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT           NOT NULL,
    street        VARCHAR(150)  NOT NULL,
    city          VARCHAR(80)   NOT NULL,
    state         VARCHAR(50),
    zip           VARCHAR(20),
    country       VARCHAR(60)   DEFAULT 'USA',
    is_default    BOOLEAN       DEFAULT FALSE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ────────────────────────────────────────────────────────────
-- CATEGORIES
-- ────────────────────────────────────────────────────────────
CREATE TABLE categories (
    category_id   INT           PRIMARY KEY AUTO_INCREMENT,
    name          VARCHAR(80)   NOT NULL,
    parent_id     INT,
    FOREIGN KEY (parent_id) REFERENCES categories(category_id)
);

-- ────────────────────────────────────────────────────────────
-- PRODUCTS
-- ────────────────────────────────────────────────────────────
CREATE TABLE products (
    product_id    INT           PRIMARY KEY AUTO_INCREMENT,
    category_id   INT,
    name          VARCHAR(150)  NOT NULL,
    description   TEXT,
    price         DECIMAL(10,2) NOT NULL,
    sku           VARCHAR(50)   UNIQUE,
    created_at    DATETIME      DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- ────────────────────────────────────────────────────────────
-- INVENTORY
-- ────────────────────────────────────────────────────────────
CREATE TABLE inventory (
    product_id    INT           PRIMARY KEY,
    quantity      INT           NOT NULL DEFAULT 0,
    reorder_level INT           DEFAULT 10,
    updated_at    DATETIME      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ────────────────────────────────────────────────────────────
-- ORDERS
-- ────────────────────────────────────────────────────────────
CREATE TABLE orders (
    order_id      INT           PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT           NOT NULL,
    address_id    INT,
    status        ENUM('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
    ordered_at    DATETIME      DEFAULT CURRENT_TIMESTAMP,
    delivered_at  DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (address_id)  REFERENCES addresses(address_id)
);

-- ────────────────────────────────────────────────────────────
-- ORDER ITEMS
-- ────────────────────────────────────────────────────────────
CREATE TABLE order_items (
    item_id       INT           PRIMARY KEY AUTO_INCREMENT,
    order_id      INT           NOT NULL,
    product_id    INT           NOT NULL,
    quantity      INT           NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ────────────────────────────────────────────────────────────
-- PAYMENTS
-- ────────────────────────────────────────────────────────────
CREATE TABLE payments (
    payment_id    INT           PRIMARY KEY AUTO_INCREMENT,
    order_id      INT           NOT NULL UNIQUE,
    amount        DECIMAL(10,2) NOT NULL,
    method        ENUM('credit_card','paypal','stripe','bank_transfer') NOT NULL,
    status        ENUM('pending','completed','failed','refunded') DEFAULT 'pending',
    paid_at       DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
