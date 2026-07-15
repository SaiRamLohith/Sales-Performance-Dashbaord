-- Total Sales
SELECT 
    SUM(Sales) AS Total_Sales
FROM dbo.Sales_Data;


-- Total Orders
SELECT 
    COUNT(DISTINCT [Order_ID]) AS Total_Orders
FROM dbo.Sales_Data;


-- Total Customers
SELECT 
    COUNT(DISTINCT [Customer_ID]) AS Total_Customers
FROM dbo.Sales_Data;


-- Average Sales
SELECT 
    AVG(Sales) AS Average_Sales
FROM dbo.Sales_Data;


-- Sales by Category
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM dbo.Sales_Data
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Sales by Region
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM dbo.Sales_Data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Top 10 Products
SELECT TOP 10
    [Product_ID],
    SUM(Sales) AS Total_Sales
FROM dbo.Sales_Data
GROUP BY [Product_ID]
ORDER BY Total_Sales DESC;