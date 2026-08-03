/*
===========================================================
Project: Google Merchandise Store Analytics
File: 20_New_vs_Returning_Users.sql
Author: Varshika

Business Question:
What percentage of users are
new vs returning users?

Business Objective:
Measure customer retention by
comparing new and returning users.

Expected Outcome:
- New Users
- Returning Users
- Percentage of each
===========================================================
*/


WITH user_status AS (

SELECT

    user_pseudo_id,

    MAX(
        CASE
            WHEN event_name = 'first_visit' THEN 1
            ELSE 0
        END
    ) AS is_new

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    user_pseudo_id

)

SELECT

    COUNTIF(is_new = 1) AS new_users,

    COUNTIF(is_new = 0) AS returning_users,

    ROUND(
        COUNTIF(is_new = 1) * 100.0 /
        COUNT(*),
        2
    ) AS new_user_percentage,

    ROUND(
        COUNTIF(is_new = 0) * 100.0 /
        COUNT(*),
        2
    ) AS returning_user_percentage

FROM
    user_status;


/*
===========================================================
Result:

Row	new_users	returning_users	new_user_percentage	returning_user_percentage
1	257314		12840		95.25			4.75
===========================================================
*/