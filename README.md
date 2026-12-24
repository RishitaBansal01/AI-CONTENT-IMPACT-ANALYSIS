# Global Impact of AI-Generated Content on Business Metrics

Do industries that adopt more AI also see higher revenue? This project compares AI adoption, revenue, job loss and consumer trust across countries, industries and AI tools, using Python, SQL and Power BI.

**Main finding:** higher AI adoption did not mean higher revenue. The correlation between the two is almost zero (0.002). Gaming had the highest adoption (60%) but the lowest revenue increase (33%).

![Dashboard: country view](dashboard_country.png)

## Key findings

All figures are averages.

| Area | Finding |
|---|---|
| Adoption by country | UK is highest (65%), then France (57%) and Australia (56%) |
| Adoption by industry | Gaming is highest (60%), Media is lowest (47%) |
| Revenue increase by industry | Automotive is highest (46%), Gaming is lowest (33%) |
| Revenue increase by country | Australia is highest (50%), South Korea is lowest (34%) |
| Job loss by industry | Manufacturing is highest (33%), Marketing is lowest (20%) |
| Human-AI collaboration | Education is highest (59%), Media is lowest (50%) |
| Regulation | Strict regulation has the lowest consumer trust (56%), against 61% for lenient |

![Dashboard: industry view](dashboard_industry.png)

## Business questions

1. Which countries and industries have the highest AI adoption?
2. Which AI tools and countries show the highest revenue increase?
3. How does human-AI collaboration differ by industry?
4. Which countries and industries have the highest job loss due to AI?
5. Do industries with higher adoption also show higher revenue increases?
6. How do AI tools compare on revenue, collaboration and content volume?
7. How do adoption, revenue and trust differ by regulation status?

## Data

- **Source:** Kaggle
- **File:** `Global_AI_Content_Impact_Dataset.csv`
- **Size:** 200 rows and 12 columns, with no missing values or duplicate rows
- **Coverage:** 10 countries, 10 industries and 7 AI tools, from 2020 to 2025

## Tools

- **Python** (Pandas, Matplotlib, Seaborn): data checks, averages, correlation and charts
- **SQL** (MySQL 8): aggregates, `HAVING` with subqueries, a CTE, `RANK()` and `CASE`
- **Power BI**: interactive dashboard with country, industry, AI tool and regulation pages

## Files

| File | What it contains |
|---|---|
| `ai_impact_analysis.ipynb` | Python analysis, charts and conclusions |
| `analysis_queries.sql` | SQL queries for the 7 business questions |
| `Dashboard.pbit` | Power BI dashboard template |
| `Global_Impact_AI_Content_FINAL.pdf` | Presentation with the full findings |
| `Global_AI_Content_Impact_Dataset.csv` | Dataset |

## How to run it

1. Download or clone this repository.
2. Install the libraries: `pip install pandas matplotlib seaborn jupyter`
3. Open `ai_impact_analysis.ipynb` in Jupyter and run all cells.
4. For the SQL queries, load the CSV into a MySQL 8 table named `g_a_c`, then run `analysis_queries.sql`.

## Limitations

- The dataset is small. Finance has only 14 rows.
- The results compare averages, so they show differences and do not prove cause and effect.
- The numeric columns have almost no correlation with each other, so the data may be simulated. The findings should not be used as real market evidence.

## Author

Rishita Bansal | [LinkedIn](https://www.linkedin.com/in/rishita-bansal-data)
