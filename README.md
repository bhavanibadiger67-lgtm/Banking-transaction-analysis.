# Banking Transaction Analysis | SQL and Power BI

## Project Overview
This project analyses banking transactions to understand transaction failures and compare payment channel performance.

## Business Problem
Why are banking transactions failing, and what can be done to reduce failures?

## Dataset
- Total transactions: 11,799
- Total customers: 400
- Total accounts: 476
- Failed transactions: 621
- Overall failure rate: 5.26%

## Tools Used
- SQL Server
- Power BI
- DAX

## Analysis Performed
- Analysed transactions by status and payment channel.
- Identified the main reasons for failed transactions.
- Calculated failure percentages by channel using SQL and DAX.
- Built a Power BI dashboard with KPI cards, charts, and filters.

## Key Findings
- Insufficient balance: 230 failures.
- Bank server timeout: 129 failures.
- Incorrect PIN: 97 failures.
- Network Error: 91 failures.
- UPI had the highest failure percentage at approximately 7.02%.

## Recommendations
- Show customers their available balance before payment.
- Investigate bank server timeouts and improve system reliability.
- Provide secure PIN reset options.
- Notify customers when they approach transaction limits.

## Dashboard Screenshot

![Banking Transaction Analysis Dashboard](./Screenshot%202026-12-04%20154023.png)

## Project Files
- `SQLQuery3.sql` — SQL queries.
- `transactions.csv` — Transaction data.
- `customers.csv` — Customer data.
- `accounts.csv` — Account data.
- `data_dictionary.csv` — Data column descriptions.
- `Screenshot 2026-12-04 154023.png` — Dashboard screenshot.
