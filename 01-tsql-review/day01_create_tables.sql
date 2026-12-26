-- Day 1: create tables and sample data
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    created_at DATETIME DEFAULT GETDATE()
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10, 2),
    category VARCHAR(50),
    created_at DATETIME DEFAULT GETDATE()
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT GETDATE(),
    total_amount DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
-- Insert sample data into customers table
INSERT INTO customers (customer_id, first_name, last_name, email, city) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', 'New York'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', 'Los Angeles');
-- Insert sample data into products table
INSERT INTO products (product_id, product_name, price, category) VALUES
(1, 'Laptop', 999.99, 'Electronics'),
(2, 'Book', 19.99, 'Education');
-- Insert sample data into orders table
INSERT INTO orders (order_id, customer_id, total_amount, status) VALUES
(1, 1, 1019.98, 'Shipped'),
(2, 2, 39.98, 'Pending');
-- Insert sample data into order_items table
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, price) VALUES
(1, 1, 1, 1, 999.99),
(2, 1, 2, 1, 19.99),
(3, 2, 2, 2, 19.99);