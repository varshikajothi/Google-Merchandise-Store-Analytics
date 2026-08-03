/*
===========================================================
Project: Google Merchandise Store Analytics
File: 06_Users_By_Country.sql
Author: Varshika

Business Question:
Which countries have the highest number of unique users?

Business Objective:
Identify the countries generating the most website visitors.

Expected Outcome:
- Count unique users by country.
- Rank countries by visitor count.
===========================================================
*/


SELECT
    geo.country,
    COUNT(DISTINCT user_pseudo_id) AS total_users
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY
    geo.country
ORDER BY
    total_users DESC
LIMIT 10;


/*
===========================================================
Result:

Row	country		total_users
1	United States	118493
2	India		25367
3	Canada		20268
4	United Kingdom	8527
5	France		5381
6	Spain		5044
7	Germany		4866
8	China		4620
9	Taiwan		4568
10	Italy		3750
===========================================================
*/