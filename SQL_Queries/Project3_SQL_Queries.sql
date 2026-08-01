/*==========================================================
  DecodeLabs Data Analytics Project 3
  Author : Muhammad Sameer
  Database : decodelabs_project3
==========================================================*/


/*==========================================================
  SECTION 1 - Database Setup
==========================================================*/

CREATE DATABASE decodelabs_project3;
USE decodelabs_project3;


/*==========================================================
  SECTION 2 - Preview Dataset
==========================================================*/

-- Display first 10 records
SELECT * FROM orders LIMIT 10;


-- Display table structure
DESCRIBE orders;


/*==========================================================
  SECTION 3 - Basic Business Statistics
==========================================================*/

-- Total Revenue
SELECT SUM(TotalPrice) AS Total_Revenue
FROM orders;


-- Average Order Value
SELECT AVG(TotalPrice) AS Avg_Order_Value
FROM orders;


-- Highest Order Value
SELECT MAX(TotalPrice) AS Highest_Order
FROM orders;


-- Lowest Order Value
SELECT MIN(TotalPrice) AS Lowest_Order
FROM orders;


-- Total Number of Orders
SELECT COUNT(*) AS Total_Orders
FROM orders;


/*==========================================================
  SECTION 4 - Revenue Analysis
==========================================================*/

-- Revenue by Product
SELECT Product,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY Product
ORDER BY Revenue DESC;


-- Revenue by Payment Method
SELECT PaymentMethod,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY PaymentMethod
ORDER BY Revenue DESC;


/*==========================================================
  SECTION 5 - Order Status Analysis
==========================================================*/

-- Number of Orders by Status
SELECT OrderStatus,
       COUNT(*) AS Orders
FROM orders
GROUP BY OrderStatus
ORDER BY Orders DESC;


/*===========================================================
  SECTION 6 – Data Filtering 
============================================================*/

-- Orders with Total Price greater than 2000
SELECT *
FROM orders
WHERE TotalPrice > 2000;


-- Orders with Total Price less than 500
SELECT *
FROM orders
WHERE TotalPrice < 500;


-- Orders paid by Credit Card
SELECT *
FROM orders
WHERE PaymentMethod = 'Credit Card';


-- Delivered Orders
SELECT *
FROM orders
WHERE OrderStatus = 'Delivered';


-- Laptop Orders
SELECT *
FROM orders
WHERE Product = 'Laptop';


-- Orders with SAVE10 Coupon
SELECT *
FROM orders
WHERE CouponCode = 'SAVE10';


-- Orders from Instagram
SELECT *
FROM orders
WHERE ReferralSource = 'Instagram';


-- Quantity greater than or equal to 4
SELECT *
FROM orders
WHERE Quantity >= 4;


-- Orders between 1000 and 2000
SELECT *
FROM orders
WHERE TotalPrice BETWEEN 1000 AND 2000;


-- Orders in Year 2024
SELECT *
FROM orders
WHERE YEAR(Date) = 2024;


/*==========================================================
  SECTION 7 - Sorting, LIMIT, IN and LIKE
==========================================================*/

-- Highest Value Orders
SELECT *
FROM orders
ORDER BY TotalPrice DESC;


-- Lowest Value Orders
SELECT *
FROM orders
ORDER BY TotalPrice ASC;


-- Latest Orders
-- SELECT *
-- FROM orders
-- ORDER BY Date DESC;

-- Oldest Orders
SELECT *
FROM orders
ORDER BY Date ASC;


-- Top 10 Highest Orders
SELECT *
FROM orders
ORDER BY TotalPrice DESC
LIMIT 10;


-- Top 5 Lowest Orders
SELECT *
FROM orders
ORDER BY TotalPrice ASC
LIMIT 5;


-- Orders Paid by Cash or Online
SELECT *
FROM orders
WHERE PaymentMethod IN ('Cash', 'Online');


-- Laptop and Phone Orders
SELECT *
FROM orders
WHERE Product IN ('Laptop', 'Phone');


-- Customers whose ID starts with 'C1'
SELECT *
FROM orders
WHERE CustomerID LIKE 'C1%';


-- Tracking Numbers starting with 'TRK9'
SELECT *
FROM orders
WHERE TrackingNumber LIKE 'TRK9%';


-- Coupon Codes containing 'SAVE'
SELECT *
FROM orders
WHERE CouponCode LIKE '%SAVE%';


-- Shipping Addresses containing 'Main'
SELECT *
FROM orders
WHERE ShippingAddress LIKE '%Main%';


/*==========================================================
  SECTION 8 - GROUP BY & HAVING
==========================================================*/
-- Total Revenue by Product
SELECT Product,
       SUM(TotalPrice) AS Total_Revenue
FROM orders
GROUP BY Product;


-- Average Order Value by Product
SELECT Product,
       AVG(TotalPrice) AS Average_Order
FROM orders
GROUP BY Product;


-- Total Orders by Product
SELECT Product,
       COUNT(*) AS Total_Orders
FROM orders
GROUP BY Product;


-- Total Revenue by Payment Method
SELECT PaymentMethod,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY PaymentMethod;


-- Total Orders by Payment Method
SELECT PaymentMethod,
       COUNT(*) AS Orders_Count
FROM orders
GROUP BY PaymentMethod;


-- Average Revenue by Payment Method
SELECT PaymentMethod,
       AVG(TotalPrice) AS Avg_Revenue
FROM orders
GROUP BY PaymentMethod;


-- Revenue by Order Status
SELECT OrderStatus,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY OrderStatus;


-- Revenue by Referral Source
SELECT ReferralSource,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY ReferralSource;


-- Orders by Coupon Code
SELECT CouponCode,
       COUNT(*) AS Orders
FROM orders
GROUP BY CouponCode;


-- Average Quantity by Product
SELECT Product,
       AVG(Quantity) AS Avg_Quantity
FROM orders
GROUP BY Product;


-- Products with Revenue greater than 180000
SELECT Product,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY Product
HAVING SUM(TotalPrice) > 180000;


-- Payment Methods with more than 200 Orders
SELECT PaymentMethod,
       COUNT(*) AS Orders_Count
FROM orders
GROUP BY PaymentMethod
HAVING COUNT(*) > 200;


-- Referral Sources with Revenue greater than 200000
SELECT ReferralSource,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY ReferralSource
HAVING SUM(TotalPrice) > 200000;


-- Products with Average Order Value greater than 1050
SELECT Product,
       AVG(TotalPrice) AS Avg_Order
FROM orders
GROUP BY Product
HAVING AVG(TotalPrice) > 1050;


-- Order Status having more than 200 Orders
SELECT OrderStatus,
       COUNT(*) AS Orders
FROM orders
GROUP BY OrderStatus
HAVING COUNT(*) > 200;


/*==========================================================
  SECTION 9 - Date Functions
==========================================================*/

-- Extract Year
SELECT OrderID,
	   Date,
       YEAR(Date) AS Order_Year
FROM orders;


-- Extract Month Number
SELECT OrderID,
	   Date,
       MONTH(Date) AS Order_MONTH
FROM orders;


-- Extract Month Name
SELECT OrderID,
	   DATE,
       MONTHNAME(DATE) AS Month_Name
FROM orders;


-- Extract Day
SELECT OrderID,
       Date,
       DAY(Date) AS Day_Number
FROM orders;


-- Extract Day Name
SELECT OrderID,
       Date,
       DAYNAME(Date) AS Day_Name
FROM orders;


-- Revenue by Year
SELECT YEAR(Date) AS Year,
	   SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY YEAR(Date)
ORDER BY year;


-- Revenue by Month
SELECT MONTHNAME(Date) AS Month,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);


-- Orders by Month
SELECT MONTHNAME(Date) AS Month,
       COUNT(*) AS Total_Orders
FROM orders
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);


-- Revenue by Day Name
SELECT DAYNAME(Date) AS Day,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY DAYNAME(Date)
ORDER BY Revenue DESC;


-- Orders in 2024
SELECT *
FROM orders
WHERE YEAR(Date) = 2024;


-- Orders in January
SELECT *
FROM orders
WHERE MONTH(Date) = 1;


-- Weekend Orders
SELECT *
FROM orders
WHERE DAYNAME(Date) IN ('Saturday', 'Sunday');


/*==========================================================
  SECTION 10 - CASE WHEN
==========================================================*/

-- Categorize Orders by Total Price
SELECT OrderID,
       TotalPrice,
       CASE
           WHEN TotalPrice >= 2000 THEN 'High Value'
           WHEN TotalPrice >= 1000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS Order_Category
FROM orders;


-- Categorize Orders by Quantity
SELECT OrderID,
       Quantity,
       CASE
           WHEN Quantity >= 5 THEN 'Large Order'
           WHEN Quantity >= 3 THEN 'Medium Order'
           ELSE 'Small Order'
       END AS Quantity_Category
FROM orders;


-- Classify Weekday and Weekend Orders
SELECT OrderID,
       Date,
       CASE
           WHEN DAYNAME(Date) IN ('Saturday','Sunday') THEN 'Weekend'
           ELSE 'Weekday'
       END AS Day_Type
FROM orders;


-- Check Coupon Usage
SELECT OrderID,
       CouponCode,
       CASE
           WHEN CouponCode = 'No Coupon' THEN 'No Discount'
           ELSE 'Discount Applied'
       END AS Coupon_Status
FROM orders;


-- Payment Type Classification
SELECT OrderID,
       PaymentMethod,
       CASE
           WHEN PaymentMethod = 'Credit Card' THEN 'Card Payment'
           WHEN PaymentMethod = 'Debit Card' THEN 'Card Payment'
           ELSE 'Other Payment'
       END AS Payment_Type
FROM orders;


-- High and Normal Orders
SELECT OrderID,
       TotalPrice,
       CASE
           WHEN TotalPrice > 1500 THEN 'High'
           ELSE 'Normal'
       END AS Order_Level
FROM orders;


-- Order Status Description
SELECT OrderID,
       OrderStatus,
       CASE
           WHEN OrderStatus = 'Delivered' THEN 'Completed'
           WHEN OrderStatus = 'Cancelled' THEN 'Cancelled'
           ELSE 'In Progress'
       END AS Status_Category
FROM orders;


-- Free Shipping Eligibility
SELECT OrderID,
       TotalPrice,
       CASE
           WHEN TotalPrice >= 1000 THEN 'Eligible'
           ELSE 'Not Eligible'
       END AS Free_Shipping
FROM orders;


-- Product Price Category
SELECT Product,
       UnitPrice,
       CASE
           WHEN UnitPrice >= 500 THEN 'Expensive'
           ELSE 'Affordable'
       END AS Price_Category
FROM orders;


-- Customer Purchase Category
SELECT CustomerID,
       TotalPrice,
       CASE
           WHEN TotalPrice >= 2500 THEN 'Premium Customer'
           ELSE 'Regular Customer'
       END AS Customer_Category
FROM orders;



/*==========================================================
  SECTION 11 - STRING FUNCTIONS
==========================================================*/

-- Convert Product Name to Uppercase
SELECT Product,
       UPPER(Product) AS Product_Upper
FROM orders;


-- Convert Product Name to Lowercase
SELECT Product,
       LOWER(Product) AS Product_Lower
FROM orders;


-- Customer ID Length
SELECT CustomerID,
       LENGTH(CustomerID) AS ID_Length
FROM orders;


-- First Three Characters of Customer ID
SELECT CustomerID,
       LEFT(CustomerID,3) AS Prefix
FROM orders;


-- Last Three Characters of Customer ID
SELECT CustomerID,
       RIGHT(CustomerID,3) AS Suffix
FROM orders;


-- First Four Characters of Tracking Number
SELECT TrackingNumber,
       LEFT(TrackingNumber,4) AS Tracking_Prefix
FROM orders;


-- Extract Customer Number
SELECT CustomerID,
       SUBSTRING(CustomerID,2) AS Customer_Number
FROM orders;


-- Full Order Description
SELECT CONCAT(OrderID,' - ',Product) AS Order_Details
FROM orders;


-- Product Name Character Count
SELECT Product,
       CHAR_LENGTH(Product) AS Characters
FROM orders;


-- Remove Extra Spaces
SELECT TRIM(Product) AS Clean_Product_Name
FROM orders;


/*==========================================================
  SECTION 12 - SUBQUERIES
==========================================================*/

-- Orders Above Average Total Price
SELECT *
FROM orders
WHERE TotalPrice >
(
    SELECT AVG(TotalPrice)
    FROM orders
); 


-- Product(s) with Highest Unit Price
SELECT *
FROM orders
WHERE UnitPrice =
(
    SELECT MAX(UnitPrice)
    FROM orders
);


-- Product(s) with Lowest Unit Price
SELECT *
FROM orders
WHERE UnitPrice =
(
    SELECT MIN(UnitPrice)
    FROM orders
);


-- Customer(s) with Highest Order Value
SELECT *
FROM orders
WHERE TotalPrice =
(
    SELECT MAX(TotalPrice)
    FROM orders
);


-- Orders with Quantity Greater than Average Quantity
SELECT *
FROM orders
WHERE Quantity >
(
    SELECT AVG(Quantity)
    FROM orders
);


-- Products Having Revenue Greater Than Average Revenue
SELECT Product,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY Product
HAVING SUM(TotalPrice) >
(
    SELECT AVG(ProductRevenue)
    FROM
    (
        SELECT SUM(TotalPrice) AS ProductRevenue
        FROM orders
        GROUP BY Product
    ) AS RevenueTable
);



-- Payment Method with Maximum Revenue
SELECT PaymentMethod,
       SUM(TotalPrice) AS Revenue
FROM orders
GROUP BY PaymentMethod
HAVING Revenue =
(
    SELECT MAX(TotalRevenue)
    FROM
    (
        SELECT SUM(TotalPrice) AS TotalRevenue
        FROM orders
        GROUP BY PaymentMethod
    ) AS PaymentRevenue
);


-- Customer(s) Having More Orders Than Average
SELECT CustomerID,
       COUNT(*) AS TotalOrders
FROM orders
GROUP BY CustomerID
HAVING COUNT(*) >
(
    SELECT AVG(OrderCount)
    FROM
    (
        SELECT COUNT(*) AS OrderCount
        FROM orders
        GROUP BY CustomerID
    ) AS CustomerOrders
);


-- Orders with Maximum Quantity
SELECT *
FROM orders
WHERE Quantity =
(
    SELECT MAX(Quantity)
    FROM orders
);


-- Orders with Minimum Quantity
SELECT *
FROM orders
WHERE Quantity =
(
    SELECT MIN(Quantity)
    FROM orders
);


/*==========================================================
            SECTION 13 - ADVANCED BUSINESS INSIGHTS
==========================================================*/

-- Customers by Number of Orders
SELECT CustomerID,
       COUNT(*) AS Total_Orders
FROM orders
GROUP BY CustomerID
ORDER BY Total_Orders DESC
LIMIT 5;


-- Find Products Ordered More Than 100 Times
SELECT Product,
       COUNT(*) AS Total_Orders
FROM orders
GROUP BY Product
HAVING COUNT(*) > 100;


-- Find Customers Who Used More Than One Coupon Code
SELECT CustomerID,
       COUNT(DISTINCT CouponCode) AS Coupon_Count
FROM orders
GROUP BY CustomerID
HAVING COUNT(DISTINCT CouponCode) > 1;


-- Find Total Quantity Sold for Each Product
SELECT Product,
       SUM(Quantity) AS Total_Quantity
FROM orders
GROUP BY Product
ORDER BY Total_Quantity DESC;


-- Find Customers Whose Average Order Value is Greater Than 1500
SELECT CustomerID,
       AVG(TotalPrice) AS Average_Order_Value
FROM orders
GROUP BY CustomerID
HAVING AVG(TotalPrice) > 1500;


-- Find Weekday and Weekend Order Count
SELECT
CASE
    WHEN DAYNAME(Date) IN ('Saturday','Sunday') THEN 'Weekend'
    ELSE 'Weekday'
END AS Day_Type,
COUNT(*) AS Total_Orders
FROM orders
GROUP BY Day_Type;


-- Find Top 5 Customers by Total Quantity Purchased
SELECT CustomerID,
       SUM(Quantity) AS Total_Items
FROM orders
GROUP BY CustomerID
ORDER BY Total_Items DESC
LIMIT 5;










