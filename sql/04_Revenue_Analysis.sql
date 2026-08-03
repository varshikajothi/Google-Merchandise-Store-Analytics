/*
===========================================================
Project: Google Merchandise Store Analytics
File: 04_Revenue_Analysis.sql
Author: Varshika

Business Question:
What is the total purchase revenue generated?

Business Objective:
Calculate the total revenue generated from completed purchases.

Expected Outcome:
- Sum purchase revenue.
- Establish the Total Revenue KPI.
===========================================================
*/


SELECT
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS total_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase';


/*
===========================================================
Result:

Row	total_revenue
1	362165.0
===========================================================
*/