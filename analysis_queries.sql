-- Global Impact of AI-Generated Content on Business Metrics
-- Database: MySQL 8.0 or later
-- Table: g_a_c (loaded from Global_AI_Content_Impact_Dataset.csv)
--
-- Column names keep the spelling used in the dataset, so they are written in backticks.


-- ------------------------------------------------------------
-- 0. Data check: how many rows, countries, industries and years?
-- ------------------------------------------------------------
SELECT
    COUNT(*)                 AS total_rows,
    COUNT(DISTINCT Country)  AS countries,
    COUNT(DISTINCT Industry) AS industries,
    MIN(`Year`)              AS first_year,
    MAX(`Year`)              AS last_year
FROM g_a_c;


-- ------------------------------------------------------------
-- 1. Which countries and industries have the highest AI adoption?
-- ------------------------------------------------------------
SELECT
    Country,
    ROUND(AVG(`AI Adoption Rate (%)`), 2) AS avg_adoption
FROM g_a_c
GROUP BY Country
ORDER BY avg_adoption DESC;

SELECT
    Industry,
    ROUND(AVG(`AI Adoption Rate (%)`), 2) AS avg_adoption
FROM g_a_c
GROUP BY Industry
ORDER BY avg_adoption DESC;


-- ------------------------------------------------------------
-- 2. Which AI tools and countries show the highest revenue increase?
-- ------------------------------------------------------------
SELECT
    `Top AI Tools Used`                             AS ai_tool,
    ROUND(AVG(`Revenue Increase Due to AI (%)`), 2) AS avg_revenue_increase
FROM g_a_c
GROUP BY `Top AI Tools Used`
ORDER BY avg_revenue_increase DESC;

SELECT
    Country,
    ROUND(AVG(`Revenue Increase Due to AI (%)`), 2) AS avg_revenue_increase
FROM g_a_c
GROUP BY Country
ORDER BY avg_revenue_increase DESC;


-- ------------------------------------------------------------
-- 3. How does human-AI collaboration differ by industry?
-- ------------------------------------------------------------
SELECT
    Industry,
    ROUND(AVG(`Human-AI Collaboration Rate (%)`), 2) AS avg_collaboration
FROM g_a_c
GROUP BY Industry
ORDER BY avg_collaboration DESC;


-- ------------------------------------------------------------
-- 4. Which countries and industries have above-average job loss?
--    HAVING keeps only groups above the overall average.
-- ------------------------------------------------------------
SELECT
    Industry,
    ROUND(AVG(`Job Loss Due to AI (%)`), 2) AS avg_job_loss
FROM g_a_c
GROUP BY Industry
HAVING AVG(`Job Loss Due to AI (%)`) > (SELECT AVG(`Job Loss Due to AI (%)`) FROM g_a_c)
ORDER BY avg_job_loss DESC;

SELECT
    Country,
    ROUND(AVG(`Job Loss Due to AI (%)`), 2) AS avg_job_loss
FROM g_a_c
GROUP BY Country
HAVING AVG(`Job Loss Due to AI (%)`) > (SELECT AVG(`Job Loss Due to AI (%)`) FROM g_a_c)
ORDER BY avg_job_loss DESC;


-- ------------------------------------------------------------
-- 5. Do industries with higher adoption also show higher revenue increases?
-- ------------------------------------------------------------

-- 5a. Rank each industry on both measures and compare the ranks.
--     A CTE calculates the averages, then RANK() orders them.
WITH industry_avg AS (
    SELECT
        Industry,
        AVG(`AI Adoption Rate (%)`)           AS avg_adoption,
        AVG(`Revenue Increase Due to AI (%)`) AS avg_revenue_increase
    FROM g_a_c
    GROUP BY Industry
)
SELECT
    Industry,
    ROUND(avg_adoption, 2)                             AS avg_adoption,
    ROUND(avg_revenue_increase, 2)                     AS avg_revenue_increase,
    RANK() OVER (ORDER BY avg_adoption DESC)           AS adoption_rank,
    RANK() OVER (ORDER BY avg_revenue_increase DESC)   AS revenue_rank
FROM industry_avg
ORDER BY adoption_rank;

-- 5b. Correlation between adoption and revenue increase across all rows.
--     MySQL has no CORR() function, so the formula is written out.
--     Close to 0 means there is almost no relationship.
SELECT
    ROUND(
        (AVG(`AI Adoption Rate (%)` * `Revenue Increase Due to AI (%)`)
            - AVG(`AI Adoption Rate (%)`) * AVG(`Revenue Increase Due to AI (%)`))
        / (STDDEV_POP(`AI Adoption Rate (%)`) * STDDEV_POP(`Revenue Increase Due to AI (%)`)),
    3) AS adoption_revenue_correlation
FROM g_a_c;

-- 5c. Compare revenue increase between low, medium and high adoption rows.
SELECT
    CASE
        WHEN `AI Adoption Rate (%)` < 40 THEN 'Low (under 40%)'
        WHEN `AI Adoption Rate (%)` < 70 THEN 'Medium (40% to under 70%)'
        ELSE 'High (70% and above)'
    END                                             AS adoption_level,
    COUNT(*)                                        AS total_rows,
    ROUND(AVG(`Revenue Increase Due to AI (%)`), 2) AS avg_revenue_increase
FROM g_a_c
GROUP BY adoption_level
ORDER BY MIN(`AI Adoption Rate (%)`);


-- ------------------------------------------------------------
-- 6. How do AI tools compare on revenue, collaboration and content volume?
-- ------------------------------------------------------------
SELECT
    `Top AI Tools Used`                                         AS ai_tool,
    ROUND(AVG(`Revenue Increase Due to AI (%)`), 2)             AS avg_revenue_increase,
    ROUND(AVG(`Human-AI Collaboration Rate (%)`), 2)            AS avg_collaboration,
    ROUND(AVG(`AI-Generated Content Volume (TBs per year)`), 2) AS avg_content_volume_tb
FROM g_a_c
GROUP BY `Top AI Tools Used`
ORDER BY avg_revenue_increase DESC;


-- ------------------------------------------------------------
-- 7. How do adoption, revenue and trust differ by regulation status?
-- ------------------------------------------------------------
SELECT
    `Regulation Status`                             AS regulation_status,
    ROUND(AVG(`AI Adoption Rate (%)`), 2)           AS avg_adoption,
    ROUND(AVG(`Revenue Increase Due to AI (%)`), 2) AS avg_revenue_increase,
    ROUND(AVG(`Consumer Trust in AI (%)`), 2)       AS avg_consumer_trust
FROM g_a_c
GROUP BY `Regulation Status`
ORDER BY avg_consumer_trust DESC;
