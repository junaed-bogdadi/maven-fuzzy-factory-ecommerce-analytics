# Maven Fuzzy Factory | E-Commerce Business Analytics

![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Metabase](https://img.shields.io/badge/Visualization-Metabase-509EE3?logo=metabase&logoColor=white)
![Domain](https://img.shields.io/badge/Domain-E--Commerce-purple)

## Project Overview

This portfolio project demonstrates the application of SQL and Business Intelligence tools to e-commerce business analytics.

The PostgreSQL analysis focuses on sales performance, revenue growth, profitability, purchasing behavior, product performance, and refund analysis.

The repository also includes three Metabase dashboard reports demonstrating business performance monitoring, product analytics, customer satisfaction, and website funnel visualization.

The objective is to transform transactional data into meaningful business insights that support data-driven decision-making.

---

## Business Objectives

- Evaluate monthly and yearly sales performance.
- Analyze revenue growth and profitability.
- Identify top-performing products.
- Compare first-time and repeat purchasing behavior.
- Analyze average order value (AOV).
- Evaluate product-level refund rates.
- Calculate refund-adjusted revenue and profit.
- Demonstrate business performance visualization through Metabase.

---

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Relational Database Management |
| SQL | Data Extraction and Business Analysis |
| Metabase | Business Intelligence and Visualization |
| GitHub | Project Documentation and Version Control |

---

## Database Overview

The SQL analysis utilizes four relational database tables.

| Table Name | Description |
|---|---|
| orders | Order information, customer IDs, order dates, revenue and costs |
| order_items | Individual products purchased within each order |
| products | Product information and product names |
| order_item_refunds | Product-level refund transactions |

### Database Relationships

```text
orders
   |
   |--- order_items --- products
              |
              |--- order_item_refunds
```

The relational structure supports order-level, customer-level, product-level, and refund-level analysis.

---

## SQL Concepts & Techniques

The project demonstrates the following SQL techniques:

- Common Table Expressions (CTEs)
- LEFT JOIN
- GROUP BY and ORDER BY
- Aggregate Functions
- Window Functions
- RANK()
- ROW_NUMBER()
- LAG()
- CASE WHEN
- DATE_TRUNC()
- EXTRACT()
- COALESCE()
- NULLIF()
- Data Type Casting
- Conditional Filtering

---

## Business Questions Solved Using SQL

| No. | Business Question | Analytical Area |
|---:|---|---|
| 01 | What are the monthly orders, revenue, COGS and profit? | Sales Analysis |
| 02 | Which month generated the highest revenue and profit? | Performance Ranking |
| 03 | How did yearly revenue, orders and profit change? | Growth Analysis |
| 04 | How do first-time and repeat orders compare in revenue and AOV? | Customer Analysis |
| 05 | What are the sales, revenue, COGS and gross profit by product? | Product Analysis |
| 06 | Which products generated the highest sales quantity and profit? | Product Ranking |
| 07 | How does AOV vary by primary product? | Order Analysis |
| 08 | Which product has the highest refund rate? | Refund Analysis |
| 09 | What are the revenue and profit after deducting refunds? | Profitability Analysis |

---

## Key Performance Indicators (KPIs)

| KPI | Calculation |
|---|---|
| Total Orders | COUNT(Order ID) |
| Total Revenue | SUM(Order Revenue) |
| Total COGS | SUM(Cost of Goods Sold) |
| Gross Profit | Revenue - COGS |
| Average Order Value | Total Revenue / Total Orders |
| Year-over-Year Revenue Growth | (Current Revenue - Previous Revenue) / Previous Revenue × 100 |
| Product Refund Rate | Refunded Items / Total Sold Items × 100 |
| Refund-Adjusted Revenue | Revenue - Refund Amount |
| Refund-Adjusted Gross Profit | Revenue - COGS - Refund Amount |

---

## Analysis Methodology

### 1. Sales and Revenue Analysis

Analyze monthly and yearly order activity, sales revenue, cost of goods sold and gross profit.

### 2. Business Growth Analysis

Use the LAG() window function to calculate year-over-year revenue growth and RANK() to identify the highest-performing periods.

### 3. Customer Purchase Behavior

Use ROW_NUMBER() to identify each customer's first purchase and subsequent purchases.

Compare first-time and repeat orders based on order volume, revenue generation and average order value.

### 4. Product Performance Analysis

Evaluate individual products based on sales quantity, revenue, cost and gross profit.

Identify the best-selling and highest-profit-generating products.

### 5. Refund and Profitability Analysis

Calculate product-level refund rates and evaluate the impact of refunds on revenue and gross profit.

---

## Metabase Dashboard Portfolio

The repository includes three dashboard reports covering different areas of business intelligence.

### Dashboard 01 — Overall Business Performance

The dashboard demonstrates:

- Quarterly Revenue
- Revenue Growth
- Revenue Target Tracking
- Order Trends
- Product Category Performance
- Marketing Source Comparison

#### Reported Dashboard Highlights

| Metric | Value |
|---|---:|
| Q4 2026 Revenue | $67,863 |
| Quarterly Revenue Growth | 19.72% |
| Year-over-Year Quarterly Revenue Growth | 174.77% |
| Quarterly Revenue Target | $250,000 |
| Revenue Target Achievement | 27.15% |

[View Business Performance Dashboard](./1.Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.pdf)

---

### Dashboard 02 — Product Performance & Customer Satisfaction

The dashboard demonstrates:

- Best-Selling Products
- Product Category Performance
- Order Value Distribution
- Geographic Revenue Distribution
- Discount Analysis
- Customer Age Segmentation
- Customer Ratings and Feedback

#### Reported Dashboard Highlights

| Metric | Value |
|---|---:|
| Average Product Rating | 3.47 / 5 |
| Highest-Selling Product Shown | Aerodynamic Copper Knife |
| Product Sales Count | 120 |
| Largest Category Share | Widget — 28% |

[View Product Performance Dashboard](./2.Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.pdf)

---

### Dashboard 03 — Website & Funnel Analytics

The dashboard demonstrates:

- User Flow Visualization
- Checkout Funnel Analysis
- Subscription Trends
- Subscription Seat Growth
- User Interaction Analysis

#### Reported Funnel Performance

| Funnel Stage | Count | Percentage of Initial Count |
|---|---:|---:|
| Create Item | 1,071 | 100% |
| Invite | 1,063 | 99.25% |
| Subscribe | 1,051 | 98.13% |
| Signup | 1,024 | 95.61% |
| Checkout | 975 | 91.04% |

[View Website Analytics Dashboard](./3.%20Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.pdf)

---

## Key Business Insights

### Revenue Performance

The business performance dashboard reports positive quarterly revenue growth of 19.72%. However, the reported quarterly revenue represents approximately 27.15% of the stated revenue target.

### Product Performance

Widget has the largest share in the displayed product category distribution, accounting for 28%.

Product-level performance analysis can help identify opportunities for inventory planning and product promotion.

### Customer Satisfaction

The reported average product rating of 3.47 out of 5 indicates an opportunity to investigate customer satisfaction and product quality.

### Website Funnel Performance

The displayed funnel records 975 checkout events against an initial count of 1,071, representing 91.04% of the initial count.

Further event-level validation is needed to establish whether this represents a true sequential user conversion rate.

### Profitability Analysis

Refund-adjusted revenue and gross profit provide additional measures for evaluating the financial impact of returned products.

---

## Business Recommendations

- Monitor revenue performance against quarterly targets.
- Investigate the factors contributing to sales growth.
- Prioritize high-performing products based on both sales and gross profit.
- Develop strategies to encourage repeat purchases.
- Investigate products with relatively high refund rates.
- Review customer feedback to identify opportunities for product improvement.
- Analyze checkout friction using validated user-level event sequences.
- Build consistent KPI definitions across SQL reports and dashboards.

---

## Project Limitations

- The SQL repository contains analytical queries, but the underlying raw dataset is not included.
- The Metabase PDFs contain additional data fields, product names, and reporting periods that are not present in the supplied SQL queries. Therefore, dashboard figures are presented separately as visualization examples rather than verified SQL query results.
- Dashboard order counts may differ across charts because of filters, aggregation levels, or data definitions.
- The refund-adjusted profit calculation retains the original COGS and does not include operating expenses. It should not be interpreted as accounting net profit.
- The supplied dashboards are static PDF exports and do not provide interactive filtering on GitHub.

---

## Repository Contents

| File | Description |
|---|---|
| [PostgreSQL Analysis Script](./Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.sql) | Nine business analysis queries |
| [Dashboard 01](./1.Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.pdf) | Overall Business Performance |
| [Dashboard 02](./2.Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.pdf) | Product Analytics and Customer Satisfaction |
| [Dashboard 03](./3.%20Maven_Fuzzy_Factory_Ecommerce_Analytics_Project_CORRECTED.pdf) | Website and Funnel Analytics |

---

## How to Run the SQL Analysis

1. Set up a PostgreSQL database.
2. Import the corresponding e-commerce dataset.
3. Ensure the required database tables and columns are available.
4. Download the SQL analysis script from this repository.
5. Execute the nine analytical queries individually.
6. Review the query outputs and calculate relevant business KPIs.

---

## Future Improvements

- Customer Lifetime Value (CLV) Analysis
- RFM Customer Segmentation
- Advanced Cohort Retention Analysis
- Marketing Channel ROI Analysis
- Revenue and Demand Forecasting
- Automated KPI Monitoring
- SQL-Connected Interactive Dashboards

---

## Skills Demonstrated

- Relational Database Analysis
- Analytical SQL
- Business Intelligence
- E-Commerce Analytics
- Customer Behavior Analysis
- Revenue and Profitability Analysis
- KPI Development
- Dashboard Interpretation
- Business Data Storytelling

---

## Conclusion

This project demonstrates how PostgreSQL and Business Intelligence tools can support e-commerce analytics.

Through sales analysis, customer purchase segmentation, product performance evaluation and refund analysis, the project highlights the practical use of SQL in solving business problems.

The accompanying Metabase reports complement the SQL analysis by demonstrating effective dashboard design and business performance visualization.

---

## Author

**Junaed Bogdadi**

Data Analytics | PostgreSQL | Business Intelligence

[GitHub Profile](https://github.com/junaed-bogdadi)
