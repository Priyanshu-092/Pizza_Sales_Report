-- Calculate the total revenue generated from pizza sales.
SELECT ROUND(SUM(A.QUANTITY * B.PRICE), 2) AS TOTAL_REVENUE
FROM ORDER_DETAILS A, pizzas B
WHERE (A.PIZZA_ID = B.PIZZA_ID);

-- Result: TOTAL_REVENUE = 817860.05
