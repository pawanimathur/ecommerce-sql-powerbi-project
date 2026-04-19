USE ecommerce_project;
SELECT * FROM ecommerce_data LIMIT 10;
USE ecommerce_project;

-- 1. View data
SELECT * FROM ecommerce_data LIMIT 10;

-- 2. Total users
SELECT COUNT(*) AS total_users
FROM ecommerce_data;

-- 3. Users by device type
SELECT device_type, COUNT(*) AS total_users
FROM ecommerce_data
GROUP BY device_type;

-- 4. Users by marketing channel
SELECT marketing_channel, COUNT(*) AS total_users
FROM ecommerce_data
GROUP BY marketing_channel;

-- 5. New vs Returning users
SELECT user_type, COUNT(*) AS total_users
FROM ecommerce_data
GROUP BY user_type;

-- 6. Monthly user activity
SELECT MONTH(visit_date) AS month, COUNT(*) AS total_visits
FROM ecommerce_data
GROUP BY month
ORDER BY month;

-- 7. Top performing marketing channel
SELECT marketing_channel, COUNT(*) AS users
FROM ecommerce_data
GROUP BY marketing_channel
ORDER BY users DESC;

-- 8. Device preference distribution
SELECT device_type, COUNT(*) AS usage_count
FROM ecommerce_data
GROUP BY device_type
ORDER BY usage_count DESC;

-- 9. Daily visits trend
SELECT visit_date, COUNT(*) AS total_visits
FROM ecommerce_data
GROUP BY visit_date
ORDER BY visit_date;

-- 10. Unique users count
SELECT COUNT(DISTINCT customer_id) AS unique_users
FROM ecommerce_data;
