# Full Stack Analysis of California Hospital Financial Data

> **Data notice:** This project analyzes publicly reported California hospital data from HCAI. This portfolio analysis is not an official HCAI assessment. Results are exploratory signals for financial review; they do not prove why a hospital's performance changed.

## Executive Summary

Using PostgreSQL and Power BI, the cleaning and analysis of California hospital financial and utilization data from 2025 Q1 to 2026 Q2 was performed to help hospital finance leaders identify declining margins and prioritize financial reviews.

Across all hospital types, the overall operating margin improved from 0.91% to 5.07%, while the number of loss-making hospitals decreased from 178 to 166. However, 87 hospitals had negative margins and experienced a decline exceeding 2%. The High Priority group’s bad-debt rate also increased from 1.96% to 6.07%.

Based on the findings, I recommend that hospital finance leaders
1. Prioritize hospitals with the sharpest margin declines, accounting for differences in hospital type and ownership.
2. Investigate revenue and expense changes among similar hospitals to identify potential sources of financial pressure.
3. Review rising bad debt and payer mix with revenue-cycle teams to identify areas requiring further investigation.

### Snapshot of results
| Metric | 2025 Q1 | 2026 Q2 | Change |
|---|---:|---:|---:|
| Operating margin | **0.91%** | **5.07%** | **+4.16%** |
| Loss-making hospitals | **178** | **166** | **−12 hospitals** |
| Operating revenue per discharge | **$55,580** | **$64,265** | **+15.6%** |
| Operating expense per discharge | **$55,074** | **$61,009** | **+10.8%** |
|  |
| 
## Business Problem

Hospital finance teams need to know where operating margins are weak or worsening and which hospitals should be reviewed first. Quarterly hospital data includes financial measures by payer, bad debt, discharges, inpatient days, and staffed beds, but these measures need to be organized into a useful analysis to make decisions.

**Which California hospitals should finance leaders review first for negative or deteriorating operating margins, and which reported financial signals should guide the investigation?**

![Illustration of a hospital finance analyst reviewing hospital reports and follow-up files](assets/business-problem.svg)

Sub analytical questions considered : 

1. How do operating margin, operating income, and the count of loss-making hospitals vary across quarters?
2. Which hospitals have the lowest endpoint margins or sharpest margin declines?
3. How do operating revenue and expenses per discharge change over time and across hospital types?
4. How do payer mix and bad debt vary across review-priority groups?
5. Do staffed-bed occupancy and average length of stay show utilization patterns worth investigating?
6. How do results vary by ownership and county, and where does incomplete data limit review?

## Methodology

1. Inspected the quarterly source tables and created PostgreSQL schemas for raw, cleaned, and analytical data.
2. Standardized hospital identifiers, quarter labels, text, and numeric fields, then combined six quarterly files into a hospital-quarter table.
3. Built hospital and quarter dimensions and a fact table with operating revenue, operating income, and operating margin.
4. Created Power BI measures and an interactive report with portfolio KPIs, hospital margin trends, and driver views for revenue per discharge, expense per discharge, payer mix, bad debt, occupancy, and average length of stay.

The review-priority measure classifies hospitals as **High Priority** when their 2026 Q2 margin is negative and their margin fell by more than 2%; **Watchlist** when their 2026 Q2 margin is negative or their margin fell by more than 3; **Stable** otherwise; and **Incomplete Data** when the 2026 Q2 endpoint margin is unavailable. These are project-defined screening rules, not official HCAI categories.

## Skills

**PostgreSQL:** Schema creation, data inspection, type casting, text cleaning, `UNION ALL`, CTEs, aggregations, `CASE` expressions, dimensional modeling, and fact-table preparation.

**Power BI:** Semantic data modeling, DAX measures, KPI cards, trend charts, ranked tables, slicers, and interactive report design.

## Results & Business Recommendations
![California hospital operating performance overview](assets/image1.png)

![California hospital margin driver analysis](assets/image2.png)
### Key Findings
- Overall operating margin improved from **0.91% to 5.07%**, but **87 hospitals** met the High Priority criteria.
- Revenue per discharge rose **15.6%**, while expenses rose **10.8%**. Trends varied across hospital types.
- High Priority hospitals’ bad-debt rate increased from **1.96% to 6.07%**.
- Occupancy remained stable, and average length of stay decreased **2.0%**.

### Recommendations
1. Prioritize hospitals with the sharpest margin declines, considering hospital type and ownership.
2. Examine and investigate revenue and expense changes among similar hospitals to identify financial pressures.
3. Ask revenue-cycle teams to investigate the rise in bad debt within comparable groups, including collections and payer composition.

https://github.com/user-attachments/assets/103ddea0-8abc-4989-8681-0de903f9e04a

## Limitations

This project uses six quarters of facility-level financial and summary utilization data. It can highlight patterns for follow-up, but it cannot establish causes or measure the impact of a recommended intervention.

- HCAI data are hospital-reported and may be revised after audit.
- Detailed service-line costs, staffing, quality, and patient-level data are not included.
- Occupancy and average length of stay do not directly measure capacity adequacy or quality of care.
- The review-priority thresholds are analyst-defined and should be validated with finance stakeholders.

## Next Steps

If I had more time, I would extend the analysis and validate the review approach with stakeholders.

1. Add more quarters to assess longer-term trends and seasonality, and apply time series forecasting for future financial predictions.
2. Validate the priority thresholds with hospital finance teams and compare flagged hospitals against audited or more detailed financial information.
3. Incorporate staffing, service-line, and reimbursement detail where available to investigate potential drivers more directly.

## Data Source

California Department of Health Care Access and Information (HCAI), [Hospital Quarterly Financial & Utilization Report — Complete Data Set](https://data.ca.gov/%40department-of-health-care-access-and-information/hospital-quarterly-financial-utilization-report-complete-data-set). HCAI describes the dataset as quarterly hospital-reported summaries of services, capacity, revenues, expenses, and utilization.
