# E-Commerce Customer Churn Analysis

## 1. Project Overview

The E-Commerce Customer Churn Analysis project focuses on analyzing customer behaviour and identifying patterns associated with customer attrition in an e-commerce business.

The project uses MySQL to clean, transform, and analyze customer data to understand factors such as customer tenure, preferred payment modes, satisfaction scores, complaints, purchasing behaviour, and cashback amounts.

The primary objective is to identify customer churn patterns and generate insights that can help businesses improve customer retention and satisfaction.

## 2. Technologies Used

- MySQL
- MySQL Workbench
- SQL

## 3. Database Information

**Database Name:** `ecomm`

**Main Table:** `customer_churn`

**Additional Table:** `customer_returns`

The customer churn table contains customer information, purchasing behaviour, payment preferences, satisfaction scores, complaint details, and churn status.

The customer returns table contains return IDs, customer IDs, return dates, and refund amounts.

## 4. Project Workflow

The project was completed in three major stages.

### Stage 1: Data Cleaning

The following data cleaning operations were performed:

**Handling Missing Values**

Mean imputation was performed on:
- WarehouseToHome
- HourSpendOnApp
- OrderAmountHikeFromlastYear
- DaySinceLastOrder

Mode imputation was performed on:
- Tenure
- CouponUsed
- OrderCount

**Outlier Handling**

- Removed customer records where WarehouseToHome was greater than 100.

**Handling Inconsistent Values**

Standardized categorical values:
- Phone was replaced with Mobile Phone in PreferredLoginDevice.
- Mobile was replaced with Mobile Phone in PreferedOrderCat.
- COD was replaced with Cash on Delivery.
- CC was replaced with Credit Card.

### Stage 2: Data Transformation

The following transformations were performed:

**Column Renaming**
- PreferedOrderCat → PreferredOrderCat
- HourSpendOnApp → HoursSpentOnApp

**New Columns Created**
- ComplaintReceived: Stores Yes or No depending on the original Complain value.
- ChurnStatus: Stores Churned or Active depending on the original Churn value.

**Column Dropping**
- Removed the original Churn column.
- Removed the original Complain column.

### Stage 3: Data Exploration and Analysis

SQL queries were developed to analyze:

1. Count of active and churned customers.
2. Average tenure and total cashback of churned customers.
3. Percentage of churned customers who complained.
4. City tier with the highest number of churned Laptop & Accessory customers.
5. Most preferred payment mode among active customers.
6. Total order amount hike for single customers preferring mobile phones.
7. Average registered devices among UPI users.
8. City tier with the highest number of customers.
9. Gender with the highest coupon utilization.
10. Customer count and maximum app usage hours by order category.
11. Total order count of credit card customers with maximum satisfaction scores.
12. Average satisfaction score of customers who complained.
13. Preferred order categories of customers who used more than five coupons.
14. Top three order categories by average cashback.
15. Payment modes satisfying the specified average tenure and order count conditions.
16. Customer churn breakdown based on warehouse-to-home distance categories.
17. Order details of married customers from City Tier 1 whose order count exceeds the overall average.

### Stage 4: Customer Returns Analysis

A separate `customer_returns` table was created and populated with eight return records provided in the assignment.

An INNER JOIN was performed between `customer_returns` and `customer_churn` using CustomerID.

The analysis retrieved return details and corresponding customer information for customers who had both churned and submitted complaints.

## 5. SQL Concepts Used

- SELECT and WHERE
- ORDER BY
- GROUP BY
- HAVING
- COUNT()
- SUM()
- AVG()
- MAX()
- CASE WHEN
- DISTINCT
- Subqueries
- INNER JOIN
- UPDATE
- DELETE
- ALTER TABLE
- CREATE TABLE

## 6. Project Outcomes

The project demonstrates how SQL can be used to prepare customer datasets and perform meaningful business analysis.

The analysis provides a structured way to investigate customer churn, payment preferences, purchasing patterns, customer satisfaction, complaint behaviour, and product category preferences.

The resulting insights can support data-driven customer retention strategies.

## 7. Project Files

- `01_Data_Cleaning.sql` – Data cleaning operations.
- `02_Data_Transformation.sql` – Column renaming, creation, and removal.
- `03_Data_Analysis.sql` – SQL analysis queries and customer returns analysis.
- `README.md` – Project documentation.

## 8. Conclusion

The E-Commerce Customer Churn Analysis project demonstrates the practical application of MySQL in data cleaning, data transformation, and exploratory data analysis.

By analyzing customer information and purchasing behaviour, businesses can better understand churn patterns and identify opportunities to improve customer satisfaction and long-term customer relationships.
