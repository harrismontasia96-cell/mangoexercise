-- Business Need: The content team needs to understand which music genres are most popular on our platform. This will guide licensing negotiations - we should invest more in licensing agreements for popular genres and less in genres that users don't engage with.

-- Feature Description: Create a report showing all genres ranked by total number of album plays. This gives content team a clear picture of what users want to listen to most.

-- Required Output Columns:

-- genre - The genre name (from artists.primary_genre)
-- total_albums - Count of distinct albums in this genre that were played
-- total_plays - Total album plays for this genre
-- total_artists - Count of distinct artists in this genre that were played
-- Business Rules:

-- Include all historical play data (no date filter)
-- Join album_plays → albums → artists to get genre
-- Group by primary_genre from artists table
-- Order by total_plays descending (most popular first)
-- Include all genres (no limit)
-- Expected Insights: Content team expects rock, pop, and hip hop to be top genres. If jazz or classical are unexpectedly high, we should reconsider our licensing strategy in those areas.

-- Steps to Verify Your Report:

-- Count total genres: SELECT COUNT(DISTINCT primary_genre) FROM artists; - your report should have this many rows
-- Check top genre matches: SELECT ar.primary_genre, COUNT(ap.play_id) FROM album_plays ap JOIN albums al ON ap.album_id = al.album_id JOIN artists ar ON al.artist_id = ar.artist_id GROUP BY ar.primary_genre ORDER BY COUNT(ap.play_id) DESC LIMIT 1;
-- Verify no duplicate genres appear
-- Confirm total_plays is properly counted (not inflated by incorrect JOINs)
-- Spot-check that total_albums and total_artists are using DISTINCT correctly

SELECT 
    ar.primary_genre AS genre,
    COUNT(DISTINCT al.album_id) AS total_albums,
    COUNT(ap.play_id) AS total_plays,
    COUNT(DISTINCT ar.artist_id) AS total_artists
FROM album_plays ap
JOIN albums al ON ap.album_id = al.album_id
JOIN artists ar ON al.artist_id = ar.artist_id
GROUP BY ar.primary_genre
ORDER BY total_plays DESC;
