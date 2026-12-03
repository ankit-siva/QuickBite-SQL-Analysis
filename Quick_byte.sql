USE quick_bite;

-- Q1 --

SELECT restaurant.City,
       COUNT(orders.OrderID) AS Total_Orders,
       SUM(orders.Order_Amount) AS Total_Revenue
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
WHERE YEAR(orders.Order_Date) = 2022
GROUP BY restaurant.City;


-- Q2 --

SELECT restaurant.Cuisine_Type,
       SUM(orders.Order_Amount) AS Total_Revenue,
       COUNT(orders.OrderID) AS Total_Orders
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
GROUP BY restaurant.Cuisine_Type;

-- Q3 --

SELECT restaurant.Restaurant_Name,
       COUNT(orders.OrderID) AS Total_Orders,
       SUM(orders.Order_Amount) AS Total_Revenue,
       AVG(orders.Order_Amount) AS Average_Order_Value
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
GROUP BY restaurant.Restaurant_Name
ORDER BY Total_Revenue DESC;

-- Q4 --

SELECT restaurant.Restaurant_Name,
       restaurant.Cuisine_Type,
       MAX(orders.Order_Amount) AS Highest_Order_Amount
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
GROUP BY restaurant.Restaurant_Name,
         restaurant.Cuisine_Type;

-- Q5 --

SELECT customer.Customer_Name,
       customer.City,
       COUNT(orders.OrderID) AS Total_Orders,
       SUM(orders.Order_Amount) AS Total_Amount_Spent
FROM dim_customer AS customer
JOIN fact_orders AS orders
    ON customer.CustomerID = orders.CustomerID
GROUP BY customer.CustomerID,
         customer.Customer_Name,
         customer.City
ORDER BY Total_Amount_Spent DESC
LIMIT 10;

-- Q6 --

SELECT agent.Agent_Name,
       COUNT(orders.OrderID) AS Total_Deliveries,
       AVG(orders.Delivery_Minutes) AS Average_Delivery_Time
FROM dim_delivery_agent AS agent
JOIN fact_orders AS orders
    ON agent.AgentID = orders.AgentID
GROUP BY agent.AgentID,
         agent.Agent_Name
ORDER BY Total_Deliveries DESC;

-- Q7 --

SELECT restaurant.City,
       AVG(orders.Delivery_Minutes) AS Average_Delivery_Time
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
GROUP BY restaurant.City
ORDER BY Average_Delivery_Time;

-- Q8 --

SELECT restaurant.Restaurant_Name
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
WHERE YEAR(orders.Order_Date) = 2023
  AND restaurant.RestaurantID NOT IN
  (
      SELECT orders_2022.RestaurantID
      FROM fact_orders AS orders_2022
      WHERE YEAR(orders_2022.Order_Date) = 2022
  )
GROUP BY restaurant.RestaurantID,
         restaurant.Restaurant_Name;
         
-- Q9 --

SELECT customer.Customer_Name,
       COUNT(orders.OrderID) AS Total_Orders,
       AVG(orders.Order_Amount) AS Average_Order_Value
FROM dim_customer AS customer
JOIN fact_orders AS orders
    ON customer.CustomerID = orders.CustomerID
GROUP BY customer.CustomerID,
         customer.Customer_Name
HAVING COUNT(orders.OrderID) > 5
   AND AVG(orders.Order_Amount) > 600;
   
-- Q10 --

SELECT YEAR(orders.Order_Date) AS Year,
       SUM(orders.Order_Amount) AS Total_Revenue,
       COUNT(orders.OrderID) AS Total_Orders,
       AVG(orders.Order_Amount) AS Average_Order_Value
FROM fact_orders AS orders
WHERE YEAR(orders.Order_Date) BETWEEN 2020 AND 2023
GROUP BY YEAR(orders.Order_Date)
ORDER BY Year;

-- Q11 --

SELECT restaurant.Cuisine_Type,
       restaurant.Restaurant_Name,
       AVG(orders.Rating) AS Average_Order_Rating,
       COUNT(orders.OrderID) AS Total_Orders
FROM dim_restaurant AS restaurant
JOIN fact_orders AS orders
    ON restaurant.RestaurantID = orders.RestaurantID
GROUP BY restaurant.Cuisine_Type,
         restaurant.RestaurantID,
         restaurant.Restaurant_Name
ORDER BY restaurant.Cuisine_Type,
         Average_Order_Rating DESC;
         
-- Q12 --

SELECT orders.Payment_Mode,
       COUNT(orders.OrderID) AS Transaction_Count,
       SUM(orders.Order_Amount) AS Total_Revenue,
       (SUM(orders.Order_Amount) /
        (SELECT SUM(orders_2.Order_Amount)
         FROM fact_orders AS orders_2)) * 100 AS Revenue_Percentage
FROM fact_orders AS orders
GROUP BY orders.Payment_Mode;

-- Q13 --

SELECT revenue_2022.Restaurant_Name,
       revenue_2022.Revenue_2022,
       revenue_2023.Revenue_2023,
       (
           (revenue_2023.Revenue_2023 - revenue_2022.Revenue_2022)
           / revenue_2022.Revenue_2022
       ) * 100 AS Revenue_Growth_Percentage
FROM
(
    SELECT restaurant.RestaurantID,
           restaurant.Restaurant_Name,
           SUM(orders.Order_Amount) AS Revenue_2022
    FROM dim_restaurant AS restaurant
    JOIN fact_orders AS orders
        ON restaurant.RestaurantID = orders.RestaurantID
    WHERE YEAR(orders.Order_Date) = 2022
    GROUP BY restaurant.RestaurantID,
             restaurant.Restaurant_Name
) AS revenue_2022

JOIN
(
    SELECT restaurant.RestaurantID,
           restaurant.Restaurant_Name,
           SUM(orders.Order_Amount) AS Revenue_2023
    FROM dim_restaurant AS restaurant
    JOIN fact_orders AS orders
        ON restaurant.RestaurantID = orders.RestaurantID
    WHERE YEAR(orders.Order_Date) = 2023
    GROUP BY restaurant.RestaurantID,
             restaurant.Restaurant_Name
) AS revenue_2023

ON revenue_2022.RestaurantID = revenue_2023.RestaurantID

ORDER BY Revenue_Growth_Percentage DESC
LIMIT 1;

-- Q14 --

SELECT customer.Customer_Name,
       YEAR(orders.Order_Date) AS Year,
       COUNT(orders.OrderID) AS Total_Orders,
       SUM(orders.Order_Amount) AS Total_Revenue
FROM dim_customer AS customer
JOIN fact_orders AS orders
    ON customer.CustomerID = orders.CustomerID
JOIN
(
    SELECT CustomerID
    FROM fact_orders
    GROUP BY CustomerID
    ORDER BY COUNT(OrderID) DESC
    LIMIT 5
) AS top_5
    ON customer.CustomerID = top_5.CustomerID
WHERE YEAR(orders.Order_Date) BETWEEN 2020 AND 2023
GROUP BY customer.CustomerID,
         customer.Customer_Name,
         YEAR(orders.Order_Date)
ORDER BY customer.Customer_Name,
         Year;

-- Q15 --

SELECT agent.City,
       COUNT(DISTINCT agent.AgentID) AS Total_Agents,
       COUNT(orders.OrderID) AS Total_Orders,
       COUNT(orders.OrderID) / COUNT(DISTINCT agent.AgentID) AS Average_Orders_Per_Agent
FROM dim_delivery_agent AS agent
JOIN fact_orders AS orders
    ON agent.AgentID = orders.AgentID
GROUP BY agent.City;

-- Q16 --

SELECT customer.Customer_Name,
       customer.Email,
       COUNT(DISTINCT customer.CustomerID) AS Customer_Count
FROM dim_customer AS customer
GROUP BY customer.Customer_Name,
         customer.Email
HAVING COUNT(DISTINCT customer.CustomerID) > 1;

-- Q17 --

SELECT agent.Agent_Name,
       DATE(orders.Order_Date) AS Order_Date,
       COUNT(orders.OrderID) AS Order_Count
FROM dim_delivery_agent AS agent
JOIN fact_orders AS orders
    ON agent.AgentID = orders.AgentID
GROUP BY agent.AgentID,
         agent.Agent_Name,
         DATE(orders.Order_Date)
HAVING COUNT(orders.OrderID) > 50;

-- Q18 --

SELECT orders.OrderID,
       orders.Order_Amount
FROM fact_orders AS orders
WHERE orders.Order_Amount >
      3 * (SELECT AVG(orders2.Order_Amount)
           FROM fact_orders AS orders2);

-- Q19 --

SELECT orders.OrderID,
       restaurant.Restaurant_Name,
       agent.Agent_Name,
       restaurant.City,
       orders.Delivery_Minutes
FROM fact_orders AS orders
JOIN dim_restaurant AS restaurant
    ON orders.RestaurantID = restaurant.RestaurantID
JOIN dim_delivery_agent AS agent
    ON orders.AgentID = agent.AgentID
WHERE orders.Delivery_Minutes > 180;

-- Q20 --

SELECT customer.CustomerID,
       customer.Customer_Name,
       orders.OrderID,
       orders.Order_Date,
       customer.Member_Since
FROM dim_customer AS customer
JOIN fact_orders AS orders
    ON customer.CustomerID = orders.CustomerID
WHERE DATE(orders.Order_Date) < DATE(customer.Member_Since)
ORDER BY orders.Order_Date ASC;

-- Q21 --

SELECT customer1.Customer_Name,
       customer1.Email,
       customer1.CustomerID AS Original_CustomerID,
       customer2.CustomerID AS Duplicate_CustomerID,
       orders.OrderID,
       orders.Order_Date,
       orders.Order_Amount
FROM dim_customer AS customer1
JOIN dim_customer AS customer2
    ON customer1.Customer_Name = customer2.Customer_Name
   AND customer1.Email = customer2.Email
   AND customer1.CustomerID < customer2.CustomerID
JOIN fact_orders AS orders
    ON orders.CustomerID = customer1.CustomerID
    OR orders.CustomerID = customer2.CustomerID
ORDER BY customer1.Customer_Name,
         orders.Order_Date;





