/*
===========================================================
Project: Google Merchandise Store Analytics
File: 12_Revenue_By_Traffic_Source.sql
Author: Varshika

Business Question:
Which traffic sources generate the highest revenue?

Business Objective:
Identify the most valuable traffic sources for
marketing budget allocation.

Expected Outcome:
- Revenue by traffic source
- Purchases by traffic source
===========================================================
*/

SELECT

    COALESCE(traffic_source.source, '(Direct / Unknown)') AS traffic_source,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    traffic_source

ORDER BY
    total_revenue DESC;


/*
===========================================================
Result:

Row	traffic_source			total_purchases	total_revenue
1	google				1620		104831.0
2	<Other>				1290		81099.0
3	(direct)			1251		79650.0
4	(data deleted)			830		50064.0
5	shop.googlemerchandisestore.com	701		46521.0
===========================================================
*/