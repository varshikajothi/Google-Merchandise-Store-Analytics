/*
===========================================================
Project: Google Merchandise Store Analytics
File: 13_Revenue_By_Traffic_Medium.sql
Author: Varshika

Business Question:
Which traffic mediums generate the highest revenue?

Business Objective:
Identify the marketing channels that produce
the highest purchases and revenue.

Expected Outcome:
- Purchases by medium
- Revenue by medium
===========================================================
*/


SELECT

    COALESCE(traffic_source.medium, '(Direct / Unknown)') AS traffic_medium,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    traffic_medium

ORDER BY
    total_revenue DESC;


/*
===========================================================
Result:

Row	traffic_medium	total_purchases	total_revenue
1	organic		1572		104007.0
2	referral	1258		83521.0
3	(none)		1251		79650.0
4	(data deleted)	839		50461.0
5	<Other>		606		35470.0
6	cpc		166		9056.0
===========================================================
*/