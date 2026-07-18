-- Determine the top 3 most ordered pizza types based on revenue.
SELECT C.NAME, ROUND(SUM(A.QUANTITY * PRICE), 2) AS REVENUE
FROM order_details A, pizzas B, pizza_types C
WHERE (A.PIZZA_ID = B.PIZZA_ID)
AND B.pizza_type_id = C.pizza_type_id
GROUP BY C.name
ORDER BY REVENUE DESC
LIMIT 3;

-- Result:
-- The Thai Chicken Pizza          43434.25
-- The Barbecue Chicken Pizza      42768.00
-- The California Chicken Pizza    41409.50
