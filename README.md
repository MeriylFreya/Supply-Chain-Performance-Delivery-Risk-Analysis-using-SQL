# Supply Chain Performance & Delivery Risk Analysis using SQL

## Project Overview

This project analyzes a global supply chain dataset to evaluate revenue performance, profitability, shipping efficiency, delivery risk, and customer value using SQL.

The goal was to identify operational bottlenecks, uncover high-performing markets and product categories, and generate business recommendations using structured query analysis in MySQL.

This project demonstrates practical SQL skills used in real analyst workflows.

---

## Business Objectives

The analysis focused on answering the following questions:

- What is the total revenue generated?
- How many unique orders were processed?
- What percentage of orders faced late delivery risk?
- Which product categories generate the most revenue and profit?
- Which markets and countries contribute the highest sales?
- Which shipping modes underperform operationally?
- Which customer segments generate the highest revenue and profit?

---

## Dataset

**Source:** DataCo Global Supply Chain Dataset

The dataset contains global transactional records including:

- Orders
- Products
- Categories
- Revenue
- Profit
- Customers
- Markets
- Countries
- Shipping Modes
- Delivery Status
- Logistics Metrics

The project analyzed **65K+ orders** across multiple regions.

---

## Tools Used

- MySQL
- Visual Studio Code

---

## SQL Skills Demonstrated

- Aggregate Functions
- GROUP BY
- ORDER BY
- LIMIT
- KPI Analysis
- Revenue Analysis
- Profitability Analysis
- Logistics Performance Analysis
- Business Insight Generation

---

## Key SQL Queries Included

- Total Revenue
- Total Orders
- Late Delivery Risk %
- Top Categories by Revenue
- Top Categories by Profit
- Revenue by Market
- Top Countries by Revenue
- Shipping Mode Performance
- Delay Gap Analysis
- Customer Segment Revenue
- Customer Segment Profitability

---

## Key Results

### Business KPIs

| KPI | Value |
|-----|------|
| Total Revenue | 36.78M |
| Total Orders | 65,752 |
| Late Delivery Risk % | 54.83% |

---

### Revenue by Market

| Market | Revenue |
|-------|---------|
| Europe | 10.87M |
| LATAM | 10.28M |
| Pacific Asia | 8.27M |
| USCA | 5.07M |
| Africa | 2.29M |

---

### Customer Segment Revenue

| Segment | Revenue |
|--------|---------|
| Consumer | 19.10M |
| Corporate | 11.17M |
| Home Office | 6.52M |

---

### Customer Segment Profit

| Segment | Profit |
|--------|--------|
| Consumer | 2.07M |
| Corporate | 1.20M |
| Home Office | 0.69M |

---

## Major Insights

### Revenue Performance

- Europe and LATAM were the highest revenue-generating markets.
- Revenue was strongly concentrated in a few top-performing categories.

### Product Performance

- Fishing was the highest revenue and profit category.
- Cleats and Camping & Hiking were also strong contributors.

### Delivery Operations

- More than half of all orders had late delivery risk.
- Premium shipping options significantly underperformed expectations.

### Customer Value

- Consumer customers generated the highest revenue and profit contribution.

### Operational Opportunity

- Logistics performance gaps indicate opportunities for fulfillment and shipping optimization.

---

## Query Result Screenshots

### KPI Summary

![KPI Results](1.png)

### Category Revenue & Customer Segment Revenue

![Category Revenue](2.png)

### Shipping Performance & Category Profitability

![Shipping Performance](3.png)

### Regional Risk & Market Revenue

![Regional Risk](4.png)

### Product Revenue & Delay Gap Analysis

![Product Revenue](5.png)

### Country Revenue & Customer Profitability

![Country Revenue](6.png)

---

## Project Structure

```text
supply-chain-sql-analysis/
│── README.md
│── supply_chain_analysis.sql
│── 1.png
│── 2.png
│── 3.png
│── 4.png
│── 5.png
│── 6.png
