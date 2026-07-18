-- Analyze the cumulative revenue generated over time.
SELECT order_date, SUM(revenue) OVER (ORDER BY order_date) AS cumulative_revenue
FROM
(
    SELECT o.order_date, SUM(od.quantity * p.price) AS revenue
    FROM order_details od, pizzas p, orders o
    WHERE od.pizza_id = p.pizza_id
      AND o.order_id  = od.order_id
    GROUP BY o.order_date
) sales
ORDER BY order_date;

-- Result: running total of revenue for every order_date across 2015
-- (365 rows). Month-end checkpoints:
-- 2015-01-31    69793.30
-- 2015-02-28    134952.90
-- 2015-03-31    205350.00
-- 2015-04-30    274086.80
-- 2015-05-31    345489.55
-- 2015-06-30    413719.75
-- 2015-07-31    486277.65
-- 2015-08-31    554555.90
-- 2015-09-30    618735.95
-- 2015-10-31    682763.55
-- 2015-11-30    753158.90
-- 2015-12-31    817860.05
