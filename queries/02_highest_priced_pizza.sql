-- Identify the highest-priced pizza.
SELECT B.NAME, A.SIZE, A.PRICE
FROM pizzas A, pizza_types B
WHERE (A.PIZZA_TYPE_ID = B.PIZZA_TYPE_ID)
ORDER BY A.PRICE DESC
LIMIT 1;

-- Result: The Greek Pizza, XXL, 35.95
