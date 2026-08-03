/*
===========================================================
Project: Google Merchandise Store Analytics
File: 01_Event_Analysis.sql
Author: Varshika

Business Question:
What types of events are users performing on the Google Merchandise Store website?

Business Objective:
Understand the customer journey by identifying all recorded event types
and their frequency. This helps us understand user behavior before
analyzing conversions and revenue.

Expected Outcome:
- Identify all event types.
- Determine the most common user actions.
- Verify that purchase funnel events exist.

===========================================================
*/


SELECT
    event_name,
    COUNT(*) AS total_events
FROM
    `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
GROUP BY
    event_name
ORDER BY
    total_events DESC;


/*
===========================================================
Result:

Row	event_name		total_events
1	page_view		1350428
2	user_engagement		1058721
3	scroll			493072
4	view_item		386068
5	session_start		354970
6	first_visit		257462
7	view_promotion		190104
8	add_to_cart		58543
9	begin_checkout		38757
10	select_item		31007
11	view_search_results	26172
12	add_shipping_info	19722
13	add_payment_info	13899
14	select_promotion	9450
15	purchase		5692
16	click			1446
17	view_item_list		71
===========================================================
*/