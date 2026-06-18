-- 1. FOR DATASET OVERVEIW
SELECT * 
FROM SQL;

-- 2. DELIVERY ORDER OVERVEIW
SELECT OrderID, Product, TotalPrice, OrderStatus 
FROM SQL 
WHERE OrderStatus = 'Delivered';

-- 3. BIGGEST ORDER OVERVEIW (Sorting)
SELECT OrderID, Product, TotalPrice 
FROM SQL 
ORDER BY TotalPrice DESC;

-- 4. For calculate Total Orders, Total Revenue and Average Items (Aggregations)
SELECT 
    COUNT(OrderID) AS total_orders, 
    SUM(TotalPrice) AS total_revenue, 
    AVG(ItemsInCart) AS average_items_per_cart 
FROM SQL;

-- 5. Product wise sales overveiw (Grouping)
SELECT 
    Product, 
    COUNT(OrderID) AS orders_count, 
    SUM(Quantity) AS total_units_sold, 
    SUM(TotalPrice) AS total_sales 
FROM SQL 
GROUP BY Product 
ORDER BY total_sales DESC;

-- 6. Referral Source (Marketing) insights calculations
SELECT 
    ReferralSource, 
    COUNT(OrderID) AS visitor_orders, 
    AVG(TotalPrice) AS average_spent 
FROM SQL 
GROUP BY ReferralSource 
ORDER BY average_spent DESC;
