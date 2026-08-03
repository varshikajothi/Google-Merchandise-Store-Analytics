/*
===========================================================
Project: Google Merchandise Store Analytics
File: 11_Product_Category_Revenue.sql
Author: Varshika

Business Question:
Which product categories generate the highest revenue?

Business Objective:
Identify the highest revenue-generating product
categories to support marketing and inventory planning.

Expected Outcome:
- Revenue by category
- Quantity sold by category
===========================================================
*/


SELECT

    item.item_category,

    ROUND(
        SUM(item.item_revenue),
        2
    ) AS total_revenue,

    SUM(item.quantity) AS total_quantity_sold

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,

    UNNEST(items) AS item

WHERE
    event_name = 'purchase'

GROUP BY
    item.item_category

ORDER BY
    total_revenue DESC;


/*
===========================================================
Result:

Row	item_category		total_revenue	total_quantity_sold
1	Apparel			171727.0	5447
2	New			25813.0		2132
3	Bags			23860.0		1053
4	Campus Collection	20061.0		2184
5	Accessories		17815.0		2006
6	Uncategorized Items	17394.0		810
7	Shop by Brand		16960.0		1198
8	Drinkware		15807.0		1104
9	Lifestyle		13423.0		816
10	Clearance		11476.0		906
11	Office			9078.0		2075
12				7319.0		594
13	Google			3115.0		683
14	Gift Cards		2475.0		58
15	Small Goods		1737.0		197
16	Stationery		1532.0		712
17	Writing Instruments	870.0		417
18	Notebooks & Journals	695.0		111
19	Electronics Accessories	579.0		57
20	Fun			270.0		158
21	Black Lives Matter	104.0		2
22	(not set)		null		null	
===========================================================
*/