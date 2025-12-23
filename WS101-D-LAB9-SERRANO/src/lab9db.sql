Create Database lab9db;
Use lab9db;

CREATE TABLE customers (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);


CREATE TABLE products (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DOUBLE NOT NULL
);


CREATE TABLE invoices (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    invoice_date DATE NOT NULL,
    customer_id BIGINT NOT NULL,
    CONSTRAINT fk_invoice_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(id)
        ON DELETE CASCADE
);


CREATE TABLE invoice_products (
    invoice_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    PRIMARY KEY (invoice_id, product_id),
    CONSTRAINT fk_invoice
        FOREIGN KEY (invoice_id)
        REFERENCES invoices(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_product
        FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE CASCADE
);

GRANT ALL PRIVILEGES ON `lab9db`.* TO 'lab9user'@'localhost';

SHOW GRANTS FOR 'lab9user'@'localhost';

CREATE USER 'lab9user'@'localhost'
IDENTIFIED BY 'lab9pass';
