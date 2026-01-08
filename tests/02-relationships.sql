-- Verify joins between Authors and Books work correctly
SET search_path TO bookstore_ops;

SELECT 
    b.title, 
    b.price, 
    a.full_name as author
FROM books b
JOIN authors a ON b.author_id = a.author_id
ORDER BY b.price DESC
LIMIT 3;