/*
===========================================================
Project: Google Merchandise Store Analytics
File: 22_Top_Customers_By_Revenue.sql
Author: Varshika

Business Question:
Who are the highest-value customers based on total purchase revenue?

Business Objective:
Identify high-value customers for loyalty programs,
personalized marketing, and customer retention.

Expected Outcome:
- Customer ID
- Total Revenue
- Total Purchases
===========================================================
*/


SELECT

    user_pseudo_id,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue,

    COUNT(*) AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'

GROUP BY
    user_pseudo_id

ORDER BY
    total_revenue DESC

LIMIT 10;


/*
===========================================================
Result:

Row	user_pseudo_id		total_revenue	total_purchases
1	81036435.1157569602	1530.0		1
2	15046526.4562004600	1424.0		3
3	8083450.3844124226	1404.0		11
4	60695124.4742262801	1260.0		5
5	7134559299.4601048201	1200.0		1
6	12306432.7939489449	1170.0		1
7	5645225.6917653454	1121.0		5
8	78221431.2724111930	1049.0		2
9	51248671.8133898155	998.0		1
10	12291446.3815334458	976.0		7
===========================================================
*/