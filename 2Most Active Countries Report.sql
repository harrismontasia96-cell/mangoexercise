-- Business Need: We're planning international expansion and marketing campaigns. We need to identify which countries have the most active user bases so we can prioritize where to invest in localized content, partnerships, and marketing efforts.

-- Feature Description: Create a report showing the top 15 countries by total number of album plays. This helps us understand where our platform is most popular and which markets are worth additional investment.

-- Required Output Columns:

-- country - Two-letter country code
-- total_users - Count of distinct users from this country
-- total_plays - Total album plays from users in this country
-- avg_plays_per_user - Average plays per user in this country, rounded to 2 decimals
-- Business Rules:

-- Use all historical play data (no date filter)
-- Group by country from users table
-- Join users to album_plays to get play counts
-- Order by total_plays descending (highest first)
-- Show top 15 countries only (use LIMIT)
-- Expected Insights: Marketing team expects US, UK, and Canada to be top countries, but wants to discover emerging markets. High plays per user indicates engaged audiences worth targeting.

-- Steps to Verify Your Report:

-- Check that exactly 15 rows are returned
-- Verify first row has highest total_plays, last row has 15th highest
-- Check a specific country: SELECT country, COUNT(DISTINCT u.user_id), COUNT(ap.play_id) FROM users u JOIN album_plays ap ON u.user_id = ap.user_id WHERE country = 'US' GROUP BY country;
-- Confirm US (or top country) matches your report's top row
-- Manually calculate avg for one country to verify formula is correct

SELECT
u.country,
COUNT(DISTINCT u.user_id) AS total_users,
COUNT(ap.play_id) AS total_plays,
ROUND(
(COUNT(ap.play_id) * 1.0)
/ COUNT(DISTINCT u.user_id),
2)
AS avg_plays_per_user
FROM users AS u
LEFT JOIN album_plays AS ap ON u.user_id = ap.user_id
GROUP BY
    u.country
ORDER BY
     total_plays DESC
LIMIT 15;


SELECT country, COUNT(DISTINCT u.user_id), COUNT(ap.play_id) FROM users u JOIN album_plays ap ON u.user_id = ap.user_id WHERE country = 'US' GROUP BY country;


