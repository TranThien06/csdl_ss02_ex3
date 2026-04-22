CREATE database ex3_ss02;
USE ex3_ss02;

CREATE TABLE customs (
	customer_id	INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT CHECK (age > 5 AND age < 120)
);

CREATE TABLE orders (
	order_id INT PRIMARY KEY,
    order_date DATE DEFAULT (current_date),
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customs(customer_id)
    
);