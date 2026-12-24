# Victoria Road Crashes Dashboard (2012 to 2025)

An end to end SQL and Power BI project showing where, when and how severely crashes happen on Victorian roads.

![Dashboard](road-crash-dashboard.png)

## Key findings
* **202,393 crashes** and **3,608 deaths** from 2012 to 2025
* Crashes hit a **14 year high in 2025** (15.8K), after a low of 12.2K in 2020
* **Weekday afternoons from 3pm to 6pm** are the peak, with Friday the worst (8,081 crashes)
* **37%** of crashes cause death or serious injury
* About **1 in 20** crashes at 100 km/h or more is fatal, compared with 0.6% at 40 km/h
* In **Latrobe**, 2025 had the fewest crashes in 14 years (116), the opposite of the state trend

## Tools
MySQL, Power BI, DAX

## Process
1. **Load:** 6 raw tables with 1.87 million rows into MySQL
2. **Clean:** removed 203,892 duplicate location rows and logged 22 data quality issues with the decision made for each
3. **Verify:** checked for duplicates, orphan rows and matching totals
4. **Model:** SQL views feeding a star schema with a date table
5. **Enrich:** added council population to compare crashes per 100,000 people
6. **Visualise:** interactive dashboard with titles that update when filters are used

## Data decisions
* **2026 is excluded** because the year is incomplete
* **75 km/h is excluded** from the speed chart. Its 5% fatal rate came from 1 fatal crash out of 20
* Crashes with no council recorded are labelled "Unknown location"

## Limitations
* The data shows when and where crashes happen, but does not prove why
* Crash rates use 2025 population for every year
* Melbourne's rate can look high because many people travel in who do not live there

## Data sources
* [Victoria Road Crash Data](https://opendata.transport.vic.gov.au/dataset/victoria-road-crash-data), Victorian Government
* Council population estimates, Australian Bureau of Statistics

## Author
Shreya Gopala | [LinkedIn](https://linkedin.com/in/shreya-gopala-7092b5238)
