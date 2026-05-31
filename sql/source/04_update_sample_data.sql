UPDATE retail.orders
SET order_status = 'PAID',
    updated_at = CURRENT_TIMESTAMP
WHERE order_id = 9002;