create table mystudents(student_id int , name varchar(30));
create table customers (customer_id int primary key,customer_name varchar(100),city varchar(100),
email varchar(100));
create table products (product_id int primary key,product_name varchar(100),price numeric(10,2));
create table orders (order_id int primary key,customer_id int references customers(customer_id));


CREATE TABLE order_items (
    item_id INT  PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT
);


INSERT INTO customers
(customer_name, city, email)
VALUES
(1,'Aaliya', 'Trivandrum', 'aaliya@gmail.com'),
(2,'Anu', 'Kollam', 'anu@gmail.com'),
(3,'Sara', 'Kochi', 'sara@gmail.com'),
(4,'Niya', 'Trivandrum', 'niya@gmail.com'),
(5,'Maya', 'Kollam', 'maya@gmail.com');

INSERT INTO products
(product_name, price)
VALUES
('Laptop', 50000),
('Mouse', 500),
('Keyboard', 1200),
('Monitor', 15000);

INSERT INTO orders
(customer_id, order_date)
VALUES
(1, '2026-11-01'),
(2, '2026-11-02'),
(1, '2026-11-05'),
(3, '2026-11-10'),
(4, '2026-12-01');

INSERT INTO order_items
(order_id, product_id, quantity)
VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 1),
(4, 2, 3),
(5, 1, 1);

SELECT * FROM order_items;
