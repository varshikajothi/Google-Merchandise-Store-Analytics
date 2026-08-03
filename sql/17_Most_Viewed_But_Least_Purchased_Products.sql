/*
===========================================================
Project: Google Merchandise Store Analytics
File: 17_Most_Viewed_But_Least_Purchased_Products.sql
Author: Varshika

Business Question:
Which products are viewed the most but purchased the least?

Business Objective:
Identify products with high customer interest
but low purchase conversion.

Expected Outcome:
- Product Name
- Total Views
- Total Purchases
- View-to-Purchase Ratio
===========================================================
*/


WITH product_views AS (

SELECT

    items.item_name,

    COUNT(*) AS total_views

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'view_item'

GROUP BY
    items.item_name

),

product_purchases AS (

SELECT

    items.item_name,

    COUNT(*) AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'purchase'

GROUP BY
    items.item_name

)

SELECT

    v.item_name,

    v.total_views,

    COALESCE(p.total_purchases, 0) AS total_purchases,

    ROUND(
        SAFE_DIVIDE(v.total_views, COALESCE(p.total_purchases, 0)),
        2
    ) AS view_purchase_ratio

FROM
    product_views v

LEFT JOIN
    product_purchases p
ON
    v.item_name = p.item_name

ORDER BY
    view_purchase_ratio DESC,
    total_views DESC

LIMIT 10;


/*
===========================================================
Result:

Row	item_name				total_views	total_purchases	view_purchase_ratio
1	Candy Cane Android Cardboard Sculpture	8101		1		8101.0
2	Google Women's Eco Tee Black		5177		1		5177.0
3	YouTube Women's Favorite Tee White	29872		6		4978.67
4	Google Bottle Cleaner			11377		4		2844.25
5	Android Pocket Onesie White		2543		1		2543.0
6	Android Iconic Bottle Black		2217		1		2217.0
7	Google Stylus Pen w/ LED Light		2038		1		2038.0
8	Android Small Trace Journal Black	30471		15		2031.4
9	Android Pocket Toddler Tee White	1798		1		1798.0
10	Google Tee Green			31578		18		1754.33
===========================================================
*/