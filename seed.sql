-- ============================================================
-- E-COMMERCE SEED DATA
-- ============================================================
USE ecommerce;

-- Customers
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Alice',   'Johnson',  'alice@example.com',  '555-1001'),
('Bob',     'Smith',    'bob@example.com',    '555-1002'),
('Carol',   'Davis',    'carol@example.com',  '555-1003'),
('David',   'Lee',      'david@example.com',  '555-1004'),
('Eva',     'Martinez', 'eva@example.com',    '555-1005');

-- Addresses
INSERT INTO addresses (customer_id, street, city, state, zip, is_default) VALUES
(1, '123 Maple St',   'Chicago',     'IL', '60601', TRUE),
(2, '456 Oak Ave',    'New York',    'NY', '10001', TRUE),
(3, '789 Pine Rd',    'Austin',      'TX', '73301', TRUE),
(4, '321 Elm Blvd',   'Seattle',     'WA', '98101', TRUE),
(5, '654 Cedar Ln',   'Miami',       'FL', '33101', TRUE);

-- Categories
INSERT INTO categories (name, parent_id) VALUES
('Electronics',   NULL),
('Clothing',      NULL),
('Books',         NULL),
('Laptops',       1),
('Smartphones',   1),
('Men',           2),
('Women',         2);

-- Products
INSERT INTO products (category_id, name, price, sku) VALUES
(4, 'ProBook Laptop 15"',       999.99,  'LPTK-001'),
(4, 'UltraSlim Notebook',       749.99,  'LPTK-002'),
(5, 'Galaxy X12',               699.99,  'SMPH-001'),
(5, 'iPhone Plus',              899.99,  'SMPH-002'),
(6, 'Classic Denim Jacket',      89.99,  'CLMN-001'),
(7, 'Floral Summer Dress',       59.99,  'CLWM-001'),
(3, 'SQL for Beginners',         29.99,  'BOOK-001'),
(3, 'Clean Code',                39.99,  'BOOK-002');

-- Inventory
INSERT INTO inventory (product_id, quantity, reorder_level) VALUES
(1, 50,  5),
(2, 30,  5),
(3, 80,  10),
(4, 60,  10),
(5, 100, 15),
(6, 120, 15),
(7, 200, 20),
(8, 180, 20);

-- Orders
INSERT INTO orders (customer_id, address_id, status, ordered_at, delivered_at) VALUES
(1, 1, 'delivered',  '2024-01-10 09:00:00', '2024-01-14 14:00:00'),
(1, 1, 'delivered',  '2024-02-05 11:00:00', '2024-02-09 10:00:00'),
(2, 2, 'shipped',    '2024-03-01 08:30:00', NULL),
(3, 3, 'delivered',  '2024-03-15 13:00:00', '2024-03-19 16:00:00'),
(4, 4, 'processing', '2024-04-01 07:45:00', NULL),
(5, 5, 'delivered',  '2024-04-10 15:20:00', '2024-04-14 12:00:00'),
(2, 2, 'cancelled',  '2024-04-12 09:10:00', NULL);

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1,  1, 999.99),
(1, 7,  2,  29.99),
(2, 3,  1, 699.99),
(3, 4,  1, 899.99),
(3, 8,  1,  39.99),
(4, 5,  2,  89.99),
(4, 6,  1,  59.99),
(5, 2,  1, 749.99),
(6, 3,  1, 699.99),
(6, 6,  3,  59.99),
(7, 1,  1, 999.99);

-- Payments
INSERT INTO payments (order_id, amount, method, status, paid_at) VALUES
(1, 1059.97, 'credit_card',   'completed', '2024-01-10 09:05:00'),
(2,  699.99, 'paypal',        'completed', '2024-02-05 11:03:00'),
(3,  939.98, 'stripe',        'completed', '2024-03-01 08:35:00'),
(4,  239.97, 'credit_card',   'completed', '2024-03-15 13:05:00'),
(5,  749.99, 'bank_transfer', 'pending',   NULL),
(6,  879.96, 'credit_card',   'completed', '2024-04-10 15:25:00'),
(7,  999.99, 'paypal',        'refunded',  '2024-04-12 09:15:00');
