/*
===========================================================
Project: Google Merchandise Store Analytics
File: 19_Product_Conversion_Rate.sql
Author: Varshika

Business Question:
Which products have the highest conversion rate?

Business Objective:
Identify products that convert
product views into purchases
most effectively.

Expected Outcome:
- Product Name
- Product Views
- Purchases
- Conversion Rate (%)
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
        SAFE_DIVIDE(
            COALESCE(p.total_purchases, 0),
            v.total_views
        ) * 100,
        2
    ) AS conversion_rate

FROM
    product_views v

LEFT JOIN
    product_purchases p
ON
    v.item_name = p.item_name

WHERE
    v.total_views >= 100

ORDER BY
    conversion_rate DESC,
    total_purchases DESC

LIMIT 10;


/*
===========================================================
Result:

Row	item_name				total_views	total_purchases	conversion_rate
1	Google Emoji Magnet Set			159		38		23.9
2	Google Keychain				340		71		20.88
3	Google SF Campus Tote			208		37		17.79
4	Google Lapel Pin			276		41		14.86
5	Google Blue YoYo			155		23		14.84
6	Google Kirkland Campus Unisex Tee	151		22		14.57
7	Google Austin Campus Mug		625		81		12.96
8	Google PNW Campus Mug			468		59		12.61
9	Google Seattle Campus Mug		522		64		12.26
10	Google LA Campus Tote			123		15		12.2
===========================================================
*/