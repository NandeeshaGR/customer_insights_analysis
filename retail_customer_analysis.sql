DROP DATABASE retail_analytics;
CREATE DATABASE retail_analytics;
USE retail_analytics;
SHOW TABLES;

SELECT *
FROM customer_transactions
LIMIT 10;

-- CUSTOMER ANALYSIS
-----------------------------------------------------------

-- Question 1: How many customer transactions are available?
SELECT COUNT(*) AS Total_Transactions
FROM customer_transactions;

-- Question 2: How many unique customers are there?
SELECT COUNT(DISTINCT customer_id) AS Total_Customers
FROM customer_transactions;

-- Question 3: What is the gender distribution of customers?
SELECT
    gender,
    COUNT(*) AS Total_Customers
FROM customer_transactions
GROUP BY gender;

-- Question 4: Which age group has the highest number of customers?
SELECT
    age_group,
    COUNT(*) AS Total_Customers
FROM customer_transactions
GROUP BY age_group
ORDER BY Total_Customers DESC;

-- Question 5: What is the average age of customers?
SELECT
    ROUND(AVG(age),2) AS Average_Age
FROM customer_transactions;

-----------------------------------------------------------
-- SALES ANALYSIS
-----------------------------------------------------------

-- Question 6: What is the total revenue generated?
SELECT
    SUM(purchase_amount) AS Total_Revenue
FROM customer_transactions;

-- Question 7: What is the average purchase amount?
SELECT
    ROUND(AVG(purchase_amount),2) AS Average_Purchase
FROM customer_transactions;

-- Question 8: Which product category generated the highest revenue?
SELECT
    category,
    SUM(purchase_amount) AS Revenue
FROM customer_transactions
GROUP BY category
ORDER BY Revenue DESC;

-- Question 9: Which season generated the highest sales?
SELECT
    season,
    SUM(purchase_amount) AS Total_Sales
FROM customer_transactions
GROUP BY season
ORDER BY Total_Sales DESC;

-- Question 10: Which location generated the highest revenue?
SELECT
    location,
    SUM(purchase_amount) AS Revenue
FROM customer_transactions
GROUP BY location
ORDER BY Revenue DESC;

-----------------------------------------------------------
-- PRODUCT ANALYSIS
-----------------------------------------------------------

-- Question 11: Which product is purchased the most?
SELECT
    item_purchased,
    COUNT(*) AS Total_Purchases
FROM customer_transactions
GROUP BY item_purchased
ORDER BY Total_Purchases DESC;

-- Question 12: Which category has the highest average review rating?
SELECT
    category,
    ROUND(AVG(review_rating),2) AS Average_Rating
FROM customer_transactions
GROUP BY category
ORDER BY Average_Rating DESC;

-- Question 13: Which product color is most popular?
SELECT
    color,
    COUNT(*) AS Total
FROM customer_transactions
GROUP BY color
ORDER BY Total DESC;

-- Question 14: Which product size is purchased the most?
SELECT
    size,
    COUNT(*) AS Total
FROM customer_transactions
GROUP BY size
ORDER BY Total DESC;

-- Question 15: Which location has the highest average purchase amount?
SELECT
    location,
    ROUND(AVG(purchase_amount),2) AS Average_Purchase
FROM customer_transactions
GROUP BY location
ORDER BY Average_Purchase DESC;

-----------------------------------------------------------
-- CUSTOMER BEHAVIOR ANALYSIS
-----------------------------------------------------------

-- Question 16: Do subscribed customers spend more?
SELECT
    subscription_status,
    ROUND(AVG(purchase_amount),2) AS Average_Spending
FROM customer_transactions
GROUP BY subscription_status;

-- Question 17: Does discount application affect purchase amount?
SELECT
    discount_applied,
    ROUND(AVG(purchase_amount),2) AS Average_Purchase
FROM customer_transactions
GROUP BY discount_applied;

-- Question 18: What is the average number of previous purchases?
SELECT
    ROUND(AVG(previous_purchases),2) AS Average_Previous_Purchases
FROM customer_transactions;

-- Question 19: Which purchase frequency is most common?
SELECT
    frequency_of_purchases,
    COUNT(*) AS Total_Customers
FROM customer_transactions
GROUP BY frequency_of_purchases
ORDER BY Total_Customers DESC;

-- Question 20: Which age group spends the most?
SELECT
    age_group,
    SUM(purchase_amount) AS Total_Spending
FROM customer_transactions
GROUP BY age_group
ORDER BY Total_Spending DESC;

-----------------------------------------------------------
-- PAYMENT & SHIPPING ANALYSIS
-----------------------------------------------------------

-- Question 21: Which payment method is used the most?
SELECT
    payment_method,
    COUNT(*) AS Total_Transactions
FROM customer_transactions
GROUP BY payment_method
ORDER BY Total_Transactions DESC;

-- Question 22: Which shipping type is preferred?
SELECT
    shipping_type,
    COUNT(*) AS Total_Orders
FROM customer_transactions
GROUP BY shipping_type
ORDER BY Total_Orders DESC;

-- Question 23: Which shipping type generated the highest revenue?
SELECT
    shipping_type,
    SUM(purchase_amount) AS Revenue
FROM customer_transactions
GROUP BY shipping_type
ORDER BY Revenue DESC;

-- Question 24: Which payment method generated the highest revenue?
SELECT
    payment_method,
    SUM(purchase_amount) AS Revenue
FROM customer_transactions
GROUP BY payment_method
ORDER BY Revenue DESC;

-- Question 25: Which season has the highest average review rating?
SELECT
    season,
    ROUND(AVG(review_rating),2) AS Average_Rating
FROM customer_transactions
GROUP BY season
ORDER BY Average_Rating DESC;

-----------------------------------------------------------
-- ADVANCED BUSINESS ANALYSIS
-----------------------------------------------------------

-- Question 26: Top 10 highest spending customers
SELECT
    customer_id,
    SUM(purchase_amount) AS Total_Spent
FROM customer_transactions
GROUP BY customer_id
ORDER BY Total_Spent DESC
LIMIT 10;

-- Question 27: Top 5 locations by revenue
SELECT
    location,
    SUM(purchase_amount) AS Revenue
FROM customer_transactions
GROUP BY location
ORDER BY Revenue DESC
LIMIT 5;

-- Question 28: Which category is most popular among female customers?
SELECT
    category,
    COUNT(*) AS Total
FROM customer_transactions
WHERE gender = 'Female'
GROUP BY category
ORDER BY Total DESC;

-- Question 29: Which category is most popular among male customers?
SELECT
    category,
    COUNT(*) AS Total
FROM customer_transactions
WHERE gender = 'Male'
GROUP BY category
ORDER BY Total DESC;

-- Question 30: Top 10 highest-rated purchases
SELECT
    customer_id,
    item_purchased,
    review_rating,
    purchase_amount
FROM customer_transactions
ORDER BY review_rating DESC, purchase_amount DESC
LIMIT 10;