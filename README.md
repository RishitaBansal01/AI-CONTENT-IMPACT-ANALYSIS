# Global Impact of AI-Generated Content on Business Metrics

An analysis of how AI adoption, revenue, job loss and consumer trust differ across countries, industries and AI tools, using Python, SQL and Power BI.

![Dashboard: country view](dashboard_country.png)

## Data

- File: `Global_AI_Content_Impact_Dataset.csv`
- 200 rows and 12 columns
- 10 countries, 10 industries and 7 AI tools, from 2020 to 2025
- No missing values or duplicate rows

## Business questions

1. Which countries and industries have the highest AI adoption?
2. Which AI tools and countries show the highest revenue increase?
3. How does human-AI collaboration differ by industry?
4. Which countries and industries have the highest job loss due to AI?
5. Do industries with higher adoption also show higher revenue increases?
6. How do AI tools compare on revenue, collaboration and content volume?
7. How do adoption, revenue and trust differ by regulation status?

## Key findings

All figures are averages.

| Area | Finding |
|---|---|
| Adoption by country | UK is highest (65%), then France (57%) and Australia (56%) |
| Adoption by industry | Gaming is highest (60%), Media is lowest (47%) |
| Revenue increase by industry | Automotive is highest (46%), Gaming is lowest (33%) |
| Revenue increase by country | Australia is highest (50%), South Korea is lowest (34%) |
| Job loss by industry | Manufacturing is highest (33%), Marketing is lowest (20%) |
| Regulation | Strict regulation has the lowest consumer trust (56%), against 61% for lenient |

**Main takeaway:** higher AI adoption did not mean higher revenue. The correlation between the two is almost zero (0.002).

![Dashboard: industry view](dashboard_industry.png)

## Tools

- **Python** (Pandas, Matplotlib, Seaborn): grouping, averages and charts
- **SQL** (MySQL): aggregate queries for each business question
- **Power BI**: interactive dashboard with country, industry, AI tool and regulation pages

## Files

| File | What it contains |
|---|---|
| `Python code.ipynb` | Python analysis and charts |
| `analysis_queries.sql` | SQL queries for the 7 business questions |
| `Dashboard.pbit` | Power BI dashboard template |
| `Global_Impact_AI_Content_FINAL.pdf` | Presentation with the full findings |
| `Global_AI_Content_Impact_Dataset.csv` | Dataset |

## Limitations

- The dataset is small. Some industries have only 14 to 21 rows.
- The results compare averages, so they show differences and do not prove cause and effect.
- The numeric columns have almost no correlation with each other, so the data may be simulated. The findings should not be used as real market evidence.

## Author

Rishita Bansal | [LinkedIn](https://www.linkedin.com/in/rishita-bansal-data)
