CREATE database netflix_db;
use netflix_db;
-- 1. Total Titles
select count(*) as Total_titles from netfilx;

-- 2. Movies vs TV shows
select  type ,count(*) as total from netfilx group by type;

-- 3. Top 10 countries by content
SELECT country, COUNT(*) AS total_titles
FROM netfilx
where country <> 'Unknown'
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- 4.Top 10 directors from country
SELECT director,country, COUNT(*) AS total_titles
FROM netfilx
WHERE director <> 'Unknown' and country <> 'Unknown'
GROUP BY director,country
ORDER BY total_titles DESC
LIMIT 10;

-- 5. content rating distribution
SELECT rating, COUNT(*) AS total
FROM netfilx
GROUP BY rating
ORDER BY total DESC;

-- 6.content released by year
 SELECT release_year, COUNT(*) AS total_titles
FROM netfilx
GROUP BY release_year
ORDER BY release_year;

-- 7.Top 10 genres
 SELECT listed_in, COUNT(*) AS total
FROM netfilx
GROUP BY listed_in
ORDER BY total DESC
LIMIT 10;

-- 8.Indian content (movies vs Tv shows)
SELECT type, COUNT(*) AS total
FROM netfilx
WHERE country LIKE '%india%'
GROUP BY type;

-- 9.content added by each year
SELECT YEAR(date_added) AS year_added,
COUNT(*) AS total_titles
FROM netfilx
GROUP BY YEAR(date_added)
ORDER BY year_added desc limit 10;

-- 10.lastest and oldest release year
SELECT
MAX(release_year) AS latest_year,
MIN(release_year) AS oldest_year
FROM netfilx;