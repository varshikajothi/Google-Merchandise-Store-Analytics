/*
===========================================================
Project: Google Merchandise Store Analytics
File: 09_Device_Performance.sql
Author: Varshika

Business Question:
Which device category generates the most users,
purchases and revenue?

Business Objective:
Compare customer behaviour across device categories
to identify where users engage and purchase the most.

Expected Outcome:
- Users by device
- Purchases by device
- Revenue by device
===========================================================
*/


SELECT

    device.category,

    COUNT(DISTINCT user_pseudo_id) AS total_users,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(
            CASE
                WHEN event_name='purchase'
                THEN ecommerce.purchase_revenue
                ELSE 0
            END
        ),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    device.category

ORDER BY
    total_revenue DESC;


/*
===========================================================
Result:

Row	category	total_users	total_purchases	total_revenue
1	desktop		158917		3226		208815.0
2	mobile		109195		2355		146768.0
3	tablet		6250		111		6582.0
===========================================================
*/