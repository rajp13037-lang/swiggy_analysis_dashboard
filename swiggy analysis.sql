USE swiggy_db
CREATE TABLE swiggy_orders (
    id INT PRIMARY KEY ,
    area VARCHAR(255),
    city VARCHAR(100),
    restaurant VARCHAR(255),
    price DECIMAL(10,2),
    avg_ratings FLOAT,
    total_ratings INT,
    food_type VARCHAR(500),
    address VARCHAR(500),
    delivery_time INT,
    delivery_category VARCHAR(50), 
    cuisine_count INT,            
    popularity_type VARCHAR(50),  
    is_swiggy_one INT -- 0 means not a member 1 means a member 
);

-- revenue by cities and concentration
SELECT 
    city, 
    SUM(price) as total_revenue,
    COUNT(id) as total_orders,
    ROUND((SUM(price) / (SELECT SUM(price) FROM swiggy_orders)) * 100, 2) as revenue_percentage
FROM swiggy_orders
GROUP BY city
ORDER BY total_revenue DESC;



-- which areas are power zone in the city and where is the business at risk
SELECT 
    city,
    area,
    SUM(price) as area_revenue,
    ROUND(
        (SUM(price) / SUM(SUM(price)) OVER(PARTITION BY city)) * 100, 
    2) as pcent_city_revenue
FROM swiggy_orders
GROUP BY city, area
ORDER BY city, area_revenue DESC;


-- does more delivery time reesult in worse ratings and at what point is the review rating decline the maximum
SELECT 
    delivery_category, 
    COUNT(*) AS total_orders,
    ROUND(AVG(avg_ratings), 2) AS average_rating,
    ROUND(AVG(avg_ratings) - FIRST_VALUE(AVG(avg_ratings)) OVER (ORDER BY AVG(avg_ratings) DESC), 2) AS rating_impact
FROM swiggy_orders
GROUP BY delivery_category
ORDER BY average_rating DESC;


-- which food categories have the highest order values and should we add more restaurants of that food category
SELECT 
    CASE 
        WHEN food_type LIKE '%Biryani%' THEN 'Biryani'
        WHEN food_type LIKE '%Pizza%' THEN 'Pizza'
        WHEN food_type LIKE '%Burger%' THEN 'Burgers'
        WHEN food_type LIKE '%North Indian%' THEN 'North Indian'
        ELSE 'Other' 
    END AS category,
    COUNT(*) AS restaurant_count,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(AVG(avg_ratings), 2) AS avg_rating
FROM swiggy_orders
GROUP BY 1
ORDER BY avg_price DESC;

-- is the membership being used to make users order more expensive food or reduce delivery fees for frequent low value orders
SELECT 
    CASE WHEN is_swiggy_one = 1 THEN 'Swiggy One Member' ELSE 'Non-Member' END AS user_segment,
    COUNT(*) AS total_orders,
    ROUND(AVG(price), 2) AS avg_order_value,
    ROUND(AVG(delivery_time), 2) AS avg_delivery_speed,
    ROUND(AVG(avg_ratings), 2) AS satisfaction_score
FROM swiggy_orders
GROUP BY is_swiggy_one;


-- which restaurants have good ratings but low visibility and should swiggy promote them
WITH rating_stats AS (
    SELECT 
        restaurant, 
        city, 
        avg_ratings, 
        total_ratings,
        PERCENT_RANK() OVER (ORDER BY total_ratings ASC) as popularity_percentile
    FROM swiggy_orders
)
SELECT * FROM rating_stats
WHERE avg_ratings > 4.2 
  AND popularity_percentile < 0.25
ORDER BY avg_ratings DESC;


-- which areas are bad with hgiher delivery times and lower ratings
SELECT 
    city, 
    area, 
    COUNT(*) AS poor_experience_orders,
    ROUND(AVG(delivery_time), 0) AS avg_delay,
    ROUND(AVG(avg_ratings), 2) AS avg_rating
FROM swiggy_orders
WHERE delivery_time > 60 AND avg_ratings < 3.0
GROUP BY city, area
HAVING COUNT(*) > 5  
ORDER BY poor_experience_orders DESC;