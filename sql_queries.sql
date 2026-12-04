SELECT COUNT(*) FROM retail_sales;
select*from retail_sales limit 10;
SELECT COUNT(*) AS Total_Orders
FROM retail_sales;
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales;
SELECT ROUND(AVG(Sales),2) AS Average_Sales
FROM retail_sales;
SELECT SUM(Quantity) AS Total_Quantity
FROM retail_sales;
SELECT
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    Region,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Total_Profit DESC;
SELECT
    Category,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    ProductName,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY ProductName
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    MONTH(OrderDate) AS Month,
    ROUND(SUM(Sales),2) AS Monthly_Sales
FROM retail_sales
GROUP BY MONTH(OrderDate)
ORDER BY Month;
SELECT
    Segment,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY Segment
ORDER BY Total_Sales DESC;
SELECT
    Category,
    ROUND(AVG(Profit),2) AS Avg_Profit
FROM retail_sales
GROUP BY Category
ORDER BY Avg_Profit DESC;
SELECT
    ProductName,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY ProductName
ORDER BY Total_Profit DESC
LIMIT 5;
SELECT
    City,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 5;
SELECT
    Category,
    ROUND(AVG(Discount),2) AS Avg_Discount
FROM retail_sales
GROUP BY Category;
SELECT
    ProductName,
    SUM(Quantity) AS Total_Quantity
FROM retail_sales
GROUP BY ProductName
HAVING SUM(Quantity) > 100
ORDER BY Total_Quantity DESC;
SELECT
    ProductName,
    SUM(Quantity) AS Total_Quantity
FROM retail_sales
GROUP BY ProductName
HAVING SUM(Quantity) > 100
ORDER BY Total_Quantity DESC;
SELECT
    YEAR(OrderDate) AS Sales_Year,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM retail_sales
GROUP BY YEAR(OrderDate);
SELECT *
FROM retail_sales
ORDER BY Sales DESC
LIMIT 1;
SELECT *
FROM retail_sales
ORDER BY Profit ASC
LIMIT 1;
SELECT
    Category,
    COUNT(*) AS Orders,
    SUM(Quantity) AS Quantity_Sold,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit
FROM retail_sales
GROUP BY Category;
SELECT
    OrderDate,
    Sales,
    SUM(Sales) OVER (ORDER BY OrderDate) AS Running_Total
FROM retail_sales;
SELECT
    ProductName,
    ROUND(SUM(Sales),2) AS Total_Sales,
    RANK() OVER(
        ORDER BY SUM(Sales) DESC
    ) AS Sales_Rank
FROM retail_sales
GROUP BY ProductName;
SELECT
    ProductName,
    ROUND(SUM(Sales),2) AS Total_Sales,
    DENSE_RANK() OVER(
        ORDER BY SUM(Sales) DESC
    ) AS Denserank
FROM retail_sales
GROUP BY ProductName;
WITH ProductSales AS
(
SELECT
Category,
ProductName,
SUM(Sales) AS TotalSales,
RANK() OVER
(
PARTITION BY Category
ORDER BY SUM(Sales) DESC
) Ranking
FROM retail_sales
GROUP BY Category,ProductName
)

SELECT *
FROM ProductSales
WHERE Ranking=1;
SELECT
MONTH(OrderDate) AS Month,
ROUND(SUM(Profit),2) AS MonthlyProfit,
ROUND(
SUM(SUM(Profit))
OVER(
ORDER BY MONTH(OrderDate)
),2) AS RunningProfit
FROM retail_sales
GROUP BY MONTH(OrderDate);
WITH RegionalSales AS
(
SELECT
Region,
ProductName,
SUM(Sales) AS TotalSales,
ROW_NUMBER() OVER
(
PARTITION BY Region
ORDER BY SUM(Sales) DESC
) rn
FROM retail_sales
GROUP BY Region,ProductName
)

SELECT *
FROM RegionalSales
WHERE rn=1;
SELECT
Category,
ROUND(SUM(Sales),2) AS TotalSales,
ROUND(
SUM(Sales)/
(
SELECT SUM(Sales)
FROM retail_sales
)*100,2
) AS Percentage
FROM retail_sales
GROUP BY Category;
SELECT
ROUND(
SUM(Sales)/COUNT(OrderID),2
) AS Average_Order_Value
FROM retail_sales;
SELECT
MONTHNAME(OrderDate) AS Month,
ROUND(SUM(Profit),2) AS TotalProfit
FROM retail_sales
GROUP BY MONTHNAME(OrderDate)
ORDER BY TotalProfit DESC
LIMIT 1;
SELECT
CustomerID,
ROUND(SUM(Sales),2) AS LifetimeSales
FROM retail_sales
GROUP BY CustomerID
ORDER BY LifetimeSales DESC
LIMIT 10;