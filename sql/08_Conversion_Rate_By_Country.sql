/*
===========================================================
Project: Google Merchandise Store Analytics
File: 08_Conversion_Rate_By_Country.sql
Author: Varshika

Business Question:
Which countries have the highest conversion rate?

Business Objective:
Measure the percentage of visitors from each country
who completed a purchase.

Expected Outcome:
- Calculate users, purchases and conversion rate
  for every country.
- Rank countries by conversion rate.
===========================================================
*/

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


/*
===========================================================
Result:

Row	country		total_users	total_purchases	conversion_rate
1	Colombia	1285		44		3.42
2	Turkey		2733		76		2.78
3	Peru		1195		32		2.68
4	Hong Kong	1652		44		2.66
5	Russia		1758		46		2.62
6	Spain		5044		131		2.6
7	Mexico		2264		58		2.56
8	Thailand	1191		29		2.43
9	Japan		3547		86		2.42
10	Poland		2368		56		2.36
11	Malaysia	1430		33		2.31
12	Netherlands	3042		70		2.3
13	Canada		20268		466		2.3
14	Vietnam		1128		26		2.3
15	Brazil		2696		60		2.23
16	France		5381		119		2.21
17	China		4620		101		2.19
18	Australia	2453		52		2.12
19	India		25367		530		2.09
20	United States	118493		2481		2.09
21	United Kingdom	8527		177		2.08
22	Ireland		1584		33		2.08
23	Philippines	1333		27		2.03
24	Singapore	3597		72		2.0
25	Taiwan		4568		87		1.9
26	Germany		4866		87		1.79
27	Pakistan	1206		21		1.74
28	Israel		1262		22		1.74
29	(not set)	2168		37		1.71
30	South Korea	3424		57		1.66
31	Portugal	1165		19		1.63
32	Italy		3750		60		1.6
33	Switzerland	1428		22		1.54
34	Sweden		1490		23		1.54
35	Belgium		1116		17		1.52
36	Indonesia	2408		32		1.33
===========================================================
*/