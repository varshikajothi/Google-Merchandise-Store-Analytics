/*
===========================================================
Project: Google Merchandise Store Analytics
File: 14_Revenue_By_Day_of_Week.sql
Author: Varshika

Business Question:
Which day of the week generates the highest revenue?

Business Objective:
Identify the best-performing shopping days
to optimize promotions and operations.

Expected Outcome:
- Revenue by weekday
- Purchases by weekday
===========================================================
*/


SELECT

    FORMAT_DATE(
        '%A',
        PARSE_DATE('%Y%m%d', event_date)
    ) AS day_of_week,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    day_of_week

ORDER BY
    total_revenue DESC;


/*
===========================================================
Result:

Row	day_of_week	total_purchases	total_revenue
1	Wednesday	982		63937.0
2	Tuesday		991		61970.0
3	Monday		874		61870.0
4	Friday		981		59281.0
5	Thursday	829		49691.0
6	Saturday	604		38412.0
7	Sunday		431		27004.0
===========================================================
*/