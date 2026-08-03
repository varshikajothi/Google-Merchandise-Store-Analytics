/*
===========================================================
Project: Google Merchandise Store Analytics
File: 18_Shopping_Funnel_Analysis.sql
Author: Varshika

Business Question:
How many users drop off at each stage
of the shopping funnel?

Business Objective:
Measure customer progression through
the purchase funnel and identify
major drop-off points.

Expected Outcome:
- Product Views
- Add to Cart
- Checkout
- Purchases
===========================================================
*/


SELECT

COUNT(DISTINCT CASE
WHEN event_name = 'view_item'
THEN user_pseudo_id
END) AS viewed_products,

COUNT(DISTINCT CASE
WHEN event_name = 'add_to_cart'
THEN user_pseudo_id
END) AS added_to_cart,

COUNT(DISTINCT CASE
WHEN event_name = 'begin_checkout'
THEN user_pseudo_id
END) AS began_checkout,

COUNT(DISTINCT CASE
WHEN event_name = 'purchase'
THEN user_pseudo_id
END) AS purchased

FROM
`bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;


/*
===========================================================
Result:

Row	viewed_products	added_to_cart	began_checkout	purchased
1	61252		12545		9715		4419	
===========================================================
*/