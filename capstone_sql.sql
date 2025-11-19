-- Customers Table

ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

--Products Table

ALTER TABLE products
ADD PRIMARY KEY (product_id);


-- Orders Table

ALTER TABLE orders
ADD PRIMARY KEY (order_id);

-- Order Details Table

ALTER TABLE order_details
ADD PRIMARY KEY (order_detail_id);

-- Foreign Key Constraints

ALTER TABLE orders
ADD CONSTRAINT fk_customer_id
FOREIGN KEY(customer_id) REFERENCES customers(customer_id);

ALTER TABLE order_details
ADD CONSTRAINT fk_product_id
FOREIGN KEY(product_id) REFERENCES products(product_id);

ALTER TABLE order_details
ADD CONSTRAINT fk_order_id
FOREIGN KEY(order_id) REFERENCES orders(order_id);