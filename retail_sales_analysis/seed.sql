USE retail_sales_analysis;

INSERT INTO customers (customer_id, customer_name, city) VALUES
(1, 'Rahul Sharma', 'Mumbai'),
(2, 'Priya Patel', 'Thane'),
(3, 'Amit Joshi', 'Pune'),
(4, 'Neha Shah', 'Mumbai'),
(5, 'Rohan Mehta', 'Nashik'),
(6, 'Sara Khan', 'Pune'),
(7, 'Vikram Rao', 'Thane'),
(8, 'Ananya Das', 'Mumbai');

INSERT INTO products (product_id, product_name, category, price) VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Wireless Mouse', 'Accessories', 800.00),
(103, 'Mechanical Keyboard', 'Accessories', 2500.00),
(104, 'Monitor', 'Electronics', 12000.00),
(105, 'USB-C Hub', 'Accessories', 1800.00),
(106, 'Office Chair', 'Furniture', 9500.00),
(107, 'Desk Lamp', 'Furniture', 1600.00),
(108, 'Webcam', 'Electronics', 4200.00),
(109, 'Notebook', 'Stationery', 120.00),
(110, 'Water Bottle', 'Lifestyle', 600.00);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1001, 1, '2026-01-05', 'Completed'),
(1002, 2, '2026-01-12', 'Completed'),
(1003, 1, '2026-02-03', 'Completed'),
(1004, 3, '2026-02-18', 'Shipped'),
(1005, 4, '2026-03-02', 'Completed'),
(1006, 5, '2026-03-15', 'Pending'),
(1007, 6, '2026-04-07', 'Completed'),
(1008, 2, '2026-04-22', 'Shipped'),
(1009, 7, '2026-05-11', 'Completed'),
(1010, 3, '2026-05-26', 'Cancelled'),
(1011, 1, '2026-06-09', 'Completed'),
(1012, 5, '2026-06-20', 'Shipped');

INSERT INTO order_items
    (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1001, 101, 1, 55000.00),
(2, 1001, 102, 1, 800.00),
(3, 1002, 103, 1, 2500.00),
(4, 1002, 109, 5, 120.00),
(5, 1003, 104, 1, 12000.00),
(6, 1003, 105, 2, 1800.00),
(7, 1004, 106, 1, 9500.00),
(8, 1004, 107, 2, 1600.00),
(9, 1005, 108, 1, 4200.00),
(10, 1005, 110, 2, 600.00),
(11, 1006, 101, 1, 55000.00),
(12, 1007, 102, 3, 800.00),
(13, 1007, 105, 1, 1800.00),
(14, 1008, 104, 2, 12000.00),
(15, 1008, 109, 10, 120.00),
(16, 1009, 103, 2, 2500.00),
(17, 1009, 107, 1, 1600.00),
(18, 1010, 110, 3, 600.00),
(19, 1011, 101, 1, 55000.00),
(20, 1011, 108, 1, 4200.00),
(21, 1012, 106, 1, 9500.00),
(22, 1012, 102, 2, 800.00);    
    
    
    
    
    
    

    
        
        
	
    
    
    
    


 
    
    
    
    
    
    
    
    
    