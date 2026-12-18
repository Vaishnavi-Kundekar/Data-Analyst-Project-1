-- Loads the CSV files. Replace D:/BazaarHub_simple/csv/ with your folder.
USE bazaarhub;
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/customers.csv' INTO TABLE customers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@customer_id, @signup_date, @city, @state, @gender, @age_group, @membership)
SET customer_id=NULLIF(@customer_id,''), signup_date=NULLIF(@signup_date,''), city=NULLIF(@city,''), state=NULLIF(@state,''), gender=NULLIF(@gender,''), age_group=NULLIF(@age_group,''), membership=NULLIF(@membership,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/sellers.csv' INTO TABLE sellers
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@seller_id, @seller_city, @seller_state, @joining_date, @seller_rating)
SET seller_id=NULLIF(@seller_id,''), seller_city=NULLIF(@seller_city,''), seller_state=NULLIF(@seller_state,''), joining_date=NULLIF(@joining_date,''), seller_rating=NULLIF(@seller_rating,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/products.csv' INTO TABLE products
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@product_id, @product_name, @category, @sub_category, @brand, @seller_id, @selling_price, @cost_price)
SET product_id=NULLIF(@product_id,''), product_name=NULLIF(@product_name,''), category=NULLIF(@category,''), sub_category=NULLIF(@sub_category,''), brand=NULLIF(@brand,''), seller_id=NULLIF(@seller_id,''), selling_price=NULLIF(@selling_price,''), cost_price=NULLIF(@cost_price,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/orders.csv' INTO TABLE orders
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@order_id, @customer_id, @order_date, @order_status, @delivery_date, @total_order_value, @date_flag, @delivery_check)
SET order_id=NULLIF(@order_id,''), customer_id=NULLIF(@customer_id,''), order_date=NULLIF(@order_date,''), order_status=NULLIF(@order_status,''), delivery_date=NULLIF(@delivery_date,''), total_order_value=NULLIF(@total_order_value,''), date_flag=NULLIF(@date_flag,''), delivery_check=NULLIF(@delivery_check,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/order_items.csv' INTO TABLE order_items
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@order_id, @product_id, @quantity, @unit_price, @discount_pct, @line_total)
SET order_id=NULLIF(@order_id,''), product_id=NULLIF(@product_id,''), quantity=NULLIF(@quantity,''), unit_price=NULLIF(@unit_price,''), discount_pct=NULLIF(@discount_pct,''), line_total=NULLIF(@line_total,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/payments.csv' INTO TABLE payments
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@payment_id, @order_id, @payment_method, @payment_status, @amount)
SET payment_id=NULLIF(@payment_id,''), order_id=NULLIF(@order_id,''), payment_method=NULLIF(@payment_method,''), payment_status=NULLIF(@payment_status,''), amount=NULLIF(@amount,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/returns_t.csv' INTO TABLE returns_t
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@return_id, @order_id, @product_id, @return_date, @return_reason, @refund_amount)
SET return_id=NULLIF(@return_id,''), order_id=NULLIF(@order_id,''), product_id=NULLIF(@product_id,''), return_date=NULLIF(@return_date,''), return_reason=NULLIF(@return_reason,''), refund_amount=NULLIF(@refund_amount,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/reviews.csv' INTO TABLE reviews
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@review_id, @order_id, @product_id, @rating, @review_date)
SET review_id=NULLIF(@review_id,''), order_id=NULLIF(@order_id,''), product_id=NULLIF(@product_id,''), rating=NULLIF(@rating,''), review_date=NULLIF(@review_date,'');

LOAD DATA LOCAL INFILE 'D:/BazaarHub_simple/csv/cart_funnel.csv' INTO TABLE cart_funnel
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 LINES
(@session_id, @customer_id, @session_date, @viewed_product, @added_to_cart, @started_checkout, @placed_order)
SET session_id=NULLIF(@session_id,''), customer_id=NULLIF(@customer_id,''), session_date=NULLIF(@session_date,''), viewed_product=NULLIF(@viewed_product,''), added_to_cart=NULLIF(@added_to_cart,''), started_checkout=NULLIF(@started_checkout,''), placed_order=NULLIF(@placed_order,'');

-- row counts
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'sellers' AS table_name, COUNT(*) AS row_count FROM sellers
UNION ALL
SELECT 'products' AS table_name, COUNT(*) AS row_count FROM products
UNION ALL
SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL
SELECT 'order_items' AS table_name, COUNT(*) AS row_count FROM order_items
UNION ALL
SELECT 'payments' AS table_name, COUNT(*) AS row_count FROM payments
UNION ALL
SELECT 'returns_t' AS table_name, COUNT(*) AS row_count FROM returns_t
UNION ALL
SELECT 'reviews' AS table_name, COUNT(*) AS row_count FROM reviews
UNION ALL
SELECT 'cart_funnel' AS table_name, COUNT(*) AS row_count FROM cart_funnel;
