-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.
SELECT category, name, revenue, rnk
FROM
(
    SELECT pt.category, pt.name,
           SUM(od.quantity * p.price) AS revenue,
           RANK() OVER (PARTITION BY pt.category
                         ORDER BY SUM(od.quantity * p.price) DESC) AS rnk
    FROM order_details od, pizzas p, pizza_types pt
    WHERE od.pizza_id = p.pizza_id
      AND p.pizza_type_id = pt.pizza_type_id
    GROUP BY pt.category, pt.name
) ranked_sales
WHERE rnk <= 3
ORDER BY category, rnk;

-- Result:
-- CATEGORY   NAME                            REVENUE     RNK
-- Chicken    The Thai Chicken Pizza          43434.25    1
-- Chicken    The Barbecue Chicken Pizza      42768.00    2
-- Chicken    The California Chicken Pizza    41409.50    3
-- Classic    The Classic Deluxe Pizza        38180.50    1
-- Classic    The Hawaiian Pizza              32273.25    2
-- Classic    The Pepperoni Pizza             30161.75    3
-- Supreme    The Spicy Italian Pizza         34831.25    1
-- Supreme    The Italian Supreme Pizza       33476.75    2
-- Supreme    The Sicilian Pizza              30940.50    3
-- Veggie     The Four Cheese Pizza           32265.70    1
-- Veggie     The Mexicana Pizza              26780.75    2
-- Veggie     The Five Cheese Pizza           26066.50    3
