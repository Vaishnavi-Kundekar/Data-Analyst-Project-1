USE bazaarhub;

-- 1. Total revenue
SELECT SUM(total_order_value) FROM orders WHERE order_status <> 'Cancelled';

-- 2. Total orders
SELECT COUNT(*) FROM orders WHERE order_status <> 'Cancelled';

-- 3. Average order value
SELECT AVG(total_order_value) FROM orders WHERE order_status <> 'Cancelled';

-- 4. Orders by status
SELECT order_status, COUNT(*) FROM orders GROUP BY order_status;

-- 5. Revenue by year
SELECT YEAR(order_date), SUM(total_order_value) FROM orders WHERE order_status <> 'Cancelled' GROUP BY YEAR(order_date);

-- 6. Revenue by category (join)
SELECT p.category, SUM(i.line_total) AS revenue FROM order_items i JOIN orders o ON i.order_id=o.order_id JOIN products p ON i.product_id=p.product_id WHERE o.order_status <> 'Cancelled' GROUP BY p.category ORDER BY revenue DESC;

-- 7. Top 10 products
SELECT p.product_name, SUM(i.line_total) AS revenue FROM order_items i JOIN orders o ON i.order_id=o.order_id JOIN products p ON i.product_id=p.product_id WHERE o.order_status <> 'Cancelled' GROUP BY p.product_id, p.product_name ORDER BY revenue DESC LIMIT 10;

-- 8. Revenue by state
SELECT c.state, SUM(o.total_order_value) AS revenue FROM orders o JOIN customers c ON o.customer_id=c.customer_id WHERE o.order_status <> 'Cancelled' GROUP BY c.state ORDER BY revenue DESC;

-- 9. Top 10 customers
SELECT customer_id, SUM(total_order_value) AS revenue FROM orders WHERE order_status <> 'Cancelled' GROUP BY customer_id ORDER BY revenue DESC LIMIT 10;

-- 10. Average order value by membership
SELECT c.membership, AVG(o.total_order_value) FROM orders o JOIN customers c ON o.customer_id=c.customer_id WHERE o.order_status <> 'Cancelled' GROUP BY c.membership;

-- 11. Order size groups (CASE)
SELECT CASE WHEN total_order_value < 1000 THEN 'Small' WHEN total_order_value < 5000 THEN 'Medium' ELSE 'Large' END AS size, COUNT(*) FROM orders WHERE order_status <> 'Cancelled' GROUP BY size;

-- 12. Payments by method
SELECT payment_method, COUNT(*) FROM payments GROUP BY payment_method;

-- 13. Payment failure percent
SELECT 100 * SUM(payment_status='Failed') / COUNT(*) FROM payments;

-- 14. Return rate percent
SELECT 100 * SUM(order_status='Returned') / COUNT(*) FROM orders WHERE order_status <> 'Cancelled';

-- 15. Return reasons
SELECT return_reason, COUNT(*) FROM returns_t GROUP BY return_reason ORDER BY COUNT(*) DESC;

-- 16. Funnel
SELECT SUM(viewed_product), SUM(added_to_cart), SUM(started_checkout), SUM(placed_order) FROM cart_funnel;

-- 17. Cart abandonment percent
SELECT 100 * SUM(placed_order=0) / COUNT(*) FROM cart_funnel WHERE added_to_cart=1;

-- 18. Average rating by category
SELECT p.category, AVG(r.rating) FROM reviews r JOIN products p ON r.product_id=p.product_id GROUP BY p.category;

-- 19. Top 10 sellers
SELECT p.seller_id, SUM(i.line_total) AS revenue FROM order_items i JOIN orders o ON i.order_id=o.order_id JOIN products p ON i.product_id=p.product_id WHERE o.order_status <> 'Cancelled' GROUP BY p.seller_id ORDER BY revenue DESC LIMIT 10;

-- 20. Average delivery days
SELECT AVG(DATEDIFF(delivery_date, order_date)) FROM orders WHERE delivery_date >= order_date;

-- 21. Repeat purchase rate (CTE)
WITH t AS (SELECT customer_id, COUNT(*) AS n FROM orders WHERE order_status <> 'Cancelled' GROUP BY customer_id)
SELECT 100 * SUM(n >= 2) / (SELECT COUNT(*) FROM customers) FROM t;

-- 22. Churn rate: no order since 2025-07-04
WITH t AS (SELECT DISTINCT customer_id FROM orders WHERE order_status <> 'Cancelled' AND order_date >= '2025-07-04')
SELECT 100 - 100 * COUNT(*) / (SELECT COUNT(*) FROM customers) FROM t;

-- 23. Monthly revenue with running total (window)
WITH t AS (SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(total_order_value) AS revenue FROM orders WHERE order_status <> 'Cancelled' AND order_date IS NOT NULL GROUP BY month)
SELECT month, revenue, SUM(revenue) OVER (ORDER BY month) AS running_total FROM t;

-- 24. Rank states by revenue (window)
SELECT c.state, SUM(o.total_order_value) AS revenue, RANK() OVER (ORDER BY SUM(o.total_order_value) DESC) AS state_rank FROM orders o JOIN customers c ON o.customer_id=c.customer_id WHERE o.order_status <> 'Cancelled' GROUP BY c.state;

-- 25. RFM scores with NTILE (5 is best)
WITH t AS (SELECT customer_id, DATEDIFF('2025-12-31', MAX(order_date)) AS recency, COUNT(*) AS frequency, SUM(total_order_value) AS monetary FROM orders WHERE order_status <> 'Cancelled' GROUP BY customer_id HAVING MAX(order_date) IS NOT NULL)
SELECT *, NTILE(5) OVER (ORDER BY recency DESC, customer_id) AS r, NTILE(5) OVER (ORDER BY frequency, customer_id) AS f, NTILE(5) OVER (ORDER BY monetary, customer_id) AS m FROM t;

-- 26. Cohort retention: customers active each month after first order
WITH first_order AS (SELECT customer_id, MIN(order_date) AS first_date FROM orders WHERE order_status <> 'Cancelled' AND order_date IS NOT NULL GROUP BY customer_id)
SELECT DATE_FORMAT(f.first_date,'%Y-%m') AS cohort, PERIOD_DIFF(DATE_FORMAT(o.order_date,'%Y%m'), DATE_FORMAT(f.first_date,'%Y%m')) AS month_no, COUNT(DISTINCT o.customer_id) AS customers
FROM orders o JOIN first_order f ON o.customer_id=f.customer_id WHERE o.order_status <> 'Cancelled' AND o.order_date IS NOT NULL GROUP BY cohort, month_no ORDER BY cohort, month_no;

