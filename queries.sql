-- Customer Shopping Behavior Analysis
-- Database: SQLite | Table: customer_shopping

-- Q1: Revenue by category
SELECT category, ROUND(SUM(purchase_amount_usd), 2) AS revenue
FROM customer_shopping
GROUP BY category
ORDER BY revenue DESC;

-- Q2: Customers and average spend by gender
SELECT gender, COUNT(*) AS customers, ROUND(AVG(purchase_amount_usd), 2) AS avg_spend
FROM customer_shopping
GROUP BY gender;

-- Q3: Revenue by age group
SELECT age_group, ROUND(SUM(purchase_amount_usd), 2) AS revenue
FROM customer_shopping
GROUP BY age_group
ORDER BY revenue DESC;

-- Q4: Impact of discounts on spend
SELECT discount_applied, COUNT(*) AS orders, ROUND(AVG(purchase_amount_usd), 2) AS avg_spend
FROM customer_shopping
GROUP BY discount_applied;

-- Q5: Subscribers vs non-subscribers
SELECT subscription_status, COUNT(*) AS customers,
       ROUND(AVG(purchase_amount_usd), 2) AS avg_spend,
       ROUND(AVG(previous_purchases), 1) AS avg_previous_purchases
FROM customer_shopping
GROUP BY subscription_status;

-- Q6: Top 5 rated products
SELECT item_purchased, ROUND(AVG(review_rating), 2) AS avg_rating, COUNT(*) AS orders
FROM customer_shopping
GROUP BY item_purchased
ORDER BY avg_rating DESC
LIMIT 5;

-- Q7: Top item in each category (window function)
SELECT category, item_purchased, revenue
FROM (
    SELECT category, item_purchased,
           SUM(purchase_amount_usd) AS revenue,
           RANK() OVER (PARTITION BY category ORDER BY SUM(purchase_amount_usd) DESC) AS rnk
    FROM customer_shopping
    GROUP BY category, item_purchased
) t
WHERE rnk = 1;