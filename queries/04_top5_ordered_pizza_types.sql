-- List the top 5 most ordered pizza types along with their quantities.
SELECT C.NAME, SUM(A.QUANTITY) AS TOTAL_QUANTITY
FROM ORDER_DETAILS A, pizzas B, pizza_types C
WHERE (A.PIZZA_ID = B.PIZZA_ID)
AND B.pizza_type_id = C.pizza_type_id
GROUP BY C.NAME
ORDER BY TOTAL_QUANTITY DESC
LIMIT 5;

-- Result:
-- The Classic Deluxe Pizza      2453
-- The Barbecue Chicken Pizza    2432
-- The Hawaiian Pizza            2422
-- The Pepperoni Pizza           2418
-- The Thai Chicken Pizza        2371
