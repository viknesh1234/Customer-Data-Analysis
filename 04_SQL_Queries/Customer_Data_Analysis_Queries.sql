USE project_customer_segmentation;

SELECT
    COUNT(*) AS Total_Transactions,
    COUNT(DISTINCT customer_id) AS Unique_Customers,
    COUNT(DISTINCT invoice_no) AS Unique_Invoices,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue
FROM customer;

SELECT
    gender,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue,
    ROUND(AVG(quantity * price), 2) AS Average_Spending
FROM customer
GROUP BY gender
ORDER BY Total_Revenue DESC;

SELECT
    category,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue,
    ROUND(AVG(quantity * price), 2) AS Average_Spending
FROM customer
GROUP BY category
ORDER BY Total_Revenue DESC;

SELECT
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age BETWEEN 56 AND 69 THEN '56-69'
    END AS Age_Group,

    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue,
    ROUND(AVG(quantity * price), 2) AS Average_Spending

FROM customer
GROUP BY Age_Group
ORDER BY MIN(age);

SELECT
    payment_method,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue,
    ROUND(AVG(quantity * price), 2) AS Average_Spending
FROM customer
GROUP BY payment_method
ORDER BY Total_Revenue DESC;

SELECT
    shopping_mall,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue,
    ROUND(AVG(quantity * price), 2) AS Average_Spending
FROM customer
GROUP BY shopping_mall
ORDER BY Total_Revenue DESC;

SELECT
    YEAR(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS Sales_Year,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue
FROM customer
GROUP BY Sales_Year
ORDER BY Sales_Year;

SELECT
    MONTH(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS Sales_Month,
    MONTHNAME(STR_TO_DATE(invoice_date, '%d-%m-%Y')) AS Month_Name,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue
FROM customer
GROUP BY Sales_Month, Month_Name
ORDER BY Sales_Month;

SELECT
    payment_method,
    category,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue
FROM customer
GROUP BY payment_method, category
ORDER BY payment_method, Total_Transactions DESC;

SELECT
    gender,
    CASE
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age BETWEEN 56 AND 69 THEN '56-69'
    END AS Age_Group,

    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue

FROM customer
GROUP BY gender, Age_Group
ORDER BY gender, MIN(age);

SELECT
    shopping_mall,
    payment_method,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue
FROM customer
GROUP BY shopping_mall, payment_method
ORDER BY shopping_mall, Total_Transactions DESC;

SELECT
    shopping_mall,
    category,
    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue
FROM customer
GROUP BY shopping_mall, category
ORDER BY shopping_mall, Total_Transactions DESC;

SELECT
    DAYNAME(
        STR_TO_DATE(invoice_date, '%d-%m-%Y')
    ) AS Weekday,

    DAYOFWEEK(
        STR_TO_DATE(invoice_date, '%d-%m-%Y')
    ) AS Weekday_Number,

    COUNT(*) AS Total_Transactions,
    SUM(quantity) AS Total_Products_Sold,
    ROUND(SUM(quantity * price), 2) AS Total_Revenue

FROM customer
GROUP BY Weekday, Weekday_Number
ORDER BY Weekday_Number;

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN invoice_no IS NULL OR invoice_no = ''
        THEN 1 ELSE 0
    END) AS Missing_Invoice,

    SUM(CASE
        WHEN customer_id IS NULL OR customer_id = ''
        THEN 1 ELSE 0
    END) AS Missing_Customer,

    SUM(CASE
        WHEN gender IS NULL OR gender = ''
        THEN 1 ELSE 0
    END) AS Missing_Gender,

    SUM(CASE
        WHEN age < 18 OR age > 69
        THEN 1 ELSE 0
    END) AS Invalid_Age,

    SUM(CASE
        WHEN quantity <= 0
        THEN 1 ELSE 0
    END) AS Invalid_Quantity,

    SUM(CASE
        WHEN price <= 0
        THEN 1 ELSE 0
    END) AS Invalid_Price,

    COUNT(DISTINCT invoice_no) AS Unique_Invoices

FROM customer;