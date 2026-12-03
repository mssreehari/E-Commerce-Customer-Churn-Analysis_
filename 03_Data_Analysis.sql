USE ecomm;

SELECT
    ChurnStatus,
    COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY ChurnStatus;

SELECT
    AVG(Tenure) AS AverageTenure,
    SUM(CashbackAmount) AS TotalCashback
FROM customer_churn
WHERE ChurnStatus = 'Churned';

SELECT
    COUNT(CASE
        WHEN ComplaintReceived = 'Yes' THEN 1
    END) * 100.0 / COUNT(*) AS ComplaintPercentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';

SELECT
    CityTier,
    COUNT(*) AS TotalCustomers
FROM customer_churn
WHERE ChurnStatus = 'Churned'
AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY TotalCustomers DESC
LIMIT 1;

SELECT
    PreferredPaymentMode,
    COUNT(*) AS TotalCustomers
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY TotalCustomers DESC
LIMIT 1;

SELECT
    SUM(OrderAmountHikeFromlastYear) AS TotalOrderAmountHike
FROM customer_churn
WHERE MaritalStatus = 'Single'
AND PreferredOrderCat = 'Mobile Phone';

SELECT
    AVG(NumberOfDeviceRegistered) AS AverageRegisteredDevices
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';

SELECT
    CityTier,
    COUNT(*) AS TotalCustomers
FROM customer_churn
GROUP BY CityTier
ORDER BY TotalCustomers DESC
LIMIT 1;

SELECT
    Gender,
    SUM(CouponUsed) AS TotalCouponsUsed
FROM customer_churn
GROUP BY Gender
ORDER BY TotalCouponsUsed DESC
LIMIT 1;

SELECT
    PreferredOrderCat,
    COUNT(*) AS TotalCustomers,
    MAX(HoursSpentOnApp) AS MaximumHoursSpent
FROM customer_churn
GROUP BY PreferredOrderCat;

SELECT
    SUM(OrderCount) AS TotalOrderCount
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
AND SatisfactionScore = (
    SELECT MAX(SatisfactionScore)
    FROM customer_churn
);

SELECT
    AVG(SatisfactionScore) AS AverageSatisfactionScore
FROM customer_churn
WHERE ComplaintReceived = 'Yes';

SELECT DISTINCT
    PreferredOrderCat
FROM customer_churn
WHERE CouponUsed > 5;

SELECT
    PreferredOrderCat,
    AVG(CashbackAmount) AS AverageCashback
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY AverageCashback DESC
LIMIT 3;

SELECT
    PreferredPaymentMode,
    AVG(Tenure) AS AverageTenure,
    SUM(OrderCount) AS TotalOrders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING AVG(Tenure) = 10
AND SUM(OrderCount) > 500;

SELECT
    CASE
        WHEN WarehouseToHome <= 5
            THEN 'Very Close Distance'
        WHEN WarehouseToHome <= 10
            THEN 'Close Distance'
        WHEN WarehouseToHome <= 15
            THEN 'Moderate Distance'
        ELSE 'Far Distance'
    END AS DistanceCategory,

    ChurnStatus,
    COUNT(*) AS TotalCustomers

FROM customer_churn

GROUP BY
    DistanceCategory,
    ChurnStatus

ORDER BY
    CASE DistanceCategory
        WHEN 'Very Close Distance' THEN 1
        WHEN 'Close Distance' THEN 2
        WHEN 'Moderate Distance' THEN 3
        WHEN 'Far Distance' THEN 4
    END,
    ChurnStatus;
    
    SELECT
    CustomerID,
    Gender,
    MaritalStatus,
    CityTier,
    PreferredOrderCat,
    PreferredPaymentMode,
    OrderCount,
    CashbackAmount
FROM customer_churn
WHERE MaritalStatus = 'Married'
AND CityTier = 1
AND OrderCount > (
    SELECT AVG(OrderCount)
    FROM customer_churn
);

CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount DECIMAL(10,2)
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

SELECT * FROM customer_returns;

SELECT
    r.ReturnID,
    r.CustomerID,
    r.ReturnDate,
    r.RefundAmount,

    c.Gender,
    c.Tenure,
    c.CityTier,
    c.PreferredPaymentMode,
    c.PreferredOrderCat,
    c.SatisfactionScore,
    c.MaritalStatus,
    c.ComplaintReceived,
    c.ChurnStatus

FROM customer_returns r

INNER JOIN customer_churn c
ON r.CustomerID = c.CustomerID

WHERE c.ChurnStatus = 'Churned'
AND c.ComplaintReceived = 'Yes';