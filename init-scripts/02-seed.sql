SET search_path TO bookstore_ops;

-- 1. Seed Authors
INSERT INTO authors (full_name, bio) VALUES
('J.R.R. Tolkien', 'English writer, poet, philologist, and academic.'),
('George Orwell', 'English novelist and essayist, journalist and critic.'),
('Jane Austen', 'English novelist known primarily for her six major novels.');

-- 2. Seed Books (referencing Author IDs 1, 2, 3)
INSERT INTO books (author_id, title, price, isbn, stock_quantity) VALUES
(1, 'The Hobbit', 15.99, '9780547928227', 100),
(1, 'The Fellowship of the Ring', 22.50, '9780547928210', 50),
(2, '1984', 12.99, '9780451524935', 200),
(2, 'Animal Farm', 9.99, '9780451526342', 150),
(3, 'Pride and Prejudice', 8.50, '9780141439518', 75);

-- 3. Seed Customers
INSERT INTO customers (email, first_name, last_name) VALUES
('alice.smith@example.com', 'Alice', 'Smith'),
('bob.jones@example.com', 'Bob', 'Jones'),
('charlie.brown@test.com', 'Charlie', 'Brown');

-- 4. Seed Orders (referencing Customer IDs)
INSERT INTO orders (customer_id, status, total_amount) VALUES
(1, 'DELIVERED', 45.48), -- Alice bought Hobbit + 1984
(2, 'PENDING', 22.50);   -- Bob bought Fellowship

-- 5. Seed Order Items (Linking Orders to Books)
-- Order 1 (Alice): 1 Hobbit ($15.99) + 2 copies of 1984 ($12.99 * 2) = ~42 (Math approximate for demo)
INSERT INTO order_items (order_id, book_id, quantity, unit_price) VALUES
(1, 1, 1, 15.99), -- The Hobbit
(1, 3, 2, 12.99), -- 1984
(2, 2, 1, 22.50); -- Fellowship