-- Join relevant tables to find the category-wise distribution of pizzas.
SELECT CATEGORY, COUNT(NAME)
FROM pizza_types
GROUP BY CATEGORY;

-- Result:
-- Chicken   6
-- Classic   8
-- Supreme   9
-- Veggie    9
