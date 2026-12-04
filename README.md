# Banking-transaction-analysis.
SQL and Power BI analysis of banking transactions, payment failures, and channel performance.

# Banking Transaction Analysis | SQL and Power BI

## Problem
The goal of this project is to understand why banking transactions fail and identify ways to reduce failures.

## Data
- Total transactions: 11,799
- Total customers: 400
- Total accounts: 476
- Failed transactions: 621
- Overall failure rate: 5.26%

## Tools Used
- SQL Server
- Power BI
- DAX

## What I Did
1. Analysed banking transactions using SQL.
2. Checked failed transactions by reason and payment channel.
3. Compared transaction failure percentages across channels.
4. Created a failure percentage measure using DAX.
5. Built a Power BI dashboard with KPI cards, charts, and filters.

## Key Findings
1. Insufficient balance was the most common failure reason, with 230 failures.
2. Bank server timeout caused 129 failures.
3. Incorrect PIN caused 97 failures.
4. UPI had the highest transaction failure rate at approximately 7.02%.

## Recommendations
1. Show customers their available balance before payment.
2. Investigate bank server timeouts and improve system reliability.
3. Provide secure PIN reset options.
4. Notify customers when they approach their transaction limits.

## Dashboard
The dashboard screenshot will be added here after uploading it.

## Project Files
- `sql/` — SQL queries used in the analysis.
- `dashboard/` — Power BI file and dashboard screenshots.
- `data/` — Practice dataset used for analysis.
