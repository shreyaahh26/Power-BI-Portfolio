# Retail Sales Performance Dashboard

An interactive Power BI dashboard analyzing retail sales performance across 2022–2024, built to uncover revenue trends, top-performing product categories, and customer purchasing behavior.

## Business Objective

Retail businesses need a clear, real-time view of sales performance to make informed decisions on inventory, marketing, and channel strategy. This dashboard answers key questions:
- How is revenue trending month over month?
- Which product categories and items drive the most revenue?
- How does revenue split between online and in-store channels?
- What payment methods do customers prefer?

## Dataset

Source: [Retail Store Sales: Dirty for Data Cleaning (Kaggle)](https://www.kaggle.com/)
- 12,575 transaction-level records
- Required extensive data cleaning: missing prices, missing item names, inconsistent discount fields

## Tools Used

- **Power BI Desktop** — data modeling, DAX, dashboard design
- **Power Query (M)** — data cleaning and transformation
- **DAX** — measures and calculated columns

## Data Cleaning & Modeling

- Recovered missing Price Per Unit values using Total Spent ÷ Quantity
- Rebuilt missing Item names via lookup on Category + Price combinations
- Designed a star schema: FactSales connected to DimProduct and DimDate
- Built measures: Total Revenue, Total Orders, Total Quantity, Avg Order Value (using DIVIDE for safe division)

## Key Insights

- Total revenue reached **$1.55M** across 12,575 orders, averaging **$123.43** per order
- Revenue is nearly evenly split between **Online (49%)** and **In-Store (51%)** channels
- **Butchers** is the top-performing category, though all 8 categories are closely spread
- Revenue shows consistent **January seasonality peaks** each year
- Payment methods are fairly balanced across Cash, Digital Wallet, and Credit Card

## Dashboard Preview

![Retail Sales portfolio](dashboard-screenshot.png)

## Skills Demonstrated

Data cleaning, star schema modeling, DAX measures, Power Query transformations, dashboard design, data storytelling

## Files in This Repo

- `retail_sales_portfolio.pbix` — Power BI file
- `dashboard-screenshot.png` — dashboard preview image
- `README.md` — this file
