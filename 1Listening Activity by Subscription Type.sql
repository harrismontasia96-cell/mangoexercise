USE mangomusic

-- Business Need: The product team wants to understand the difference in listening behavior between free and premium users. This will help us measure the value of premium subscriptions and identify if we need to adjust our premium features to drive more engagement.

-- Feature Description: Create a report that shows total plays and average plays per user, grouped by subscription type (free vs premium). This simple comparison will reveal which user group is more engaged with the platform.

-- Required Output Columns:

-- subscription_type - Either "free" or "premium"
-- total_users - Count of distinct users with this subscription type
-- total_plays - Total album plays for this subscription group
-- avg_plays_per_user - Average plays per user, rounded to 2 decimals

SELECT  
u.subscription_type,
COUNT(DISTINCT u.user_id),
COUNT(ap.play_id),
ROUND(
COUNT(ap.play_id) * 1.0
 / COUNT(DISTINCT u.user_id), 
 2
 )
FROM users AS u
LEFT JOIN album_plays AS ap ON u.user_id = ap.user_id
GROUP BY
u.subscription_type
ORDER BY
u.subscription_type;


