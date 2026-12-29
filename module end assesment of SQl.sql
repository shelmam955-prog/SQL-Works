--  Impute mean  for the following columns, and round off to the nearest integer if required: WarehouseToHome, HourSpendOnApp, OrderAmountHikeFromlastYear, DaySinceLastOrder. 
 set sql_safe_updates=0;
UPDATE customer_churn
SET WarehouseToHome = (
    SELECT ROUND(AVG(WarehouseToHome))
    FROM (SELECT WarehouseToHome FROM customer_churn) AS temp
)
WHERE WarehouseToHome IS NULL;

UPDATE customer_churn
SET HourSpendOnApp = (
    SELECT ROUND(AVG(HourSpendOnApp))
    FROM (SELECT HourSpendOnApp FROM customer_churn) AS temp
)
WHERE HourSpendOnApp IS NULL;

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = (
    SELECT ROUND(AVG(OrderAmountHikeFromlastYear))
    FROM (SELECT OrderAmountHikeFromlastYear FROM customer_churn) AS temp
)
WHERE OrderAmountHikeFromlastYear IS NULL;

UPDATE customer_churn
SET CouponUsed = (
    SELECT ROUND(AVG(CouponUsed))
    FROM (SELECT CouponUsed FROM customer_churn) AS temp
)
WHERE CouponUsed IS NULL;

--  Impute mode for the following columns: Tenure, CouponUsed, OrderCount. 
SELECT Tenure
FROM customer_churn
GROUP BY Tenure
ORDER BY COUNT(*) DESC
LIMIT 1;

SELECT CouponUsed
FROM customer_churn
GROUP BY CouponUsed
ORDER BY COUNT(*) DESC
LIMIT 1;

SELECT OrderCount
FROM customer_churn
GROUP BY OrderCount
ORDER BY COUNT(*) DESC
LIMIT 1;

--  Handle outliers in the 'WarehouseToHome' column by deleting rows where the values are greater than 100. 
DELETE FROM customer_churn
WHERE WarehouseToHome > 100;

-- Replace occurrences of “Phone” in the 'PreferredLoginDevice' column and “Mobile” in the 'PreferedOrderCat' column with “Mobile Phone” to ensure uniformity. 
UPDATE customer_churn
SET PreferredLoginDevice = REPLACE(PreferredLoginDevice, 'Phone', 'Mobile Phone');

UPDATE customer_churn
SET PreferedOrderCat = REPLACE(PreferedOrderCat, 'Mobile', 'Mobile Phone');

--  Standardize payment mode values: Replace "COD" with "Cash on Delivery" and "CC" with "Credit Card" in the PreferredPaymentMode column. 
UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

-- Rename the column "PreferedOrderCat" to "PreferredOrderCat". 
ALTER TABLE customer_churn
RENAME COLUMN PreferedOrderCat TO PreferredOrderCategory;

-- Rename the column "HourSpendOnApp" to "HoursSpentOnApp". 
ALTER TABLE customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;

-- Create a new column named ‘ComplaintReceived’ with values "Yes" if the corresponding value in the ‘Complain’ is 1, and "No" otherwise. 
ALTER TABLE customer_churn
ADD COLUMN ComplaintReceived CHAR(1);

UPDATE customer_churn
SET ComplaintReceived =
CASE
    WHEN Complain = 1 THEN 'S'
    ELSE 'N'
END;

-- Create a new column named 'ChurnStatus'. Set its value to “Churned” if the corresponding value in the 'Churn' column is 1, else assign “Active”. 
ALTER TABLE customer_churn
ADD COLUMN TermStatus VARCHAR(10);

UPDATE customer_churn
SET TermStatus =
CASE
    WHEN Churn = 1 THEN 'Churned'
    ELSE 'Active'
END;

--  Drop the columns "Churn" and "Complain" from the table. 
ALTER TABLE customer_churn
DROP COLUMN Churn,
DROP COLUMN Complain;

-- Retrieve the count of churned and active customers from the dataset. 
SELECT TermStatus, COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY TermStatus;

-- Display the average tenure and total cashback amount of customers who churned
SELECT
    AVG(Tenure) AS AverageTenure,
    SUM(CashbackAmount) AS TotalCashbackAmount
FROM customer_churn
WHERE TermStatus = 'Churned';

-- Determine the percentage of churned customers who complained
SELECT
    (COUNT(CASE
        WHEN ComplaintReceived = 'S' THEN 1
    END) * 100.0 /
    COUNT(*)) AS ComplaintPercentage
FROM customer_churn
WHERE TermStatus = 'Churned';

-- Identify the city tier with the highest number of churned customers whose preferred order category is Laptop & Accessory


SELECT CityTier, COUNT(*) AS CustomerCount
FROM customer_churn
WHERE TermStatus = 'Churned'
AND PreferredOrderCategory LIKE '%Laptop%'
GROUP BY CityTier
ORDER BY CustomerCount DESC
LIMIT 1;

-- Identify the most preferred payment mode among active customers
SELECT
    PreferredPaymentMode,
    COUNT(*) AS PaymentCount
FROM customer_churn
WHERE TermStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY PaymentCount DESC
LIMIT 1;

-- Calculate the total order amount hike from last year for customers who are single and prefer mobile phones for ordering.
SELECT
    SUM(OrderAmountHikeFromlastYear) AS TotalOrderAmountHike
FROM customer_churn
WHERE MaritalStatus = 'Single'
AND PreferredOrderCategory = 'Mobile Phone';

-- Find the average number of devices registered among customers who used UPI as their preferred payment mode.
SELECT
    AVG(NumberOfDeviceRegistered) AS AverageDevicesRegistered
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';

-- Determine the city tier with the highest number of customers.
SELECT
    CityTier,
    COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY CityTier
ORDER BY CustomerCount DESC
LIMIT 1;

-- Identify the gender that utilized the highest number of coupons.
SELECT
    Gender,
    SUM(CouponUsed) AS TotalCouponsUsed
FROM customer_churn
GROUP BY Gender
ORDER BY TotalCouponsUsed DESC
LIMIT 1;

-- List the number of customers and the maximum hours spent on the app in each preferred order category
SELECT
    PreferredOrderCategory,
    COUNT(*) AS CustomerCount,
    MAX(HoursSpentOnApp) AS MaximumHoursSpent
FROM customer_churn
GROUP BY PreferredOrderCategory;

-- Calculate the total order count for customers who prefer using credit cards and have the maximum satisfaction score.
SELECT
    SUM(OrderCount) AS TotalOrderCount
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
AND SatisfactionScore = (
    SELECT MAX(SatisfactionScore)
    FROM customer_churn
);

-- What is the average satisfaction score of customers who have complained?
SELECT
    AVG(SatisfactionScore) AS AverageSatisfactionScore
FROM customer_churn
WHERE ComplaintReceived = 'S';

-- List the preferred order category among customers who used more than 5 coupons.
SELECT DISTINCT PreferredOrderCategory
FROM customer_churn
WHERE CouponUsed > 5;

-- List the top 3 preferred order categories with the highest average cashback amount.
SELECT
    PreferredOrderCategory,
    AVG(CashbackAmount) AS AverageCashback
FROM customer_churn
GROUP BY PreferredOrderCategory
ORDER BY AverageCashback DESC
LIMIT 3;

-- Find the preferred payment modes of customers whose average tenure is 10 months and have placed more than 500 orders.

SELECT
    PreferredPaymentMode,
    AVG(Tenure) AS AverageTenure,
    SUM(OrderCount) AS TotalOrders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING AVG(Tenure) >= 10
AND SUM(OrderCount) > 500;

-- Categorize customers based on their distance from the warehouse to home such as 'Very Close Distance' for distances <=5km, 'Close Distance' for <=10km, 'Moderate Distance' for <=15km, and 'Far Distance' for >15km. Then, display the churn status breakdown for each distance category
SELECT
    CASE
        WHEN WarehouseToHome <= 5 THEN 'Very Close'
        WHEN WarehouseToHome <= 10 THEN 'Close'
        WHEN WarehouseToHome <= 15 THEN 'Moderate'
        ELSE 'Far'
    END AS DistanceCategory,

    TermStatus,
    COUNT(*) AS CustomerCount

FROM customer_churn

GROUP BY
    DistanceCategory,
    TermStatus

ORDER BY
    DistanceCategory;
    
    --  List the customer’s order details who are married, live in City Tier-1, and their order counts are more than the average number of orders placed by all customers.
SELECT *
FROM customer_churn
WHERE MaritalStatus = 'Married'
AND CityTier = 1
AND OrderCount > (
    SELECT AVG(OrderCount)
    FROM customer_churn
);

-- Create a ‘customer_returns’ table in the ‘ecomm’ database and insert the following data:
USE ecom;

CREATE TABLE customer_returns (
    ReturnID VARCHAR(10) PRIMARY KEY,
    CustomerID VARCHAR(20),
    ReturnDate DATE,
    RefundAmount INT
);
INSERT INTO customer_returns
(ReturnID, CustomerID, ReturnDate, RefundAmount)
VALUES
(1001, 50022, '2023-01-01', 2130),
(1002, 50316, '2023-01-23', 2000),
(1003, 51099, '2023-02-14', 2290),
(1004, 52321, '2023-03-08', 2510),
(1005, 52928, '2023-03-20', 3000),
(1006, 53749, '2023-04-17', 1740),
(1007, 54206, '2023-04-21', 3250),
(1008, 54838, '2023-04-30', 1990);

-- Display the return details along with the customer details of those who have churned and have made complaints.
SELECT *
FROM customer_returns R
INNER JOIN customer_churn C
ON R.CustomerID = C.CustomerID
WHERE C.TermStatus = 'Churned'
AND C.ComplaintReceived = 'S';

