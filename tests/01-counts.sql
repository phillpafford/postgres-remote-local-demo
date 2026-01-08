-- Verify that rows exist in the tables
SET search_path TO bookstore_ops;

SELECT 
    (SELECT COUNT(*) FROM authors) as author_count,
    (SELECT COUNT(*) FROM books) as book_count,
    (SELECT COUNT(*) FROM customers) as customer_count,
    (SELECT COUNT(*) FROM orders) as order_count;