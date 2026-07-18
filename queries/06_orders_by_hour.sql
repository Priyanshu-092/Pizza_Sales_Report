-- Determine the distribution of orders by hour of the day.
SELECT HOUR(ORDER_TIME) AS HOUR, COUNT(ORDER_ID) AS ORDER_COUNT
FROM ORDERS
GROUP BY HOUR(ORDER_TIME);

-- Result:
-- HOUR  ORDER_COUNT
-- 9     1
-- 10    8
-- 11    1231
-- 12    2520
-- 13    2455
-- 14    1472
-- 15    1468
-- 16    1920
-- 17    2336
-- 18    2399
-- 19    2009
-- 20    1642
-- 21    1198
-- 22    663
-- 23    28
