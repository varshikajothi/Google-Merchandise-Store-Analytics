/*
===========================================================
Project: Google Merchandise Store Analytics
File: 15_Revenue_By_Month.sql
Author: Varshika

Business Question:
Which month generates the highest revenue?

Business Objective:
Identify seasonal sales trends to optimize
marketing campaigns and inventory planning.

Expected Outcome:
- Revenue by month
- Purchases by month
===========================================================
*/


SELECT

    FORMAT_DATE(
        '%B',
        PARSE_DATE('%Y%m%d', event_date)
    ) AS month,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue,

    COUNTIF(event_name = 'purchase') AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    month

ORDER BY
    total_revenue DESC;


/*
===========================================================
Result:

Row	month		total_revenue	total_purchases
1	December	160555.0	2434
2	November	144260.0	2054
3	January		57350.0		1204
===========================================================
*/