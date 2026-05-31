INSERT INTO retail.customers
(customer_id, first_name, last_name, email, phone, customer_status, created_at, updated_at)
VALUES
(501, 'Amit', 'Sharma', 'amit.sharma@example.com', '+27110000001', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(502, 'Sarah', 'Naidoo', 'sarah.naidoo@example.com', '+27110000002', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (customer_id) DO NOTHING;

INSERT INTO retail.orders
(order_id, customer_id, order_date, order_status, order_amount, created_at, updated_at)
VALUES
(9001, 501, CURRENT_TIMESTAMP, 'PAID', 899.99, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(9002, 502, CURRENT_TIMESTAMP, 'CREATED', 349.98, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (order_id) DO NOTHING;