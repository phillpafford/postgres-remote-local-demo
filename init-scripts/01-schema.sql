-- 1. Create a custom schema 
-- (We use IF NOT EXISTS to prevent errors on restarts if you kept persistence)
CREATE SCHEMA IF NOT EXISTS bookstore_ops;

-- 2. Set the search path so we don't have to type "bookstore_ops.table" every time
SET search_path TO bookstore_ops;

-- 3. Create Tables

-- Parent Table: Authors
CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Child Table: Books (Belongs to Author)
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    author_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    isbn VARCHAR(13) UNIQUE,
    published_date DATE,
    stock_quantity INT DEFAULT 0,
    -- Foreign Key Constraint
    CONSTRAINT fk_author
      FOREIGN KEY(author_id) 
      REFERENCES authors(author_id)
      ON DELETE CASCADE
);

-- Parent Table: Customers
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    email VARCHAR(150) UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

-- Transaction Table: Orders (Belongs to Customer)
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) CHECK (status IN ('PENDING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    total_amount DECIMAL(10, 2),
    -- Foreign Key Constraint
    CONSTRAINT fk_customer
      FOREIGN KEY(customer_id) 
      REFERENCES customers(customer_id)
);

-- Join Table: Order Items (Links Orders to Books)
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    book_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(10, 2) NOT NULL, -- Price at time of purchase
    -- Foreign Keys
    CONSTRAINT fk_order
      FOREIGN KEY(order_id) 
      REFERENCES orders(order_id)
      ON DELETE CASCADE,
    CONSTRAINT fk_book
      FOREIGN KEY(book_id) 
      REFERENCES books(book_id)
);