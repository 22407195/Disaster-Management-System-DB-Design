-- =====================================================================
-- CMPE343-DBMS | Disaster Management System - Management SQL Queries
-- Database: PostgreSQL (Supabase)
-- =====================================================================

-- ---------------------------------------------------------------------
-- ILIYA AHMADI POORZADEH (22407195) | Folder: Queries_screenshots/iliya queries/
-- ---------------------------------------------------------------------

-- Query 01: Unsheltered Adult Female Victims (2 rows)
SELECT
    UPPER(CONCAT_WS('_', first_name, last_name)) AS full_name,
    gender,
    date_of_birth,
    medical_status
FROM victim
WHERE shelter_id IS NULL
  AND gender = 'Female'
  AND date_of_birth < CURRENT_DATE - INTERVAL '18 years'
ORDER BY date_of_birth ASC;

-- Query 02: Disaster Impact & Duration (11 rows)
SELECT
    upper(d.name) AS disaster_name,
    d.status,
    location.district,
    dl.population_affected,
    d.end_date - d.start_date AS duration_days
FROM disaster d
INNER JOIN disaster_location dl ON d.disaster_id = dl.disaster_id
INNER JOIN location USING (location_id)
ORDER BY dl.population_affected DESC;

-- Query 03: Recent Sheltered Victim Check-Ins (9 rows)
-- Note: matches screenshot verbatim (checks v.last_name instead of v.first_name)
SELECT
    v.victim_id,
    v.first_name,
    v.last_name,
    v.medical_status,
    v.check_in_date,
    s.shelter_name,
    l.city,
    l.district
FROM victim AS v
INNER JOIN shelter AS s
    ON s.shelter_id = v.shelter_id
INNER JOIN location AS l
    ON l.location_id = s.location_id
WHERE v.check_in_date > (CURRENT_DATE - INTERVAL '3 years')
  AND lower(v.last_name) NOT IN ('zeynep', 'oğuz')
ORDER BY v.check_in_date DESC NULLS LAST, v.last_name, v.first_name;

-- Query 04: Aggregated Disaster Summary (10 rows)
SELECT
    UPPER(d.name) AS disaster_name,
    d.status,
    STRING_AGG(location.district, ', ' ORDER BY location.district) AS districts,
    COUNT(dl.location_id) AS affected_districts,
    SUM(dl.population_affected) AS total_affected,
    ROUND(AVG(dl.population_affected), 0) AS avg_per_district,
    d.end_date - d.start_date AS duration_days
FROM disaster d
INNER JOIN disaster_location dl ON d.disaster_id = dl.disaster_id
INNER JOIN location USING (location_id)
GROUP BY d.disaster_id, d.name, d.status, d.start_date, d.end_date
ORDER BY total_affected DESC;

-- Query 05: Low-Allocation Open Shelters (11 rows)
-- Note: matches screenshot verbatim (alias spelled "resouce_name")
SELECT
    concat_ws(':', s.shelter_id, s.shelter_name) AS shelter_info,
    initcap(r.resource_name) AS "resouce_name",
    upper(r.unit) AS "UNITS",
    COALESCE(SUM(ra.quantity_allocated), 0) AS total_allocated
FROM resource AS r
RIGHT JOIN resource_allocation AS ra
    ON r.resource_id = ra.resource_id
RIGHT JOIN shelter AS s
    ON ra.shelter_id = s.shelter_id
WHERE s.status = 'Open'
GROUP BY
    s.shelter_id,
    r.resource_id
HAVING COALESCE(SUM(ra.quantity_allocated), 0) <= 400
ORDER BY
    s.shelter_name,
    r.resource_name;

-- Bonus Query: High-Risk or Sheltered Cities (7 rows)
SELECT DISTINCT city FROM location
WHERE risk_zone = 'High'
UNION
SELECT city FROM location
WHERE location_id IN (SELECT location_id FROM shelter)
ORDER BY city;

-- ---------------------------------------------------------------------
-- PARSA ROUSTAEI (22401842) | Folder: Queries_screenshots/parsa queries/
-- ---------------------------------------------------------------------

-- Query 06: Open Shelter Occupancy Rates (5 rows)
SELECT
    l.city,
    s.shelter_name,
    s.max_capacity,
    s.current_occupancy,
    ROUND((s.current_occupancy::numeric / s.max_capacity) * 100, 1) AS occupancy_percent
FROM shelter s
JOIN location l ON s.location_id = l.location_id
WHERE s.status = 'Open'
ORDER BY occupancy_percent DESC;

-- Query 07: High-Severity Disaster Locations (10 rows)
SELECT
    d.name AS disaster_name,
    UPPER(d.type) AS disaster_type,
    CONCAT(l.city, ', ', l.district) AS location_info,
    dl.population_affected,
    d.status
FROM disaster d
JOIN disaster_location dl ON d.disaster_id = dl.disaster_id
JOIN location l ON dl.location_id = l.location_id
WHERE d.severity_level >= 3
ORDER BY dl.population_affected DESC;

-- Query 08: Shelter Resource Allocations (14 rows)
SELECT
    r.category,
    r.resource_name,
    SUM(ra.quantity_allocated) AS total_sent,
    r.total_stock,
    EXTRACT(YEAR FROM MAX(ra.allocation_date)) AS last_sent_year
FROM resource r
JOIN resource_allocation ra ON r.resource_id = ra.resource_id
WHERE ra.shelter_id IS NOT NULL
GROUP BY r.resource_id, r.category, r.resource_name, r.total_stock
ORDER BY total_sent DESC;

-- Query 09: Response Staffing by Disaster (8 rows)
SELECT
    d.name AS disaster_name,
    COUNT(rt.team_id) AS team_count,
    SUM(rt.member_count) AS total_members,
    ROUND(AVG(rt.member_count), 1) AS avg_team_size
FROM disaster d
JOIN response_team rt ON d.disaster_id = rt.disaster_id
GROUP BY d.disaster_id, d.name
HAVING SUM(rt.member_count) >= 20
ORDER BY total_members DESC;

-- Query 10: Victims & Injuries per Shelter (8 rows)
SELECT
    s.shelter_name,
    COUNT(v.victim_id) AS total_victims,
    COUNT(CASE WHEN v.medical_status = 'Injured' THEN 1 END) AS injured_victims
FROM shelter s
LEFT JOIN victim v ON s.shelter_id = v.shelter_id
GROUP BY s.shelter_id, s.shelter_name
ORDER BY total_victims DESC, s.shelter_name ASC;

-- ---------------------------------------------------------------------
-- DIYAR AĞACANOĞLU (22315044) | Folder: Queries_screenshots/diyar queries/
-- ---------------------------------------------------------------------

-- Query 11: Average Victim Age by Gender (2 rows)
SELECT
    gender,
    COUNT(*) AS total_victims,
    ROUND(
        AVG(EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth))),
        2
    ) AS average_age
FROM victim
WHERE date_of_birth IS NOT NULL
GROUP BY gender
ORDER BY average_age DESC;

-- Query 12: Disaster Impact by City (10 rows)
SELECT
    l.city,
    COUNT(DISTINCT dl.disaster_id) AS total_disasters,
    SUM(dl.population_affected) AS total_affected_people
FROM location l
JOIN disaster_location dl
    ON l.location_id = dl.location_id
GROUP BY l.city
ORDER BY total_affected_people DESC;

-- Query 13: Victim Age Group Breakdown (3 rows)
-- Note: matches screenshot verbatim ('elderly' is lowercase)
SELECT
    CASE
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) < 18
            THEN 'Children'
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, date_of_birth)) < 60
            THEN 'Adults'
        ELSE 'elderly'
    END AS age_group,
    COUNT(*) AS total_victims
FROM victim
WHERE date_of_birth IS NOT NULL
GROUP BY age_group
ORDER BY total_victims DESC;

-- Query 14: Above-Average Affected Areas (4 rows)
SELECT
    disaster_id,
    location_id,
    population_affected,
    impact_description
FROM disaster_location
WHERE population_affected > (
    SELECT AVG(population_affected)
    FROM disaster_location
)
ORDER BY population_affected DESC;

-- Query 15: Shelter Capacity Classification (8 rows)
SELECT
    shelter_name,
    status AS actual_status,
    current_occupancy,
    max_capacity,
    ROUND(
        current_occupancy * 100.0 /
        NULLIF(max_capacity, 0), 2
    ) AS occupancy_rate,
    CASE
        WHEN LOWER(TRIM(status)) = 'closed'
            THEN 'Closed'
        WHEN current_occupancy >= max_capacity
            THEN 'Full'
        WHEN current_occupancy >= max_capacity * 0.75
            THEN 'Nearly Full'
        ELSE 'Available'
    END AS capacity_status
FROM shelter
ORDER BY occupancy_rate DESC NULLS LAST;
