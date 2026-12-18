-- Creates the database and tables. WARNING: replaces any database named bazaarhub.
DROP DATABASE IF EXISTS bazaarhub;
CREATE DATABASE bazaarhub;
USE bazaarhub;

CREATE TABLE customers (
  customer_id VARCHAR(10) PRIMARY KEY,
  signup_date DATE,
  city VARCHAR(50),
  state VARCHAR(50),
  gender VARCHAR(10),
  age_group VARCHAR(10),
  membership VARCHAR(5)
);

CREATE TABLE sellers (
  seller_id VARCHAR(10) PRIMARY KEY,
  seller_city VARCHAR(50),
  seller_state VARCHAR(50),
  joining_date DATE,
  seller_rating DECIMAL(3,1)
);

CREATE TABLE products (
  product_id VARCHAR(10) PRIMARY KEY,
  product_name VARCHAR(100),
  category VARCHAR(50),
  sub_category VARCHAR(50),
  brand VARCHAR(50),
  seller_id VARCHAR(10),
  selling_price DECIMAL(12,2),
  cost_price DECIMAL(12,2),
  FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

CREATE TABLE orders (
  order_id VARCHAR(10) PRIMARY KEY,
  customer_id VARCHAR(10) NOT NULL,
  order_date DATE,
  order_status VARCHAR(20),
  delivery_date DATE,
  total_order_value DECIMAL(12,2),
  date_flag VARCHAR(10),
  delivery_check VARCHAR(10),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id VARCHAR(10) NOT NULL,
  product_id VARCHAR(10) NOT NULL,
  quantity INT,
  unit_price DECIMAL(12,2),
  discount_pct INT,
  line_total DECIMAL(12,2),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
  payment_id VARCHAR(12) PRIMARY KEY,
  order_id VARCHAR(10) NOT NULL,
  payment_method VARCHAR(30),
  payment_status VARCHAR(15),
  amount DECIMAL(12,2),
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE returns_t (
  return_id VARCHAR(10) PRIMARY KEY,
  order_id VARCHAR(10),
  product_id VARCHAR(10),
  return_date DATE,
  return_reason VARCHAR(60),
  refund_amount DECIMAL(12,2),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE reviews (
  review_id VARCHAR(10) PRIMARY KEY,
  order_id VARCHAR(10),
  product_id VARCHAR(10),
  rating INT,
  review_date DATE,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE cart_funnel (
  session_id VARCHAR(12) PRIMARY KEY,
  customer_id VARCHAR(10),
  session_date DATE,
  viewed_product TINYINT,
  added_to_cart TINYINT,
  started_checkout TINYINT,
  placed_order TINYINT,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

