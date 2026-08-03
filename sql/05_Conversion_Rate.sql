/*
===========================================================
Project: Google Merchandise Store Analytics
File: 05_Conversion_Rate.sql
Author: Varshika

Business Question:
What is the website conversion rate?

Business Objective:
Measure the percentage of unique users who completed
a purchase.

Expected Outcome:
- Calculate the website conversion rate.
- Establish a core e-commerce KPI.
===========================================================
*/

WITH kpis AS (
    SELECT
        COUNT(DISTINCT user_pseudo_id) AS total_users,
        COUNTIF(event_name = 'purchase') AS total_purchases
    FROM
        `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
)

SELECT
    total_users,
    total_purchases,
    ROUND((total_purchases * 100.0) / total_users, 2) AS conversion_rate_percent
FROM
    kpis;


/*
===========================================================
Result:

Row	total_users	total_purchases	conversion_rate_percent
1	270154		5692		2.11
===========================================================
*/