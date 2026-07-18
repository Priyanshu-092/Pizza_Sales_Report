# 🍕 Pizza Sales SQL Analysis

Complete SQL-driven analysis of a pizza restaurant's sales data using Oracle SQL — answering 12 real business questions with multi-table joins, subqueries, aggregate functions, and window functions.

## 📂 Repository Structure

```
├── queries/                             # All 12 SQL questions & results
│   ├── 01_total_revenue.sql
│   ├── 02_highest_priced_pizza.sql
│   ├── 03_most_common_pizza_size.sql
│   ├── 04_top5_ordered_pizza_types.sql
│   ├── 05_quantity_by_category.sql
│   ├── 06_orders_by_hour.sql
│   ├── 07_category_wise_pizza_type_count.sql
│   ├── 08_avg_pizzas_per_day.sql
│   ├── 09_top3_pizza_types_by_revenue.sql
│   ├── 10_revenue_percentage_contribution.sql
│   ├── 11_cumulative_revenue_over_time.sql
│   └── 12_top3_per_category_by_revenue.sql
└── presentation/
    └── Pizza_Sales_Full_Deck.pptx       # Visual summary of all findings
```

## 🗂️ Dataset Schema

- **orders**(order_id, date, time)
- **order_details**(order_details_id, order_id, pizza_id, quantity)
- **pizzas**(pizza_id, pizza_type_id, size, price)
- **pizza_types**(pizza_type_id, name, category, ingredients)

## 🔑 Key Insights

- **Total revenue generated:** $817,860.05
- **Highest-priced pizza:** The Greek Pizza (XXL) – $35.95
- **Most ordered size:** Large (L) – 18,956 orders
- **Best-selling category:** Classic (14,888 units)
- **Peak order hour:** 12–1 PM (2,520 orders)
- **Top revenue-generating pizza:** The Thai Chicken Pizza – $43,434.25
- **Average pizzas ordered per day:** 138.47

## 🛠️ SQL Techniques Used

- Oracle-style comma joins (`FROM a, b WHERE a.id = b.id`) instead of ANSI `JOIN`
- Inline views (subqueries in `FROM`) instead of CTEs
- Aggregate functions (`SUM`, `COUNT`, `AVG`, `ROUND`)
- Analytic/window functions (`SUM() OVER`, `RANK() OVER PARTITION BY`)
- Multi-table joins across 3–4 tables per query

## 👤 Author

**Priyanshu** — MCA Graduate | Aspiring Java Backend Developer
