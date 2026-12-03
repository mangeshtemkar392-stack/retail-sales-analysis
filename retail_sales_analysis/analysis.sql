USE retail_sales_analysis;

-- How many orders are there?

SELECT COUNT(*) AS order_count
FROM orders;

-- How many orders does each customer have?

SELECT 
     customer_id,
     COUNT(*) AS customer_orders
FROM orders
GROUP BY customer_id;

-- Which products have sold the most units?

SELECT
    product.product_name,
    SUM(order_items.quantity) AS units_sold
FROM products AS product
JOIN order_items AS order_items
    ON product.product_id = order_items.product_id
GROUP BY product.product_id, product.product_name
ORDER BY units_sold DESC;
    
-- How does revenue change month by month?
WITH monthly AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders AS o
    JOIN order_items AS oi
        ON o.order_id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT month, revenue
FROM monthly
ORDER BY month;
    

-- Which customers have never placed an order?

SELECT 
    customers.customer_id,
    customers.customer_name
FROM customers
LEFT JOIN orders
    ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;
    
-- Which customers have spent the most?

SELECT

    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC; 

-- Which orders have a total value greater than the average order value?

WITH order_totals AS (
    SELECT 
        oi.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
	FROM order_items AS oi
    GROUP BY order_id
)

SELECT
    order_id,
    order_total
FROM order_totals
WHERE order_total > (
    SELECT AVG(order_total)
    FROM order_totals
);
    
-- What is each customer’s highest-value order
WITH ranked_order AS (
    SELECT
        o.customer_id, 
        oi.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total,
	    ROW_NUMBER() OVER (
            PARTITION BY o.customer_id
            ORDER BY SUM(oi.quantity * oi.unit_price) DESC
	    ) AS order_rank

    FROM orders AS o
    JOIN order_items AS oi
        ON o.order_id = oi.order_id
	GROUP BY o.customer_id, oi.order_id
)

SELECT 
    customer_id,
    order_id,
    order_total
FROM ranked_order
WHERE order_rank = 1
ORDER BY customer_id;
    
    
    
 -- What is the total revenue for each product category?
 
SELECT
    p.category,
    SUM(p.price * oi.quantity) AS total_revenue
FROM products AS p
JOIN order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY 
    category
ORDER BY 
    total_revenue DESC;
    

-- Which cities generate the most revenue?

SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY total_revenue DESC;
    
 -- How many orders are in each status
 SELECT
    status,
    COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- What is the average order value for each order status?    

SELECT
    order_totals.status,
    AVG(order_totals.order_value) AS average_order_value
FROM (
    SELECT
        o.status,
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders AS o
    JOIN order_items AS oi
        ON o.order_id = oi.order_id
    GROUP BY o.status, o.order_id
) AS order_totals
GROUP BY order_totals.status
ORDER BY average_order_value DESC;
    
-- What is the running total of revenue by order date?
WITH order_totals AS (
    SELECT o.order_date,
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total
    FROM order_items AS oi
    JOIN orders AS o
	    ON oi.order_id = o.order_id
	GROUP BY o.order_date, o.order_id
)

SELECT
    order_id,
    order_date,
    order_total,
    SUM(order_total) OVER (
        ORDER BY order_date, order_id
	) AS running_revenue
    
FROM order_totals
ORDER BY order_date, order_id;