/*
===========================================================
Project: Google Merchandise Store Analytics
File: 16_Top_Landing_Pages.sql
Author: Varshika

Business Question:
Which landing pages attract the most visitors?

Business Objective:
Identify the highest-traffic landing pages
to improve user engagement and conversions.

Expected Outcome:
- Landing pages
- Total page views
===========================================================
*/

SELECT

    (
        SELECT ep.value.string_value
        FROM UNNEST(event_params) ep
        WHERE ep.key = 'page_location'
    ) AS landing_page,

    COUNT(*) AS total_page_views

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'page_view'

GROUP BY
    landing_page

ORDER BY
    total_page_views DESC

LIMIT 10;


/*
===========================================================
Result:

Row	landing_page					total_page_views
1	https://shop.googlemerchandisestore.com/	183074
2	/Google+Redesign/Apparel			81681
3	/basket.html					78876
4	/store.html					73568
5	https://googlemerchandisestore.com/		61893
6	/Google+Redesign/Apparel/Mens			46387
7	https://www.googlemerchandisestore.com/		42573
8	/signin.html					40887
9	/Google+Redesign/Shop+by+Brand/YouTube		40360
10	/Google+Redesign/Clearance			38334
===========================================================
*/