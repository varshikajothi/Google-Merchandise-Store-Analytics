/*
===========================================================
Project: Google Merchandise Store Analytics
File: 07_Revenue_By_Country.sql
Author: Varshika

Business Question:
Which countries generate the highest purchase revenue?

Business Objective:
Identify the top revenue-generating countries to support
marketing, sales, and expansion decisions.

Expected Outcome:
- Calculate total purchase revenue by country.
- Rank countries by revenue.
===========================================================
*/


SELECT
    geo.country,
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS total_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase'
GROUP BY
    geo.country
ORDER BY
    total_revenue DESC
LIMIT 10;


/*
===========================================================
Result:

Row	country		total_revenue
1	United States	160573.0
2	India		34986.0
3	Canada		32799.0
4	United Kingdom	11458.0
5	Spain		7681.0
6	France		6650.0
7	China		6623.0
8	Japan		5752.0
9	Turkey		5345.0
10	Germany		5288.0
===========================================================
*/