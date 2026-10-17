#> # Total sales in year 2025
#> SELECT SUM(total_price_eur - shipping_fee_eur) AS total_sales_2025
#> FROM SALES
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025;

#> # Total sales in year 2024
#> SELECT SUM(total_price_eur - shipping_fee_eur) AS total_sales_2024
#> FROM SALES
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2024;



#> # Total sales by month in year 2025 (Table 5.1, Row 1)
#> WITH sales_long_tab AS (
#> SELECT EXTRACT(MONTH FROM sale_timestamp) AS month_numb, SUM(total_price_eur - shipping_fee_eur) AS total_sales
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> GROUP BY EXTRACT(MONTH FROM sale_timestamp))
#> SELECT
#>   	MAX(CASE WHEN month_numb = 1 THEN total_sales END) AS January,
#>     MAX(CASE WHEN month_numb = 2 THEN total_sales END) AS February,
#>     MAX(CASE WHEN month_numb = 3 THEN total_sales END) AS March,
#> 	  MAX(CASE WHEN month_numb = 4 THEN total_sales END) AS April,
#>     MAX(CASE WHEN month_numb = 5 THEN total_sales END) AS May,
#>     MAX(CASE WHEN month_numb = 6 THEN total_sales END) AS June,
#>     MAX(CASE WHEN month_numb = 7 THEN total_sales END) AS July,
#>     MAX(CASE WHEN month_numb = 8 THEN total_sales END) AS August,
#>     MAX(CASE WHEN month_numb = 9 THEN total_sales END) AS September,
#>     MAX(CASE WHEN month_numb = 10 THEN total_sales END) AS October,
#>     MAX(CASE WHEN month_numb = 11 THEN total_sales END) AS November,
#>     MAX(CASE WHEN month_numb = 12 THEN total_sales END) AS December
#> FROM sales_long_tab;



#> # Total sales by month in year 2025 (Table 5.1, Row 2)
#> WITH sales_long_tab AS (
#> SELECT EXTRACT(MONTH FROM sale_timestamp) AS month_numb, SUM(total_price_eur - shipping_fee_eur) AS total_sales
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> GROUP BY EXTRACT(MONTH FROM sale_timestamp))
#> SELECT
#>   	CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 1 THEN total_sales END) / SUM(total_sales), 2), '%') AS January,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 2 THEN total_sales END) / SUM(total_sales), 2), '%') AS February,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 3 THEN total_sales END) / SUM(total_sales), 2), '%') AS March,
#> 	  CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 4 THEN total_sales END) / SUM(total_sales), 2), '%') AS April,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 5 THEN total_sales END) / SUM(total_sales), 2), '%') AS May,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 6 THEN total_sales END) / SUM(total_sales), 2), '%') AS June,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 7 THEN total_sales END) / SUM(total_sales), 2), '%') AS July,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 8 THEN total_sales END) / SUM(total_sales), 2), '%') AS August,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 9 THEN total_sales END) / SUM(total_sales), 2), '%') AS September,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 10 THEN total_sales END) / SUM(total_sales), 2), '%') AS October,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 11 THEN total_sales END) / SUM(total_sales), 2), '%') AS November,
#>     CONCAT(ROUND(100 * MAX(CASE WHEN month_numb = 12 THEN total_sales END) / SUM(total_sales), 2), '%') AS December
#> FROM sales_long_tab;



#> # Total sales in year 2024
#> SELECT SUM(total_price_eur - shipping_fee_eur) AS total_sales_2024
#> FROM SALES
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2024;

#> # Monthly sales comparison between 2024 and 2025 (Table 5.2)
#> WITH suma_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS year_numb, EXTRACT(MONTH FROM sale_timestamp) AS month_numb, MONTHNAME(sale_timestamp) AS month_name, SUM(total_price_eur - shipping_fee_eur) AS total_sales
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) BETWEEN 2024 AND 2025
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp), EXTRACT(MONTH FROM sale_timestamp), MONTHNAME(sale_timestamp)),
#> lag_tab AS (
#> SELECT year_numb, month_numb, month_name, LAG(total_sales, 1) OVER (PARTITION BY month_numb ORDER BY year_numb ASC) AS total_sales_2024, total_sales AS total_sales_2025
#> FROM suma_tab),
#> comp_tab AS (
#> SELECT month_name, total_sales_2024, total_sales_2025 FROM lag_tab
#> WHERE year_numb = 2025
#> ORDER BY month_numb ASC)
#> SELECT month_name, CONCAT('€', FORMAT(total_sales_2024, 2)) AS total_sales_2024,
#> 	CONCAT('€', FORMAT(total_sales_2025, 2)) AS total_sales_2025,
#> 	CASE
#>     WHEN total_sales_2025 - total_sales_2024 >= 0 THEN CONCAT('+€', FORMAT(total_sales_2025 - total_sales_2024, 2))
#>     WHEN total_sales_2025 - total_sales_2024 < 0 THEN CONCAT('-€', FORMAT(ABS(total_sales_2025 - total_sales_2024), 2))
#>   END AS abs_change,
#>   CASE
#>     WHEN 100 * (total_sales_2025 - total_sales_2024) / total_sales_2024 >= 0 THEN CONCAT('+', FORMAT(100 * (total_sales_2025 - total_sales_2024) / total_sales_2024, 2), '%')
#>     WHEN 100 * (total_sales_2025 - total_sales_2024) / total_sales_2024 < 0 THEN CONCAT('-', FORMAT(ABS(100 * (total_sales_2025 - total_sales_2024) / total_sales_2024), 2), '%')
#>   END AS rel_change
#> FROM comp_tab;



#> # Total revenue increase in % by month for each year (Table 5.3)
#> WITH agg_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS year_numb, EXTRACT(MONTH FROM sale_timestamp) AS month_numb, MONTHNAME(sale_timestamp) AS month_name, SUM(total_price_eur) AS revenue
#> FROM sales
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp), EXTRACT(MONTH FROM sale_timestamp), MONTHNAME(sale_timestamp)),
#> lag_tab AS (
#> SELECT year_numb, month_numb, month_name, LAG(revenue, 3) OVER (PARTITION BY month_numb ORDER BY year_numb ASC) AS rev_2022,
#> 	LAG(revenue, 2) OVER (PARTITION BY month_numb ORDER BY year_numb ASC) AS rev_2023,
#>     LAG(revenue, 1) OVER (PARTITION BY month_numb ORDER BY year_numb ASC) AS rev_2024,
#>     revenue AS rev_2025
#> FROM agg_tab)
#> SELECT month_name,
#>   CASE
#>     WHEN 100 * (rev_2023 - rev_2022) / rev_2022 >= 0 THEN CONCAT('+', FORMAT(100 * (rev_2023 - rev_2022) / rev_2022, 2), '%')
#>     WHEN 100 * (rev_2023 - rev_2022) / rev_2022 < 0 THEN CONCAT('-', FORMAT(ABS(100 * (rev_2023 - rev_2022) / rev_2022), 2), '%')
#>   END AS change_22_23,
#>   CASE
#>     WHEN 100 * (rev_2024 - rev_2023) / rev_2023 >= 0 THEN CONCAT('+', FORMAT(100 * (rev_2024 - rev_2023) / rev_2023, 2), '%')
#>     WHEN 100 * (rev_2024 - rev_2023) / rev_2023 < 0 THEN CONCAT('-', FORMAT(ABS(100 * (rev_2024 - rev_2023) / rev_2023), 2), '%')
#>   END AS change_23_24,
#>   CASE
#>     WHEN 100 * (rev_2025 - rev_2024) / rev_2024 >= 0 THEN CONCAT('+', FORMAT(100 * (rev_2025 - rev_2024) / rev_2024, 2), '%')
#>     WHEN 100 * (rev_2025 - rev_2024) / rev_2024 < 0 THEN CONCAT('-', FORMAT(ABS(100 * (rev_2025 - rev_2024) / rev_2024), 2), '%')
#>   END AS change_24_25
#> FROM lag_tab
#> WHERE year_numb = 2025
#> ORDER BY month_numb;



#> # Cumulative registered customers by year (Table 5.4)
#> WITH year_tab AS (
#> SELECT customer_id,
#> 	CASE
#> 		WHEN EXTRACT(YEAR FROM signup_timestamp) <= 2022 THEN 2022
#>         WHEN EXTRACT(YEAR FROM signup_timestamp) = 2023 THEN 2023
#>         WHEN EXTRACT(YEAR FROM signup_timestamp) = 2024 THEN 2024
#>         WHEN EXTRACT(YEAR FROM signup_timestamp) = 2025 THEN 2025
#> 	END AS registered_by
#> FROM customers_cleaned),
#> agg_tab AS (
#> SELECT registered_by, COUNT(DISTINCT customer_id) AS new_registrations
#> FROM year_tab
#> GROUP BY registered_by),
#> sum_tab AS (
#> SELECT registered_by AS year, SUM(new_registrations) OVER (ORDER BY registered_by ASC) AS cum_registrations
#> FROM agg_tab)
#> SELECT
#> 	FORMAT(MAX(CASE WHEN year = 2022 THEN cum_registrations END), 0) AS year_2022,
#>     FORMAT(MAX(CASE WHEN year = 2023 THEN cum_registrations END), 0) AS year_2023,
#>     FORMAT(MAX(CASE WHEN year = 2024 THEN cum_registrations END), 0) AS year_2024,
#>     FORMAT(MAX(CASE WHEN year = 2025 THEN cum_registrations END), 0) AS year_2025
#> FROM sum_tab;

#> # Active customers by year (Table 5.5)
#> WITH id_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS year_numb, customer_id FROM sales),
#> agg_tab AS (
#> SELECT year_numb, COUNT(DISTINCT customer_id) AS numb_active_cust
#> FROM id_tab
#> GROUP BY year_numb)
#> SELECT
#> 	FORMAT(MAX(CASE WHEN year_numb = 2022 THEN numb_active_cust END), 0) AS year_2022,
#>     FORMAT(MAX(CASE WHEN year_numb = 2023 THEN numb_active_cust END), 0) AS year_2023,
#>     FORMAT(MAX(CASE WHEN year_numb = 2024 THEN numb_active_cust END), 0) AS year_2024,
#>     FORMAT(MAX(CASE WHEN year_numb = 2025 THEN numb_active_cust END), 0) AS year_2025
#> FROM agg_tab;







#> # Average order value by year (Table 5.6)
#> WITH agg_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS year_numb, AVG(total_price_eur) AS average_order_eur
#> FROM sales
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp))
#> SELECT
#> 	CONCAT('€', FORMAT(MAX(CASE WHEN year_numb = 2022 THEN average_order_eur END), 2)) AS year_2022,
#>     CONCAT('€', FORMAT(MAX(CASE WHEN year_numb = 2023 THEN average_order_eur END), 2)) AS year_2023,
#>     CONCAT('€', FORMAT(MAX(CASE WHEN year_numb = 2024 THEN average_order_eur END), 2)) AS year_2024,
#>     CONCAT('€', FORMAT(MAX(CASE WHEN year_numb = 2025 THEN average_order_eur END), 2)) AS year_2025
#> FROM agg_tab;



#> # Yearly order counts and average orders by active customer (Table 5.7)
#> (WITH agg_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS sale_year, COUNT(*) AS orders_placed
#> FROM sales
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp))
#> SELECT
#> 	FORMAT(MAX(CASE WHEN sale_year = 2022 THEN orders_placed END), 0) AS year_2022,
#>     FORMAT(MAX(CASE WHEN sale_year = 2023 THEN orders_placed END), 0) AS year_2023,
#>     FORMAT(MAX(CASE WHEN sale_year = 2024 THEN orders_placed END), 0) AS year_2024,
#>     FORMAT(MAX(CASE WHEN sale_year = 2025 THEN orders_placed END), 0) AS year_2025
#> FROM agg_tab)
#> UNION ALL
#> (WITH agg_tab2 AS (
#> SELECT tab1.year_numb AS year_numb, ROUND(tab2.orders_placed / tab1.active_cust_count, 2) AS orders_per_capita
#> FROM (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS year_numb, COUNT(DISTINCT customer_id) AS active_cust_count
#> FROM sales
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp)) AS tab1
#> INNER JOIN (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS sale_year, COUNT(*) AS orders_placed
#> FROM sales
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp)) AS tab2 ON tab1.year_numb = tab2.sale_year)
#> SELECT
#> 	MAX(CASE WHEN year_numb = 2022 THEN orders_per_capita END) AS year_2022,
#>     MAX(CASE WHEN year_numb = 2023 THEN orders_per_capita END) AS year_2023,
#>     MAX(CASE WHEN year_numb = 2024 THEN orders_per_capita END) AS year_2024,
#>     MAX(CASE WHEN year_numb = 2025 THEN orders_per_capita END) AS year_2025
#> FROM agg_tab2);

#> # Order count, average orders by active customer, total revenue,
#> # and average order value by active customer for customers registered
#> # before and in 2025 (Table 5.8)
#> WITH joined_tab AS (
#> SELECT tab1.signup_year, tab2.numb_act_cust, tab1.order_count, tab1.revenue, tab1.eur_per_order FROM (
#> WITH comb_tab AS (
#> SELECT sa.sale_id, sa.customer_id,
#> 	CASE
#> 		WHEN EXTRACT(YEAR FROM c.signup_timestamp) <= 2024 THEN 'before 2025'
#>         WHEN EXTRACT(YEAR FROM c.signup_timestamp) = 2025 THEN 'in 2025'
#> 	END AS signup_year,
#>     sa.total_price_eur
#> FROM sales AS sa
#> INNER JOIN customers AS c ON sa.customer_id = c.customer_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) = 2025)
#> SELECT signup_year, COUNT(*) AS order_count, SUM(total_price_eur) AS revenue, SUM(total_price_eur) / COUNT(*) AS eur_per_order
#> FROM comb_tab
#> GROUP BY signup_year) AS tab1
#> INNER JOIN (
#> WITH c2tab AS (
#> SELECT sa.customer_id,
#> 	CASE
#> 		WHEN EXTRACT(YEAR FROM c.signup_timestamp) <= 2024 THEN 'before 2025'
#>         WHEN EXTRACT(YEAR FROM c.signup_timestamp) = 2025 THEN 'in 2025'
#> 	END AS signup_year
#> FROM sales AS sa
#> INNER JOIN customers AS c ON sa.customer_id = c.customer_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) = 2025)
#> SELECT signup_year, COUNT(DISTINCT customer_id) AS numb_act_cust
#> FROM c2tab
#> GROUP BY signup_year) AS tab2 ON tab1.signup_year = tab2.signup_year)
#> SELECT signup_year, FORMAT(order_count, 0) AS order_count, ROUND(order_count / numb_act_cust, 2) AS orders_per_capita,
#> 	CONCAT('€', FORMAT(revenue, 2)) AS revenue, CONCAT('€', FORMAT(eur_per_order, 2)) AS value_per_order
#> FROM joined_tab;







#> # Number of new and returning customers in 2025 (Table 5.9)
#> WITH agg_tab AS (
#> SELECT customer_id, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY sale_timestamp ASC) AS nr_purchase, EXTRACT(YEAR FROM sale_timestamp) AS sale_year
#> FROM sales),
#> type_tab AS (
#> SELECT customer_id,
#> 	CASE
#> 		WHEN MIN(nr_purchase) = 1 THEN 'new'
#>         ELSE 'returning'
#> 	END AS customer_type
#> FROM agg_tab
#> WHERE sale_year = 2025
#> GROUP BY customer_id),
#> count_tab AS (
#> SELECT customer_type, COUNT(*) AS customer_count
#> FROM type_tab
#> GROUP BY customer_type),
#> abs_tab AS (
#> SELECT
#> 	MAX(CASE WHEN customer_type = 'returning' THEN customer_count END) AS returning_cust,
#>     MAX(CASE WHEN customer_type = 'new' THEN customer_count END) AS new_cust
#> FROM count_tab)
#> (SELECT
#> 	FORMAT(returning_cust, 0) AS 'Returning',
#>     FORMAT(new_cust, 0) AS 'New',
#>     FORMAT(returning_cust + new_cust, 0) AS 'Total'
#> FROM abs_tab)
#> UNION ALL
#> (SELECT
#> 	CONCAT(ROUND(100 * returning_cust / (returning_cust + new_cust), 2), '%') AS 'Returning',
#>     CONCAT(ROUND(100 * new_cust / (returning_cust + new_cust), 2), '%') AS 'New',
#>     '100.00%' AS 'Total'
#> FROM abs_tab);



#> # Revenue concentration among active customers in 2025 (Table 5.10)
#> WITH pre_tab AS (
#> SELECT f.thousands + g.tthousands AS lower_bound, LEAD(f.thousands + g.tthousands) OVER (ORDER BY f.thousands + g.tthousands ASC) AS upper_bound
#> FROM (
#> SELECT 0 AS thousands
#> UNION ALL SELECT 5000
#> ) AS f
#> CROSS JOIN (
#> SELECT 0 AS tthousands
#> UNION ALL SELECT 10000
#> UNION ALL SELECT 20000
#> UNION ALL SELECT 30000
#> UNION ALL SELECT 40000
#> UNION ALL SELECT 50000
#> UNION ALL SELECT 60000
#> UNION ALL SELECT 70000
#> UNION ALL SELECT 80000
#> UNION ALL SELECT 90000
#> ) AS g
#> ORDER BY f.thousands + g.tthousands ASC),
#> group_tab AS (
#> SELECT lower_bound, upper_bound - 0.01 AS upper_bound, CONCAT('[€', FORMAT(lower_bound, 0), ', €', FORMAT(upper_bound, 0), ')') AS category
#> FROM pre_tab
#> WHERE upper_bound <= 75000),
#> sale_tab AS (
#> SELECT customer_id, SUM(total_price_eur) AS revenue
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> GROUP BY customer_id),
#> comb_tab AS (
#> SELECT st.customer_id, st.revenue, gt.category, gt.lower_bound AS lower_bound
#> FROM sale_tab AS st
#> INNER JOIN group_tab AS gt ON st.revenue BETWEEN gt.lower_bound AND gt.upper_bound),
#> pre_final AS (
#> SELECT category, COUNT(*) AS cust_count, lower_bound
#> FROM comb_tab
#> GROUP BY category, lower_bound)
#> SELECT category, FORMAT(cust_count, 0), CONCAT(FORMAT(100 * cust_count / (SUM(cust_count) OVER ()), 2), '%') AS rel
#> FROM pre_final
#> ORDER BY lower_bound;







#> # Number of orders in 2025 by days since the previous purchase (Table 5.11)
#> WITH time_tab AS (
#> SELECT customer_id, sale_timestamp, TIMESTAMPDIFF(SECOND, LAG(sale_timestamp, 1) OVER (PARTITION BY customer_id ORDER BY sale_timestamp ASC), sale_timestamp) / 86400.0 AS days_since_last_purch
#> FROM sales
#> ORDER BY customer_id, sale_timestamp),
#> freq_tab AS (
#> SELECT customer_id, days_since_last_purch
#> FROM time_tab
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025),
#> pre_group AS (
#> SELECT hund_tab.hundreds + thous_tab.thousands AS lower_bound,
#> 	LEAD(hund_tab.hundreds + thous_tab.thousands, 1) OVER (ORDER BY hund_tab.hundreds + thous_tab.thousands) AS upper_bound
#> FROM (
#> SELECT 0 AS hundreds
#> UNION ALL SELECT 100
#> UNION ALL SELECT 200
#> UNION ALL SELECT 300
#> UNION ALL SELECT 400
#> UNION ALL SELECT 500
#> UNION ALL SELECT 600
#> UNION ALL SELECT 700
#> UNION ALL SELECT 800
#> UNION ALL SELECT 900
#> ) AS hund_tab
#> CROSS JOIN (
#> SELECT 0 AS thousands
#> UNION ALL SELECT 1000
#> ) AS thous_tab
#> ORDER BY  hund_tab.hundreds + thous_tab.thousands ASC),
#> group_tab AS (
#> SELECT lower_bound, upper_bound - 1 AS upper_bound, CONCAT('between ', lower_bound, ' and ', upper_bound - 1) AS category
#> FROM pre_group
#> WHERE upper_bound <= 1400),
#> count_tab AS (
#> SELECT gt.category, gt.lower_bound
#> FROM freq_tab AS ft
#> INNER JOIN group_tab AS gt ON ft.days_since_last_purch >= gt.lower_bound AND ft.days_since_last_purch < gt.upper_bound + 1),
#> pre_final AS (
#> SELECT category, COUNT(*) AS order_count, lower_bound
#> FROM count_tab
#> GROUP BY category, lower_bound
#> ORDER BY lower_bound)
#> SELECT category, FORMAT(order_count, 0) AS abs, CONCAT(FORMAT(100 * order_count / SUM(order_count) OVER (), 2), '%') AS rel
#> FROM pre_final;



#> # Key features of top 20 customers by revenue in 2025 (Table 5.12)
#> WITH rev_tab AS (
#> SELECT customer_id, SUM(total_price_eur) AS revenue
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> GROUP BY customer_id
#> ORDER BY SUM(total_price_eur) DESC),
#> ord_tab AS (
#> SELECT customer_id, COUNT(*) AS order_count
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> GROUP BY customer_id
#> ORDER BY COUNT(*) DESC),
#> recency_tab AS (
#> SELECT customer_id, TIMESTAMPDIFF(SECOND, MAX(sale_timestamp), '2026-01-01 00:00:00') / 86400.0 AS recency
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> GROUP BY customer_id),
#> cust_id_2025 AS (
#> SELECT DISTINCT customer_id
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) = 2025
#> ),
#> first_tab AS (
#> 	SELECT cid.customer_id, stab.time_since_first_purch
#>     FROM cust_id_2025 AS cid
#>     LEFT JOIN (
#> 		SELECT customer_id, TIMESTAMPDIFF(SECOND, MIN(sale_timestamp), '2026-01-01 00:00:00') / 86400.0 AS time_since_first_purch
#>         FROM sales
#>         GROUP BY customer_id
#>     ) AS stab ON cid.customer_id = stab.customer_id),
#> cat_pre AS (
#> SELECT s1.customer_id, s3.category
#> FROM sales AS s1
#> INNER JOIN sale_items AS s2 ON s1.sale_id = s2.sale_id
#> LEFT JOIN products AS s3 ON s2.product_id = s3.product_id
#> WHERE EXTRACT(YEAR FROM s1.sale_timestamp) = 2025),
#> cat_final AS (
#> SELECT customer_id, COUNT(DISTINCT category) AS category_count
#> FROM cat_pre
#> GROUP BY customer_id)
#> SELECT rt.customer_id, CONCAT('€', FORMAT(rt.revenue, 2)) AS revenue,
#> 	CONCAT(FORMAT(100 * rt.revenue / (SUM(rt.revenue) OVER ()), 2), '%') AS perc,
#>     FORMAT(ot.order_count, 0) AS order_count, CONCAT('€', FORMAT(rt.revenue / ot.order_count, 2)) AS average_rev_per_order, cc.customer_type,
#>     FORMAT(rec_tab.recency, 2) AS recency, FORMAT(ft.time_since_first_purch, 2) AS time_since_first_purch, ct.category_count
#> FROM rev_tab AS rt
#> INNER JOIN ord_tab AS ot ON rt.customer_id = ot.customer_id
#> INNER JOIN customers_cleaned AS cc ON rt.customer_id = cc.customer_id
#> INNER JOIN recency_tab AS rec_tab ON rt.customer_id = rec_tab.customer_id
#> INNER JOIN first_tab AS ft ON rt.customer_id = ft.customer_id
#> INNER JOIN cat_final AS ct ON rt.customer_id = ct.customer_id
#> ORDER BY rt.revenue DESC
#> LIMIT 20;























#> # Average customer-level revenue change between 2024 and 2025 among
#> # customers doing a purchase in both years (Table 5.13)
#> WITH agg_tab AS (
#> SELECT customer_id, EXTRACT(YEAR FROM sale_timestamp) AS sale_year, SUM(total_price_eur) AS revenue
#> FROM sales
#> WHERE EXTRACT(YEAR FROM sale_timestamp) BETWEEN 2024 AND 2025
#> GROUP BY EXTRACT(YEAR FROM sale_timestamp), customer_id),
#> lag_tab AS (
#> SELECT customer_id, sale_year, revenue AS revenue2025, LAG(revenue, 1) OVER (PARTITION BY customer_id ORDER BY sale_year ASC) AS revenue2024
#> FROM agg_tab),
#> change_tab AS (
#> SELECT customer_id, revenue2024, revenue2025, revenue2025 - revenue2024 AS revenue_shift, 100 * (revenue2025 - revenue2024) / revenue2024 AS revenue_change_rel
#> FROM lag_tab
#> WHERE sale_year = 2025 AND revenue2024 IS NOT NULL)
#> SELECT
#>   CASE
#>     WHEN AVG(revenue_shift) >= 0 THEN CONCAT('+€', FORMAT(AVG(revenue_shift), 2))
#>     WHEN AVG(revenue_shift) < 0 THEN CONCAT('-€', FORMAT(ABS(AVG(revenue_shift)), 2))
#>   END AS mean_abs_change,
#>   CASE
#>     WHEN AVG(revenue_change_rel) >= 0 THEN CONCAT('+', FORMAT(AVG(revenue_change_rel), 2), '%')
#>     WHEN AVG(revenue_change_rel) < 0 THEN CONCAT('-', FORMAT(ABS(AVG(revenue_change_rel)), 2), '%')
#>   END AS mean_rel_change
#> FROM change_tab;



#> # Top 10 products by revenue for years 2022 through 2025 (Table 5.14)
#> WITH join_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS sale_year, si.product_id, si.units_sold, si.line_total_eur AS revenue,
#> 	pr.product_name, pr.category, pr.subcategory, pr.brand
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id),
#> agg_tab AS (
#> SELECT sale_year, product_id, product_name, SUM(revenue) AS revenue
#> FROM join_tab
#> GROUP BY sale_year, product_id, product_name),
#> rank_tab AS (
#> SELECT sale_year, product_name, revenue, DENSE_RANK() OVER (PARTITION BY sale_year ORDER BY revenue DESC) AS ranking
#> FROM agg_tab)
#> SELECT sale_year, ranking, product_name, CONCAT('€', FORMAT(revenue, 2)) AS revenue
#> FROM rank_tab
#> WHERE ranking <= 10
#> ORDER BY sale_year DESC, ranking ASC;

#> # Product categories ranked by revenue for 2022 through 2025 (Table 5.15)
#> WITH join_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS sale_year, si.product_id, si.units_sold, si.line_total_eur AS revenue,
#> 	pr.product_name, pr.category, pr.subcategory, pr.brand
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id),
#> agg_tab AS (
#> SELECT sale_year, category, SUM(revenue) AS revenue
#> FROM join_tab
#> GROUP BY sale_year, category),
#> rank_tab AS (
#> SELECT sale_year, category, revenue, DENSE_RANK() OVER (PARTITION BY sale_year ORDER BY revenue DESC) AS ranking
#> FROM agg_tab)
#> SELECT sale_year, ranking, category, CONCAT('€', FORMAT(revenue, 2)) AS revenue
#> FROM rank_tab
#> WHERE ranking <= 10
#> ORDER BY sale_year DESC, ranking ASC;

#> # Top 10 brands by revenue for 2022 through 2025 (Table 5.16)
#> WITH join_tab AS (
#> SELECT EXTRACT(YEAR FROM sale_timestamp) AS sale_year, si.product_id, si.units_sold, si.line_total_eur AS revenue,
#> 	pr.product_name, pr.category, pr.subcategory, pr.brand
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id),
#> agg_tab AS (
#> SELECT sale_year, brand, SUM(revenue) AS revenue
#> FROM join_tab
#> GROUP BY sale_year, brand),
#> rank_tab AS (
#> SELECT sale_year, brand, revenue, DENSE_RANK() OVER (PARTITION BY sale_year ORDER BY revenue DESC) AS ranking
#> FROM agg_tab)
#> SELECT sale_year, ranking, brand, CONCAT('€', FORMAT(revenue, 2)) AS revenue
#> FROM rank_tab
#> WHERE ranking <= 10
#> ORDER BY sale_year DESC, ranking ASC;







#> # Products growing in each of the four quarters both by
#> # revenue generated and units sold with respect to the
#> # corresponding quarter of 2024 (Table 5.17)
#> WITH join_tab AS (
#> SELECT EXTRACT(YEAR FROM sa.sale_timestamp) AS sale_year, EXTRACT(QUARTER FROM sa.sale_timestamp) AS sale_quarter,
#> 	si.product_id, pr.product_name, pr.category, si.units_sold, si.line_total_eur
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE sa.sale_timestamp >= '2024-01-01' AND pr.available_from <= '2024-01-01'),
#> sum_tab AS (
#> SELECT sale_year, sale_quarter, product_id, product_name, category,
#> 	SUM(units_sold) AS units_sold, SUM(line_total_eur) AS revenue
#> FROM join_tab
#> GROUP BY sale_year, sale_quarter, product_id),
#> lag_tab AS (
#> SELECT sale_year, sale_quarter, product_id, product_name, category,
#> 	units_sold AS units_sold_2025, LAG(units_sold, 1) OVER (PARTITION BY product_id, sale_quarter ORDER BY sale_year ASC) AS units_sold_2024,
#>     revenue AS revenue_2025, LAG(revenue, 1) OVER (PARTITION BY product_id, sale_quarter ORDER BY sale_year ASC) AS revenue_2024
#> FROM sum_tab),
#> diff_tab AS (
#> SELECT sale_year, sale_quarter, product_id, product_name, category,
#> 	units_sold_2024, units_sold_2025, revenue_2024, revenue_2025,
#> 	units_sold_2025 - units_sold_2024 AS change_us_abs,
#>     100 * (units_sold_2025 - units_sold_2024) / units_sold_2024 AS change_us_rel,
#>     revenue_2025 - revenue_2024 AS change_rev_abs,
#>     100 * (revenue_2025 - revenue_2024) / revenue_2024 AS change_rev_rel
#> FROM lag_tab
#> WHERE sale_year = 2025),
#> idx_tab AS (
#> SELECT sale_year, product_id, product_name, category,
#>     SUM(CASE WHEN change_us_abs > 0 AND change_rev_abs > 0 THEN 1 ELSE 0 END) AS idx
#> FROM diff_tab
#> GROUP BY product_id)
#> SELECT it.product_name, it.category,
#> 	FORMAT(SUM(dt.units_sold_2025), 0) AS units_sold,
#>     FORMAT(SUM(dt.change_us_abs), 0) AS increase_units_sold,
#> 	CONCAT('€', FORMAT(SUM(dt.revenue_2025), 2)) AS revenue,
#>     CONCAT('+€', FORMAT(SUM(dt.change_rev_abs), 2)) AS increase_revenue
#> FROM idx_tab AS it
#> INNER JOIN diff_tab AS dt ON it.product_id = dt.product_id
#> WHERE it.idx = 4
#> GROUP BY it.product_id
#> ORDER BY SUM(dt.change_rev_abs) DESC;



#> # Products with poor sales in 2025 (Table 5.18)
#> WITH agg_tab AS (
#> SELECT si.product_id, pr.product_name, SUM(si.units_sold) AS units_sold, SUM(si.line_total_eur) AS revenue
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) = 2025 AND pr.available_from <= '2025-01-01'
#> GROUP BY product_id
#> ORDER BY SUM(si.line_total_eur) ASC)
#> SELECT product_name, FORMAT(units_sold, 0), CONCAT('€', FORMAT(revenue, 2))
#> FROM agg_tab
#> WHERE units_sold <= 5 AND revenue <= 500;



#> # Histogram of revenue by number of products (Table 5.19)
#> WITH agg_tab AS (
#> SELECT si.product_id, pr.product_name, SUM(si.line_total_eur) AS revenue
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) = 2025
#> GROUP BY si.product_id),
#> group_tab AS (
#> SELECT ht.hthousands + mt.millions AS lower_bound,
#> 	(LEAD(ht.hthousands + mt.millions, 1) OVER (ORDER BY ht.hthousands + mt.millions ASC)) - 0.01 AS upper_bound,
#>     CONCAT('[€', FORMAT(ht.hthousands + mt.millions, 2), ', €', FORMAT((LEAD(ht.hthousands + mt.millions, 1) OVER (ORDER BY ht.hthousands + mt.millions ASC)), 2), ')') AS interv FROM
#> (SELECT 0 AS hthousands
#> UNION ALL SELECT 100000
#> UNION ALL SELECT 200000
#> UNION ALL SELECT 300000
#> UNION ALL SELECT 400000
#> UNION ALL SELECT 500000
#> UNION ALL SELECT 600000
#> UNION ALL SELECT 700000
#> UNION ALL SELECT 800000
#> UNION ALL SELECT 900000) AS ht
#> CROSS JOIN
#> (SELECT 0 AS millions
#> UNION ALL SELECT 1000000
#> UNION ALL SELECT 2000000) AS mt
#> ORDER BY ht.hthousands + mt.millions ASC),
#> assign_tab AS (
#> SELECT atab.product_id, gtab.interv, gtab.lower_bound
#> FROM agg_tab AS atab
#> LEFT JOIN group_tab AS gtab ON atab.revenue BETWEEN gtab.lower_bound AND gtab.upper_bound)
#> SELECT interv, COUNT(product_id) AS count_numb
#> FROM assign_tab
#> GROUP BY interv, lower_bound
#> ORDER BY lower_bound ASC;







#> SELECT pr.product_name, pr.category, DATE_FORMAT(pr.available_from, '%Y-%m-%d') AS available_from,
#> 	FORMAT(SUM(si.units_sold), 0) AS units_sold,
#> 	CONCAT('€', FORMAT(SUM(si.line_total_eur), 2)) AS revenue
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE EXTRACT(YEAR FROM pr.available_from) = 2025
#> GROUP BY si.product_id
#> ORDER BY SUM(si.line_total_eur) DESC
#> LIMIT 20;



#> SELECT pr.product_name, pr.category, DATE_FORMAT(pr.discontinued_at, '%Y-%m-%d') AS discontinued_at,
#> 	FORMAT(SUM(si.units_sold), 0) AS units_sold,
#>     CONCAT('€', FORMAT(SUM(si.line_total_eur), 2)) AS revenue
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) = 2025 AND EXTRACT(YEAR FROM pr.discontinued_at) = 2025
#> GROUP BY si.product_id
#> ORDER BY SUM(si.line_total_eur) DESC
#> LIMIT 20;



#> WITH join_tab AS (
#> SELECT pr.product_id, pr.product_name, pr.category, pr.available_from, pp.offered_price_eur, pp.introduced_at
#> FROM products_cleaned AS pr
#> INNER JOIN product_prices AS pp ON pr.product_id = pp.product_id
#> WHERE EXTRACT(YEAR FROM available_from) < 2025),
#> lag_tab AS (
#> SELECT product_id, product_name, category, available_from, offered_price_eur, introduced_at, LAG(offered_price_eur, 1) OVER (PARTITION BY product_id ORDER BY introduced_at ASC) AS offered_price_eur_lag1
#> FROM join_tab),
#> fin_tab AS (
#> SELECT product_id, product_name, category, introduced_at, offered_price_eur_lag1 AS previous_price, offered_price_eur AS new_price,
#> 	offered_price_eur - offered_price_eur_lag1 AS price_change,
#> 	ROUND(100 * (offered_price_eur - offered_price_eur_lag1) / offered_price_eur_lag1, 2) AS rel_price_change
#> FROM lag_tab
#> WHERE EXTRACT(YEAR FROM introduced_at) = 2025
#> ORDER BY product_id ASC, introduced_at ASC)
#> SELECT product_name, category, DATE_FORMAT(introduced_at, '%Y-%m-%d') AS introduced_at,
#> 	CONCAT('€', FORMAT(previous_price, 2)) AS previous_price,
#>     CONCAT('€', FORMAT(new_price, 2)) AS new_price,
#> 	CASE
#> 		WHEN price_change >= 0 THEN CONCAT('+€', FORMAT(price_change, 2))
#>         WHEN price_change < 0 THEN CONCAT('-€', FORMAT(ABS(price_change), 2))
#> 	END AS price_change_abs,
#>     CASE
#> 		WHEN rel_price_change >= 0 THEN CONCAT('+', FORMAT(rel_price_change, 2), '%')
#>         WHEN rel_price_change < 0 THEN CONCAT('-', FORMAT(ABS(rel_price_change), 2), '%')
#> 	END AS rel_price_change
#> FROM fin_tab
#> WHERE rel_price_change >= 12 OR rel_price_change <= -9
#> ORDER BY price_change DESC;



#> WITH join_tab_2025 AS (
#> SELECT pr.product_id, pr.product_name, sa.sale_timestamp, si.units_sold
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) >= 2024),
#> price_changes AS (
#> SELECT pr.product_id,
#> 	LAG(pp.offered_price_eur, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at ASC) AS previous_price,
#> 	pp.offered_price_eur AS new_price, pp.introduced_at,
#>     CASE
#> 		WHEN LEAD(pp.introduced_at, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at ASC) IS NULL THEN CAST('2025-12-31 23:59:59' AS DATETIME)
#>         ELSE DATE_SUB(LEAD(pp.introduced_at, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at ASC), INTERVAL 1 SECOND)
#> 	END AS end_at
#> FROM products_cleaned AS pr
#> INNER JOIN product_prices AS pp ON pr.product_id = pp.product_id),
#> base_tab AS (
#> SELECT jt.product_id, jt.product_name, jt.sale_timestamp, jt.units_sold,
#> 	pc.previous_price, pc.new_price, pc.introduced_at, pc.end_at
#> FROM join_tab_2025 AS jt
#> LEFT JOIN price_changes AS pc ON jt.product_id = pc.product_id AND (jt.sale_timestamp BETWEEN pc.introduced_at AND pc.end_at)
#> WHERE (EXTRACT(YEAR FROM sale_timestamp) BETWEEN 2024 AND 2025) # AND pc.previous_price IS NOT NULL
#> ORDER BY jt.product_id, jt.sale_timestamp),
#> rank_tab AS (
#> SELECT product_id, introduced_at, end_at, ROW_NUMBER() OVER (PARTITION BY product_id, introduced_at ORDER BY introduced_at DESC) AS ranking
#> FROM base_tab
#> WHERE EXTRACT(YEAR FROM introduced_at) = 2025
#> ORDER BY product_id, introduced_at, ROW_NUMBER() OVER (PARTITION BY product_id, introduced_at ORDER BY introduced_at DESC)),
#> assign_tab AS (
#> SELECT product_id, DATE_SUB(introduced_at, INTERVAL 28 DAY) AS left_bound, DATE_SUB(DATE_ADD(introduced_at, INTERVAL 28 DAY), INTERVAL 1 SECOND) AS right_bound,
#> 	CONCAT(product_id, '_', DATE_SUB(introduced_at, INTERVAL 28 DAY), '_', DATE_SUB(DATE_ADD(introduced_at, INTERVAL 28 DAY), INTERVAL 1 SECOND)) AS category
#> FROM rank_tab
#> WHERE ranking = 1),
#> jtab AS (
#> SELECT t1.product_id, t1.product_name, t1.sale_timestamp, t1.units_sold,
#> 	t1.previous_price, t1.new_price, t1.introduced_at, t1.end_at,
#>     t2.category
#> FROM base_tab AS t1
#> LEFT JOIN assign_tab AS t2 ON t1.product_id = t2.product_id AND (t1.sale_timestamp BETWEEN t2.left_bound AND t2.right_bound)
#> WHERE t2.category IS NOT NULL
#> ORDER BY t1.product_id ASC, t1.sale_timestamp ASC),
#> ba_tab AS (
#> SELECT product_id, product_name, sale_timestamp, units_sold, previous_price, new_price, introduced_at,
#> 	end_at, category,
#>     CASE
#> 		WHEN introduced_at < CAST(SUBSTRING(category, LOCATE('_', category) + 1, 19) AS DATETIME) THEN 'before'
#>         ELSE 'after'
#> 	END AS before_after
#> FROM jtab),
#> sum_tab AS (
#> SELECT product_id, product_name, SUM(units_sold) AS units_sold, introduced_at, previous_price, new_price, category, before_after
#> FROM ba_tab
#> GROUP BY category, before_after, product_id, introduced_at, previous_price, new_price),
#> lagged_tab AS (
#> SELECT product_id, product_name,
#> 	CASE
#> 		WHEN LAG(units_sold, 1) OVER(PARTITION BY category ORDER BY introduced_at ASC) IS NULL THEN 0
#>         ELSE LAG(units_sold, 1) OVER(PARTITION BY category ORDER BY introduced_at ASC)
#> 	END AS units_sold_before,
#>     units_sold AS units_sold_after, introduced_at, previous_price, new_price, category, before_after
#> FROM sum_tab),
#> result_tab AS (
#> SELECT product_id, product_name, units_sold_before, units_sold_after,
#> 	units_sold_after - units_sold_before AS units_change_abs,
#>   ROUND(100 * (units_sold_after - units_sold_before) / units_sold_before, 2) AS units_change_rel,
#>   introduced_at, previous_price, new_price,
#>   new_price - previous_price AS price_change_abs,
#>   ROUND(100 * (new_price - previous_price) / previous_price, 2) AS price_change_rel
#> FROM lagged_tab
#> WHERE before_after = 'after'
#> ORDER BY product_id ASC, introduced_at ASC)
#> SELECT product_id, product_name, units_sold_before, units_sold_after,
#> 	CONCAT('+', FORMAT(units_change_abs, 0)) AS units_change_abs,
#>     CONCAT('+', FORMAT(units_change_rel, 2), '%') AS units_change_rel,
#>     introduced_at,
#>     CONCAT('€', FORMAT(previous_price, 2)) AS previous_price,
#>     CONCAT('€', FORMAT(new_price, 2)) AS new_price,
#>     CASE
#>       WHEN price_change_abs >= 0 THEN CONCAT('+€', FORMAT(price_change_abs, 2))
#>       WHEN price_change_abs < 0 THEN CONCAT('-€', FORMAT(ABS(price_change_abs), 2))
#>     END AS price_change_abs,
#>     CASE
#>       WHEN price_change_rel >= 0 THEN CONCAT('+', FORMAT(price_change_rel, 2), '%')
#>       WHEN price_change_rel < 0 THEN CONCAT('-', FORMAT(ABS(price_change_rel), 2), '%')
#>     END AS price_change_rel
#> FROM result_tab
#> WHERE (units_change_abs >= 0) AND (price_change_abs > 0)
#> LIMIT 15;



#> WITH join_tab_2025 AS (
#> SELECT pr.product_id, pr.product_name, sa.sale_timestamp, si.units_sold
#> FROM sales AS sa
#> INNER JOIN sale_items AS si ON sa.sale_id = si.sale_id
#> LEFT JOIN products_cleaned AS pr ON si.product_id = pr.product_id
#> WHERE EXTRACT(YEAR FROM sa.sale_timestamp) >= 2024),
#> price_changes AS (
#> SELECT pr.product_id,
#> 	LAG(pp.offered_price_eur, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at ASC) AS previous_price,
#> 	pp.offered_price_eur AS new_price, pp.introduced_at,
#>     CASE
#> 		WHEN LEAD(pp.introduced_at, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at ASC) IS NULL THEN CAST('2025-12-31 23:59:59' AS DATETIME)
#>         ELSE DATE_SUB(LEAD(pp.introduced_at, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at ASC), INTERVAL 1 SECOND)
#> 	END AS end_at
#> FROM products_cleaned AS pr
#> INNER JOIN product_prices AS pp ON pr.product_id = pp.product_id),
#> base_tab AS (
#> SELECT jt.product_id, jt.product_name, jt.sale_timestamp, jt.units_sold,
#> 	pc.previous_price, pc.new_price, pc.introduced_at, pc.end_at
#> FROM join_tab_2025 AS jt
#> LEFT JOIN price_changes AS pc ON jt.product_id = pc.product_id AND (jt.sale_timestamp BETWEEN pc.introduced_at AND pc.end_at)
#> WHERE (EXTRACT(YEAR FROM sale_timestamp) BETWEEN 2024 AND 2025) # AND pc.previous_price IS NOT NULL
#> ORDER BY jt.product_id, jt.sale_timestamp),
#> rank_tab AS (
#> SELECT product_id, introduced_at, end_at, ROW_NUMBER() OVER (PARTITION BY product_id, introduced_at ORDER BY introduced_at DESC) AS ranking
#> FROM base_tab
#> WHERE EXTRACT(YEAR FROM introduced_at) = 2025
#> ORDER BY product_id, introduced_at, ROW_NUMBER() OVER (PARTITION BY product_id, introduced_at ORDER BY introduced_at DESC)),
#> assign_tab AS (
#> SELECT product_id, DATE_SUB(introduced_at, INTERVAL 28 DAY) AS left_bound, DATE_SUB(DATE_ADD(introduced_at, INTERVAL 28 DAY), INTERVAL 1 SECOND) AS right_bound,
#> 	CONCAT(product_id, '_', DATE_SUB(introduced_at, INTERVAL 28 DAY), '_', DATE_SUB(DATE_ADD(introduced_at, INTERVAL 28 DAY), INTERVAL 1 SECOND)) AS category
#> FROM rank_tab
#> WHERE ranking = 1),
#> jtab AS (
#> SELECT t1.product_id, t1.product_name, t1.sale_timestamp, t1.units_sold,
#> 	t1.previous_price, t1.new_price, t1.introduced_at, t1.end_at,
#>     t2.category
#> FROM base_tab AS t1
#> LEFT JOIN assign_tab AS t2 ON t1.product_id = t2.product_id AND (t1.sale_timestamp BETWEEN t2.left_bound AND t2.right_bound)
#> WHERE t2.category IS NOT NULL
#> ORDER BY t1.product_id ASC, t1.sale_timestamp ASC),
#> ba_tab AS (
#> SELECT product_id, product_name, sale_timestamp, units_sold, previous_price, new_price, introduced_at,
#> 	end_at, category,
#>     CASE
#> 		WHEN introduced_at < CAST(SUBSTRING(category, LOCATE('_', category) + 1, 19) AS DATETIME) THEN 'before'
#>         ELSE 'after'
#> 	END AS before_after
#> FROM jtab),
#> sum_tab AS (
#> SELECT product_id, product_name, SUM(units_sold) AS units_sold, introduced_at, previous_price, new_price, category, before_after
#> FROM ba_tab
#> GROUP BY category, before_after, product_id, introduced_at, previous_price, new_price),
#> lagged_tab AS (
#> SELECT product_id, product_name,
#> 	CASE
#> 		WHEN LAG(units_sold, 1) OVER(PARTITION BY category ORDER BY introduced_at ASC) IS NULL THEN 0
#>         ELSE LAG(units_sold, 1) OVER(PARTITION BY category ORDER BY introduced_at ASC)
#> 	END AS units_sold_before,
#>     units_sold AS units_sold_after, introduced_at, previous_price, new_price, category, before_after
#> FROM sum_tab),
#> result_tab AS (
#> SELECT product_id, product_name, units_sold_before, units_sold_after,
#> 	units_sold_after - units_sold_before AS units_change_abs,
#>   ROUND(100 * (units_sold_after - units_sold_before) / units_sold_before, 2) AS units_change_rel,
#>   introduced_at, previous_price, new_price,
#>   new_price - previous_price AS price_change_abs,
#>   ROUND(100 * (new_price - previous_price) / previous_price, 2) AS price_change_rel
#> FROM lagged_tab
#> WHERE before_after = 'after'
#> ORDER BY product_id ASC, introduced_at ASC)
#> SELECT product_id, product_name, units_sold_before, units_sold_after,
#> 	CONCAT('+', FORMAT(units_change_abs, 0)) AS units_change_abs,
#>     CONCAT('+', FORMAT(units_change_rel, 2), '%') AS units_change_rel,
#>     introduced_at,
#>     CONCAT('€', FORMAT(previous_price, 2)) AS previous_price,
#>     CONCAT('€', FORMAT(new_price, 2)) AS new_price,
#>     CASE
#>       WHEN price_change_abs >= 0 THEN CONCAT('+€', FORMAT(price_change_abs, 2))
#>       WHEN price_change_abs < 0 THEN CONCAT('-€', FORMAT(ABS(price_change_abs), 2))
#>     END AS price_change_abs,
#>     CASE
#>       WHEN price_change_rel >= 0 THEN CONCAT('+', FORMAT(price_change_rel, 2), '%')
#>       WHEN price_change_rel < 0 THEN CONCAT('-', FORMAT(ABS(price_change_rel), 2), '%')
#>     END AS price_change_rel
#> FROM result_tab
#> WHERE units_change_abs >= 8 AND price_change_abs < 0;



#> WITH base_tab AS (
#> SELECT pr.product_id, pr.product_name, pr.brand, pr.category,
#> 	LAG(pp.offered_price_eur, 2) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS price_lag2,
#>     LAG(pp.offered_price_eur, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS price_lag1,
#>     pp.offered_price_eur AS price_lag0,
#> 	LAG(pp.introduced_at, 2) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS intro_lag2,
#>     LAG(pp.introduced_at, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS intro_lag1,
#>     pp.introduced_at AS intro_lag0,
#>     pr.available_from,
#>     CASE
#> 		WHEN pr.discontinued_at IS NULL THEN CAST('2025-12-31 23:59:59' AS DATETIME)
#>         ELSE pr.discontinued_at
#> 	END AS discontinued_at
#> FROM products_cleaned AS pr
#> INNER JOIN product_prices AS pp ON pr.product_id = pp.product_id),
#> rank_tab AS (
#> SELECT product_id, product_name, brand, category, price_lag2, price_lag1, price_lag0,
#> 	intro_lag2, intro_lag1, intro_lag0, available_from, discontinued_at,
#>     ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY intro_lag0 DESC) AS ranking
#> FROM base_tab),
#> timediff_tab AS (
#> SELECT product_id, product_name, brand, category, price_lag2, price_lag1, price_lag0,
#> 	intro_lag2, intro_lag1, intro_lag0, available_from, discontinued_at,
#>     CASE
#> 		WHEN EXTRACT(YEAR FROM intro_lag1) = 2025 AND EXTRACT(YEAR FROM intro_lag2) = 2025 THEN TIMESTAMPDIFF(SECOND, intro_lag2, intro_lag1) / 86400
#>         WHEN EXTRACT(YEAR FROM intro_lag1) = 2025 AND EXTRACT(YEAR FROM intro_lag2) < 2025 THEN TIMESTAMPDIFF(SECOND, CAST('2025-01-01 00:00:00' AS DATETIME), intro_lag1) / 86400
#>         ELSE 0
#> 	END AS timediff_21,
#>     CASE
#> 		WHEN EXTRACT(YEAR FROM intro_lag0) = 2025 AND EXTRACT(YEAR FROM intro_lag1) = 2025 THEN TIMESTAMPDIFF(SECOND, intro_lag1, intro_lag0) / 86400
#>         WHEN EXTRACT(YEAR FROM intro_lag0) = 2025 AND EXTRACT(YEAR FROM intro_lag1) < 2025 THEN TIMESTAMPDIFF(SECOND, CAST('2025-01-01 00:00:00' AS DATETIME), intro_lag0) / 86400
#>         ELSE 0
#> 	END AS timediff_10,
#>     CASE
#> 		WHEN EXTRACT(YEAR FROM discontinued_at) = 2025 AND EXTRACT(YEAR FROM intro_lag0) = 2025 THEN TIMESTAMPDIFF(SECOND, intro_lag0, discontinued_at) / 86400
#>         WHEN EXTRACT(YEAR FROM discontinued_at) = 2025 AND EXTRACT(YEAR FROM intro_lag0) < 2025 THEN TIMESTAMPDIFF(SECOND, CAST('2025-01-01 00:00:00' AS DATETIME), discontinued_at) / 86400
#>         ELSE 0
#> 	END AS timediff_0e
#> FROM rank_tab
#> WHERE ranking = 1 AND EXTRACT(YEAR FROM discontinued_at) = 2025),
#> avg_price_tab AS (
#> SELECT product_id, product_name, brand, category, (price_lag2 * timediff_21 + price_lag1 * timediff_10 + price_lag0 * timediff_0e) / (timediff_21 + timediff_10 + timediff_0e) AS average_price
#> FROM timediff_tab),
#> ord_tab AS (
#> SELECT product_id, product_name, brand, category, average_price
#> FROM avg_price_tab
#> ORDER BY average_price DESC)
#> SELECT brand, CONCAT('€', FORMAT(ROUND(AVG(average_price), 2), 2)) AS avg_brand_price
#> FROM ord_tab
#> GROUP BY brand
#> ORDER BY AVG(average_price) DESC
#> LIMIT 10;

#> WITH base_tab AS (
#> SELECT pr.product_id, pr.product_name, pr.brand, pr.category,
#> 	LAG(pp.offered_price_eur, 2) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS price_lag2,
#>     LAG(pp.offered_price_eur, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS price_lag1,
#>     pp.offered_price_eur AS price_lag0,
#> 	LAG(pp.introduced_at, 2) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS intro_lag2,
#>     LAG(pp.introduced_at, 1) OVER (PARTITION BY pr.product_id ORDER BY pp.introduced_at) AS intro_lag1,
#>     pp.introduced_at AS intro_lag0,
#>     pr.available_from,
#>     CASE
#> 		WHEN pr.discontinued_at IS NULL THEN CAST('2025-12-31 23:59:59' AS DATETIME)
#>         ELSE pr.discontinued_at
#> 	END AS discontinued_at
#> FROM products_cleaned AS pr
#> INNER JOIN product_prices AS pp ON pr.product_id = pp.product_id),
#> rank_tab AS (
#> SELECT product_id, product_name, brand, category, price_lag2, price_lag1, price_lag0,
#> 	intro_lag2, intro_lag1, intro_lag0, available_from, discontinued_at,
#>     ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY intro_lag0 DESC) AS ranking
#> FROM base_tab),
#> timediff_tab AS (
#> SELECT product_id, product_name, brand, category, price_lag2, price_lag1, price_lag0,
#> 	intro_lag2, intro_lag1, intro_lag0, available_from, discontinued_at,
#>     CASE
#> 		WHEN EXTRACT(YEAR FROM intro_lag1) = 2025 AND EXTRACT(YEAR FROM intro_lag2) = 2025 THEN TIMESTAMPDIFF(SECOND, intro_lag2, intro_lag1) / 86400
#>         WHEN EXTRACT(YEAR FROM intro_lag1) = 2025 AND EXTRACT(YEAR FROM intro_lag2) < 2025 THEN TIMESTAMPDIFF(SECOND, CAST('2025-01-01 00:00:00' AS DATETIME), intro_lag1) / 86400
#>         ELSE 0
#> 	END AS timediff_21,
#>     CASE
#> 		WHEN EXTRACT(YEAR FROM intro_lag0) = 2025 AND EXTRACT(YEAR FROM intro_lag1) = 2025 THEN TIMESTAMPDIFF(SECOND, intro_lag1, intro_lag0) / 86400
#>         WHEN EXTRACT(YEAR FROM intro_lag0) = 2025 AND EXTRACT(YEAR FROM intro_lag1) < 2025 THEN TIMESTAMPDIFF(SECOND, CAST('2025-01-01 00:00:00' AS DATETIME), intro_lag0) / 86400
#>         ELSE 0
#> 	END AS timediff_10,
#>     CASE
#> 		WHEN EXTRACT(YEAR FROM discontinued_at) = 2025 AND EXTRACT(YEAR FROM intro_lag0) = 2025 THEN TIMESTAMPDIFF(SECOND, intro_lag0, discontinued_at) / 86400
#>         WHEN EXTRACT(YEAR FROM discontinued_at) = 2025 AND EXTRACT(YEAR FROM intro_lag0) < 2025 THEN TIMESTAMPDIFF(SECOND, CAST('2025-01-01 00:00:00' AS DATETIME), discontinued_at) / 86400
#>         ELSE 0
#> 	END AS timediff_0e
#> FROM rank_tab
#> WHERE ranking = 1 AND EXTRACT(YEAR FROM discontinued_at) = 2025),
#> avg_price_tab AS (
#> SELECT product_id, product_name, brand, category, (price_lag2 * timediff_21 + price_lag1 * timediff_10 + price_lag0 * timediff_0e) / (timediff_21 + timediff_10 + timediff_0e) AS average_price
#> FROM timediff_tab),
#> ord_tab AS (
#> SELECT product_id, product_name, brand, category, average_price
#> FROM avg_price_tab
#> ORDER BY average_price DESC)
#> SELECT category, CONCAT('€', FORMAT(ROUND(AVG(average_price), 2), 2)) AS avg_brand_price
#> FROM ord_tab
#> GROUP BY category
#> ORDER BY AVG(average_price) DESC;
