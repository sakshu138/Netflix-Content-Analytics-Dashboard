CREATE TABLE netflix_content (
    show_id VARCHAR(20) PRIMARY KEY,
    type VARCHAR(20),
    title VARCHAR(500),
    director TEXT,
     cast_members TEXT,
    country VARCHAR(255),
    date_added DATE,
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT
);

select * from netflix_content


--Top Genres
SELECT
    TRIM(genre) AS genre,
    COUNT(*) AS total_titles
FROM netflix_content,
LATERAL unnest(string_to_array(listed_in, ',')) AS genre
GROUP BY genre
ORDER BY total_titles DESC
LIMIT 10;

--Top 10 Countries

SELECT
    TRIM(country_name) AS country,
    COUNT(*) AS total_titles
FROM netflix_content,
LATERAL unnest(string_to_array(country, ',')) AS country_name
WHERE country IS NOT NULL
GROUP BY TRIM(country_name)
ORDER BY total_titles DESC
LIMIT 10;

--Content Released Per Year
SELECT
    release_year,
    COUNT(*) AS total_content
FROM netflix_content
GROUP BY release_year
ORDER BY total_content DESC
LIMIT 10;

--Movies vs TV Shows

SELECT
    type,
    COUNT(*) AS total_content,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM netflix_content
GROUP BY type;


--Top Directors

SELECT
    TRIM(director_name) AS director,
    COUNT(*) AS total_titles
FROM netflix_content,
LATERAL unnest(string_to_array(director, ',')) AS director_name
WHERE director IS NOT NULL
GROUP BY TRIM(director_name)
ORDER BY total_titles DESC
LIMIT 20;

--Country Growth Analysis

SELECT
    release_year,
    TRIM(country_name) AS country,
    COUNT(*) AS total_titles
FROM netflix_content,
LATERAL unnest(string_to_array(country, ',')) AS country_name
WHERE country IS NOT NULL
GROUP BY release_year, TRIM(country_name)
ORDER BY release_year;


--Rating Distribution

SELECT
    rating,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM netflix_content
GROUP BY rating
ORDER BY total_titles DESC;





