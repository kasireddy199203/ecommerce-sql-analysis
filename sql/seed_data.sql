INSERT INTO customers (customer_id, first_name, last_name, email, country, signup_date) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', 'USA', '2023-01-10'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', 'USA', '2023-02-14'),
(3, 'Alice', 'Johnson', 'alice.johnson@example.com', 'Canada', '2023-03-02'),
(4, 'Bob', 'Williams', 'bob.williams@example.com', 'UK', '2023-03-20'),
(5, 'Charlie', 'Brown', 'charlie.brown@example.com', 'USA', '2023-04-05'),
(6, 'Diana', 'Miller', 'diana.miller@example.com', 'Canada', '2023-04-18'),
(7, 'Ethan', 'Davis', NULL, 'UK', '2023-05-01'),
(8, 'Fiona', 'Garcia', 'fiona.garcia@example.com', 'India', '2023-05-22'),
(9, 'George', 'Martinez', 'george.martinez@example.com', 'India', '2023-06-09'),
(10, 'Hannah', 'Rodriguez', 'hannah.rodriguez@example.com', 'USA', '2023-06-30');

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Home & Kitchen'),
(3, 'Books'),
(4, 'Apparel'),
(5, 'Sports & Outdoors');

INSERT INTO products (product_id, product_name, category_id, price, cost) VALUES
(1, 'Wireless Headphones', 1, 89.99, 40.00),
(2, 'Smart Watch', 1, 199.99, 95.00),
(3, 'Bluetooth Speaker', 1, 59.99, 25.00),
(4, 'Non-Stick Pan Set', 2, 74.99, 30.00),
(5, 'Coffee Maker', 2, 49.99, 20.00),
(6, 'Mystery Novel', 3, 14.99, 5.00),
(7, 'Cookbook', 3, 24.99, 9.00),
(8, 'Men''s Jacket', 4, 89.99, 35.00),
(9, 'Women''s Sneakers', 4, 64.99, 28.00),
(10, 'Yoga Mat', 5, 29.99, 10.00);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1, 1, '2023-08-01', 'completed'),
(2, 1, '2023-09-12', 'completed'),
(3, 2, '2023-08-05', 'completed'),
(4, 2, '2023-10-02', 'cancelled'),
(5, 3, '2023-08-20', 'completed'),
(6, 4, '2023-09-01', 'completed'),
(7, 4, '2023-11-15', 'completed'),
(8, 5, '2023-08-28', 'returned'),
(9, 6, '2023-09-19', 'completed'),
(10, 7, '2023-10-10', 'completed'),
(11, 8, '2023-09-25', 'pending'),
(12, 9, '2023-10-30', 'completed'),
(13, 10, '2023-11-05', 'completed'),
(14, 3, '2023-12-01', 'completed'),
(15, 1, '2026-09-01', 'completed');   -- future-dated order (intentional data quality issue)

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_pct) VALUES
(1, 1, 1, 1, 89.99, 0),
(2, 1, 6, 2, 14.99, 10),
(3, 2, 2, 1, 199.99, 5),
(4, 3, 3, 1, 59.99, 0),
(5, 4, 4, 1, 74.99, 0),
(6, 5, 5, 2, 49.99, 0),
(7, 6, 7, 1, 24.99, 0),
(8, 6, 8, 1, 89.99, 15),
(9, 7, 9, 1, 64.99, 0),
(10, 8, 10, 3, 29.99, 0),
(11, 9, 1, 2, 89.99, 0),
(12, 10, 2, 1, 199.99, 0),
(13, 11, 3, 1, 59.99, 0),
(14, 12, 6, 1, 14.99, 0),
(15, 13, 8, 1, 89.99, 0),
(16, 14, 9, 2, 64.99, 0),
(17, 15, 1, 1, 89.99, 0),
(18, 9, 99, 1, 19.99, 0);   -- references a non-existent product_id (intentional data quality issue)

INSERT INTO payments (payment_id, order_id, payment_date, amount, payment_method, status) VALUES
(1, 1, '2023-08-01', 119.97, 'credit_card', 'paid'),
(2, 2, '2023-09-12', 189.99, 'credit_card', 'paid'),
(3, 3, '2023-08-05', 59.99, 'paypal', 'paid'),
(4, 4, '2023-10-02', 0.00, 'paypal', 'refunded'),
(5, 5, '2023-08-20', 99.98, 'credit_card', 'paid'),
(6, 6, '2023-09-01', 100.06, 'debit_card', 'paid'),
(7, 7, '2023-11-15', 64.99, 'credit_card', 'paid'),
(8, 8, '2023-08-28', 89.97, 'paypal', 'paid'),
(9, 9, '2023-09-19', 179.98, 'credit_card', 'paid'),
(10, 10, '2023-10-10', 199.99, 'credit_card', 'paid'),
(11, 11, '2023-09-25', 59.99, 'debit_card', 'failed'),
(12, 12, '2023-10-30', 14.99, 'paypal', 'paid'),
(13, 13, '2023-11-05', 89.99, 'credit_card', 'paid'),
(14, 14, '2023-12-01', 129.98, 'credit_card', 'paid'),
(15, 15, '2026-09-01', 89.99, 'credit_card', 'paid');

INSERT INTO reviews (review_id, product_id, customer_id, rating, review_date) VALUES
(1, 1, 1, 5, '2023-08-10'),
(2, 2, 2, 4, '2023-09-20'),
(3, 3, 3, 3, '2023-08-25'),
(4, 4, 4, 5, '2023-09-05'),
(5, 6, 1, 4, '2023-08-15'),
(6, 8, 6, 2, '2023-09-10'),
(7, 9, 4, 5, '2023-11-20'),
(8, 5, 5, 3, '2023-08-30'),
(9, 10, 8, 4, '2023-09-15'),
(10, 7, 9, 5, '2023-11-01');