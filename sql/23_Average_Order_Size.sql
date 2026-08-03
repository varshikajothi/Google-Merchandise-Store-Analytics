/*
===========================================================
Project: Google Merchandise Store Analytics
File: 23_Average_Order_Size.sql
Author: Varshika

Business Question:
How many products does a customer purchase on average
in a single order?

Business Objective:
Measure the average basket size to understand
customer purchasing behavior.

Expected Outcome:
- Total Orders
- Total Items Sold
- Average Items per Order
===========================================================
*/


WITH orders AS (

SELECT

    ecommerce.transaction_id,

    SUM(items.quantity) AS items_per_order

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'purchase'
    AND ecommerce.transaction_id IS NOT NULL

GROUP BY
    ecommerce.transaction_id

)

SELECT

    COUNT(*) AS total_orders,

    SUM(items_per_order) AS total_items_sold,

    ROUND(AVG(items_per_order), 2) AS average_items_per_order

FROM
    orders;


/*
===========================================================
Result:

Row	total_orders	total_items_sold	average_items_per_order
1	4452		22644			5.09	
===========================================================
*/