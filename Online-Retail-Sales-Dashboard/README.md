# Online Retail Sales Dashboard (Power BI)

An end to end Power BI project analysing two years of transactions from a UK based online gift retailer. The project covers data cleaning in Power Query, star schema modelling, DAX measures and an insight led dashboard.

![Dashboard](Dashboard.png)

## Business Questions

1. How is revenue trending over time, and is there seasonality?
2. Which international markets matter most outside the UK?
3. Which products drive the most revenue?
4. When do customers buy, by day of the week?
5. How large is the impact of returns?

## Dataset

| Item | Detail |
|---|---|
| Source | UCI Online Retail II (via Kaggle) |
| Period | 1 Dec 2009 to 9 Dec 2011 |
| Rows after cleaning | 1,055,301 transactions |
| Products | 4,738 unique stock codes |
| Customers | 5,875 registered customers plus guest orders |
| Markets | 40+ countries |

## Tools

* Power BI Desktop
* Power Query (M)
* DAX
## Data Cleaning (Power Query)

* Removed invalid rows: zero or missing prices and non product stock codes
* Trimmed, cleaned and uppercased StockCode, which fixed hidden spaces and letter case differences that broke key uniqueness
* Kept one description per StockCode where products had multiple description variants
* Replaced blank Customer IDs with "Guest" so guest orders still count in revenue
* Standardised country names (for example EIRE to Ireland)
* Added an Order Type column to separate sales from returns

## Data Model

Star schema with one fact table and three dimensions:

| Table | Type | Key |
|---|---|---|
| online_retail_II | Fact | StockCode, OrderDate, Country |
| DimProduct | Dimension | StockCode (4,738 rows) |
| DimDate | Dimension | Date (full calendar years, marked as date table) |
| DimCountry | Dimension | Country |

* All relationships are one to many with single direction filtering
* Foreign keys are hidden in the fact table so users slice through the dimensions
* Country was modelled as its own dimension because some customers ordered from more than one country

## Key DAX Measures

International revenue, excluding the UK while keeping each country's own filter:

    Intl Net Revenue =
    CALCULATE (
        [Net Revenue],
        KEEPFILTERS ( DimCountry[Country] <> "United Kingdom" )
    )

Return rate:

    Return Rate % = DIVIDE ( [Return Value], [Gross Revenue] )

Conditional label colour, which hides near zero labels automatically:

    Label Colour =
    IF ( [Net Revenue] < 100000, "#FFFFFF", "#111827" )

## Key Insights

* **£19.4M net revenue** from about 40K orders, with an average order value of £503
* **Strong Christmas seasonality:** revenue peaks every November at about £1.4M
* **The UK dominates sales.** Outside the UK, Ireland (£609K), the Netherlands (£546K) and Germany (£380K) lead
* **Regency Cakestand 3 Tier** is the top product at £328K
* **Thursday is the busiest day** (£4.0M), and there is almost no Saturday trading (about £10K)
* **Returns are low**, at 2.5% of gross revenue

## Design Decisions

* Insight led chart titles instead of field names
* One accent colour for clarity
* The partial final month (Dec 2011) was excluded from the trend to avoid a misleading drop
* Year over year comparison was left off the KPI cards because the first and last years were partial
