/*
===========================================================
Project: Google Merchandise Store Analytics
File: 03_Purchase_Analysis.sql
Author: Varshika

Business Question:
How many purchases were completed?

Business Objective:
Calculate the total number of purchase events to measure
completed customer transactions.

Expected Outcome:
- Count all purchase events.
- Establish the total purchases KPI.

===========================================================
*/


SELECT
    COUNT(*) AS total_purchases
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase';


/*
===========================================================
Result:

Row	total_purchases
1	5692

===========================================================
*/