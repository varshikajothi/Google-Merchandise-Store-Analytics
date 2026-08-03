/*
===========================================================
Project: Google Merchandise Store Analytics
File: 02_User_Analysis.sql
Author: Varshika

Business Question:
How many unique users visited the Google Merchandise Store?

Business Objective:
Determine the size of the customer base by calculating the number
of unique visitors.

Expected Outcome:
- Count unique visitors.
- Avoid counting multiple events from the same user.
- Establish a baseline KPI for future analysis.

===========================================================
*/


SELECT
    COUNT(DISTINCT user_pseudo_id) AS total_users
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;


/*
===========================================================
Result:

Row	total_users
1	270154
===========================================================
*/