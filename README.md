# Swiggy Analysis Dashboard
Personal project on a dataset with 8,600+ orders across 9 cities. 
Workflow: Python (data cleaning) → SQL (analysis) → Power BI (dashboard)
## Author
Raj Parmar — [LinkedIn](https://linkedin.com/in/rajparmar26
![Dashboard Preview](dashboard_preview.png)

## Tech Stack
Python, SQL, Power BI

## Files
- `swiggydone.csv` — cleaned dataset
- `swiggy_1.ipynb` — Python data cleaning and feature engineering
- `swiggy analysis.sql` — SQL business analysis queries
- `swiggy_analysis_dashboard.pbix` — Power BI dashboard
## Data Cleaning (Python)
- Replaced missing prices with city-level median price
- Engineered `delivery_category` (Quick/Normal/Slow/Very Slow) from delivery time
- Calculated `cuisine_count` from food type field
- Created `popularity_type` tiers (Low/Medium/High) using quantile-based ratings split
- Simulated `is_swiggy_one` membership flag (30% random assignment) since the source dataset had no real membership data

## SQL Analysis
7 business-focused queries covering:
- Revenue concentration by city and area
- Delivery time vs. rating correlation
- Food category performance (avg price, avg rating)
- Membership behavior comparison (AOV, delivery speed, satisfaction)
- High-rated, low-visibility restaurants worth promoting
- Problem areas: high delivery time + low ratings

## Key Insights
- 78% of restaurants fall into Slow/Very Slow delivery — only 1.77% qualify as Quick
- Kolkata has the highest avg delivery time (67.8 min) vs. Ahmedabad's 44.7 min — a 23-minute city-level gap
- Avg rating across the platform is 3.66/5, with Chennai leading at 3.78
- Membership (Swiggy One) shows no meaningful difference in AOV between members and non-members (₹350 vs ₹345) — since the flag is randomly assigned per order rather than tied to real customer behavior, this is a known data-integrity finding rather than a business insight. A future iteration would re-derive membership from actual order frequency to make this comparison meaningful.

## Dashboard Features
- KPI cards: Total Orders, Revenue, Avg Ratings, Avg Delivery Time
- Avg Ratings by City (line chart)
- Avg Order Value & Total Orders by Membership
- Avg Delivery Time by City (bar chart)
- Delivery Speed Distribution (donut chart)

