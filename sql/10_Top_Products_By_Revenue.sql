/*
===========================================================
Project: Google Merchandise Store Analytics
File: 10_Top_Products_By_Revenue.sql
Author: Varshika

Business Question:
Which products generate the highest revenue?

Business Objective:
Identify the products contributing the most revenue
to support inventory planning and marketing.

Expected Outcome:
- Rank products by revenue.
===========================================================
*/


SELECT

    item.item_name,

    ROUND(
        SUM(item.item_revenue),
        2
    ) AS total_revenue,

    SUM(item.quantity) AS total_quantity_sold

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,

    UNNEST(items) AS item

WHERE
    event_name='purchase'

GROUP BY
    item.item_name

ORDER BY
    total_revenue DESC

LIMIT 10;


/*
===========================================================
Result:

Row	item_name				total_revenue	total_quantity_sold
1	Google Zip Hoodie F/C			13788.0		273
2	Google Crewneck Sweatshirt Navy		10714.0		236
3	Google Men's Tech Fleece Grey		9965.0		134
4	Google Badge Heavyweight Pullover Black	9712.0		201
5	Super G Unisex Joggers			9529.0		308
6	Google Crewneck Sweatshirt Green	8382.0		184
7	Google Sherpa Zip Hoodie Charcoal	6397.0		115
8	Google Men's Puff Jacket Black		6187.0		64
9	Google Men's Tech Fleece Vest Charcoal	5549.0		84
10	Google Women's Puff Jacket Black	5313.0		57
===========================================================
*/