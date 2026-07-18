-- Intermediate:
-- Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT C.CATEGORY, SUM(A.QUANTITY) AS TOTAL_QUANTITY
FROM order_details A, pizzas B, pizza_types C
WHERE (A.PIZZA_ID = B.PIZZA_ID)
AND B.pizza_type_id = C.pizza_type_id
GROUP BY C.category
ORDER BY TOTAL_QUANTITY DESC;

-- Result:
-- Classic     14888
-- Supreme     11987
-- Veggie      11649
-- Chicken     11050
