/*
===========================================================
Google Merchandise Store Analytics

This script contains all business analyses
performed on the Google Merchandise Store GA4 dataset.

Dataset:
bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*

Dataset Scope: 
This analysis is based on the Google Merchandise Store GA4 sample 
dataset, which contains data from November 1, 2020 to January 31, 
2021. Therefore, all monthly insights are limited to this three-month 
period and should not be interpreted as annual trends.

Total Business Questions: 23
===========================================================
*/

------------------------------------------------------------
-- Analysis 01 : Event Analysis
------------------------------------------------------------

SELECT
    event_name,
    COUNT(*) AS total_events
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY
    event_name
ORDER BY
    total_events DESC;

------------------------------------------------------------
-- Analysis 02 : User Analysis
------------------------------------------------------------

SELECT
    COUNT(DISTINCT user_pseudo_id) AS total_users
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`;

------------------------------------------------------------
-- Analysis 03 : Purchase Analysis
------------------------------------------------------------

SELECT
    COUNT(*) AS total_purchases
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase';

------------------------------------------------------------
-- Analysis 04 : Revenue Analysis
------------------------------------------------------------

SELECT
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS total_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase';

------------------------------------------------------------
-- Analysis 05 : Conversion Rate
------------------------------------------------------------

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

------------------------------------------------------------
-- Analysis 06 : Users By Country
------------------------------------------------------------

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

------------------------------------------------------------
-- Analysis 07 : Revenue By Country
------------------------------------------------------------

SELECT
    geo.country,
    ROUND(SUM(ecommerce.purchase_revenue), 2) AS total_revenue
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE
    event_name = 'purchase'
GROUP BY
    geo.country
ORDER BY
    total_revenue DESC
LIMIT 10;

------------------------------------------------------------
-- Analysis 08 : Conversion Rate By Country
------------------------------------------------------------

SELECT
    geo.country,

    COUNT(DISTINCT user_pseudo_id) AS total_users,

    COUNTIF(event_name='purchase') AS total_purchases,

    ROUND(
        SAFE_DIVIDE(
            COUNTIF(event_name='purchase') * 100,
            COUNT(DISTINCT user_pseudo_id)
        ),
        2
    ) AS conversion_rate

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    geo.country

HAVING
    total_users >= 1000

ORDER BY
    conversion_rate DESC;

------------------------------------------------------------
-- Analysis 09 : Device Performance
------------------------------------------------------------

SELECT

    device.category,

    COUNT(DISTINCT user_pseudo_id) AS total_users,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(
            CASE
                WHEN event_name='purchase'
                THEN ecommerce.purchase_revenue
                ELSE 0
            END
        ),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    device.category

ORDER BY
    total_revenue DESC;

------------------------------------------------------------
-- Analysis 10 : Top Products By Revenue
------------------------------------------------------------

SELECT

    item.item_name,

    ROUND(
        SUM(item.item_revenue),
        2
    ) AS total_revenue,

    SUM(item.quantity) AS total_quantity_sold

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,

    UNNEST(items) AS item

WHERE
    event_name='purchase'

GROUP BY
    item.item_name

ORDER BY
    total_revenue DESC

LIMIT 10;

------------------------------------------------------------
-- Analysis 11 : Product Category Revenue
------------------------------------------------------------

SELECT

    item.item_category,

    ROUND(
        SUM(item.item_revenue),
        2
    ) AS total_revenue,

    SUM(item.quantity) AS total_quantity_sold

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,

    UNNEST(items) AS item

WHERE
    event_name = 'purchase'

GROUP BY
    item.item_category

ORDER BY
    total_revenue DESC;

------------------------------------------------------------
-- Analysis 12 : Revenue By Traffic Source
------------------------------------------------------------

SELECT

    COALESCE(traffic_source.source, '(Direct / Unknown)') AS traffic_source,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    traffic_source

ORDER BY
    total_revenue DESC;

------------------------------------------------------------
-- Analysis 13 : Revenue By Traffic Medium
------------------------------------------------------------

SELECT

    COALESCE(traffic_source.medium, '(Direct / Unknown)') AS traffic_medium,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    traffic_medium

ORDER BY
    total_revenue DESC;

------------------------------------------------------------
-- Analysis 14 : Revenue By Day of Week
------------------------------------------------------------

SELECT

    FORMAT_DATE(
        '%A',
        PARSE_DATE('%Y%m%d', event_date)
    ) AS day_of_week,

    COUNTIF(event_name = 'purchase') AS total_purchases,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    day_of_week

ORDER BY
    total_revenue DESC;

------------------------------------------------------------
-- Analysis 15 : Revenue By Month
------------------------------------------------------------

SELECT

    FORMAT_DATE(
        '%B',
        PARSE_DATE('%Y%m%d', event_date)
    ) AS month,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue,

    COUNTIF(event_name = 'purchase') AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

GROUP BY
    month

ORDER BY
    total_revenue DESC;

------------------------------------------------------------
-- Analysis 16 : Top Landing Pages
------------------------------------------------------------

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

------------------------------------------------------------
-- Analysis 17 : Most Viewed But Least Purchased products
------------------------------------------------------------

WITH product_views AS (

SELECT

    items.item_name,

    COUNT(*) AS total_views

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'view_item'

GROUP BY
    items.item_name

),

product_purchases AS (

SELECT

    items.item_name,

    COUNT(*) AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'purchase'

GROUP BY
    items.item_name

)

SELECT

    v.item_name,

    v.total_views,

    COALESCE(p.total_purchases, 0) AS total_purchases,

    ROUND(
        SAFE_DIVIDE(v.total_views, COALESCE(p.total_purchases, 0)),
        2
    ) AS view_purchase_ratio

FROM
    product_views v

LEFT JOIN
    product_purchases p
ON
    v.item_name = p.item_name

ORDER BY
    view_purchase_ratio DESC,
    total_views DESC

LIMIT 10;

------------------------------------------------------------
-- Analysis 18 : Shopping Funnel Analysis
------------------------------------------------------------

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

------------------------------------------------------------
-- Analysis 19 : Product Conversion Rate
------------------------------------------------------------

WITH product_views AS (

SELECT

    items.item_name,

    COUNT(*) AS total_views

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'view_item'

GROUP BY
    items.item_name

),

product_purchases AS (

SELECT

    items.item_name,

    COUNT(*) AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`,
    UNNEST(items) AS items

WHERE
    event_name = 'purchase'

GROUP BY
    items.item_name

)

SELECT

    v.item_name,

    v.total_views,

    COALESCE(p.total_purchases, 0) AS total_purchases,

    ROUND(
        SAFE_DIVIDE(
            COALESCE(p.total_purchases, 0),
            v.total_views
        ) * 100,
        2
    ) AS conversion_rate

FROM
    product_views v

LEFT JOIN
    product_purchases p
ON
    v.item_name = p.item_name

WHERE
    v.total_views >= 100

ORDER BY
    conversion_rate DESC,
    total_purchases DESC

LIMIT 10;

------------------------------------------------------------
-- Analysis 20 : New vs. Returning Users
------------------------------------------------------------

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

------------------------------------------------------------
-- Analysis 21 : Average Revenue Per User
------------------------------------------------------------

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

------------------------------------------------------------
-- Analysis 22 : Top Customers By Revenue
------------------------------------------------------------

SELECT

    user_pseudo_id,

    ROUND(
        SUM(ecommerce.purchase_revenue),
        2
    ) AS total_revenue,

    COUNT(*) AS total_purchases

FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`

WHERE
    event_name = 'purchase'

GROUP BY
    user_pseudo_id

ORDER BY
    total_revenue DESC

LIMIT 10;

------------------------------------------------------------
-- Analysis 23 : Average Order Size
------------------------------------------------------------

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