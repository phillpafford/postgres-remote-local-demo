-- Verify the convenience View was created and works
SET search_path TO bookstore_ops;

SELECT order_id, status, customer_name, line_item_total 
FROM full_order_summary 
ORDER BY order_id;