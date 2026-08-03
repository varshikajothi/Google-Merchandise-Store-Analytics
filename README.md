# Google Merchandise Store Analytics

An end-to-end data analytics project that analyzes the Google Merchandise Store GA4 sample dataset using **Google BigQuery SQL** and **Looker Studio**. The project answers key business questions related to revenue, customer behavior, product performance, marketing channels, and conversion rates through SQL analysis and interactive dashboards.

---

## Project Overview

This project demonstrates the complete data analytics workflow:

- Business problem identification
- Data exploration using SQL
- KPI analysis
- Business insights and recommendations
- Interactive dashboard development
- Data storytelling

The analysis is based on the **Google Merchandise Store GA4 Sample Ecommerce Dataset** available in Google BigQuery.

---

## Business Objectives

The project aims to answer important business questions such as:

- How many users visited and purchased?
- What is the overall conversion rate?
- Which countries generate the highest revenue?
- Which devices perform best?
- Which products generate the most revenue?
- Which product categories perform best?
- Which traffic sources bring the highest revenue?
- Which traffic mediums perform best?
- Which days and months generate the highest revenue?
- Which landing pages receive the most visits?
- Which products have the highest conversion rate?
- How does the shopping funnel perform?
- What is the average revenue per customer?
- Who are the top revenue-generating customers?
- What is the average order size?

---

## Dataset

**Dataset**

Google Analytics 4 (GA4) Obfuscated Sample Ecommerce Dataset

```
bigquery-public-data.ga4_obfuscated_sample_ecommerce
```

**Date Range**

- November 2020
- December 2020
- January 2021

---

## Tools & Technologies

- Google BigQuery
- SQL (Standard SQL)
- Looker Studio
- Google Cloud Platform
- GitHub

---

## Project Structure

```
Google-Merchandise-Store-Analytics
│
├── sql/
│   ├── 01_Event_Analysis.sql
│   ├── ...
│   ├── 23_Average_Order_Size.sql
│   └── master_sql_script.sql
│
├── dashboard/
│   ├── Google_Merchandise_Store_Analytics_Dashboard.pdf
│   ├── dashboard_page1.png
│   ├── dashboard_page2.png
│   └── dashboard_page3.png
│
├── business_analysis/
│   └── Business_Analysis_Log.pdf
│
└── README.md
```

---

## Dashboard Overview

The project includes a **3-page interactive dashboard** built in Looker Studio.

### Executive Dashboard

- Total Revenue
- Total Purchases
- Total Users
- Conversion Rate
- Revenue by Month
- Revenue by Country
- Revenue by Device
- Revenue by Traffic Source

---

### Product Performance

- Top Revenue-Generating Products
- Revenue by Product Category
- Product Conversion Rate
- Top Landing Pages

---

### Customer & Marketing Insights

- New vs Returning Users
- Shopping Funnel
- Revenue by Traffic Medium
- Revenue by Day of Week

---

## Key Insights

- December generated the highest revenue.
- The United States contributed the largest share of revenue.
- Desktop users generated more revenue than mobile users.
- Organic Google traffic was the highest-performing acquisition channel.
- Apparel products generated the highest revenue among all categories.
- Only a small percentage of product viewers completed a purchase, highlighting opportunities to improve the shopping funnel.
- Most users were new visitors, while returning users represented a much smaller segment.

---

## Skills Demonstrated

- SQL Query Writing
- Common Table Expressions (CTEs)
- Aggregate Functions
- Window Functions
- Data Cleaning
- Data Exploration
- Business KPI Analysis
- Customer Analytics
- Marketing Analytics
- Product Analytics
- Data Visualization
- Dashboard Design
- Business Storytelling

---

## Dashboard Preview

### Executive Dashboard

<img width="1071" height="928" alt="executive_overview" src="https://github.com/user-attachments/assets/467eb187-832f-43d7-a608-e898eb3ba6e2" />

---

### Product Performance

<img width="796" height="922" alt="product_performance" src="https://github.com/user-attachments/assets/a82f6deb-de00-4f2c-bfe8-30b039baedb1" />

---

### Customer & Marketing Insights

<img width="570" height="923" alt="customer_and_marketing_insights" src="https://github.com/user-attachments/assets/f783337c-3b5c-45af-a0b1-83af9cb5697b" />

---

## Future Improvements

- Build predictive sales forecasting models.
- Perform customer segmentation using RFM analysis.
- Develop cohort retention analysis.
- Create real-time dashboards using scheduled BigQuery queries.
- Integrate machine learning models for purchase prediction.

---

## Author

**Varshika J**

MCA Student | Aspiring Data Analyst

GitHub: *https://github.com/varshikajothi*

LinkedIn: *https://www.linkedin.com/in/varshikajothi*

---

## License

This project is licensed under the MIT License.
