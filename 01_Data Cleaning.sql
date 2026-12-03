USE ecomm;


SET SQL_SAFE_UPDATES = 0;
SELECT
    COUNT(*) AS Total_Customers,
    COUNT(*) - COUNT(Tenure) AS Missing_Tenure,
    COUNT(*) - COUNT(WarehouseToHome) AS Missing_WarehouseToHome,
    COUNT(*) - COUNT(HourSpendOnApp) AS Missing_HourSpendOnApp,
    COUNT(*) - COUNT(OrderAmountHikeFromlastYear) AS Missing_OrderHike,
    COUNT(*) - COUNT(CouponUsed) AS Missing_CouponUsed,
    COUNT(*) - COUNT(OrderCount) AS Missing_OrderCount,
    COUNT(*) - COUNT(DaySinceLastOrder) AS Missing_DaySinceLastOrder
FROM customer_churn;

SET @mean_warehouse = (
    SELECT ROUND(AVG(WarehouseToHome))
    FROM customer_churn
);

SET @mean_hours = (
    SELECT ROUND(AVG(HourSpendOnApp))
    FROM customer_churn
);

SET @mean_hike = (
    SELECT ROUND(AVG(OrderAmountHikeFromlastYear))
    FROM customer_churn
);

SET @mean_days = (
    SELECT ROUND(AVG(DaySinceLastOrder))
    FROM customer_churn
);

UPDATE customer_churn
SET WarehouseToHome = @mean_warehouse
WHERE WarehouseToHome IS NULL;

UPDATE customer_churn
SET HourSpendOnApp = @mean_hours
WHERE HourSpendOnApp IS NULL;

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = @mean_hike
WHERE OrderAmountHikeFromlastYear IS NULL;

UPDATE customer_churn
SET DaySinceLastOrder = @mean_days
WHERE DaySinceLastOrder IS NULL;

-- Calculate mode values

SET @mode_tenure = (
    SELECT Tenure
    FROM (
        SELECT Tenure
        FROM customer_churn
        WHERE Tenure IS NOT NULL
        GROUP BY Tenure
        ORDER BY COUNT(*) DESC, Tenure ASC
        LIMIT 1
    ) AS temp
);

SET @mode_coupon = (
    SELECT CouponUsed
    FROM (
        SELECT CouponUsed
        FROM customer_churn
        WHERE CouponUsed IS NOT NULL
        GROUP BY CouponUsed
        ORDER BY COUNT(*) DESC, CouponUsed ASC
        LIMIT 1
    ) AS temp
);

SET @mode_order = (
    SELECT OrderCount
    FROM (
        SELECT OrderCount
        FROM customer_churn
        WHERE OrderCount IS NOT NULL
        GROUP BY OrderCount
        ORDER BY COUNT(*) DESC, OrderCount ASC
        LIMIT 1
    ) AS temp
);


-- Replace missing values

UPDATE customer_churn
SET Tenure = @mode_tenure
WHERE Tenure IS NULL;

UPDATE customer_churn
SET CouponUsed = @mode_coupon
WHERE CouponUsed IS NULL;

UPDATE customer_churn
SET OrderCount = @mode_order
WHERE OrderCount IS NULL;

SELECT *
FROM customer_churn
WHERE WarehouseToHome > 100;

DELETE FROM customer_churn
WHERE WarehouseToHome > 100;

UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

UPDATE customer_churn
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';

UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

SELECT
    COUNT(*) - COUNT(Tenure) AS Missing_Tenure,
    COUNT(*) - COUNT(WarehouseToHome) AS Missing_WarehouseToHome,
    COUNT(*) - COUNT(HourSpendOnApp) AS Missing_Hours,
    COUNT(*) - COUNT(OrderAmountHikeFromlastYear) AS Missing_OrderHike,
    COUNT(*) - COUNT(CouponUsed) AS Missing_Coupon,
    COUNT(*) - COUNT(OrderCount) AS Missing_OrderCount,
    COUNT(*) - COUNT(DaySinceLastOrder) AS Missing_Days
FROM customer_churn;