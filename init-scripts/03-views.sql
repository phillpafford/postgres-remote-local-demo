SET search_path TO bookstore_ops;

-- View: Full Order Summary
-- Combines Customer info, Order info, Book titles, and specific transaction details
CREATE OR REPLACE VIEW full_order_summary AS
SELECT 
    o.order_id,
    o.order_date,
    o.status,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    b.title AS book_title,
    a.full_name AS author_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_item_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN books b ON oi.book_id = b.book_id
JOIN authors a ON b.author_id = a.author_id;