/*
===========================================================
Project: Google Merchandise Store Analytics
File: 21_Average_Revenue_Per_User.sql
Author: Varshika

Business Question:
What is the Average Revenue Per User (ARPU)?

Business Objective:
Measure the average revenue generated
per purchasing user.

Expected Outcome:
- Total Revenue
- Purchasing Users
- Average Revenue Per User (ARPU)
===========================================================
*/


WITH purchase_summary AS (

SELECT

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue,

    COUNT(DISTINCT user_pseudo_id) AS purchasing_users

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'

)

SELECT

    total_revenue,

    purchasing_users,

    ROUND(
        SAFE_DIVIDE(
            total_revenue,
            purchasing_users
        ),
        2
    ) AS average_revenue_per_user

FROM
    purchase_summary;


/*
===========================================================
Result:

Row	total_revenue	purchasing_users	average_revenue_per_user
1	362165.0	4419			81.96
===========================================================
*/