CREATE DATABASE zepto_db;
USE zepto_db;
create table zepto_v2;

SELECT * from zepto_v2;

# Total products
SELECT COUNT(*) AS Total_Products
FROM zepto_v2;

# Category_wise Product count

SELECT Category,
       COUNT(*) AS Total_Products
FROM zepto_v2
GROUP BY Category
ORDER BY Total_Products DESC;

# Average selling price by category
SELECT Category,
       ROUND(AVG(discountedSellingPrice),2) AS Avg_Selling_Price
FROM zepto_v2
GROUP BY Category
ORDER BY Avg_Selling_Price DESC

# Top 10 most expensive products
SELECT name,
       discountedSellingPrice
FROM zepto_v2
ORDER BY discountedSellingPrice DESC
LIMIT 10;

# Highest Discount Products
SELECT name,
       discountPercent
FROM zepto_v2
ORDER BY discountPercent DESC
LIMIT 10;

# Out of Stock Products
SELECT COUNT(*) AS Out_Of_Stock
FROM zepto_v2
WHERE outOfStock = 'Yes';

# Stock Availability
SELECT outOfStock,
       COUNT(*) AS Total
FROM zepto_v2
GROUP BY outOfStock;

# Average Discount by Category
SELECT Category,
       ROUND(AVG(discountPercent),2) AS Avg_Discount
FROM zepto_v2
GROUP BY Category
ORDER BY Avg_Discount DESC;
