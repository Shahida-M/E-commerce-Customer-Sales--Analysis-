use ecommerce_project;
show VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile=1;
USE ecommerce_project;

CREATE TABLE globalecommerce_sales (
    Order_ID VARCHAR(30),
    Order_Date VARCHAR(20),
    Customer_Name VARCHAR(100),
    Customer_Segment VARCHAR(50),
    Country VARCHAR(50),
    Region VARCHAR(50),
    Product_Category VARCHAR(100),
    Product_Name VARCHAR(150),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Discount_Percent DECIMAL(5,2),
    Total_Sales DECIMAL(12,2),
    Calculated_Sales DECIMAL(12,2)
);

show variables like'secure_file_priv';
select @@secure_file_priv;
USE ecommerce_project;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/global_ecommerce_sales shahida 123.csv'
INTO TABLE ecommerce_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

show columns from globalecommerce_sales;
show tables;
describe ecommerce_sales;
ALTER TABLE ecommerce_sales
ADD COLUMN sales_check VARCHAR(30),
ADD COLUMN Shipping_Cost DECIMAL(10,2),
ADD COLUMN Profit DECIMAL(12,2),
ADD COLUMN profit_status VARCHAR(30),
ADD COLUMN Payment_Method VARCHAR(50);
select COUNT(*) from ecommerce_sales;
SELECT*from ecommerce_sales limit 10;
SELECT SUM(total_sales) from ecommerce_sales;
SELECT AVG(total_sales) from ecommerce_sales;
SELECT
    SUM(Total_Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity,
    AVG(Total_Sales) AS Average_Sales
FROM ecommerce_sales;
SELECT
    Product_Category,
    SUM(Total_Sales) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity
FROM ecommerce_sales
GROUP BY Product_Category
ORDER BY Total_Revenue DESC;
SELECT Product_Name,
SUM(Total_Sales) AS Revenue
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 10;
SELECT Payment_Method,
SUM(Total_Sales) AS Revenue,
COUNT(*) AS Transactions
FROM ecommerce_sales
GROUP BY Payment_Method;
SELECT Product_Category,
SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Category
ORDER BY Total_Profit DESC;
SELECT
Product_Name,
SUM(Total_Sales) AS Revenue,
SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Name
HAVING Revenue > 10000
AND Total_Profit < 1000
ORDER BY Revenue DESC;
SELECT
    Product_Name,
    SUM(Total_Sales) AS Revenue,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 10;
SELECT profit_status,
COUNT(*) AS Total_Products
FROM ecommerce_sales
GROUP BY profit_status;
SELECT sales_check,
COUNT(*) AS Total_Records
FROM ecommerce_sales
GROUP BY sales_check;
SELECT
    Payment_Method,
    COUNT(*) AS Total_Transactions,
    SUM(Total_Sales) AS Total_Revenue
FROM ecommerce_sales
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;

SELECT
    Customer_name,
    COUNT(DISTINCT Order_ID) AS Order_Count,
    CASE
        WHEN COUNT(DISTINCT Order_ID) = 1
        THEN 'New Customer'
        ELSE 'Repeat Customer'
    END AS Customer_Type
FROM ecommerce_sales
GROUP BY Customer_name;

SELECT
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Purchase_Frequency
FROM ecommerce_sales
GROUP BY Customer_Name
ORDER BY Purchase_Frequency DESC;

SELECT
    Discount_Percent,
    SUM(Total_Sales) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Discount_Percent
ORDER BY Discount_Percent;

SELECT
    Product_Name,
    SUM(Total_Sales) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY Total_Revenue DESC;

CREATE VIEW purchase_frequency AS
SELECT
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Purchase_Frequency
FROM ecommerce_sales
GROUP BY Customer_Name;

CREATE VIEW discount_profit AS
SELECT
    Discount_Percent,
    SUM(Total_Sales) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Discount_Percent;

CREATE VIEW revenue_profit AS
SELECT
    Product_Name,
    SUM(Total_Sales) AS Total_Revenue,
    SUM(Profit) AS Total_Profit
FROM ecommerce_sales
GROUP BY Product_Name;

